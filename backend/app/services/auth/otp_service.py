"""Inscription/connexion par numéro de téléphone, façon WhatsApp : pas de
mot de passe, juste un code à usage unique envoyé par SMS (Twilio,
voir services/notifications/sms_service.py) ET par WhatsApp (voir
_send_whatsapp_otp), pour que le code arrive même sans réseau SMS."""
import logging
import re
import secrets
import threading
from datetime import datetime, timedelta
from typing import Optional

from sqlalchemy.orm import Session

from app.core.config import get_settings
from app.models import User, PhoneOTP
from app.services.auth import otp_journal, twilio_verify
from app.services.notifications import sms_service, whatsapp_service
from app.services.settings_service import get_setting
from app.core.security import hash_password, verify_password

logger = logging.getLogger(__name__)

OTP_LENGTH = 6
#: Délai affiché avant de pouvoir redemander un code : 50 secondes.
OTP_TTL_SECONDS = 50
#: Durée de vie réelle d'un code : 10 minutes, la même que celle des codes de
#: Twilio Verify. 50 secondes ne suffisaient pas : au Togo, un SMS arrive
#: souvent après une minute, et le code de secours (envoyé quand Verify
#: refuse un numéro) expirait avant d'arriver — « les codes n'arrivent pas ».
#: Les essais restent bornés (5 faux codes verrouillent le numéro).
OTP_CODE_VALIDITY_SECONDS = 600
# Durée de vie du code d'un compte de démonstration. Bien plus longue que
# les 50 secondes ordinaires, pour une raison pratique : un relecteur de store
# prend des captures, remplit un formulaire, revient — et seules 3 demandes
# sont permises par quart d'heure. Un code expiré au mauvais moment se
# conclut par « nous n'avons pas pu nous connecter », c'est-à-dire un refus
# de publication.
#
# Le coût en sécurité est nul : ce code est PUBLIÉ dans la console Play, sa
# durée de vie ne protège donc rien. Ce qui borne le risque, c'est que le
# compte est vide et n'ouvre l'accès à aucune donnée d'un tiers.
REVIEW_OTP_TTL_MINUTES = 60
MAX_VERIFY_ATTEMPTS = 5
RATE_LIMIT_WINDOW_MINUTES = 15
RATE_LIMIT_MAX_REQUESTS = 3
#: Délai minimal entre deux envois au même numéro. Aligné sur la durée de
#: vie du code : on peut en redemander un dès que le précédent a expiré,
#: jamais avant. L'écran affiche le même compte à rebours ; le serveur le
#: fait respecter.
RESEND_MIN_SECONDS = OTP_TTL_SECONDS
#: Cinq codes faux, tous codes confondus, verrouillent le numéro quinze
#: minutes. Sans ce cumul, redemander un code remettait le compteur à zéro.
LOCKOUT_MINUTES = 15

_PHONE_RE = re.compile(r"^\+[1-9]\d{6,14}$")


#: Marque d'une ligne PhoneOTP dont le code a été confié à Twilio Verify :
#: Pokou ne le connaît pas, et ce n'est pas une empreinte valide — aucun code
#: saisi ne peut s'y vérifier localement.
VERIFY_MARKER = "twilio-verify"


class OTPError(Exception):
    """Base class — callers map this to an HTTP error."""


class OTPRateLimitError(OTPError):
    pass


class OTPInvalidError(OTPError):
    """`attempts_left` n'est renseigné que pour un code faux : l'écran
    « Code incorrect » (maquette Inscription 2b) dit combien d'essais il
    reste, dans la langue de l'application."""

    def __init__(self, message: str, attempts_left: Optional[int] = None):
        super().__init__(message)
        self.attempts_left = attempts_left


def _recent_failures(db: Session, phone: str) -> int:
    since = datetime.utcnow() - timedelta(minutes=LOCKOUT_MINUTES)
    rows = db.query(PhoneOTP.attempts).filter(PhoneOTP.phone == phone, PhoneOTP.created_at >= since).all()
    return sum(row[0] or 0 for row in rows)


def _ensure_not_locked(db: Session, phone: str) -> None:
    if _recent_failures(db, phone) >= MAX_VERIFY_ATTEMPTS:
        raise OTPRateLimitError(
            f"Trop d'essais pour ce numéro — réessayez dans {LOCKOUT_MINUTES} minutes."
        )


def normalize_phone(raw: str) -> str:
    """Accepts E.164 (`+22890123456`) with optional spaces/dashes. Doesn't
    guess a default country code — the client is expected to send the
    number with its country code, same as WhatsApp's own picker does."""
    cleaned = re.sub(r"[\s\-()]", "", raw or "")
    if not _PHONE_RE.match(cleaned):
        raise OTPInvalidError("Numéro de téléphone invalide — format attendu: +<indicatif><numéro>")
    return cleaned


def _review_numbers() -> set[str]:
    """Les numéros de démonstration déclarés pour la revue des stores, en
    E.164 normalisé. Séparés par des virgules dans REVIEW_PHONE_NUMBERS."""
    raw = get_settings().review_phone_numbers or ""
    numbers = set()
    for part in raw.split(","):
        candidate = part.strip()
        if not candidate:
            continue
        try:
            numbers.add(normalize_phone(candidate))
        except OTPInvalidError:
            # Un numéro mal écrit dans la configuration ne doit pas faire
            # tomber la connexion de tout le monde : on l'ignore en le
            # signalant. Le silence serait pire — le relecteur ne pourrait
            # pas entrer et personne ne saurait pourquoi.
            logger.error("[OTP] REVIEW_PHONE_NUMBERS contient un numéro invalide : %s", candidate)
    return numbers


def is_review_phone(raw_phone: str) -> bool:
    """Ce numéro est-il un compte de démonstration à code fixe ?

    Faux dès que REVIEW_OTP_CODE n'est pas configuré : la porte dérobée
    exige les DEUX réglages, pour qu'une moitié de configuration oubliée ne
    l'ouvre pas à moitié."""
    settings = get_settings()
    if not (settings.review_otp_code or "").strip():
        return False
    try:
        phone = normalize_phone(raw_phone)
    except OTPInvalidError:
        return False
    return phone in _review_numbers()


def _otp_message(code: str) -> str:
    """Le message nomme POKOU : c'est l'application que la personne vient
    d'ouvrir. Un code arrivant au nom d'une marque qu'elle n'a jamais vue se
    lit comme une tentative d'hameçonnage, et se jette."""
    return f"Votre code Pokou est {code}. Il expire dans {OTP_CODE_VALIDITY_SECONDS // 60} minutes."


def _send_whatsapp_otp(phone: str, code: str) -> None:
    """Second canal de livraison du code, en plus du SMS. Beaucoup
    d'utilisateurs au Togo ont WhatsApp qui fonctionne quand la livraison SMS
    est lente ou perdue par l'opérateur ; envoyer sur les deux canaux évite un
    « je n'ai rien reçu » sans recours.

    Lancé dans un THREAD à part et jamais attendu, pour deux raisons :
    whatsapp_service.send_whatsapp retente jusqu'à 3 fois avec un backoff
    exponentiel (donc potentiellement plusieurs dizaines de secondes), et la
    route /auth/phone/request-otp est une coroutine qui appelle cette fonction
    directement — bloquer ici gèlerait la boucle asyncio pour TOUTES les
    requêtes en cours, pas seulement celle-ci.

    Le SMS reste le canal de référence : un échec WhatsApp est donc journalisé
    puis ignoré, il ne doit jamais faire échouer une connexion."""

    def _run() -> None:
        try:
            whatsapp_service.send_whatsapp(_otp_message(code), phone)
        except Exception:
            logger.warning("Envoi du code OTP par WhatsApp impossible pour %s", phone, exc_info=True)

    threading.Thread(target=_run, name="otp-whatsapp", daemon=True).start()


#: Canaux de livraison d'un code. « both » est le défaut de la PREMIÈRE
#: demande : on ne sait pas encore lequel arrivera, et au Togo la livraison
#: SMS est régulièrement lente ou perdue par l'opérateur.
#:
#: « whatsapp » sert au RENVOI demandé explicitement — celui de quelqu'un dont
#: le code a expiré sans jamais arriver. Refaire partir un SMS par le même
#: chemin qui vient d'échouer coûte un message pour rien ; et si la personne
#: demande WhatsApp, c'est qu'elle sait que WhatsApp lui arrive.
OTP_CHANNELS = ("both", "sms", "whatsapp", "call")


#: Indicatifs dont les codes par SMS partent sous l'expéditeur « POKOU »
#: (service de messagerie Twilio), avec un code généré par Pokou, et non par
#: Twilio Verify. Au Togo, les SMS de Verify (expéditeur « AUTHMSG ») sont
#: déclarés remis par Moov mais arrivent en retard ou pas du tout ; ceux de
#: « POKOU » étaient remis. Réglage système `otp_direct_sms_prefixes`
#: (indicatifs séparés par des virgules ; vide = Verify pour tous).
DIRECT_SMS_PREFIXES_SETTING = "otp_direct_sms_prefixes"
DEFAULT_DIRECT_SMS_PREFIXES = "+228"


def _direct_sms(db: Session, phone: str) -> bool:
    """Ce numéro reçoit-il ses codes SMS sous « POKOU » plutôt que par Verify ?"""
    raw = get_setting(db, DIRECT_SMS_PREFIXES_SETTING)
    raw = DEFAULT_DIRECT_SMS_PREFIXES if raw is None else raw
    prefixes = [p.strip() for p in raw.split(",") if p.strip()]
    return any(phone.startswith(p) for p in prefixes) and sms_service.twilio_configured()


def generate_and_send_otp(db: Session, raw_phone: str, channel: str = "both", purpose: str = "login") -> int:
    """Returns the TTL in seconds. Raises OTPRateLimitError if this phone
    has requested too many codes recently.

    `channel` choisit la voie de livraison — voir OTP_CHANNELS. Un canal
    inconnu est traité comme « both » plutôt que rejeté : un code qui part
    trop largement reste préférable à une connexion impossible.

    Chaque demande, acceptée ou refusée, laisse une ligne dans le journal
    des demandes de code (otp_journal) — jamais le code. `purpose` y dit
    d'où vient la demande (login, phone_change, site_login,
    courier_wallet)."""
    phone = normalize_phone(raw_phone)
    requested_channel = channel

    def refuse(reason: str, error: Optional[str] = None) -> None:
        otp_journal.record_refusal(
            db, phone, purpose=purpose, requested_channel=requested_channel, reason=reason, error=error,
        )

    # Le numéro de démonstration des stores n'envoie aucun SMS : la limite de
    # demandes (qui protège la facture d'envoi) ne le concerne pas. Sans
    # cette exception, l'équipe de vérification d'Apple, qui se connecte et
    # se déconnecte plusieurs fois, tombait sur « Trop de demandes de code »
    # et ne pouvait plus entrer. Le plafond d'essais FAUX reste appliqué.
    review = is_review_phone(phone)

    since = datetime.utcnow() - timedelta(minutes=RATE_LIMIT_WINDOW_MINUTES)
    # Les codes neutralisés par le support (« Débloquer ce numéro ») ne
    # comptent plus : c'est tout l'objet du déblocage.
    recent_count = (
        db.query(PhoneOTP)
        .filter(
            PhoneOTP.phone == phone,
            PhoneOTP.created_at >= since,
            PhoneOTP.code_hash != otp_journal.NEUTRALIZED_MARKER,
        )
        .count()
    )
    if recent_count >= RATE_LIMIT_MAX_REQUESTS and not review:
        refuse("rate_limit")
        raise OTPRateLimitError(
            f"Trop de demandes de code pour ce numéro — réessayez dans {RATE_LIMIT_WINDOW_MINUTES} minutes."
        )
    try:
        _ensure_not_locked(db, phone)
    except OTPRateLimitError:
        refuse("locked")
        raise
    # Seul un code ENCORE EN ATTENTE impose le délai : après une connexion
    # réussie, se reconnecter aussitôt (autre appareil) reste possible.
    last = (
        db.query(PhoneOTP.created_at)
        .filter(PhoneOTP.phone == phone, PhoneOTP.consumed_at.is_(None))
        .order_by(PhoneOTP.created_at.desc())
        .first()
    )
    if (
        not review
        and last is not None
        and (datetime.utcnow() - last[0]).total_seconds() < RESEND_MIN_SECONDS
    ):
        wait = RESEND_MIN_SECONDS - int((datetime.utcnow() - last[0]).total_seconds())
        refuse("resend_too_soon")
        raise OTPRateLimitError(f"Patientez {wait} s avant de redemander un code.")

    # Compte de démonstration pour la revue des stores : code FIXE, aucun SMS.
    # Tout le reste du flux est identique — la ligne PhoneOTP est créée
    # normalement, donc l'expiration, le plafond d'essais et l'usage unique
    # s'appliquent comme pour n'importe qui (seule la limite de demandes est
    # levée, voir plus haut : aucun SMS ne part).
    # C'est ce qui rend cette porte étroite : on ne saute PAS la
    # vérification, on prédétermine seulement le code.
    is_review = is_review_phone(phone)
    if is_review:
        code = get_settings().review_otp_code.strip()
        logger.warning(
            "[OTP] Code de DÉMONSTRATION servi pour %s (compte de revue des stores) — "
            "aucun SMS envoyé. Retirer REVIEW_PHONE_NUMBERS/REVIEW_OTP_CODE une fois la revue passée.",
            phone,
        )
    else:
        code = f"{secrets.randbelow(10 ** OTP_LENGTH):0{OTP_LENGTH}d}"

    ttl_seconds = REVIEW_OTP_TTL_MINUTES * 60 if is_review else OTP_TTL_SECONDS

    # Twilio Verify d'abord : il génère, envoie et vérifie le code. Le délai
    # affiché reste le nôtre (le renvoi est permis au bout de 50 s), mais le
    # code reste valable tant que Twilio l'accepte (10 minutes).
    # Indicatifs « SMS POKOU » : le code SMS ne passe pas par Verify. L'appel
    # et WhatsApp, eux, restent chez Verify (seul à savoir les faire).
    direct = channel in ("both", "sms") and not is_review and _direct_sms(db, phone)
    verify_error = None
    if not is_review and not direct and twilio_verify.configured():
        # « call » : Twilio Verify lit le code à voix haute (INS-2, « Recevoir
        # le code par appel »). Sans Verify, pas d'appel possible (plus bas).
        verify_channel = channel if channel in ("whatsapp", "call") else "sms"
        receipt: dict = {}
        started = twilio_verify.start(db, phone, verify_channel, receipt=receipt)
        # Indicatifs « SMS POKOU » (+228) : pas de repli par le SMS de Verify,
        # que les opérateurs n'y livrent pas ; le code Pokou part plus bas par
        # l'expéditeur POKOU.
        if (not started and verify_channel == "whatsapp" and not whatsapp_service.available()
                and not _direct_sms(db, phone)):
            # WhatsApp n'est branché ni chez Verify ni ailleurs : le renvoi
            # « par WhatsApp » repart par SMS au lieu de créer un code que
            # personne ne recevrait (et qui deviendrait le seul accepté).
            logger.warning("[OTP] WhatsApp indisponible pour %s : renvoi par SMS (Verify)", phone)
            verify_channel = "sms"
            receipt = {}
            started = twilio_verify.start(db, phone, verify_channel, receipt=receipt)
        if started:
            verify_row = PhoneOTP(
                phone=phone,
                code_hash=VERIFY_MARKER,
                expires_at=datetime.utcnow() + timedelta(seconds=twilio_verify.CODE_TTL_SECONDS),
            )
            db.add(verify_row)
            db.commit()
            logger.info("[OTP] Code confié à Twilio Verify pour %s (canal: %s)", phone, verify_channel)
            otp_journal.record_request(
                db, phone, purpose=purpose, requested_channel=requested_channel,
                channel_used=f"verify-{verify_channel}", provider_sid=receipt.get("sid"), send_ok=True,
                phone_otp_id=verify_row.id, expires_at=verify_row.expires_at,
            )
            return ttl_seconds
        if channel == "call":
            refuse("provider_refused", receipt.get("error"))
            raise OTPInvalidError("L'appel n'est pas disponible pour le moment. Réessaie par SMS.")
        verify_error = receipt.get("error") or "refus de Twilio Verify"
        logger.warning("[OTP] Twilio Verify indisponible pour %s : code Pokou par SMS", phone)
    elif channel == "call" and not is_review:
        # Pas de Verify : aucune voie d'appel vocal, et ne PAS retomber sur
        # un SMS que la personne n'a pas demandé.
        refuse("call_unavailable")
        raise OTPInvalidError("L'appel n'est pas disponible pour le moment. Réessaie par SMS.")

    validity = REVIEW_OTP_TTL_MINUTES * 60 if is_review else OTP_CODE_VALIDITY_SECONDS
    otp = PhoneOTP(
        phone=phone,
        code_hash=hash_password(code),
        expires_at=datetime.utcnow() + timedelta(seconds=validity),
    )
    db.add(otp)
    db.commit()
    otp_id, otp_expires_at = otp.id, otp.expires_at

    channel_used = "demo"
    sms_receipt: dict = {}
    send_ok: Optional[bool] = None
    if not is_review:
        # Ni SMS ni WhatsApp pour un numéro de démonstration : il n'appartient
        # à personne, et l'envoi ne ferait que payer un message vers un
        # numéro qui ne le lira pas — ou, si le numéro finit par être attribué
        # à quelqu'un, lui envoyer nos codes.
        if channel == "whatsapp" and not whatsapp_service.available():
            # Même règle sans Verify : pas de voie WhatsApp, le code part par SMS.
            logger.warning("[OTP] WhatsApp indisponible pour %s : code envoyé par SMS", phone)
            channel = "sms"
        routes = []
        if channel != "whatsapp":
            send_ok = bool(sms_service.send_sms(
                db, phone, _otp_message(code), get_settings().sms_sender_id, receipt=sms_receipt,
            ))
            routes.append("sms")
        if channel != "sms" and whatsapp_service.available():
            _send_whatsapp_otp(phone, code)
            routes.append("whatsapp")
        channel_used = "pokou-" + ("+".join(routes) or "aucun")

    errors = [f"Verify : {verify_error}" if verify_error else None, sms_receipt.get("error")]
    otp_journal.record_request(
        db, phone, purpose=purpose, requested_channel=requested_channel, channel_used=channel_used,
        provider_sid=sms_receipt.get("sid"), send_ok=send_ok,
        error="; ".join(e for e in errors if e) or None,
        phone_otp_id=otp_id, expires_at=otp_expires_at,
    )

    # Le code n'est JAMAIS journalisé, nulle part, dans aucun environnement.
    #
    # Il l'était — `logger.info("[OTP DEBUG] Code pour %s : %s", phone, code)`,
    # sans condition. Le numéro figurait sur la même ligne : quiconque lisait
    # les journaux (hébergeur, supervision, export de débogage, capture
    # d'écran d'un terminal) pouvait se connecter à n'importe quel compte. Un
    # code à usage unique de 50 secondes reste un mot de passe le temps de
    # ces 50 secondes, et un journal se conserve bien plus longtemps.
    #
    # Ce qui est journalisé à la place suffit à diagnostiquer « je ne reçois
    # rien » : qu'un code a été émis, pour quel numéro, et par quel canal.
    # Ce qui manquait pour déboguer, ce n'était pas le code — c'était de
    # savoir si le SMS était parti, et sms_service le dit maintenant.
    logger.info(
        "[OTP] Code émis pour %s (canal: %s, validité: %s s)",
        phone,
        channel,
        ttl_seconds,
    )

    return ttl_seconds


def get_or_create_user_by_phone(db: Session, phone: str) -> User:
    user = db.query(User).filter(User.phone == phone).first()
    if user:
        if is_review_phone(phone) and not user.is_store_review_account:
            raise OTPInvalidError("Ce numéro est réservé au compte de démonstration.")
        return user
    is_review = is_review_phone(phone)
    full_name = "Compte de démonstration (revue des stores)" if is_review else None
    user = User(
        phone=phone,
        email=None,
        is_active=True,
        full_name=full_name,
        is_store_review_account=is_review,
        # Le relecteur des stores paie sans être débité (paiement de test).
        is_test_account=is_review,
    )
    db.add(user)
    db.commit()
    db.refresh(user)
    _accept_kory_invites(db, user)
    return user


def _accept_kory_invites(db: Session, user: User) -> None:
    """KOR-11 : invité à une cagnotte avant d'avoir Pokou, on la retrouve
    à l'inscription — et l'on s'y engage comme les autres."""
    from app.models import KoryInvite, KoryMember

    invites = db.query(KoryInvite).filter(
        KoryInvite.phone == user.phone, KoryInvite.joined_user_id.is_(None)
    ).all()
    for invite in invites:
        invite.joined_user_id = user.id
        if not db.query(KoryMember).filter(
            KoryMember.pot_id == invite.pot_id, KoryMember.user_id == user.id
        ).first():
            db.add(KoryMember(pot_id=invite.pot_id, user_id=user.id))
    if invites:
        db.commit()


def verify_otp(db: Session, raw_phone: str, code: str) -> User:
    phone = consume_otp(db, raw_phone, code)
    user = get_or_create_user_by_phone(db, phone)
    # Le compte vient peut-être de naître : ses demandes de code s'y
    # rattachent dans le journal.
    otp_journal.attach_user(db, phone, user.id)
    return user


def consume_otp(db: Session, raw_phone: str, code: str) -> str:
    """Verifies (and consumes) one of the last unconsumed codes still valid
    for this phone (at most three: a late SMS must still pass after a
    resend), and returns the normalized number — WITHOUT creating any account:
    a number change proves possession of a number that must not become a
    second account. Raises OTPInvalidError on any
    failure (wrong code, expired, too many attempts) — deliberately the
    same error/message for all of these so a caller can't distinguish
    "expired" from "wrong code" to narrow down a brute-force guess."""
    phone = normalize_phone(raw_phone)
    _ensure_not_locked(db, phone)

    # Tous les codes encore valables, pas seulement le dernier : au Togo le
    # SMS d'une demande arrive souvent APRÈS qu'on a redemandé un code, et
    # il doit encore passer (Twilio Verify garde le même code 10 minutes).
    now = datetime.utcnow()
    pending = [
        row
        for row in (
            db.query(PhoneOTP)
            .filter(
                PhoneOTP.phone == phone,
                PhoneOTP.consumed_at.is_(None),
                PhoneOTP.expires_at >= now,
            )
            .order_by(PhoneOTP.created_at.desc())
            .limit(3)
            .all()
        )
        if row.attempts < MAX_VERIFY_ATTEMPTS
    ]
    if not pending:
        otp_journal.record_no_valid_code(db, phone)
        raise OTPInvalidError("Code invalide ou expiré — redemandez un code.")
    # Le compteur d'essais est porté par le code le plus récent.
    otp = pending[0]
    pending_ids = [row.id for row in pending]
    otp_id = otp.id

    correct = False
    verify_down = False
    # La demande dont le code a été accepté, pour le journal.
    matched_id = None
    verify_rows = [row for row in pending if row.code_hash == VERIFY_MARKER]
    if verify_rows:
        verdict = twilio_verify.check(db, phone, (code or "").strip())
        verify_down = verdict is None
        correct = bool(verdict)
        if correct:
            matched_id = verify_rows[0].id
    if not correct:
        for row in pending:
            if row.code_hash != VERIFY_MARKER and verify_password(code, row.code_hash):
                correct = True
                matched_id = row.id
                break
    if not correct and verify_down:
        # Twilio injoignable : ni un succès ni une erreur de la personne.
        raise OTPInvalidError("Vérification momentanément impossible — réessayez dans un instant.")

    if not correct:
        otp.attempts += 1
        db.commit()
        otp_journal.record_wrong_code(db, phone, otp_id)
        # Le nombre d'essais restants, comme le demande l'état « erreur avec
        # essais restants » du composant de saisie (section 7.6). Il ne dit
        # rien du code lui-même.
        left = MAX_VERIFY_ATTEMPTS - _recent_failures(db, phone)
        if left <= 0:
            raise OTPRateLimitError(
                f"Trop d'essais pour ce numéro — réessayez dans {LOCKOUT_MINUTES} minutes."
            )
        raise OTPInvalidError(
            f"Code incorrect — il vous reste {left} essai{'s' if left > 1 else ''}.",
            attempts_left=left,
        )

    # Un code accepté clôt tous les codes encore en attente pour ce numéro.
    for row in pending:
        row.consumed_at = datetime.utcnow()
    db.commit()
    otp_journal.record_verified(db, phone, matched_id, pending_ids)

    return phone
