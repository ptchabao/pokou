"""Assimé — « Mes discussions Assimé » : un fil par annonce et par acheteur.

Comme le fil d'une commande Honam, et à part des discussions Pokou :
« Contacter le vendeur » ouvre (ou rouvre) le fil de CETTE annonce ; la
vente s'y conclut (voir handover.py) : « Commande validée et livrée » pose
le code de remise dans le fil — l'acheteur seul le voit —, le vendeur le
saisit et clôture, puis l'acheteur est invité à noter (maquette Assimé 19).

Messages NON chiffrés de bout en bout, comme Honam : le serveur y écrit les
étapes de la vente et l'équipe peut relire un litige signalé. Aucun numéro
de téléphone n'est jamais renvoyé : seulement le nom de l'autre partie.
"""
from datetime import datetime
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy import func, or_
from sqlalchemy.orm import Session, joinedload

from app.core.database import get_db
from app.core.security import get_current_user
from app.models import (
    AssimeMessage,
    AssimeThread,
    MarketplaceHandover,
    MarketplaceProduct,
    SellerReview,
    User,
)

router = APIRouter(prefix="/assime/threads", tags=["Assimé"])


class ThreadOpen(BaseModel):
    product_id: int


class ThreadMessageBody(BaseModel):
    body: str = Field(..., min_length=1, max_length=1000)


def _name(user: Optional[User], fallback: str) -> str:
    # Jamais le numéro en repli : un fil Assimé ne montre aucun téléphone.
    return (user.full_name if user else None) or fallback


def _thread_for(db: Session, thread_id: int, me: int) -> AssimeThread:
    """Le fil, s'il est le mien. Sinon 404 : un fil qui ne me concerne pas
    n'existe pas pour moi."""
    thread = db.query(AssimeThread).filter(AssimeThread.id == thread_id).first()
    if thread is None or me not in (thread.seller_id, thread.buyer_id):
        raise HTTPException(status_code=404, detail="Discussion introuvable")
    return thread


def _latest_handover(db: Session, product_id: int) -> Optional[MarketplaceHandover]:
    return (
        db.query(MarketplaceHandover)
        .filter(MarketplaceHandover.product_id == product_id)
        .order_by(MarketplaceHandover.created_at.desc(), MarketplaceHandover.id.desc())
        .first()
    )


def _sale_state(db: Session, thread: AssimeThread, product: MarketplaceProduct, now: datetime) -> dict:
    """Où en est la vente DANS CE FIL : de quoi afficher les actions.

    - `sold` : l'annonce est vendue (`to_this_buyer` : à l'acheteur du fil) ;
    - `pending` : une remise attend le code de CET acheteur ;
    - `open` : rien n'est engagé.
    """
    if product.sold_at is not None:
        return {"state": "sold", "to_this_buyer": product.buyer_id == thread.buyer_id,
                "final_price": product.final_price if product.buyer_id == thread.buyer_id else None}
    handover = _latest_handover(db, product.id)
    if (
        handover is not None
        and handover.status == "PENDING"
        and handover.buyer_id == thread.buyer_id
        and handover.expires_at >= now
    ):
        from app.api.v1.marketplace.handover import HANDOVER_MAX_ATTEMPTS

        return {
            "state": "pending",
            "expires_at": handover.expires_at.isoformat(),
            "attempts_left": max(0, HANDOVER_MAX_ATTEMPTS - (handover.attempts or 0)),
            "final_price": handover.final_price,
        }
    return {"state": "open"}


def _unread(db: Session, thread_ids: list, me: int) -> dict:
    if not thread_ids:
        return {}
    rows = (
        db.query(AssimeMessage.thread_id, func.count(AssimeMessage.id))
        .filter(
            AssimeMessage.thread_id.in_(thread_ids),
            AssimeMessage.read_at.is_(None),
            or_(AssimeMessage.sender_id.is_(None), AssimeMessage.sender_id != me),
        )
        .group_by(AssimeMessage.thread_id)
        .all()
    )
    return dict(rows)


def _thread_json(db: Session, thread: AssimeThread, me: int, *, unread: int = 0,
                 last: Optional[AssimeMessage] = None, now: Optional[datetime] = None) -> dict:
    from app.api.v1.marketplace.marketplace import _serialize

    product = (
        db.query(MarketplaceProduct)
        .options(joinedload(MarketplaceProduct.seller), joinedload(MarketplaceProduct.image_media))
        .filter(MarketplaceProduct.id == thread.product_id)
        .first()
    )
    is_seller = me == thread.seller_id
    other_id = thread.buyer_id if is_seller else thread.seller_id
    other = db.query(User).filter(User.id == other_id).first()
    data = {
        "id": thread.id,
        "role": "seller" if is_seller else "buyer",
        "product": _serialize(product),
        # Le produit peut avoir été retiré : le fil reste lisible.
        "product_available": bool(product.is_active and product.deleted_at is None and product.sold_at is None),
        "other_id": other_id,
        "other_name": _name(other, "Acheteur" if is_seller else "Vendeur"),
        "seller_id": thread.seller_id,
        "buyer_id": thread.buyer_id,
        "unread": unread,
        "created_at": thread.created_at.isoformat(),
        "last_message_at": thread.last_message_at.isoformat(),
        "sale": _sale_state(db, thread, product, now or datetime.utcnow()),
    }
    if last is not None:
        data["last_message"] = {
            "kind": last.kind,
            "body": last.body,
            "mine": last.sender_id == me,
            "created_at": last.created_at.isoformat(),
        }
    return data


def _message_json(db: Session, thread: AssimeThread, message: AssimeMessage, me: int, now: datetime) -> dict:
    data = {
        "id": message.id,
        "kind": message.kind,
        "body": message.body,
        "sender_id": message.sender_id,
        "mine": message.sender_id == me,
        "read_at": message.read_at.isoformat() if message.read_at else None,
        "created_at": message.created_at.isoformat(),
    }
    payload = message.payload or {}
    if message.kind == "handover":
        handover = db.query(MarketplaceHandover).filter(
            MarketplaceHandover.id == payload.get("handover_id")
        ).first()
        status = "CANCELLED"
        if handover is not None:
            status = handover.status
            if status == "PENDING" and handover.expires_at < now:
                status = "EXPIRED"
        data["handover_status"] = status
        data["final_price"] = handover.final_price if handover else None
        # Le code ne va QU'à l'acheteur, et tant qu'il peut servir.
        if handover is not None and status == "PENDING" and me == thread.buyer_id and handover.code:
            data["code"] = handover.code
            data["expires_at"] = handover.expires_at.isoformat()
    elif message.kind == "agreed":
        # Honam Livraison (LIV-11) : le prix convenu, posé une fois par la
        # vendeuse ; la carte « Se retrouver » / « Faire livrer » en découle.
        data["agreed_price"] = payload.get("price")
    elif message.kind == "livraison":
        data["shipment_id"] = payload.get("shipment_id")
    elif message.kind == "sold":
        data["final_price"] = payload.get("final_price")
        if me == thread.buyer_id:
            data["reviewed"] = db.query(SellerReview.id).filter(
                SellerReview.seller_id == thread.seller_id, SellerReview.author_id == me
            ).first() is not None
    return data


def push_thread_message(db: Session, thread: AssimeThread, message: AssimeMessage, product_name: str) -> None:
    """Push à l'autre partie : le nom de l'annonce et de l'auteur, jamais le
    texte (il s'afficherait sur un écran verrouillé). Pas de ligne dans le
    centre de notifications : les messages n'y vont pas. Respecte la
    sourdine du service Assimé (Réglages · Notifications · Modules)."""
    from app.services.notifications.push_service import send_push

    target = thread.buyer_id if message.sender_id == thread.seller_id else thread.seller_id
    user = db.query(User).filter(User.id == target).first()
    if user is None or "assime" in (user.muted_service_pushes or []):
        return
    sender = db.query(User).filter(User.id == message.sender_id).first() if message.sender_id else None
    send_push(
        db, target,
        title=product_name[:120],
        body=f"Nouveau message de {_name(sender, 'Assimé')} sur Assimé",
        data={"type": "service", "service": "assime", "route": f"assime/thread/{thread.id}"},
    )


def thread_between(db: Session, product_id: int, buyer_id: int) -> Optional[AssimeThread]:
    return db.query(AssimeThread).filter(
        AssimeThread.product_id == product_id, AssimeThread.buyer_id == buyer_id
    ).first()


def post_sale_step(db: Session, thread: AssimeThread, *, sender_id: int, kind: str, body: str,
                   payload: dict, now: datetime) -> AssimeMessage:
    """Une étape de la vente, écrite par le serveur dans le fil (sans
    commit : la route appelante valide l'ensemble)."""
    message = AssimeMessage(
        thread_id=thread.id, sender_id=sender_id, kind=kind, body=body, payload=payload, created_at=now,
    )
    db.add(message)
    thread.last_message_at = now
    return message


@router.get("")
def list_threads(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """La boîte « Mes discussions Assimé » : mes fils d'acheteur et de
    vendeur, le plus récent d'abord, avec leurs non-lus."""
    me = current_user["user_id"]
    threads = (
        db.query(AssimeThread)
        .filter(or_(AssimeThread.seller_id == me, AssimeThread.buyer_id == me))
        .order_by(AssimeThread.last_message_at.desc(), AssimeThread.id.desc())
        .limit(200)
        .all()
    )
    ids = [t.id for t in threads]
    unread = _unread(db, ids, me)
    # Le dernier message de chaque fil, en une requête.
    last_ids = dict(
        db.query(AssimeMessage.thread_id, func.max(AssimeMessage.id))
        .filter(AssimeMessage.thread_id.in_(ids))
        .group_by(AssimeMessage.thread_id)
        .all()
    ) if ids else {}
    lasts = {
        m.thread_id: m
        for m in db.query(AssimeMessage).filter(AssimeMessage.id.in_(list(last_ids.values()))).all()
    } if last_ids else {}
    now = datetime.utcnow()
    items = [
        _thread_json(db, t, me, unread=unread.get(t.id, 0), last=lasts.get(t.id), now=now)
        for t in threads
        # Un fil ouvert sans message n'encombre pas la boîte de l'autre.
        if t.id in lasts or t.buyer_id == me
    ]
    return {"items": items, "unread": sum(unread.values())}


@router.get("/unread")
def unread_count(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """Le nombre de messages non lus, pour la pastille de l'onglet Assimé."""
    me = current_user["user_id"]
    ids = [
        tid for (tid,) in db.query(AssimeThread.id).filter(
            or_(AssimeThread.seller_id == me, AssimeThread.buyer_id == me)
        )
    ]
    return {"unread": sum(_unread(db, ids, me).values())}


@router.post("")
def open_thread(payload: ThreadOpen, db: Session = Depends(get_db),
                current_user: dict = Depends(get_current_user)):
    """« Contacter le vendeur » : ouvre le fil de cette annonce, ou rouvre
    celui qui existe déjà. Rien n'est envoyé : le vendeur ne voit le fil
    qu'au premier message de l'acheteur."""
    from app.api.v1.messaging.conversations import is_blocked_between

    me = current_user["user_id"]
    from app.api.v1.marketplace.marketplace import require_adult_for_assime

    require_adult_for_assime(db, me)
    existing = thread_between(db, payload.product_id, me)
    if existing is not None:
        return _thread_json(db, existing, me, unread=_unread(db, [existing.id], me).get(existing.id, 0))
    product = db.query(MarketplaceProduct).filter(MarketplaceProduct.id == payload.product_id).first()
    if product is None or not product.is_active or product.deleted_at is not None:
        raise HTTPException(status_code=404, detail="Annonce introuvable")
    if product.seller_id == me:
        raise HTTPException(status_code=400, detail="C'est ta propre annonce")
    if product.sold_at is not None:
        raise HTTPException(status_code=409, detail="Cette annonce est déjà vendue")
    if is_blocked_between(db, me, product.seller_id):
        raise HTTPException(status_code=403, detail="Discussion impossible avec ce vendeur")
    now = datetime.utcnow()
    thread = AssimeThread(
        product_id=product.id, seller_id=product.seller_id, buyer_id=me, created_at=now, last_message_at=now,
    )
    db.add(thread)
    # Assimé 9 : « 6 messages » sur la ligne de l'annonce — une discussion
    # ouverte par acheteur.
    product.contacts_count = (product.contacts_count or 0) + 1
    db.commit()
    db.refresh(thread)
    return _thread_json(db, thread, me)


@router.get("/{thread_id}")
def get_thread(thread_id: int, db: Session = Depends(get_db),
               current_user: dict = Depends(get_current_user)):
    """Le fil et ses messages. L'ouvrir marque comme lus ceux de l'autre."""
    me = current_user["user_id"]
    thread = _thread_for(db, thread_id, me)
    messages = (
        db.query(AssimeMessage)
        .filter(AssimeMessage.thread_id == thread.id)
        .order_by(AssimeMessage.created_at, AssimeMessage.id)
        .limit(500)
        .all()
    )
    now = datetime.utcnow()
    unread = [m for m in messages if m.read_at is None and m.sender_id != me]
    for message in unread:
        message.read_at = now
    if unread:
        db.commit()
    return {
        "thread": _thread_json(db, thread, me, now=now),
        "items": [_message_json(db, thread, m, me, now) for m in messages],
    }


@router.post("/{thread_id}/messages", status_code=201)
def post_message(thread_id: int, payload: ThreadMessageBody, db: Session = Depends(get_db),
                 current_user: dict = Depends(get_current_user)):
    from app.api.v1.messaging.conversations import is_blocked_between

    me = current_user["user_id"]
    thread = _thread_for(db, thread_id, me)
    body = payload.body.strip()
    if not body:
        raise HTTPException(status_code=422, detail="Le message ne peut pas être vide")
    other = thread.buyer_id if me == thread.seller_id else thread.seller_id
    if is_blocked_between(db, me, other):
        raise HTTPException(status_code=403, detail="Discussion impossible")
    now = datetime.utcnow()
    message = AssimeMessage(thread_id=thread.id, sender_id=me, kind="text", body=body, created_at=now)
    db.add(message)
    thread.last_message_at = now
    db.commit()
    db.refresh(message)
    product = db.query(MarketplaceProduct).filter(MarketplaceProduct.id == thread.product_id).first()
    push_thread_message(db, thread, message, product.name if product else "Assimé")
    return _message_json(db, thread, message, me, now)
