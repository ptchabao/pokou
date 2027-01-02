"""Twilio Verify : Twilio génère, envoie et vérifie le code de connexion.

Pourquoi Verify plutôt qu'un SMS ordinaire (sms_service) : Twilio y gère la
livraison de bout en bout — choix de l'expéditeur par pays, numéros
pré-enregistrés là où l'opérateur l'exige (Togo, Côte d'Ivoire…), relance
sur une autre route si la première échoue, et protection contre la fraude
aux SMS surtaxés. Le code n'est plus jamais connu de Pokou : il ne peut donc
fuir ni par la base ni par les journaux.

Ce qui reste à Pokou : la limite de débit, le délai entre deux envois, le
verrouillage après cinq erreurs (otp_service). Chaque demande garde sa ligne
`PhoneOTP`, marquée comme « confiée à Verify ».

Le service Verify se règle par `TWILIO_VERIFY_SERVICE_SID`. Laissé vide, il
est retrouvé (ou créé, au nom de « Pokou ») au premier code envoyé, puis
mémorisé dans les réglages système : il suffit des identifiants du compte.

Tout appel à Twilio est borné à 15 s et ne lève jamais vers l'appelant : un
échec renvoie `False`, et otp_service retombe sur son propre code envoyé par
SMS ordinaire.
"""
import logging
import re
from typing import Optional

import httpx
from sqlalchemy.orm import Session

from app.core.config import get_settings
from app.services import settings_service

logger = logging.getLogger(__name__)

VERIFY_BASE = "https://verify.twilio.com/v2"
FRIENDLY_NAME = "Pokou"
_SETTING_KEY = "twilio_verify_service_sid"
#: Durée de validité d'un code Verify (réglage par défaut des services
#: Twilio). La ligne PhoneOTP vit aussi longtemps.
CODE_TTL_SECONDS = 600

_cached_sid: Optional[str] = None


def configured() -> bool:
    s = get_settings()
    return bool(s.twilio_verify_enabled and s.twilio_account_sid and s.twilio_auth_token)


def _auth():
    s = get_settings()
    return (s.twilio_account_sid, s.twilio_auth_token)


def _e164(phone: str) -> str:
    return "+" + re.sub(r"\D", "", phone or "")


def service_sid(db: Session) -> Optional[str]:
    """Le service Verify à utiliser : la configuration, sinon celui déjà
    retrouvé, sinon celui du compte nommé « Pokou », sinon un nouveau."""
    global _cached_sid
    configured_sid = (get_settings().twilio_verify_service_sid or "").strip()
    if configured_sid:
        return configured_sid
    if _cached_sid:
        return _cached_sid
    stored = settings_service.get_setting(db, _SETTING_KEY)
    if stored:
        _cached_sid = stored
        return stored
    try:
        listing = httpx.get(f"{VERIFY_BASE}/Services", params={"PageSize": 50}, auth=_auth(), timeout=15)
        listing.raise_for_status()
        for service in listing.json().get("services", []):
            if service.get("friendly_name") == FRIENDLY_NAME:
                _cached_sid = service["sid"]
                break
        if not _cached_sid:
            created = httpx.post(
                f"{VERIFY_BASE}/Services",
                data={"FriendlyName": FRIENDLY_NAME, "CodeLength": "6"},
                auth=_auth(),
                timeout=15,
            )
            created.raise_for_status()
            _cached_sid = created.json()["sid"]
            logger.info("[Verify] Service Twilio Verify « %s » créé : %s", FRIENDLY_NAME, _cached_sid)
    except Exception as exc:  # noqa: BLE001
        logger.error("[Verify] Service Verify introuvable et non créé : %s", _describe(exc))
        return None
    settings_service.set_setting(db, _SETTING_KEY, _cached_sid)
    db.commit()
    return _cached_sid


def _describe(exc: Exception) -> str:
    if isinstance(exc, httpx.HTTPStatusError):
        try:
            body = exc.response.json()
        except Exception:
            body = {}
        return f"HTTP {exc.response.status_code}, code={body.get('code')}, message={body.get('message')}"
    return f"{type(exc).__name__}: {exc}"


def start(db: Session, phone: str, channel: str = "sms", locale: str = "fr", receipt: Optional[dict] = None) -> bool:
    """Demande à Twilio d'envoyer un code. `True` si Twilio l'a accepté.

    `receipt`, s'il est fourni, reçoit `sid` (la vérification `VE…`) ou
    `error` (la réponse de Twilio) pour le journal des demandes de code."""
    sid = service_sid(db)
    if not sid:
        if receipt is not None:
            receipt["error"] = "Service Verify introuvable"
        return False
    try:
        response = httpx.post(
            f"{VERIFY_BASE}/Services/{sid}/Verifications",
            data={"To": _e164(phone), "Channel": channel, "Locale": locale},
            auth=_auth(),
            timeout=15,
        )
        response.raise_for_status()
    except Exception as exc:  # noqa: BLE001
        logger.error("[Verify] Envoi refusé pour %s (canal %s) — %s", _e164(phone), channel, _describe(exc))
        if receipt is not None:
            receipt["error"] = _describe(exc)[:255]
        return False
    try:
        body = response.json()
    except Exception:  # noqa: BLE001
        body = {}
    # Le canal RÉELLEMENT utilisé : Verify se rabat sans prévenir sur le SMS
    # quand il ne peut pas envoyer par WhatsApp (modèles pas encore approuvés
    # par Meta, par exemple). Le code partirait alors par un SMS que personne
    # n'a demandé — et que Moov ne livre pas au Togo (2 janv. 2027).
    attempts = body.get("send_code_attempts") or []
    sent_on = (attempts[-1].get("channel") if attempts else None) or body.get("channel") or channel
    if channel == "whatsapp" and sent_on != "whatsapp":
        logger.warning("[Verify] WhatsApp indisponible pour %s : Verify s'est rabattu sur %s, envoi annulé", _e164(phone), sent_on)
        cancel(db, phone)
        if receipt is not None:
            receipt["error"] = f"WhatsApp indisponible chez Verify (repli {sent_on} annulé)"
        return False
    logger.info("[Verify] Code envoyé par Twilio Verify à %s (canal %s)", _e164(phone), channel)
    if receipt is not None:
        receipt["sid"] = body.get("sid")
        receipt["channel"] = sent_on
    return True


def cancel(db: Session, phone: str) -> None:
    """Annule la vérification en cours pour ce numéro (sans lever)."""
    sid = service_sid(db)
    if not sid:
        return
    try:
        httpx.post(
            f"{VERIFY_BASE}/Services/{sid}/Verifications/{_e164(phone)}",
            data={"Status": "canceled"},
            auth=_auth(),
            timeout=10,
        )
    except Exception as exc:  # noqa: BLE001
        logger.warning("[Verify] Annulation impossible pour %s — %s", _e164(phone), _describe(exc))


def check(db: Session, phone: str, code: str) -> Optional[bool]:
    """`True` : code bon. `False` : code faux, expiré ou déjà utilisé.
    `None` : Twilio injoignable — on ne peut rien conclure."""
    sid = service_sid(db)
    if not sid:
        return None
    try:
        response = httpx.post(
            f"{VERIFY_BASE}/Services/{sid}/VerificationCheck",
            data={"To": _e164(phone), "Code": code},
            auth=_auth(),
            timeout=15,
        )
    except Exception as exc:  # noqa: BLE001
        logger.error("[Verify] Vérification impossible pour %s — %s", _e164(phone), _describe(exc))
        return None
    # 404 : plus de vérification en attente (expirée, déjà approuvée, ou
    # trop d'essais côté Twilio) — un code faux, pour l'utilisateur.
    if response.status_code == 404:
        return False
    if response.status_code >= 400:
        try:
            body = response.json()
        except Exception:
            body = {}
        # 60202 : trop d'essais ; 20404 : introuvable. Les deux valent « faux ».
        if body.get("code") in (60202, 20404):
            return False
        logger.error(
            "[Verify] Vérification refusée pour %s — HTTP %s, code=%s, message=%s",
            _e164(phone), response.status_code, body.get("code"), body.get("message"),
        )
        return None
    return response.json().get("status") == "approved"


def attempts_for(phone: str, since: Optional[str] = None) -> list[dict]:
    """Les tentatives d'envoi Verify vers ce numéro (API Attempts), pour la
    console : canal, état de remise, code d'erreur, opérateur. Appelée À LA
    DEMANDE seulement (bouton « Voir chez Twilio »), jamais en masse.

    Lève en cas d'échec : la console affiche l'erreur."""
    params = {"ChannelData.To": _e164(phone), "PageSize": 50}
    if since:
        params["DateCreatedAfter"] = since
    response = httpx.get(f"{VERIFY_BASE}/Attempts", params=params, auth=_auth(), timeout=15)
    response.raise_for_status()
    out = []
    for item in response.json().get("attempts", []) or []:
        data = item.get("channel_data") or {}
        out.append({
            "sid": item.get("sid"),
            "verification_sid": item.get("verification_sid"),
            "date_created": item.get("date_created"),
            "channel": item.get("channel"),
            "conversion_status": item.get("conversion_status"),
            "status": data.get("message_status") or data.get("status"),
            "error_code": data.get("error_code"),
            "carrier": data.get("carrier") or data.get("carrier_name"),
            "mcc": data.get("mcc"),
            "mnc": data.get("mnc"),
        })
    return out
