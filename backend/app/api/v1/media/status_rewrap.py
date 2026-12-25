"""Ré-enveloppe des statuts sk1 (voir app/models/status.py::StatusRewrapRequest).

Le pendant, pour les statuts, des reçus de nouvel essai des messages
(app/api/v1/e2ee_retry) :

1. Le destinataire dont la nouvelle clé d'identité n'ouvre plus l'enveloppe
   d'un statut le signale : POST /status/rewraps (par lot, une ligne par
   statut).
2. L'auteur est prévenu comme pour un message illisible : évènement temps
   réel `e2ee:retry_status`, ou push silencieux `e2ee_retry` s'il n'est pas
   connecté. Son téléphone relève les demandes dans GET /e2ee/retries
   (`status_rewraps`), ouvre SA propre enveloppe et ré-enveloppe la clé du
   statut pour l'identité publiée du destinataire :
   POST /status/rewraps/{id}/fulfill.
3. La nouvelle enveloppe remplace l'ancienne dans `StatusRecipient` : le fil
   la sert, et le statut s'ouvre au prochain chargement.

Le serveur ne voit que des clés publiques et des enveloppes scellées. Il
vérifie seulement ce qu'il peut vérifier : qui dépose (l'auteur seul), pour
qui (un destinataire encore dans l'audience, dont l'identité publiée est
celle visée), et quand (statut ni expiré ni supprimé).
"""
from datetime import datetime, timedelta
from typing import Any, Dict, List, Optional

from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy.orm import Session

from app.api.v1.e2ee_retry.e2ee_retry import WAKE_PUSH_TYPE
from app.api.v1.media.status import STATUS_KEY_ENCRYPTION, StatusRecipientCreate
from app.api.v1.messaging.ws import manager
from app.core.database import get_db
from app.core.security import get_current_user
from app.models import DeviceKeyBundle, Status, StatusRecipient, StatusRewrapRequest
from app.services.notifications.push_service import send_push
from app.services.privacy import status_privacy_service

router = APIRouter(prefix="/status/rewraps", tags=["Pokou status"])

#: Un appareil qui échoue en boucle ne doit pas inonder les auteurs.
MAX_PENDING_PER_REQUESTER = 300
#: Un fil compte rarement plus de quelques dizaines de statuts.
MAX_BATCH = 100
#: Deux réveils du même auteur à moins d'une minute : le premier suffit, son
#: téléphone relève toutes les demandes d'un coup.
WAKE_THROTTLE = timedelta(seconds=60)

#: L'évènement temps réel. Son préfixe `e2ee:retry` réveille le traitement
#: des reçus de nouvel essai côté mobile, sans rien y ajouter.
REQUEST_EVENT = "e2ee:retry_status"
DELIVERED_EVENT = "status:rewrapped"


class RewrapRequest(BaseModel):
    status_ids: List[str] = Field(..., min_length=1, max_length=MAX_BATCH)
    #: La clé d'identité publique de l'appareil qui demande. Doit être celle
    #: publiée : une demande faite avant la publication du nouveau trousseau
    #: serait servie pour une clé que personne n'a.
    identity_key: str = Field(..., min_length=1, max_length=64)

    class Config:
        extra = "forbid"


class RewrapFulfill(BaseModel):
    """Seulement une enveloppe sk1, ou « je n'ai plus la clé ». Tout autre
    champ est refusé : rien de clair ne peut arriver ici, même par erreur."""
    encryption: Optional[str] = Field(None, max_length=32)
    ciphertext: Optional[str] = Field(None, max_length=8192)
    envelope: Optional[Dict[str, Any]] = None
    #: L'identité visée par l'enveloppe : doit être celle de la demande.
    recipient_identity: Optional[str] = Field(None, max_length=64)
    #: L'auteur n'a plus la clé du statut (il a lui-même changé de
    #: téléphone) : rien ne viendra.
    unavailable: bool = False

    class Config:
        extra = "forbid"


def _published_identity(db: Session, user_id: int) -> Optional[str]:
    row = db.query(DeviceKeyBundle.identity_key).filter(DeviceKeyBundle.user_id == user_id).first()
    return row[0] if row else None


def _rewrappable(db: Session, status_row: Optional[Status], requester_id: int, now: datetime) -> bool:
    """Ce destinataire peut-il se faire ré-envelopper ce statut ?

    Un statut vivant, d'un autre que lui, dont il a reçu une enveloppe sk1 à
    la publication ET dont il fait toujours partie de l'audience (« Mes
    contacts », « sauf », « seulement »). Une enveloppe v1 (ancien format)
    ne se ré-enveloppe pas : son contenu était scellé au cliquet.
    """
    if status_row is None or status_row.expires_at <= now or status_row.user_id == requester_id:
        return False
    if status_row.encrypted_body is None:
        return False
    row = db.query(StatusRecipient.encryption).filter(
        StatusRecipient.status_id == status_row.id,
        StatusRecipient.recipient_id == requester_id,
    ).first()
    if row is None or row[0] != STATUS_KEY_ENCRYPTION:
        return False
    return status_privacy_service.can_view_statuses_of(db, status_row.user_id, requester_id)


async def _wake_author(db: Session, author_id: int, fresh_ids: List[str], now: datetime) -> None:
    """Prévient l'auteur, comme pour un message illisible.

    En temps réel s'il est connecté ; sinon un push SILENCIEUX qui ne dit
    rien du statut ni du demandeur. Un seul réveil par minute et par
    auteur : un destinataire qui retrouve trente statuts de lui ne lui
    envoie pas trente pushs.
    """
    await manager.send_to_user(author_id, {"type": REQUEST_EVENT})
    if await manager.is_online(author_id):
        return
    recent = (
        db.query(StatusRewrapRequest.id)
        .filter(
            StatusRewrapRequest.author_id == author_id,
            StatusRewrapRequest.state == "PENDING",
            StatusRewrapRequest.updated_at >= now - WAKE_THROTTLE,
            StatusRewrapRequest.id.notin_(fresh_ids or [""]),
        )
        .first()
    )
    if recent is not None:
        return
    send_push(db, author_id, title="", body="", data={"type": WAKE_PUSH_TYPE}, silent=True)


@router.post("")
async def request_rewraps(
    payload: RewrapRequest,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Le destinataire signale les statuts que sa clé d'identité n'ouvre pas.

    Une ligne par statut : redemander le même statut avec la même identité
    ne fait rien (ni nouvelle ligne, ni nouveau réveil). Une identité
    différente (second changement de téléphone) relance la demande.

    Un statut qu'on ne peut pas ré-envelopper — expiré, supprimé, d'un
    ancien format, ou dont on n'est pas (ou plus) dans l'audience — répond
    `UNAVAILABLE` sans rien créer, exactement comme un identifiant qui
    n'existe pas : la réponse ne révèle rien.
    """
    me = current_user["user_id"]
    now = datetime.utcnow()
    published = _published_identity(db, me)
    if published is None or published != payload.identity_key:
        raise HTTPException(
            status_code=409,
            detail="Clé d'identité pas encore publiée : réessaie après la publication du trousseau.",
        )

    pending = db.query(StatusRewrapRequest).filter(
        StatusRewrapRequest.requester_id == me,
        StatusRewrapRequest.state == "PENDING",
        StatusRewrapRequest.expires_at > now,
    ).count()

    results: Dict[str, str] = {}
    to_wake: Dict[int, List[str]] = {}
    for status_id in dict.fromkeys(payload.status_ids):
        status_row = db.query(Status).filter(Status.id == status_id).first()
        if not _rewrappable(db, status_row, me, now):
            results[status_id] = "UNAVAILABLE"
            continue
        existing = db.query(StatusRewrapRequest).filter(
            StatusRewrapRequest.status_id == status_id,
            StatusRewrapRequest.requester_id == me,
        ).first()
        if existing is not None:
            if existing.identity_key != published:
                # Nouvelle identité depuis la dernière demande : l'enveloppe
                # déposée (ou l'absence de clé chez l'auteur) concernait
                # l'ancienne. On repart.
                existing.identity_key = published
                existing.state = "PENDING"
                existing.updated_at = now
                to_wake.setdefault(existing.author_id, []).append(existing.id)
            results[status_id] = existing.state
            continue
        if pending >= MAX_PENDING_PER_REQUESTER:
            db.commit()
            raise HTTPException(status_code=429, detail="Trop de demandes en attente")
        row = StatusRewrapRequest(
            status_id=status_id,
            requester_id=me,
            author_id=status_row.user_id,
            identity_key=published,
            state="PENDING",
            expires_at=status_row.expires_at,
            created_at=now,
            updated_at=now,
        )
        db.add(row)
        db.flush()
        pending += 1
        results[status_id] = "PENDING"
        to_wake.setdefault(row.author_id, []).append(row.id)
    db.commit()
    for author_id, fresh in to_wake.items():
        await _wake_author(db, author_id, fresh, now)
    return {"items": [{"status_id": sid, "state": state} for sid, state in results.items()]}


def pending_for_author(db: Session, author_id: int, limit: int = 200) -> List[dict]:
    """Ce que l'auteur a à ré-envelopper (relevé par GET /e2ee/retries).

    Chaque demande porte SA propre enveloppe de la clé du statut (l'auteur
    en a une depuis le format sk1) et le contenu chiffré, pour vérifier la
    clé avant de la ré-envelopper. Le destinataire sorti de l'audience
    entre-temps n'y figure pas.
    """
    now = datetime.utcnow()
    rows = (
        db.query(StatusRewrapRequest)
        .filter(
            StatusRewrapRequest.author_id == author_id,
            StatusRewrapRequest.state == "PENDING",
            StatusRewrapRequest.expires_at > now,
        )
        .order_by(StatusRewrapRequest.created_at)
        .limit(limit)
        .all()
    )
    items = []
    for r in rows:
        status_row = r.status
        if status_row is None or status_row.expires_at <= now:
            continue
        if not status_privacy_service.can_view_statuses_of(db, author_id, r.requester_id):
            continue
        own = db.query(StatusRecipient).filter(
            StatusRecipient.status_id == r.status_id,
            StatusRecipient.recipient_id == author_id,
        ).first()
        items.append(
            {
                "id": r.id,
                "status_id": r.status_id,
                "requester_id": r.requester_id,
                "identity_key": r.identity_key,
                "expires_at": r.expires_at.isoformat(),
                "encrypted_body": status_row.encrypted_body,
                "author_envelope": (
                    {"encryption": own.encryption, "ciphertext": own.ciphertext, "envelope": own.envelope}
                    if own is not None
                    else None
                ),
            }
        )
    return items


@router.post("/{request_id}/fulfill")
async def fulfill_rewrap(
    request_id: str,
    payload: RewrapFulfill,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    me = current_user["user_id"]
    now = datetime.utcnow()
    row = db.query(StatusRewrapRequest).filter(StatusRewrapRequest.id == request_id).first()
    # 404 pour tout autre que l'auteur : la demande n'existe pas pour lui.
    if row is None or row.author_id != me:
        raise HTTPException(status_code=404, detail="Demande introuvable")
    status_row = row.status
    if status_row is None or status_row.expires_at <= now or status_row.user_id != me:
        raise HTTPException(status_code=404, detail="Statut introuvable ou expiré")
    if row.state != "PENDING":
        raise HTTPException(status_code=409, detail="Demande déjà traitée")

    if payload.unavailable:
        row.state = "UNAVAILABLE"
        row.updated_at = now
        db.commit()
        await manager.send_to_user(
            row.requester_id, {"type": DELIVERED_EVENT, "status_id": row.status_id, "user_id": me}
        )
        return {"state": row.state}

    if not status_privacy_service.can_view_statuses_of(db, me, row.requester_id):
        raise HTTPException(status_code=403, detail="Ce contact ne fait plus partie de l'audience du statut")
    recipient = db.query(StatusRecipient).filter(
        StatusRecipient.status_id == row.status_id,
        StatusRecipient.recipient_id == row.requester_id,
    ).first()
    if recipient is None or recipient.encryption != STATUS_KEY_ENCRYPTION:
        raise HTTPException(status_code=403, detail="Ce contact ne fait plus partie de l'audience du statut")

    if payload.encryption != STATUS_KEY_ENCRYPTION or not payload.ciphertext or payload.envelope is None:
        raise HTTPException(status_code=400, detail="Enveloppe de clé sk1 requise")
    candidate = StatusRecipientCreate(
        user_id=row.requester_id,
        encryption=payload.encryption,
        ciphertext=payload.ciphertext,
        envelope=payload.envelope,
    )
    if not candidate.valid_e2ee_payload() or set(payload.envelope) != {"v", "epk", "iv"}:
        raise HTTPException(status_code=400, detail="Enveloppe de clé sk1 invalide")

    published = _published_identity(db, row.requester_id)
    if published != row.identity_key or payload.recipient_identity != row.identity_key:
        # Le destinataire a encore changé d'identité depuis sa demande (ou
        # l'auteur vise une autre clé) : rien n'est déposé. La demande suit
        # la clé publiée ; l'auteur réessaiera avec elle.
        if published is not None and published != row.identity_key:
            row.identity_key = published
            row.updated_at = now
            db.commit()
        raise HTTPException(status_code=409, detail="L'identité du destinataire a changé")

    recipient.ciphertext = payload.ciphertext
    recipient.envelope = payload.envelope
    row.state = "DELIVERED"
    row.updated_at = now
    db.commit()
    await manager.send_to_user(
        row.requester_id, {"type": DELIVERED_EVENT, "status_id": row.status_id, "user_id": me}
    )
    return {"state": row.state}
