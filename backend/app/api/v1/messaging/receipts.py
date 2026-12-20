"""Pokou — accusés de groupe, et lecture PAR LOT à deux.

── Pourquoi un module à part ─────────────────────────────────────────────

Les accusés de groupe ne touchent ni la table des messages ni leur
sérialisation (voir le docstring de GroupMessage) : tout vit ici, et l'état
vit dans `GroupReceiptState` — un « filigrane » remis / lu par membre et par
groupe, pas une ligne par message.

── Ce que voit l'expéditeur ──────────────────────────────────────────────

Trois états agrégés, calculés à la lecture :

- `sent`      : envoyé ;
- `delivered` : remis à TOUS les membres (les deux coches grises) ;
- `read`      : lu par TOUS (les deux coches « lu »).

── Confidentialité de la lecture ─────────────────────────────────────────

Même règle de réciprocité qu'à deux (`read_receipts_visible_between`) : la
lecture d'un membre ne compte pour l'expéditeur que si LES DEUX ont gardé
leurs confirmations de lecture. Un membre qui les a coupées est exclu du
« tous » de la lecture (il reste dans celui de la remise : la remise n'est
jamais masquée). S'il ne reste aucun membre éligible, un message ne passe pas
à « lu » — jamais « lu par tous » sur la foi de personne.

Le serveur n'ENVOIE jamais ce que la règle interdit : l'événement et la route
« Infos du message » ne renvoient pas ces lectures, masquées ou non. Le
filigrane est tout de même écrit (réactiver ses confirmations ne doit pas
révéler d'un coup tout l'historique).

── Volume ────────────────────────────────────────────────────────────────

Un lot de lectures = une écriture sur UNE ligne, et au plus un événement par
expéditeur concerné (`group:receipts`, qui liste les messages dont le statut
agrégé a CHANGÉ) — jamais un événement par lecture individuelle.
"""
import logging
from datetime import datetime
from typing import Dict, List, Optional, Tuple

from fastapi import APIRouter, Depends, HTTPException, Query
from pydantic import BaseModel, Field
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.security import get_current_user
from app.api.v1.messaging.ws import manager
from app.models import (
    DirectMessage,
    GroupMember,
    GroupMessage,
    GroupReceiptState,
    MessageStatus,
    User,
)
from app.services.messaging.sync_service import append_sync_event
from app.utils.identity import nom_sans_numero

logger = logging.getLogger(__name__)

router = APIRouter(tags=["Pokou receipts"])

#: Bornes : un lot ne doit pas pouvoir faire parcourir tout l'historique.
MAX_IDS = 200
MAX_AFFECTED = 500
MAX_SUMMARY = 200


class ReceiptBatch(BaseModel):
    """Soit « jusqu'à » un message (le plus récent affiché — tout ce qui le
    précède est couvert), soit une liste. Les deux peuvent être combinés : on
    retient alors le plus récent."""
    up_to_message_id: Optional[str] = Field(None, max_length=36)
    message_ids: Optional[List[str]] = Field(None, max_length=MAX_IDS)


# ─── Calcul de l'agrégat ──────────────────────────────────────────────────────

_State = Tuple[Optional[datetime], Optional[datetime]]  # (remis jusqu'à, lu jusqu'à)


def _members_of(db: Session, group_id: int) -> List[Tuple[int, datetime]]:
    return [
        (row[0], row[1])
        for row in db.query(GroupMember.user_id, GroupMember.joined_at)
        .filter(GroupMember.group_id == group_id)
        .all()
    ]


def _states_of(db: Session, group_id: int) -> Dict[int, _State]:
    return {
        row.user_id: (row.delivered_through, row.read_through)
        for row in db.query(GroupReceiptState).filter(GroupReceiptState.group_id == group_id).all()
    }


def _receipt_flags(db: Session, user_ids: List[int]) -> Dict[int, bool]:
    """Qui a gardé ses confirmations de lecture (`None` vaut « activé »)."""
    if not user_ids:
        return {}
    return {
        uid: flag is not False
        for uid, flag in db.query(User.id, User.read_receipts_enabled).filter(User.id.in_(user_ids)).all()
    }


def _covers(mark: Optional[datetime], created_at: datetime) -> bool:
    return mark is not None and mark >= created_at


def _aggregate(
    message: GroupMessage,
    members: List[Tuple[int, datetime]],
    states: Dict[int, _State],
    flags: Dict[int, bool],
) -> str:
    """`sent` | `delivered` | `read` pour un message, du point de vue de son
    expéditeur. Les membres arrivés APRÈS le message n'en font pas partie : on
    ne peut pas attendre l'accusé de quelqu'un qui n'a jamais pu le recevoir."""
    audience = [
        uid for uid, joined in members if uid != message.sender_id and joined <= message.created_at
    ]
    if not audience:
        return "sent"
    delivered_all = True
    eligible_total = 0
    eligible_read = 0
    sender_keeps = flags.get(message.sender_id, True)
    for uid in audience:
        delivered_through, read_through = states.get(uid, (None, None))
        read = _covers(read_through, message.created_at)
        # Lu implique remis, même si le filigrane de remise est en retard.
        if not (read or _covers(delivered_through, message.created_at)):
            delivered_all = False
        if sender_keeps and flags.get(uid, True):
            eligible_total += 1
            if read:
                eligible_read += 1
    if not delivered_all:
        return "sent"
    if eligible_total and eligible_read == eligible_total:
        return "read"
    return "delivered"


# ─── Écriture des filigranes ──────────────────────────────────────────────────

def _require_member(db: Session, group_id: int, user_id: int) -> None:
    if not db.query(GroupMember.id).filter(
        GroupMember.group_id == group_id, GroupMember.user_id == user_id
    ).first():
        raise HTTPException(status_code=403, detail="Vous n'êtes pas membre de ce groupe")


def _cutoff(db: Session, group_id: int, payload: ReceiptBatch) -> datetime:
    ids = list(payload.message_ids or [])
    if payload.up_to_message_id:
        ids.append(payload.up_to_message_id)
    if not ids:
        raise HTTPException(status_code=400, detail="Aucun message indiqué")
    newest = (
        db.query(GroupMessage.created_at)
        .filter(GroupMessage.group_id == group_id, GroupMessage.id.in_(ids))
        .order_by(GroupMessage.created_at.desc())
        .first()
    )
    if not newest:
        raise HTTPException(status_code=404, detail="Message introuvable")
    return newest[0]


async def _record(
    db: Session, group_id: int, user_id: int, payload: ReceiptBatch, *, read: bool
) -> dict:
    _require_member(db, group_id, user_id)
    cutoff = _cutoff(db, group_id, payload)
    now = datetime.utcnow()

    row = (
        db.query(GroupReceiptState)
        .filter(GroupReceiptState.group_id == group_id, GroupReceiptState.user_id == user_id)
        .first()
    )
    if row is None:
        row = GroupReceiptState(group_id=group_id, user_id=user_id, updated_at=now)
        db.add(row)
    old: _State = (row.delivered_through, row.read_through)

    # Les filigranes n'ont qu'un sens : en avant. Un lot en retard (réseau,
    # deux appareils) ne doit jamais défaire une lecture déjà enregistrée.
    if row.delivered_through is None or cutoff > row.delivered_through:
        row.delivered_through = cutoff
        row.delivered_at = now
    if read and (row.read_through is None or cutoff > row.read_through):
        row.read_through = cutoff
        row.read_at = now
    new: _State = (row.delivered_through, row.read_through)
    if new == old:
        db.commit()
        return {"advanced": 0, "up_to": cutoff.isoformat()}
    row.updated_at = now
    db.flush()

    # Messages dont l'agrégat a pu bouger : ceux, d'autres que moi, que mon
    # filigrane vient de franchir. La lecture ne dépasse jamais la remise
    # (lire remet aussi), donc la borne basse est celle du filigrane avancé.
    lower = old[1] if read else old[0]
    query = db.query(GroupMessage).filter(
        GroupMessage.group_id == group_id,
        GroupMessage.sender_id != user_id,
        GroupMessage.created_at <= cutoff,
    )
    if lower is not None:
        query = query.filter(GroupMessage.created_at > lower)
    affected = query.order_by(GroupMessage.created_at.desc()).limit(MAX_AFFECTED).all()

    members = _members_of(db, group_id)
    states_new = _states_of(db, group_id)
    states_old = dict(states_new)
    states_old[user_id] = old
    flags = _receipt_flags(
        db, sorted({m.sender_id for m in affected} | {uid for uid, _ in members})
    )

    changes: Dict[int, List[dict]] = {}
    for message in affected:
        before = _aggregate(message, members, states_old, flags)
        after = _aggregate(message, members, states_new, flags)
        if before != after:
            changes.setdefault(message.sender_id, []).append(
                {"message_id": message.id, "status": after}
            )
    db.commit()

    # Un événement par expéditeur concerné, pas un par lecture.
    for sender_id, updates in changes.items():
        await manager.send_to_user(
            sender_id, {"type": "group:receipts", "group_id": group_id, "updates": updates}
        )
    return {"advanced": len(affected), "up_to": cutoff.isoformat()}


@router.post("/groups/{group_id}/receipts/delivered")
async def mark_group_delivered(
    group_id: int,
    payload: ReceiptBatch,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """« Reçu sur mon téléphone » : l'appli l'envoie quand des messages du
    groupe lui sont arrivés, jamais un appel par message."""
    return await _record(db, group_id, current_user["user_id"], payload, read=False)


@router.post("/groups/{group_id}/receipts/read")
async def mark_group_read(
    group_id: int,
    payload: ReceiptBatch,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """« Vu à l'écran » : lire jusqu'à un message vaut lire tout ce qui le
    précède. Vaut aussi remise."""
    return await _record(db, group_id, current_user["user_id"], payload, read=True)


# ─── Lecture des statuts ──────────────────────────────────────────────────────

@router.get("/groups/{group_id}/receipts/summary")
async def group_receipts_summary(
    group_id: int,
    limit: int = Query(100, ge=1, le=MAX_SUMMARY),
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Statut agrégé de MES derniers messages — ce qu'il faut à l'ouverture
    de la conversation, avant que les événements prennent le relais."""
    me = current_user["user_id"]
    _require_member(db, group_id, me)
    messages = (
        db.query(GroupMessage)
        .filter(GroupMessage.group_id == group_id, GroupMessage.sender_id == me)
        .order_by(GroupMessage.created_at.desc())
        .limit(limit)
        .all()
    )
    members = _members_of(db, group_id)
    states = _states_of(db, group_id)
    flags = _receipt_flags(db, [me] + [uid for uid, _ in members])
    return {
        "items": [
            {"message_id": m.id, "status": _aggregate(m, members, states, flags)} for m in messages
        ]
    }


@router.get("/groups/{group_id}/messages/{message_id}/info")
async def group_message_info(
    group_id: int,
    message_id: str,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """« Infos du message » : qui l'a reçu, qui l'a lu, quand. Réservé à
    l'expéditeur — savoir qui a lu quoi n'est l'affaire de personne d'autre.

    Les heures sont celles de la DERNIÈRE avancée du filigrane du membre :
    « au plus tard ». La lecture n'est donnée que pour les membres dont la
    règle de réciprocité l'autorise."""
    me = current_user["user_id"]
    _require_member(db, group_id, me)
    message = (
        db.query(GroupMessage)
        .filter(GroupMessage.id == message_id, GroupMessage.group_id == group_id)
        .first()
    )
    if message is None:
        raise HTTPException(status_code=404, detail="Message introuvable")
    if message.sender_id != me:
        raise HTTPException(status_code=403, detail="Réservé à l'expéditeur du message")

    members = _members_of(db, group_id)
    audience = [uid for uid, joined in members if uid != me and joined <= message.created_at]
    rows = {
        row.user_id: row
        for row in db.query(GroupReceiptState).filter(GroupReceiptState.group_id == group_id).all()
    }
    flags = _receipt_flags(db, [me] + audience)
    users = {u.id: u for u in db.query(User).filter(User.id.in_(audience)).all()} if audience else {}

    out = []
    for uid in audience:
        row = rows.get(uid)
        read = row is not None and _covers(row.read_through, message.created_at)
        delivered_marked = row is not None and _covers(row.delivered_through, message.created_at)
        may_see_read = flags.get(me, True) and flags.get(uid, True)
        delivered_at = None
        if delivered_marked:
            delivered_at = row.delivered_at
        elif read:
            delivered_at = row.read_at
        out.append(
            {
                "user_id": uid,
                "name": nom_sans_numero(users.get(uid)),
                "delivered_at": delivered_at.isoformat() if delivered_at else None,
                "read_at": row.read_at.isoformat() if (read and may_see_read and row.read_at) else None,
            }
        )
    states = {uid: (r.delivered_through, r.read_through) for uid, r in rows.items()}
    return {
        "message_id": message.id,
        "created_at": message.created_at.isoformat(),
        "status": _aggregate(message, members, states, flags),
        "members": out,
    }


# ─── Lecture par lot à deux ───────────────────────────────────────────────────

@router.post("/messages/read-batch")
async def mark_direct_read_batch(
    payload: ReceiptBatch,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Remplace « un appel par message lu » : marque lus, d'un coup, des
    messages à moi, soit listés, soit jusqu'à `up_to_message_id` (tous ceux
    du même expéditeur jusque-là). L'ancienne route reste en place.

    L'expéditeur reçoit le même `message:status` qu'avec l'ancienne route,
    pour que les applications déjà installées n'aient rien à changer."""
    from app.api.v1.messaging.messages import _serialize

    if not payload.message_ids and not payload.up_to_message_id:
        raise HTTPException(status_code=400, detail="Aucun message indiqué")

    me = current_user["user_id"]
    targets: Dict[str, DirectMessage] = {}
    if payload.message_ids:
        for message in (
            db.query(DirectMessage)
            .filter(DirectMessage.id.in_(payload.message_ids), DirectMessage.recipient_id == me)
            .all()
        ):
            targets[message.id] = message
    if payload.up_to_message_id:
        anchor = (
            db.query(DirectMessage)
            .filter(DirectMessage.id == payload.up_to_message_id, DirectMessage.recipient_id == me)
            .first()
        )
        if anchor is None:
            raise HTTPException(status_code=404, detail="Message introuvable")
        targets[anchor.id] = anchor
        for message in (
            db.query(DirectMessage)
            .filter(
                DirectMessage.recipient_id == me,
                DirectMessage.sender_id == anchor.sender_id,
                DirectMessage.created_at <= anchor.created_at,
                DirectMessage.status != MessageStatus.READ,
            )
            .order_by(DirectMessage.created_at.desc())
            .limit(MAX_AFFECTED)
            .all()
        ):
            targets[message.id] = message

    now = datetime.utcnow()
    events = []
    for message in sorted(targets.values(), key=lambda m: m.created_at):
        if message.status == MessageStatus.READ:
            continue
        message.status = MessageStatus.READ
        message.read_at = now
        event = {"type": "message:status", "message": _serialize(message, message.sender_id)}
        events.append((message.sender_id, event, append_sync_event(db, message.sender_id, event)))
    db.commit()
    for sender_id, event, row in events:
        if row is not None:
            event["sync_event_id"] = str(row.id)
        await manager.send_to_user(sender_id, event)
    return {"updated": len(events), "message_ids": [e[1]["message"]["id"] for e in events]}
