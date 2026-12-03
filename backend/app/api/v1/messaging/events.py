"""Réponses aux évènements (« Je viens / Peut-être / Non »), CHIFFRÉES.

L'évènement lui-même est un message ordinaire de type EVENT, chiffré de bout
en bout (POST /messages ou POST /groups/{id}/messages) : titre, date, lieu,
description et une CLÉ propre à l'évènement voyagent dans le chiffré. Restent
les réponses, qui ne peuvent pas être des messages — elles se remplacent, et
ne doivent ni occuper le fil ni sonner chez tout le monde. Chacune est
chiffrée avec la clé de l'évènement et déposée ici, une par personne : le
serveur sait QUI a répondu, jamais QUOI. Même mécanique que les votes d'un
sondage de groupe (groups.py::set_group_poll_vote), sans la fenêtre de
quinze minutes : on change d'avis sur sa venue jusqu'au dernier moment.
"""
from datetime import datetime
from typing import List

from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy.orm import Session

from app.api.v1.messaging.groups import _broadcast, _get_group_message, _require_membership
from app.api.v1.messaging.ws import manager
from app.core.database import get_db
from app.core.security import get_current_user
from app.models import DirectMessage, EventRsvp, MessageType

router = APIRouter(tags=["Pokou events"])

#: Format du chiffré d'une réponse : le serveur ne l'ouvre pas, il refuse
#: seulement ce qu'aucun client ne sait lire.
EVENT_RSVP_ENCRYPTION = "event-key-v1"

SCOPE_DIRECT = "direct"
SCOPE_GROUP = "group"


class EventRsvpSet(BaseModel):
    """L'ÉTAT voulu de ma réponse : il remplace le précédent. La retirer
    passe par DELETE, pas par un chiffré vide."""
    encryption: str = Field(..., pattern="^event-key-v1$")
    ciphertext: str = Field(..., min_length=1, max_length=2000)


def _serialize(rsvp: EventRsvp) -> dict:
    return {
        "user_id": rsvp.user_id,
        "encryption": rsvp.encryption,
        "ciphertext": rsvp.ciphertext,
        "updated_at": rsvp.updated_at.isoformat(),
    }


def _removed(user_id: int) -> dict:
    return {"user_id": user_id, "encryption": None, "ciphertext": None, "updated_at": None}


def _list(db: Session, message_id: str) -> List[dict]:
    rows = (
        db.query(EventRsvp)
        .filter(EventRsvp.message_id == message_id)
        .order_by(EventRsvp.created_at, EventRsvp.id)
        .all()
    )
    return [_serialize(row) for row in rows]


def _upsert(db: Session, scope: str, message_id: str, user_id: int, payload: EventRsvpSet) -> EventRsvp:
    now = datetime.utcnow()
    rsvp = db.query(EventRsvp).filter(
        EventRsvp.message_id == message_id, EventRsvp.user_id == user_id
    ).first()
    if rsvp is None:
        rsvp = EventRsvp(
            scope=scope,
            message_id=message_id,
            user_id=user_id,
            encryption=payload.encryption,
            ciphertext=payload.ciphertext,
            created_at=now,
            updated_at=now,
        )
        db.add(rsvp)
    else:
        rsvp.encryption = payload.encryption
        rsvp.ciphertext = payload.ciphertext
        rsvp.updated_at = now
    db.commit()
    db.refresh(rsvp)
    return rsvp


def _delete(db: Session, message_id: str, user_id: int) -> bool:
    rsvp = db.query(EventRsvp).filter(
        EventRsvp.message_id == message_id, EventRsvp.user_id == user_id
    ).first()
    if rsvp is None:
        return False
    db.delete(rsvp)
    db.commit()
    return True


# ─── Discussion à deux ───────────────────────────────────────────────────────

def _direct_event(db: Session, message_id: str, user_id: int) -> DirectMessage:
    """404 pour qui n'est ni l'expéditeur ni le destinataire : l'identifiant
    d'un message d'autrui ne doit pas révéler qu'il existe."""
    message = db.query(DirectMessage).filter(DirectMessage.id == message_id).first()
    if message is None or user_id not in (message.sender_id, message.recipient_id):
        raise HTTPException(status_code=404, detail="Message introuvable")
    if message.message_type != MessageType.EVENT:
        raise HTTPException(status_code=400, detail="Ce message n'est pas un évènement")
    return message


def _other(message: DirectMessage, user_id: int) -> int:
    return message.recipient_id if message.sender_id == user_id else message.sender_id


@router.get("/messages/{message_id}/event-rsvps")
async def list_direct_event_rsvps(
    message_id: str,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    message = _direct_event(db, message_id, current_user["user_id"])
    return {"message_id": message.id, "items": _list(db, message.id)}


@router.put("/messages/{message_id}/event-rsvp")
async def set_direct_event_rsvp(
    message_id: str,
    payload: EventRsvpSet,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    user_id = current_user["user_id"]
    message = _direct_event(db, message_id, user_id)
    if message.deleted_at is not None:
        raise HTTPException(status_code=409, detail="Cet évènement a été supprimé")
    serialized = _serialize(_upsert(db, SCOPE_DIRECT, message.id, user_id, payload))
    await manager.send_to_user(
        _other(message, user_id),
        {"type": "event:rsvp", "scope": SCOPE_DIRECT, "message_id": message.id, "rsvp": serialized},
    )
    return {"message_id": message.id, "rsvp": serialized}


@router.delete("/messages/{message_id}/event-rsvp")
async def remove_direct_event_rsvp(
    message_id: str,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Retirer sa réponse. Idempotent, comme le retrait d'une réaction."""
    user_id = current_user["user_id"]
    message = _direct_event(db, message_id, user_id)
    if _delete(db, message.id, user_id):
        await manager.send_to_user(
            _other(message, user_id),
            {"type": "event:rsvp", "scope": SCOPE_DIRECT, "message_id": message.id, "rsvp": _removed(user_id)},
        )
    return {"message_id": message.id, "rsvp": None}


# ─── Groupe ──────────────────────────────────────────────────────────────────

def _group_event(db: Session, group_id: int, message_id: str, user_id: int):
    _require_membership(db, group_id, user_id)
    message = _get_group_message(db, group_id, message_id)
    if message.message_type != MessageType.EVENT:
        raise HTTPException(status_code=400, detail="Ce message n'est pas un évènement")
    return message


@router.get("/groups/{group_id}/messages/{message_id}/event-rsvps")
async def list_group_event_rsvps(
    group_id: int,
    message_id: str,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    message = _group_event(db, group_id, message_id, current_user["user_id"])
    return {"message_id": message.id, "items": _list(db, message.id)}


@router.put("/groups/{group_id}/messages/{message_id}/event-rsvp")
async def set_group_event_rsvp(
    group_id: int,
    message_id: str,
    payload: EventRsvpSet,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Ouvert à tout membre, y compris là où seuls les admins écrivent :
    comme un vote, une réponse n'occupe pas le fil."""
    user_id = current_user["user_id"]
    message = _group_event(db, group_id, message_id, user_id)
    if message.deleted_at is not None:
        raise HTTPException(status_code=409, detail="Cet évènement a été supprimé")
    serialized = _serialize(_upsert(db, SCOPE_GROUP, message.id, user_id, payload))
    await _broadcast(
        db,
        group_id,
        {"type": "event:rsvp", "scope": SCOPE_GROUP, "group_id": group_id, "message_id": message.id, "rsvp": serialized},
        exclude_user_id=user_id,
    )
    return {"message_id": message.id, "rsvp": serialized}


@router.delete("/groups/{group_id}/messages/{message_id}/event-rsvp")
async def remove_group_event_rsvp(
    group_id: int,
    message_id: str,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    user_id = current_user["user_id"]
    message = _group_event(db, group_id, message_id, user_id)
    if _delete(db, message.id, user_id):
        await _broadcast(
            db,
            group_id,
            {
                "type": "event:rsvp",
                "scope": SCOPE_GROUP,
                "group_id": group_id,
                "message_id": message.id,
                "rsvp": _removed(user_id),
            },
            exclude_user_id=user_id,
        )
    return {"message_id": message.id, "rsvp": None}
