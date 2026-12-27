"""Journal des demandes de code de connexion (table `otp_request_log`).

Ce que le support doit savoir quand quelqu'un écrit « je ne reçois jamais
le code » (au Togo, les SMS de Moov arrivent mal) : combien de codes ce
numéro a demandés, par quel canal ils sont partis, ce que Twilio a répondu,
si un code a fini par être saisi, et si le compte est allé au bout de
l'inscription.

Trois règles :

- **Jamais le code**, ni son empreinte, ni le texte du message.
- **Jamais bloquant** : chaque écriture est enveloppée ; une panne du journal
  (table absente, base saturée) se journalise en avertissement et la
  connexion continue exactement comme avant.
- **90 jours** : au-delà, les lignes sont purgées (core/scheduler.py).

Les écritures se font sur la session de l'appelant, aux seuls moments où
elle est propre (juste après un `commit` d'otp_service, ou avant tout
écrit) : valider le journal ne valide donc rien d'autre.
"""
import csv
import io
import logging
from datetime import datetime, timedelta
from typing import Callable, Iterable, Optional

from sqlalchemy import case, delete, func, select, update
from sqlalchemy.orm import Session

from app.models import DeviceToken, OtpRequestLog, PhoneOTP, User

logger = logging.getLogger(__name__)

#: Durée de conservation du journal, en jours.
RETENTION_DAYS = 90
PURGE_BATCH_SIZE = 5000
#: « Actif » : vu dans l'appli ces 7 derniers jours.
ACTIVE_DAYS = 7
#: « Bloqué à l'inscription » : au moins 3 demandes, sans compte activé.
BLOCKED_MIN_REQUESTS = 3

#: Marque d'une ligne PhoneOTP neutralisée par le support (« Débloquer ce
#: numéro ») : elle ne compte plus dans la limite de demandes, ses essais sont
#: remis à zéro et elle ne peut plus servir. Comme VERIFY_MARKER, ce n'est pas
#: une empreinte valide : aucun code ne peut s'y vérifier.
NEUTRALIZED_MARKER = "neutralise-support"

STATUSES = ("never_registered", "registered", "activated", "active", "disabled", "deleted")
STATUS_LABELS = {
    "never_registered": "Jamais inscrit",
    "registered": "Inscrit, non activé",
    "activated": "Activé",
    "active": "Actif",
    "disabled": "Désactivé",
    "deleted": "Supprimé",
}
NOT_ACTIVATED = {"never_registered", "registered"}

OUTCOME_LABELS = {
    "pending": "En attente",
    "verified": "Code vérifié",
    "wrong_code": "Code faux",
    "expired": "Expiré",
    "superseded": "Remplacé (autre code accepté)",
    "cancelled": "Annulé par le support",
    "refused": "Refusé",
}
REFUSAL_LABELS = {
    "web_signup": "Web : numéro sans compte (inscription réservée à l'appli)",
    "ip_limit": "Plafond de demandes par adresse IP",
    "rate_limit": "Limite de demandes atteinte",
    "locked": "Numéro verrouillé (codes faux)",
    "resend_too_soon": "Renvoi trop rapproché",
    "call_unavailable": "Appel indisponible",
    "provider_refused": "Twilio a refusé",
}


# ── Écriture (appelée par otp_service) ──────────────────────────────────

from contextvars import ContextVar

#: Origine de la requête en cours (adresse, navigateur, app ou web), posée
#: par les routes d'authentification et recopiée sur chaque ligne écrite.
_origin: ContextVar[dict] = ContextVar("otp_journal_origin", default={})


def set_origin(ip: Optional[str], user_agent: Optional[str], client_kind: Optional[str]) -> None:
    _origin.set({"ip": (ip or None) and ip[:64], "user_agent": (user_agent or None) and user_agent[:200],
                 "client_kind": (client_kind or None) and client_kind[:8]})


def _safely(db: Session, what: str, fn: Callable[[], None]) -> None:
    """Exécute une écriture du journal sans jamais la laisser remonter."""
    try:
        fn()
        db.commit()
    except Exception:  # noqa: BLE001 — le journal ne fait jamais échouer une connexion
        logger.warning("[OTP-JOURNAL] %s impossible", what, exc_info=True)
        try:
            db.rollback()
        except Exception:  # noqa: BLE001
            pass


def _country(phone: str) -> Optional[str]:
    try:
        from app.utils.phone import country_for_e164

        code = country_for_e164(phone)
        return code if code and code != "ZZ" else None
    except Exception:  # noqa: BLE001
        return None


def _user_id(db: Session, phone: str) -> Optional[int]:
    return db.query(User.id).filter(User.phone == phone).scalar()


def record_request(
    db: Session,
    phone: str,
    *,
    purpose: str,
    requested_channel: str,
    channel_used: str,
    provider_sid: Optional[str] = None,
    send_ok: Optional[bool] = None,
    error: Optional[str] = None,
    phone_otp_id: Optional[int] = None,
    expires_at: Optional[datetime] = None,
) -> None:
    """Une demande acceptée : un code existe (chez Pokou ou chez Verify)."""

    def write() -> None:
        db.add(OtpRequestLog(
            phone=phone,
            user_id=_user_id(db, phone),
            country=_country(phone),
            purpose=(purpose or "login")[:20],
            requested_channel=(requested_channel or "")[:16] or None,
            channel_used=channel_used[:24],
            provider_sid=(provider_sid or None) and str(provider_sid)[:64],
            send_ok=send_ok,
            error=(error or None) and error[:255],
            outcome="pending",
            phone_otp_id=phone_otp_id,
            expires_at=expires_at,
            created_at=datetime.utcnow(),
            **_origin.get(),
        ))

    _safely(db, "Écriture d'une demande", write)


def record_refusal(
    db: Session,
    phone: str,
    *,
    purpose: str,
    requested_channel: str,
    reason: str,
    error: Optional[str] = None,
) -> None:
    """Une demande refusée : limite, verrouillage, renvoi trop tôt, appel
    indisponible. Aucun code n'existe."""

    def write() -> None:
        db.add(OtpRequestLog(
            phone=phone,
            user_id=_user_id(db, phone),
            country=_country(phone),
            purpose=(purpose or "login")[:20],
            requested_channel=(requested_channel or "")[:16] or None,
            channel_used="refused",
            refusal_reason=reason[:24],
            error=(error or None) and error[:255],
            outcome="refused",
            created_at=datetime.utcnow(),
            **_origin.get(),
        ))

    _safely(db, "Écriture d'un refus", write)


def record_wrong_code(db: Session, phone: str, phone_otp_id: int) -> None:
    """Un code faux : compté sur la demande qui porte le compteur d'essais."""

    def write() -> None:
        now = datetime.utcnow()
        db.execute(
            update(OtpRequestLog)
            .where(OtpRequestLog.phone == phone, OtpRequestLog.phone_otp_id == phone_otp_id)
            .values(
                wrong_attempts=OtpRequestLog.wrong_attempts + 1,
                last_attempt_at=now,
                outcome=case(
                    (OtpRequestLog.outcome == "pending", "wrong_code"),
                    else_=OtpRequestLog.outcome,
                ),
            )
        )

    _safely(db, "Mise à jour d'un code faux", write)


def record_no_valid_code(db: Session, phone: str) -> None:
    """Un code saisi alors qu'aucun n'est plus valable (expiré, épuisé)."""

    def write() -> None:
        last_id = (
            db.query(func.max(OtpRequestLog.id))
            .filter(OtpRequestLog.phone == phone, OtpRequestLog.outcome != "refused")
            .scalar()
        )
        if last_id:
            db.execute(
                update(OtpRequestLog).where(OtpRequestLog.id == last_id).values(last_attempt_at=datetime.utcnow())
            )

    _safely(db, "Saisie sans code valable", write)


def record_verified(db: Session, phone: str, matched_otp_id: Optional[int], pending_otp_ids: Iterable[int]) -> None:
    """Un code accepté : sa demande passe à « vérifié », les autres codes
    encore en attente (clos par otp_service) à « remplacé »."""
    ids = [i for i in pending_otp_ids if i is not None]

    def write() -> None:
        now = datetime.utcnow()
        if matched_otp_id is not None:
            db.execute(
                update(OtpRequestLog)
                .where(OtpRequestLog.phone == phone, OtpRequestLog.phone_otp_id == matched_otp_id)
                .values(outcome="verified", verified_at=now, last_attempt_at=now)
            )
        others = [i for i in ids if i != matched_otp_id]
        if others:
            db.execute(
                update(OtpRequestLog)
                .where(
                    OtpRequestLog.phone == phone,
                    OtpRequestLog.phone_otp_id.in_(others),
                    OtpRequestLog.outcome.in_(("pending", "wrong_code")),
                )
                .values(outcome="superseded")
            )

    _safely(db, "Mise à jour d'un code vérifié", write)


def attach_user(db: Session, phone: str, user_id: int) -> None:
    """Rattache au compte (créé à la première vérification) les demandes de
    ce numéro qui n'en avaient pas encore."""

    def write() -> None:
        db.execute(
            update(OtpRequestLog)
            .where(OtpRequestLog.phone == phone, OtpRequestLog.user_id.is_(None))
            .values(user_id=user_id)
        )

    _safely(db, "Rattachement au compte", write)


# ── Purge (core/scheduler.py) ───────────────────────────────────────────

def purge_old(db: Session, *, now: Optional[datetime] = None, retention_days: int = RETENTION_DAYS,
              batch_size: int = PURGE_BATCH_SIZE) -> int:
    """Supprime les lignes de plus de `retention_days` jours, par lots
    validés un à un. Renvoie le nombre de lignes supprimées."""
    cutoff = (now or datetime.utcnow()) - timedelta(days=retention_days)
    total = 0
    while True:
        ids = db.execute(
            select(OtpRequestLog.id).where(OtpRequestLog.created_at < cutoff).limit(batch_size)
        ).scalars().all()
        if not ids:
            break
        db.execute(delete(OtpRequestLog).where(OtpRequestLog.id.in_(ids)))
        db.commit()
        total += len(ids)
        if len(ids) < batch_size:
            break
    return total


# ── Lecture (console) ───────────────────────────────────────────────────

def account_status(user: Optional[User], now: Optional[datetime] = None) -> str:
    """Le statut d'un compte, calculé côté serveur.

    « Activé » reprend EXACTEMENT la règle `needs_onboarding` de /auth/me
    (schemas/auth.py), celle qui décide si l'appli présente encore l'écran
    d'inscription : un nom affiché ET les conditions acceptées. Les
    appareils enregistrés pour les notifications n'y entrent pas : leur
    absence vient souvent d'ailleurs (iPhone sans clé APNs, Firebase absent,
    notifications refusées) ; la fiche les affiche à part."""
    now = now or datetime.utcnow()
    if user is None:
        return "never_registered"
    if not user.is_active and not user.phone:
        return "deleted"
    if not user.is_active:
        return "disabled"
    if not (user.full_name or "").strip() or user.terms_accepted_at is None:
        return "registered"
    if user.last_seen_at and user.last_seen_at >= now - timedelta(days=ACTIVE_DAYS):
        return "active"
    return "activated"


def effective_outcome(row: OtpRequestLog, now: datetime) -> str:
    """L'issue lue : une demande restée en attente au-delà de son expiration
    est « expirée »."""
    if row.outcome == "pending" and row.expires_at is not None and row.expires_at < now:
        return "expired"
    return row.outcome


def lock_state(rows: list, now: datetime) -> dict:
    """Verrouillage et limite de demandes en cours, à partir des lignes
    `PhoneOTP` du numéro des 15 dernières minutes — exactement les règles
    d'otp_service."""
    from app.services.auth import otp_service

    window = timedelta(minutes=otp_service.RATE_LIMIT_WINDOW_MINUTES)
    lockout = timedelta(minutes=otp_service.LOCKOUT_MINUTES)
    recent = sorted((r for r in rows if r.created_at >= now - lockout), key=lambda r: r.created_at)
    failures = sum(r.attempts or 0 for r in recent)
    locked_until = None
    if failures >= otp_service.MAX_VERIFY_ATTEMPTS:
        remaining = failures
        for r in recent:
            remaining -= r.attempts or 0
            if remaining < otp_service.MAX_VERIFY_ATTEMPTS:
                locked_until = r.created_at + lockout
                break
    counted = sorted(
        (r for r in rows if r.created_at >= now - window and r.code_hash != NEUTRALIZED_MARKER),
        key=lambda r: r.created_at,
    )
    rate_limited_until = None
    if len(counted) >= otp_service.RATE_LIMIT_MAX_REQUESTS:
        rate_limited_until = counted[len(counted) - otp_service.RATE_LIMIT_MAX_REQUESTS].created_at + window
    return {
        "locked": locked_until is not None,
        "locked_until": locked_until,
        "rate_limited": rate_limited_until is not None,
        "rate_limited_until": rate_limited_until,
        "recent_failures": failures,
    }


def _chunks(values: list, size: int = 500):
    for i in range(0, len(values), size):
        yield values[i:i + size]


def _iso(value: Optional[datetime]) -> Optional[str]:
    return value.isoformat() if value else None


def journal_bounds(db: Session) -> dict:
    """Depuis quand le journal compte : sa mise en service (première ligne
    non reprise) et la plus ancienne ligne reprise de `phone_otps`."""
    live = db.query(func.min(OtpRequestLog.created_at)).filter(OtpRequestLog.backfilled.is_(False)).scalar()
    old = db.query(func.min(OtpRequestLog.created_at)).filter(OtpRequestLog.backfilled.is_(True)).scalar()
    return {"journal_started_at": _iso(live), "backfilled_since": _iso(old), "retention_days": RETENTION_DAYS}


def phone_rows(
    db: Session,
    *,
    now: Optional[datetime] = None,
    since: Optional[datetime] = None,
    until: Optional[datetime] = None,
    phones: Optional[list] = None,
) -> list[dict]:
    """Une ligne par numéro ayant demandé au moins un code sur la période
    (90 jours par défaut) : compteurs, dernière demande, statut du compte,
    verrouillage en cours."""
    now = now or datetime.utcnow()
    floor = now - timedelta(days=RETENTION_DAYS)
    since = max(since, floor) if since else floor
    L = OtpRequestLog
    query = db.query(
        L.phone,
        func.count(L.id),
        func.sum(case((L.created_at >= now - timedelta(days=1), 1), else_=0)),
        func.sum(case((L.created_at >= now - timedelta(days=7), 1), else_=0)),
        func.max(L.created_at),
        func.sum(L.wrong_attempts),
        func.sum(case((L.outcome == "verified", 1), else_=0)),
        func.sum(case((L.outcome == "refused", 1), else_=0)),
        func.max(L.id),
        func.max(L.user_id),
    ).filter(L.created_at >= since)
    if until:
        query = query.filter(L.created_at <= until)
    if phones is not None:
        query = query.filter(L.phone.in_(phones))
    aggregates = query.group_by(L.phone).all()
    if not aggregates:
        return []

    last_ids = [a[8] for a in aggregates]
    last_rows = {}
    for chunk in _chunks(last_ids):
        for row in db.query(L).filter(L.id.in_(chunk)).all():
            last_rows[row.phone] = row

    all_phones = [a[0] for a in aggregates]
    by_phone = {}
    for chunk in _chunks(all_phones):
        for user in db.query(User).filter(User.phone.in_(chunk)).all():
            by_phone[user.phone] = user
    orphan_ids = [a[9] for a in aggregates if a[0] not in by_phone and a[9]]
    by_id = {}
    for chunk in _chunks(orphan_ids):
        for user in db.query(User).filter(User.id.in_(chunk)).all():
            by_id[user.id] = user

    recent = {}
    lock_window = now - timedelta(minutes=15)
    for row in db.query(PhoneOTP).filter(PhoneOTP.created_at >= lock_window).all():
        recent.setdefault(row.phone, []).append(row)

    out = []
    for phone, total, last_24h, last_7d, last_at, wrong, verified, refused, _last_id, user_id in aggregates:
        user = by_phone.get(phone) or by_id.get(user_id)
        status = account_status(user, now)
        last = last_rows.get(phone)
        lock = lock_state(recent.get(phone, []), now)
        out.append({
            "phone": phone,
            "country": last.country if last else None,
            "user_id": user.id if user else None,
            "full_name": (user.full_name if user and status != "deleted" else None),
            "status": status,
            "status_label": STATUS_LABELS[status],
            "is_store_review_account": bool(user and user.is_store_review_account),
            "requests_24h": int(last_24h or 0),
            "requests_7d": int(last_7d or 0),
            "requests_total": int(total or 0),
            "verified": int(verified or 0),
            "refused": int(refused or 0),
            "wrong_codes": int(wrong or 0),
            "last_request_at": _iso(last_at),
            "last_channel": last.channel_used if last else None,
            "last_outcome": effective_outcome(last, now) if last else None,
            "last_refusal_reason": last.refusal_reason if last else None,
            "last_send_ok": last.send_ok if last else None,
            "locked": lock["locked"],
            "locked_until": _iso(lock["locked_until"]),
            "rate_limited": lock["rate_limited"],
            "rate_limited_until": _iso(lock["rate_limited_until"]),
        })
    return out


SORTS = {
    "last_request": lambda r: r["last_request_at"] or "",
    "requests_total": lambda r: r["requests_total"],
    "requests_24h": lambda r: r["requests_24h"],
    "requests_7d": lambda r: r["requests_7d"],
    "wrong_codes": lambda r: r["wrong_codes"],
    "phone": lambda r: r["phone"],
    "name": lambda r: (r["full_name"] or "").lower(),
    "status": lambda r: STATUSES.index(r["status"]),
}


def filter_rows(
    rows: list[dict],
    *,
    q: Optional[str] = None,
    status: Optional[str] = None,
    country: Optional[str] = None,
    min_requests: Optional[int] = None,
    locked: Optional[bool] = None,
    sort: str = "last_request",
    direction: str = "desc",
) -> list[dict]:
    """Filtres et tri de la liste. `status` accepte aussi `not_activated`
    (jamais inscrit OU inscrit sans activation)."""
    out = rows
    if q:
        needle = q.strip().lower()
        digits = "".join(ch for ch in needle if ch.isdigit())
        out = [
            r for r in out
            if (digits and digits in r["phone"]) or needle in (r["full_name"] or "").lower()
        ]
    if status:
        wanted = NOT_ACTIVATED if status == "not_activated" else {status}
        out = [r for r in out if r["status"] in wanted]
    if country:
        out = [r for r in out if (r["country"] or "").upper() == country.upper()]
    if min_requests:
        out = [r for r in out if r["requests_total"] >= min_requests]
    if locked is not None:
        out = [r for r in out if (r["locked"] or r["rate_limited"]) == locked]
    key = SORTS.get(sort, SORTS["last_request"])
    return sorted(out, key=key, reverse=(direction != "asc"))


def summary(db: Session, now: Optional[datetime] = None) -> dict:
    """Les tuiles du haut de page."""
    now = now or datetime.utcnow()
    L = OtpRequestLog
    midnight = now.replace(hour=0, minute=0, second=0, microsecond=0)
    week = now - timedelta(days=7)
    today = db.query(func.count(L.id)).filter(L.created_at >= midnight).scalar() or 0
    last_7d = db.query(func.count(L.id)).filter(L.created_at >= week).scalar() or 0
    sent_7d = db.query(func.count(L.id)).filter(L.created_at >= week, L.outcome != "refused").scalar() or 0
    verified_7d = db.query(func.count(L.id)).filter(L.created_at >= week, L.outcome == "verified").scalar() or 0
    phones_7d = db.query(func.count(func.distinct(L.phone))).filter(L.created_at >= week, L.outcome != "refused").scalar() or 0
    phones_ok_7d = db.query(func.count(func.distinct(L.phone))).filter(L.created_at >= week, L.outcome == "verified").scalar() or 0
    channels = dict(
        db.query(L.channel_used, func.count(L.id)).filter(L.created_at >= week).group_by(L.channel_used).all()
    )
    refusals = dict(
        db.query(L.refusal_reason, func.count(L.id))
        .filter(L.created_at >= week, L.outcome == "refused")
        .group_by(L.refusal_reason).all()
    )
    rows = phone_rows(db, now=now)
    blocked = sum(
        1 for r in rows
        if r["status"] in NOT_ACTIVATED and r["requests_total"] >= BLOCKED_MIN_REQUESTS
    )
    return {
        "today": int(today),
        "last_7d": int(last_7d),
        "sent_7d": int(sent_7d),
        "verified_7d": int(verified_7d),
        "verification_rate_7d": round(verified_7d / sent_7d, 3) if sent_7d else None,
        "phones_7d": int(phones_7d),
        "phones_verified_7d": int(phones_ok_7d),
        "phone_verification_rate_7d": round(phones_ok_7d / phones_7d, 3) if phones_7d else None,
        "blocked_at_signup": blocked,
        "blocked_min_requests": BLOCKED_MIN_REQUESTS,
        "channels_7d": {k or "inconnu": int(v) for k, v in channels.items()},
        "refusals_7d": {k or "inconnu": int(v) for k, v in refusals.items()},
        "countries": sorted({r["country"] for r in rows if r["country"]}),
        **journal_bounds(db),
    }


def phone_detail(db: Session, phone: str, now: Optional[datetime] = None) -> Optional[dict]:
    """La fiche d'un numéro : la ligne de synthèse, le compte, et la
    chronologie de chaque demande (90 jours)."""
    now = now or datetime.utcnow()
    rows = phone_rows(db, now=now, phones=[phone])
    user = db.query(User).filter(User.phone == phone).first()
    if not rows and user is None:
        return None
    head = rows[0] if rows else None
    if user is None and head and head["user_id"]:
        user = db.get(User, head["user_id"])
    status = account_status(user, now)
    recent = db.query(PhoneOTP).filter(
        PhoneOTP.phone == phone, PhoneOTP.created_at >= now - timedelta(minutes=15)
    ).all()
    lock = lock_state(recent, now)
    events = (
        db.query(OtpRequestLog)
        .filter(OtpRequestLog.phone == phone, OtpRequestLog.created_at >= now - timedelta(days=RETENTION_DAYS))
        .order_by(OtpRequestLog.created_at.desc(), OtpRequestLog.id.desc())
        .limit(300)
        .all()
    )
    devices = db.query(func.count(DeviceToken.id)).filter(DeviceToken.user_id == user.id).scalar() if user else 0
    return {
        "phone": phone,
        "summary": head,
        "status": status,
        "status_label": STATUS_LABELS[status],
        "lock": {k: (_iso(v) if isinstance(v, datetime) else v) for k, v in lock.items()},
        "account": None if user is None else {
            "id": user.id,
            "full_name": user.full_name if status != "deleted" else None,
            "created_at": _iso(user.created_at),
            "last_seen_at": _iso(user.last_seen_at),
            "terms_accepted_at": _iso(user.terms_accepted_at),
            "has_name": bool((user.full_name or "").strip()),
            "has_avatar": bool(user.avatar_media_id),
            "has_birth_date": user.birth_date is not None,
            "devices": int(devices or 0),
            "is_active": bool(user.is_active),
            "is_store_review_account": bool(user.is_store_review_account),
        },
        "events": [
            {
                "id": e.id,
                "created_at": _iso(e.created_at),
                "purpose": e.purpose,
                "requested_channel": e.requested_channel,
                "channel_used": e.channel_used,
                "refusal_reason": e.refusal_reason,
                "provider_sid": e.provider_sid,
                "send_ok": e.send_ok,
                "error": e.error,
                "outcome": effective_outcome(e, now),
                "wrong_attempts": e.wrong_attempts,
                "last_attempt_at": _iso(e.last_attempt_at),
                "verified_at": _iso(e.verified_at),
                "expires_at": _iso(e.expires_at),
                "backfilled": bool(e.backfilled),
                "ip": e.ip,
                "user_agent": e.user_agent,
                "client_kind": e.client_kind,
            }
            for e in events
        ],
        **journal_bounds(db),
    }


# ── Actions (console) ───────────────────────────────────────────────────

def unblock(db: Session, phone: str, now: Optional[datetime] = None) -> int:
    """« Débloquer ce numéro » : neutralise les codes récents (15 minutes)
    et ceux encore valables — ils ne comptent plus dans la limite de
    demandes, leurs essais faux sont remis à zéro, et aucun ne peut plus
    servir. Le journal, lui, est intact (ses demandes en attente passent à
    « annulé par le support »). Ne valide pas : l'appelant journalise
    l'action dans l'audit puis valide le tout."""
    from sqlalchemy import or_

    now = now or datetime.utcnow()
    rows = db.query(PhoneOTP).filter(
        PhoneOTP.phone == phone,
        or_(
            PhoneOTP.created_at >= now - timedelta(minutes=15),
            (PhoneOTP.consumed_at.is_(None)) & (PhoneOTP.expires_at >= now),
        ),
    ).all()
    ids = []
    for row in rows:
        row.code_hash = NEUTRALIZED_MARKER
        row.attempts = 0
        if row.consumed_at is None:
            row.consumed_at = now
        ids.append(row.id)
    if ids:
        db.execute(
            update(OtpRequestLog)
            .where(
                OtpRequestLog.phone == phone,
                OtpRequestLog.phone_otp_id.in_(ids),
                OtpRequestLog.outcome.in_(("pending", "wrong_code")),
            )
            .values(outcome="cancelled")
        )
    return len(ids)


class TwilioNotConfigured(Exception):
    pass


def twilio_delivery(db: Session, phone: str, now: Optional[datetime] = None) -> dict:
    """Relit chez Twilio, À LA DEMANDE, l'état de remise des envois de ce
    numéro : chaque message `SM…` du journal (API Messages) et les
    tentatives Verify (API Attempts filtrée par numéro). Jamais en masse."""
    from app.core.config import get_settings
    from app.services.auth import twilio_verify
    from app.services.notifications import sms_service

    settings = get_settings()
    if not (settings.twilio_account_sid and settings.twilio_auth_token):
        raise TwilioNotConfigured("Twilio n'est pas configuré sur ce serveur.")
    now = now or datetime.utcnow()
    since = now - timedelta(days=RETENTION_DAYS)
    rows = (
        db.query(OtpRequestLog)
        .filter(OtpRequestLog.phone == phone, OtpRequestLog.created_at >= since)
        .order_by(OtpRequestLog.created_at.desc())
        .all()
    )
    message_sids = []
    for row in rows:
        if row.provider_sid and row.provider_sid.startswith(("SM", "MM")) and row.provider_sid not in message_sids:
            message_sids.append(row.provider_sid)
    messages = []
    for sid in message_sids[:20]:
        try:
            messages.append(sms_service.message_status(sid))
        except Exception as exc:  # noqa: BLE001
            messages.append({"sid": sid, "lookup_error": _describe(exc)})
    uses_verify = any((row.channel_used or "").startswith("verify") for row in rows)
    attempts, verify_error = [], None
    if uses_verify:
        try:
            attempts = twilio_verify.attempts_for(phone, since.strftime("%Y-%m-%dT%H:%M:%SZ"))
        except Exception as exc:  # noqa: BLE001
            verify_error = _describe(exc)
    return {
        "phone": phone,
        "checked_at": _iso(now),
        "messages": messages,
        "verify_checked": uses_verify,
        "verify_attempts": attempts,
        "verify_error": verify_error,
    }


def _describe(exc: Exception) -> str:
    response = getattr(exc, "response", None)
    if response is not None:
        try:
            body = response.json()
        except Exception:  # noqa: BLE001
            body = {}
        return f"HTTP {response.status_code}, code={body.get('code')}, message={body.get('message')}"[:255]
    return f"{type(exc).__name__}: {exc}"[:255]


CSV_COLUMNS = [
    ("phone", "Numéro"), ("full_name", "Nom"), ("status_label", "Statut du compte"), ("country", "Pays"),
    ("requests_24h", "Demandes 24 h"), ("requests_7d", "Demandes 7 j"), ("requests_total", "Demandes 90 j"),
    ("verified", "Codes vérifiés"), ("wrong_codes", "Codes faux"), ("refused", "Demandes refusées"),
    ("last_request_at", "Dernière demande (UTC)"), ("last_channel", "Dernier canal"),
    ("last_outcome", "Dernier résultat"), ("locked", "Verrouillé"), ("locked_until", "Fin du verrouillage (UTC)"),
    ("rate_limited", "Limite atteinte"), ("rate_limited_until", "Fin de la limite (UTC)"),
]


def to_csv(rows: list[dict]) -> str:
    """L'export de la liste filtrée. Aucun code : il n'est nulle part."""
    buffer = io.StringIO()
    writer = csv.writer(buffer, delimiter=";")
    writer.writerow([label for _, label in CSV_COLUMNS])
    for r in rows:
        values = []
        for key, _ in CSV_COLUMNS:
            value = r.get(key)
            if key == "last_outcome":
                value = OUTCOME_LABELS.get(value, value)
            if isinstance(value, bool):
                value = "oui" if value else "non"
            if key == "full_name" and isinstance(value, str) and value[:1] in ("=", "+", "-", "@"):
                # Un nom choisi par l'utilisateur ne doit pas devenir une
                # formule à l'ouverture dans un tableur.
                value = "'" + value
            values.append("" if value is None else value)
        writer.writerow(values)
    return buffer.getvalue()
