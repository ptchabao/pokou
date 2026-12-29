"""Console : Honam Livraison — envois, séquestres, versements, incidents.

Le module s'ouvre depuis la page Modules (`honam_livraison`) et pays par
pays (page Pays). Ici, on exploite : suivre les envois et leur séquestre
(retenu, libéré, remboursé), déclencher et tracer chaque versement (aucun
virement n'est automatique), rembourser, traiter les incidents et compter
un défaut au coursier (WIN-05). Chaque action écrit une ligne d'audit.
"""
from datetime import datetime
from typing import Annotated, Literal, Optional

from fastapi import APIRouter, Depends, HTTPException, Query, Request
from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.api.v1.admin.admin import _audit
from app.core.database import get_db
from app.core.permissions import require_permission
from app.models import (
    CourierProfile,
    LivraisonEvent,
    LivraisonIncident,
    LivraisonPayout,
    LivraisonShipment,
    User,
)
from app.services.livraison import rules

router = APIRouter(prefix="/admin/livraison", tags=["Admin Honam Livraison"])


def _name(db: Session, user_id: Optional[int]) -> Optional[str]:
    user = db.get(User, user_id) if user_id else None
    return (user.full_name or user.phone) if user else None


def _iso(value: Optional[datetime]) -> Optional[str]:
    return value.isoformat() if value else None


def _shipment_row(db: Session, s: LivraisonShipment) -> dict:
    return {
        "id": s.id, "kind": s.kind, "country": s.country, "status": s.status,
        "escrow_status": s.escrow_status, "held_amount": s.held_amount, "total": s.total,
        "course_price": s.course_price, "large_fee": s.large_fee, "service_fee": s.service_fee,
        "item_price": s.item_price, "commission": s.commission, "payment_fee": s.payment_fee,
        "courier_due": s.courier_due, "seller_due": s.seller_due, "refund_due": s.refund_due,
        "seller_debt": s.seller_debt, "distance_km": s.distance_km, "credits": s.credits,
        "sender": _name(db, s.sender_id), "recipient": _name(db, s.recipient_id) or s.recipient_name,
        "seller": _name(db, s.seller_id), "courier": _name(db, s.courier_id),
        "payment_id": s.payment_id, "created_at": _iso(s.created_at), "paid_at": _iso(s.paid_at),
        "delivered_at": _iso(s.delivered_at), "settled_at": _iso(s.settled_at),
    }


def _payout_row(db: Session, p: LivraisonPayout) -> dict:
    return {
        "id": p.id, "shipment_id": p.shipment_id, "role": p.role, "amount": p.amount,
        "beneficiary": _name(db, p.beneficiary_id), "wallet_phone": p.wallet_phone, "status": p.status,
        "reference": p.reference, "sent_at": _iso(p.sent_at), "sent_by": _name(db, p.sent_by_id),
        "created_at": _iso(p.created_at),
    }


def _incident_row(db: Session, i: LivraisonIncident) -> dict:
    return {
        "id": i.id, "shipment_id": i.shipment_id, "reporter": _name(db, i.reporter_id),
        "reporter_role": i.reporter_role, "kind": i.kind, "note": i.note, "status": i.status,
        "resolution": i.resolution, "counted_as_default": i.counted_as_default,
        "resolved_by": _name(db, i.resolved_by_id), "resolved_at": _iso(i.resolved_at),
        "created_at": _iso(i.created_at),
    }


@router.get("/summary")
def summary(user: User = Depends(require_permission("livraison.view")), db: Session = Depends(get_db)):
    """Le tableau du service : module, envois par état, argent retenu,
    versements à déclencher, incidents ouverts (indicateurs du cahier)."""
    by_status = dict(db.query(LivraisonShipment.status, func.count(LivraisonShipment.id))
                     .group_by(LivraisonShipment.status).all())
    escrow = {
        status: {"count": int(count), "amount": int(amount or 0)}
        for status, count, amount in db.query(
            LivraisonShipment.escrow_status, func.count(LivraisonShipment.id),
            func.sum(LivraisonShipment.held_amount)).group_by(LivraisonShipment.escrow_status).all()
    }
    due = db.query(LivraisonPayout.role, func.count(LivraisonPayout.id), func.sum(LivraisonPayout.amount)).filter(
        LivraisonPayout.status == "DUE").group_by(LivraisonPayout.role).all()
    revenue = db.query(func.coalesce(func.sum(LivraisonShipment.service_fee), 0),
                       func.coalesce(func.sum(LivraisonShipment.commission), 0)).filter(
        LivraisonShipment.status == "DELIVERED").first()
    return {
        "module_enabled": rules.module_enabled(db),
        "shipments": {k: int(v) for k, v in by_status.items()},
        "escrow": escrow,
        "payouts_due": {role: {"count": int(c), "amount": int(a or 0)} for role, c, a in due},
        "incidents_open": db.query(func.count(LivraisonIncident.id)).filter(
            LivraisonIncident.status == "OPEN").scalar() or 0,
        "service_fees": int(revenue[0] or 0) if revenue else 0,
        "commissions": int(revenue[1] or 0) if revenue else 0,
        "refused_at_pickup": int(by_status.get("REFUSED_PICKUP", 0)),
        "returned_absent": int(by_status.get("RETURNED", 0)),
    }


@router.get("/shipments")
def list_shipments(
    status: Optional[str] = Query(None, max_length=18),
    escrow: Optional[str] = Query(None, max_length=10),
    kind: Optional[str] = Query(None, max_length=10),
    user: User = Depends(require_permission("livraison.view")),
    db: Session = Depends(get_db),
):
    q = db.query(LivraisonShipment)
    if status:
        q = q.filter(LivraisonShipment.status == status.upper())
    if escrow:
        q = q.filter(LivraisonShipment.escrow_status == escrow.upper())
    if kind:
        q = q.filter(LivraisonShipment.kind == kind.upper())
    rows = q.order_by(LivraisonShipment.created_at.desc()).limit(300).all()
    return {"items": [_shipment_row(db, s) for s in rows]}


@router.get("/shipments/{shipment_id}")
def shipment_detail(shipment_id: int, user: User = Depends(require_permission("livraison.view")),
                    db: Session = Depends(get_db)):
    s = db.get(LivraisonShipment, shipment_id)
    if s is None:
        raise HTTPException(status_code=404, detail="Envoi introuvable")
    return {
        **_shipment_row(db, s),
        "pickup_address": s.pickup_address, "dropoff_address": s.dropoff_address,
        "size": s.size, "content": s.content, "refusal_reason": s.refusal_reason,
        "refusal_note": s.refusal_note, "rating": s.rating, "cancel_reason": s.cancel_reason,
        "events": [{"status": e.status, "note": e.note, "actor": _name(db, e.actor_id), "at": _iso(e.created_at)}
                   for e in db.query(LivraisonEvent).filter(LivraisonEvent.shipment_id == s.id)
                   .order_by(LivraisonEvent.created_at, LivraisonEvent.id).all()],
        "payouts": [_payout_row(db, p) for p in db.query(LivraisonPayout).filter(
            LivraisonPayout.shipment_id == s.id).order_by(LivraisonPayout.id).all()],
        "incidents": [_incident_row(db, i) for i in db.query(LivraisonIncident).filter(
            LivraisonIncident.shipment_id == s.id).order_by(LivraisonIncident.id).all()],
    }


class ReasonBody(BaseModel):
    model_config = ConfigDict(extra="forbid")
    reason: Annotated[str, Field(min_length=3, max_length=280)]


@router.post("/shipments/{shipment_id}/refund")
def refund_shipment(shipment_id: int, body: ReasonBody, request: Request,
                    user: User = Depends(require_permission("livraison.manage")), db: Session = Depends(get_db)):
    """Annuler et rembourser un envoi non remis (litige, coursier
    introuvable…). L'argent retenu devient un remboursement dû."""
    s = db.get(LivraisonShipment, shipment_id)
    if s is None:
        raise HTTPException(status_code=404, detail="Envoi introuvable")
    if s.status in rules.FINAL:
        raise HTTPException(status_code=409, detail="Envoi déjà clos")
    s.cancelled_at = datetime.utcnow()
    s.cancel_reason = f"Support : {body.reason.strip()}"[:255]
    s.status = "CANCELLED"
    s.updated_at = s.cancelled_at
    s.courier_latitude = s.courier_longitude = s.courier_location_at = None
    db.add(LivraisonEvent(shipment_id=s.id, actor_id=user.id, status="CANCELLED", note=s.cancel_reason))
    rules.refund_all(db, s)
    _audit(db, user, "livraison_refund", "livraison_shipment", s.id,
           {"reason": body.reason.strip(), "refund_due": s.refund_due}, request)
    db.commit()
    return _shipment_row(db, s)


@router.post("/shipments/{shipment_id}/seller-debt/settled")
def seller_debt_settled(shipment_id: int, body: ReasonBody, request: Request,
                        user: User = Depends(require_permission("livraison.payouts")), db: Session = Depends(get_db)):
    """La course d'un article non conforme, reprise à la boutique (HLV-06),
    est rendue à l'acheteuse : un remboursement dû de ce montant."""
    s = db.get(LivraisonShipment, shipment_id)
    if s is None:
        raise HTTPException(status_code=404, detail="Envoi introuvable")
    if s.seller_debt <= 0:
        raise HTTPException(status_code=409, detail="Aucune dette de la boutique")
    amount = s.seller_debt
    rules._payout(db, s, "REFUND", s.payer_id, amount)
    s.refund_due += amount
    s.seller_debt = 0
    _audit(db, user, "livraison_seller_debt_settled", "livraison_shipment", s.id,
           {"amount": amount, "note": body.reason.strip()}, request)
    db.commit()
    return _shipment_row(db, s)


@router.get("/payouts")
def list_payouts(
    status: Optional[Literal["DUE", "SENT", "CANCELLED"]] = None,
    user: User = Depends(require_permission("livraison.view")),
    db: Session = Depends(get_db),
):
    q = db.query(LivraisonPayout)
    if status:
        q = q.filter(LivraisonPayout.status == status)
    rows = q.order_by(LivraisonPayout.created_at.desc()).limit(500).all()
    return {"items": [_payout_row(db, p) for p in rows]}


class SentBody(BaseModel):
    model_config = ConfigDict(extra="forbid")
    reference: Annotated[str, Field(min_length=3, max_length=80)]


@router.post("/payouts/{payout_id}/sent")
def payout_sent(payout_id: int, body: SentBody, request: Request,
                user: User = Depends(require_permission("livraison.payouts")), db: Session = Depends(get_db)):
    """Le versement a été déclenché chez le prestataire : on trace la
    référence, la date et qui l'a fait. Une fois versé, il ne change plus."""
    p = db.get(LivraisonPayout, payout_id)
    if p is None:
        raise HTTPException(status_code=404, detail="Versement introuvable")
    if p.status != "DUE":
        raise HTTPException(status_code=409, detail="Ce versement n'est plus à faire")
    p.status = "SENT"
    p.reference = body.reference.strip()
    p.sent_at = datetime.utcnow()
    p.sent_by_id = user.id
    _audit(db, user, "livraison_payout_sent", "livraison_payout", p.id,
           {"shipment_id": p.shipment_id, "role": p.role, "amount": p.amount, "reference": p.reference}, request)
    db.commit()
    return _payout_row(db, p)


@router.get("/incidents")
def list_incidents(
    status: Optional[Literal["OPEN", "RESOLVED"]] = None,
    user: User = Depends(require_permission("livraison.view")),
    db: Session = Depends(get_db),
):
    q = db.query(LivraisonIncident)
    if status:
        q = q.filter(LivraisonIncident.status == status)
    rows = q.order_by(LivraisonIncident.created_at.desc()).limit(300).all()
    return {"items": [_incident_row(db, i) for i in rows]}


class ResolveBody(BaseModel):
    model_config = ConfigDict(extra="forbid")
    resolution: Annotated[str, Field(min_length=3, max_length=500)]
    #: Compter un défaut au coursier de l'envoi (WIN-05, BM-05).
    count_default: bool = False


@router.post("/incidents/{incident_id}/resolve")
def resolve_incident(incident_id: int, body: ResolveBody, request: Request,
                     user: User = Depends(require_permission("livraison.manage")), db: Session = Depends(get_db)):
    i = db.get(LivraisonIncident, incident_id)
    if i is None:
        raise HTTPException(status_code=404, detail="Incident introuvable")
    if i.status != "OPEN":
        raise HTTPException(status_code=409, detail="Incident déjà traité")
    suspended = False
    if body.count_default:
        s = db.get(LivraisonShipment, i.shipment_id)
        courier = db.query(CourierProfile).filter(CourierProfile.user_id == s.courier_id).first() \
            if s is not None and s.courier_id else None
        if courier is None:
            raise HTTPException(status_code=409, detail="Aucun coursier sur cet envoi")
        suspended = rules.record_default(db, courier, s, body.resolution.strip())
        i.counted_as_default = True
    i.status = "RESOLVED"
    i.resolution = body.resolution.strip()
    i.resolved_by_id = user.id
    i.resolved_at = datetime.utcnow()
    _audit(db, user, "livraison_incident_resolved", "livraison_incident", i.id,
           {"count_default": body.count_default, "suspended": suspended}, request)
    db.commit()
    return {**_incident_row(db, i), "courier_suspended": suspended}
