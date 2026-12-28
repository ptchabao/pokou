"""Les alertes Mahizu : webhook signé, registre, prévenance des
administrateurs, relecture et traitement.

Signature (https://mahizu.com/docs) : `X-MAHIZU-Signature` =
HMAC-SHA256(secret, json.dumps(payload, sort_keys=True,
separators=(",", ":"))) en hexadécimal — calculée sur le JSON RÉSÉRIALISÉ,
pas sur le corps brut — et comparée en temps constant.

Idempotence : `mahizu_signals.mahizu_id` est unique. Une alerte déjà
connue (webhook rejoué, ou déjà rattrapée par la relecture) ne crée rien et
ne prévient personne une seconde fois. Une table dédiée plutôt que
`payment_webhook_events` : l'alerte a de toute façon sa propre ligne, et
son identifiant unique y suffit, dans la même écriture.

Prévenance (gravités HIGH et CRITICAL) : centre de notifications + push
(services/notifications/inbox.notify) aux comptes de l'équipe qui ont
`pilotage.view`. C'est le canal le plus sûr du projet : il n'existe aucun
envoi d'e-mail (pas de SMTP), et un SMS coûte ≈ 0,49 $ vers le Togo par le
même Twilio dont l'alerte signale peut-être la panne ou l'épuisement. Le
push part dans un fil séparé : le webhook répond bien sous les 5 s exigées
par Mahizu. La ligne reste dans le centre de notifications même sans
appareil enregistré, et la console affiche toutes les alertes.
"""
from __future__ import annotations

import hashlib
import hmac
import json
import logging
from datetime import datetime, timedelta, timezone
from typing import Any, Optional

from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.services.mahizu_pilotage import rules

logger = logging.getLogger(__name__)

NOTIFY_SEVERITIES = {"HIGH", "CRITICAL"}
SEVERITIES = ("LOW", "MEDIUM", "HIGH", "CRITICAL")
#: Une alerte rattrapée par la relecture ne prévient que si elle est récente.
REPLAY_NOTIFY_WINDOW = timedelta(hours=6)
NOTIFICATION_SERVICE = "pilotage"


class InvalidSignature(Exception):
    pass


def signed_text(payload: Any) -> str:
    return json.dumps(payload, sort_keys=True, separators=(",", ":"))


def sign(payload: Any, secret: str) -> str:
    return hmac.new(secret.encode(), signed_text(payload).encode(), hashlib.sha256).hexdigest()


def verify(raw_body: bytes, signature: Optional[str], secret: str) -> dict:
    """Le corps décodé si la signature est bonne ; InvalidSignature sinon
    (secret non configuré, en-tête absent, JSON illisible, signature fausse)."""
    if not secret:
        raise InvalidSignature("Webhook Mahizu non configuré (secret manquant)")
    if not signature:
        raise InvalidSignature("Signature absente")
    try:
        payload = json.loads(raw_body)
    except (ValueError, UnicodeDecodeError):
        raise InvalidSignature("Corps illisible") from None
    expected = sign(payload, secret)
    if not hmac.compare_digest(expected, signature.strip().lower()):
        raise InvalidSignature("Signature invalide")
    if not isinstance(payload, dict):
        raise InvalidSignature("Corps inattendu")
    return payload


def _str(value: Any, size: int) -> Optional[str]:
    if value is None:
        return None
    return str(value)[:size]


def _date(value: Any) -> Optional[datetime]:
    if not value:
        return None
    try:
        parsed = datetime.fromisoformat(str(value).replace("Z", "+00:00"))
    except ValueError:
        return None
    if parsed.tzinfo is not None:
        parsed = parsed.astimezone(timezone.utc).replace(tzinfo=None)
    return parsed


def _float(value: Any) -> Optional[float]:
    try:
        return float(value) if value is not None else None
    except (TypeError, ValueError):
        return None


def store(db: Session, data: dict, via: str) -> tuple[Any, bool]:
    """Inscrit l'alerte ; rend (ligne, créée). Une alerte déjà connue est
    rendue telle quelle (created=False)."""
    from app.models import MahizuSignal

    mahizu_id = _str(data.get("id"), 64)
    if not mahizu_id:
        raise ValueError("Alerte sans identifiant")
    existing = db.query(MahizuSignal).filter(MahizuSignal.mahizu_id == mahizu_id).first()
    if existing is not None:
        return existing, False
    severity = str(data.get("severity") or "LOW").upper()
    row = MahizuSignal(
        mahizu_id=mahizu_id,
        severity=severity if severity in SEVERITIES else "LOW",
        signal_type=_str(data.get("signal_type"), 64),
        title=_str(data.get("title"), 255) or "Alerte Mahizu",
        description=_str(data.get("description"), 4000),
        datasource_id=_str(data.get("datasource_id"), 64),
        monitor_id=_str(data.get("monitor_id"), 64),
        mahizu_status=_str(data.get("status"), 16),
        confidence=_float(data.get("confidence")),
        mahizu_created_at=_date(data.get("created_at")),
        received_via=via,
        received_at=datetime.utcnow(),
        payload=data,
    )
    db.add(row)
    try:
        db.commit()
    except IntegrityError:
        # Deux remises simultanées de la même alerte : la seconde perd.
        db.rollback()
        return db.query(MahizuSignal).filter(MahizuSignal.mahizu_id == mahizu_id).first(), False
    db.refresh(row)
    return row, True


def recipients(db: Session) -> list[int]:
    """Les comptes de l'équipe, actifs, qui voient le pilotage."""
    from app.core.permissions import permissions_of
    from app.models import User, UserRole

    staff = db.query(User).filter(User.role != UserRole.USER, User.is_active.is_(True)).all()
    return [u.id for u in staff if "pilotage.view" in permissions_of(u)]


def notify_admins(db: Session, signal) -> int:
    """Prévient l'équipe d'une alerte HIGH ou CRITICAL. Rend le nombre de
    comptes prévenus ; une panne est journalisée et avalée (l'alerte est
    déjà enregistrée et visible dans la console)."""
    if signal.severity not in NOTIFY_SEVERITIES or signal.notified_at is not None:
        return 0
    try:
        from app.services.notifications.inbox import notify

        targets = recipients(db)
        label = rules.SEVERITY_LABELS.get(signal.severity, signal.severity)
        if targets:
            notify(
                db, targets, service=NOTIFICATION_SERVICE,
                title=f"Mahizu · {label} : {signal.title}"[:120],
                body=(signal.description or "Alerte de pilotage : voir la console, page Pilotage Mahizu.")[:280],
            )
        signal.notified_at = datetime.utcnow()
        db.commit()
        return len(targets)
    except Exception:  # noqa: BLE001
        db.rollback()
        logger.exception("[MAHIZU] Prévenance de l'équipe en échec (alerte %s)", signal.mahizu_id)
        return 0


def receive(db: Session, payload: dict) -> dict:
    """Un évènement de webhook déjà authentifié."""
    event = str(payload.get("event") or "")
    if event != "signal.created":
        # financial_entry.created, ou un évènement futur : accusé, ignoré.
        return {"status": "ignored", "event": event}
    data = payload.get("data")
    if not isinstance(data, dict) or data.get("id") is None:
        return {"status": "ignored", "event": event, "reason": "data.id manquant"}
    signal, created = store(db, data, "webhook")
    if not created:
        return {"status": "duplicate", "id": signal.id}
    log = logger.error if signal.severity in NOTIFY_SEVERITIES else logger.warning
    log("[MAHIZU] Alerte %s reçue : %s", signal.severity, signal.title)
    notified = notify_admins(db, signal)
    return {"status": "stored", "id": signal.id, "notified": notified}


def replay(db: Session, api, limit: int = 100) -> dict:
    """Relit les dernières alertes chez Mahizu (`GET /mahizu/signals`) et
    inscrit celles qui manquent — webhook perdu : Mahizu n'en renvoie aucun.
    Seules les alertes HIGH/CRITICAL de moins de 6 h préviennent l'équipe."""
    page = api.list_signals(limit=limit)
    items = page.get("items") or []
    now = datetime.utcnow()
    new = notified = 0
    for data in items:
        if not isinstance(data, dict) or data.get("id") is None:
            continue
        signal, created = store(db, data, "relecture")
        if not created:
            continue
        new += 1
        if signal.mahizu_created_at is None or signal.mahizu_created_at >= now - REPLAY_NOTIFY_WINDOW:
            notified += notify_admins(db, signal)
    return {"fetched": len(items), "new": new, "notified": notified, "total": page.get("total")}


def to_json(signal, handlers: Optional[dict] = None) -> dict:
    def iso(value):
        return value.replace(microsecond=0).isoformat() + "Z" if value else None

    handler = (handlers or {}).get(signal.handled_by_id)
    return {
        "id": signal.id,
        "mahizu_id": signal.mahizu_id,
        "severity": signal.severity,
        "severity_label": rules.SEVERITY_LABELS.get(signal.severity, signal.severity),
        "signal_type": signal.signal_type,
        "title": signal.title,
        "description": signal.description,
        "datasource_id": signal.datasource_id,
        "monitor_id": signal.monitor_id,
        "mahizu_status": signal.mahizu_status,
        "confidence": signal.confidence,
        "mahizu_created_at": iso(signal.mahizu_created_at),
        "received_via": signal.received_via,
        "received_at": iso(signal.received_at),
        "notified_at": iso(signal.notified_at),
        "handled_at": iso(signal.handled_at),
        "handled_by": handler,
        "handled_note": signal.handled_note,
    }
