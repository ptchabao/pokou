"""Tinda Pro — l'espace des transporteurs (TIN-P0 à TIN-P5, tablette TAB-3).

Fermé tant que les modules `tinda` ET `tinda_pro` le sont (404), puis
réservé au compte qu'un commercial Pokou a ouvert depuis la console : jamais
de libre inscription. Le transporteur vouvoie-t-il ses clients ? Les textes
de l'appli le tutoient, comme tous les utilisateurs (cahier, section 13).
"""
from __future__ import annotations

from datetime import date, datetime
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException
from pydantic import BaseModel, Field
from sqlalchemy.orm import Session

from app.api.v1.tinda.tinda import (
    CancelBody, CodeBody, RefuseBody, _own_media, cancel_offer, deliver_with_code, find_by_code,
)
from app.core.database import get_db
from app.core.security import get_current_user
from app.models import TindaBooking, TindaCarrier, TindaOffer
from app.services.events.outbox import record_event
from app.services.tinda import rules
from app.services.tinda import service as svc

router = APIRouter(prefix="/tinda/pro", tags=["Tinda Pro"])


def _carrier(db: Session, user_id: int, *, opened: bool = True) -> TindaCarrier:
    carrier = svc.carrier_of(db, user_id)
    if carrier is None or carrier.status == "SUSPENDED":
        # Même réponse qu'un espace inexistant : l'espace n'apparaît que sur
        # un compte activé.
        raise HTTPException(status_code=404, detail="Espace Tinda Pro introuvable")
    if opened and carrier.status != "ACTIVE":
        raise HTTPException(status_code=409, detail={
            "code": "opening_required", "message": "Valide d'abord l'ouverture avec ton commercial Pokou.",
        })
    return carrier


@router.get("/me")
def me(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    carrier = _carrier(db, current_user["user_id"], opened=False)
    today = datetime.utcnow().date()
    nxt = (
        db.query(TindaOffer)
        .filter(TindaOffer.carrier_id == carrier.id, TindaOffer.status.in_(("OPEN",)),
                TindaOffer.departure_date >= today)
        .order_by(TindaOffer.departure_date)
        .first()
    )
    return {
        "carrier": svc.carrier_json(carrier),
        "next_departure": svc.offer_json(db, nxt, viewer_id=carrier.user_id, with_counts=True) if nxt else None,
        "commission_rate": float(rules.CARRIER_RATE),
    }


class OpenBody(BaseModel):
    lines: list[str] = Field(..., min_length=1, max_length=20)
    deposit_point: str = Field(..., min_length=2, max_length=200)
    arrival_agency: str = Field(..., min_length=2, max_length=200)


@router.post("/open")
def open_space(body: OpenBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """TIN-P1 : « Valider l'ouverture », avec le commercial, après que la
    console a créé le compte (société vérifiée)."""
    carrier = _carrier(db, current_user["user_id"], opened=False)
    carrier.lines = [line.strip()[:60] for line in body.lines if line.strip()]
    carrier.deposit_point = body.deposit_point.strip()
    carrier.arrival_agency = body.arrival_agency.strip()
    if carrier.status == "PENDING_OPENING":
        carrier.status = "ACTIVE"
        carrier.opened_at = datetime.utcnow()
    db.commit()
    return svc.carrier_json(carrier)


class DepartureBody(BaseModel):
    mode: str = Field("PLANE", pattern="^(PLANE|BOAT)$")
    origin: str = Field(..., min_length=2, max_length=80)
    destination: str = Field(..., min_length=2, max_length=80)
    deposit_deadline: datetime
    departure_date: date
    arrival_date: Optional[date] = None
    #: Capacité : en kg (avion) ou en m³ (bateau).
    capacity: float = Field(..., gt=0, le=100_000)
    #: Prix par kg (avion) ou par m³ (bateau), en unités mineures.
    unit_price: int = Field(..., gt=0, le=100_000_000)
    deposit_point: Optional[str] = Field(None, max_length=200)


@router.post("/departures")
def publish_departure(body: DepartureBody, current_user: dict = Depends(get_current_user),
                      db: Session = Depends(get_db)):
    """TIN-P2 : publier un départ."""
    carrier = _carrier(db, current_user["user_id"])
    if body.departure_date < datetime.utcnow().date():
        raise HTTPException(status_code=422, detail="Le départ doit être à venir")
    if body.arrival_date and body.arrival_date < body.departure_date:
        raise HTTPException(status_code=422, detail="L'arrivée doit suivre le départ")
    boat = body.mode == "BOAT"
    owner = svc.user_or_404(db, carrier.user_id)
    offer = TindaOffer(
        kind=rules.CARRIER, owner_id=carrier.user_id, carrier_id=carrier.id, mode=body.mode,
        origin=body.origin.strip(), destination=body.destination.strip(), deposit_deadline=body.deposit_deadline,
        departure_date=body.departure_date, arrival_date=body.arrival_date,
        capacity=int(round(body.capacity * (1_000_000 if boat else 1000))),
        price_unit="M3" if boat else "KG", unit_price=body.unit_price, currency=svc.currency_of(db, owner),
        deposit_point=(body.deposit_point or carrier.deposit_point or "").strip() or None,
        arrival_point=carrier.arrival_agency,
    )
    db.add(offer)
    db.flush()
    record_event(db, "analytics.events", "tinda.offer.published", {"offer_id": offer.id, "kind": offer.kind},
                 key=f"tinda-offer-{offer.id}")
    db.commit()
    return svc.offer_json(db, offer, viewer_id=carrier.user_id, with_counts=True)


@router.get("/departures")
def departures(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    carrier = _carrier(db, current_user["user_id"])
    rows = (
        db.query(TindaOffer)
        .filter(TindaOffer.carrier_id == carrier.id)
        .order_by(TindaOffer.departure_date.desc())
        .limit(100)
        .all()
    )
    return {"items": [svc.offer_json(db, o, viewer_id=carrier.user_id, with_counts=True) for o in rows]}


def _departure(db: Session, carrier: TindaCarrier, offer_id: int) -> TindaOffer:
    offer = db.get(TindaOffer, offer_id)
    if offer is None or offer.carrier_id != carrier.id:
        raise HTTPException(status_code=404, detail="Départ introuvable")
    return offer


@router.get("/departures/{offer_id}")
def departure(offer_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """TIN-P3 : le départ, ses kilos réservés, ses réservations."""
    carrier = _carrier(db, current_user["user_id"])
    offer = _departure(db, carrier, offer_id)
    bookings = db.query(TindaBooking).filter(TindaBooking.offer_id == offer.id).order_by(TindaBooking.id.desc()).all()
    return {
        **svc.offer_json(db, offer, viewer_id=carrier.user_id, with_counts=True),
        "bookings": [svc.booking_json(db, b, viewer_id=carrier.user_id) for b in bookings],
    }


@router.get("/bookings/by-code/{code}")
def scan(code: str, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Au dépôt, le transporteur scanne le code du client : la pesée s'ouvre."""
    _carrier(db, current_user["user_id"])
    booking = find_by_code(db, code, current_user["user_id"], rules.CARRIER)
    return svc.booking_json(db, booking, viewer_id=current_user["user_id"])


class WeighBody(BaseModel):
    weight_kg: Optional[float] = Field(None, gt=0, le=10_000)
    volumetric_kg: Optional[float] = Field(None, gt=0, le=10_000)
    volume_m3: Optional[float] = Field(None, gt=0, le=1000)
    photo_media_id: int
    opened_verified: bool
    no_forbidden: bool


@router.post("/bookings/{booking_id}/weigh")
def weigh(booking_id: int, body: WeighBody, current_user: dict = Depends(get_current_user),
          db: Session = Depends(get_db)):
    """TIN-P4 : peser, photographier, « Envoyer le montant au client »."""
    carrier = _carrier(db, current_user["user_id"])
    booking = db.get(TindaBooking, booking_id)
    offer = db.get(TindaOffer, booking.offer_id) if booking else None
    if booking is None or offer is None or offer.carrier_id != carrier.id:
        raise HTTPException(status_code=404, detail="Colis introuvable")
    if booking.status not in ("RESERVED", "WEIGHED"):
        raise HTTPException(status_code=409, detail="Ce colis est déjà payé ou clos")
    if not (body.opened_verified and body.no_forbidden):
        raise HTTPException(status_code=422, detail={
            "code": "checks_required", "message": "Ouvrez et vérifiez le colis avant d'envoyer le montant.",
        })
    _own_media(db, body.photo_media_id, carrier.user_id)
    if offer.price_unit == "M3":
        if not body.volume_m3:
            raise HTTPException(status_code=422, detail="Le volume du colis est nécessaire")
        booking.volume = int(round(body.volume_m3 * 1_000_000))
        booking.weight = int(round((body.weight_kg or 0) * 1000)) or None
        booking.amount = rules.transport_amount(booking.volume, offer.unit_price, "M3")
    else:
        if not body.weight_kg:
            raise HTTPException(status_code=422, detail="Le poids du colis est nécessaire")
        booking.weight = int(round(body.weight_kg * 1000))
        booking.volumetric_weight = int(round(body.volumetric_kg * 1000)) if body.volumetric_kg else None
        booking.amount = rules.transport_amount(rules.chargeable(booking.weight, booking.volumetric_weight),
                                                offer.unit_price)
    booking.photo_media_id = body.photo_media_id
    booking.weighed_at = datetime.utcnow()
    booking.weighed_by_id = carrier.user_id
    booking.checks = {"opened_verified": True, "no_forbidden": True}
    booking.status = "WEIGHED"
    svc.add_event(db, booking, "WEIGHED", note=f"{svc.kg(booking.weight)} kg", actor_id=carrier.user_id)
    svc.notify(db, [booking.sender_id], "Colis pesé au dépôt",
               f"{booking.code} : paie le montant exact dans Pokou.", route=f"tinda/booking/{booking.id}")
    db.commit()
    return svc.booking_json(db, booking, viewer_id=carrier.user_id)


@router.post("/bookings/{booking_id}/refuse")
def refuse(booking_id: int, body: RefuseBody, current_user: dict = Depends(get_current_user),
           db: Session = Depends(get_db)):
    carrier = _carrier(db, current_user["user_id"])
    booking = db.get(TindaBooking, booking_id)
    offer = db.get(TindaOffer, booking.offer_id) if booking else None
    if booking is None or offer is None or offer.carrier_id != carrier.id:
        raise HTTPException(status_code=404, detail="Colis introuvable")
    if booking.status not in ("RESERVED", "WEIGHED"):
        raise HTTPException(status_code=409, detail="Ce colis ne se refuse plus")
    booking.status = "REFUSED"
    booking.refusal_reason = body.reason.strip()
    svc.add_event(db, booking, "REFUSED", note=booking.refusal_reason, actor_id=carrier.user_id)
    svc.notify(db, [booking.sender_id], "Colis refusé au dépôt", f"{booking.code} : {booking.refusal_reason}",
               route=f"tinda/booking/{booking.id}")
    db.commit()
    return svc.booking_json(db, booking, viewer_id=carrier.user_id)


class StageBody(BaseModel):
    stage: str = Field(..., pattern="^(DEPARTED|ARRIVED|CLEARED|READY)$")
    message: Optional[str] = Field(None, max_length=300)


@router.post("/departures/{offer_id}/status")
def update_stage(offer_id: int, body: StageBody, current_user: dict = Depends(get_current_user),
                 db: Session = Depends(get_db)):
    """TIN-P5 : l'étape atteinte, en un geste, pour tous les clients.

    Parti : le paiement des colis payés est libéré au transporteur (CGV E2) ;
    les colis non payés ne partent pas. Prêt au retrait : chaque
    destinataire reçoit son code."""
    carrier = _carrier(db, current_user["user_id"])
    offer = _departure(db, carrier, offer_id)
    order = rules.DEPARTURE_STAGES
    current = order.index(offer.status) if offer.status in order else -1
    target = order.index(body.stage)
    if offer.status in ("CANCELLED", "CLOSED") or target <= current:
        raise HTTPException(status_code=409, detail="Cette étape est déjà passée")
    if target > current + 1:
        raise HTTPException(status_code=409, detail="Les étapes se suivent : une à la fois")
    offer.status = body.stage
    offer.last_message = (body.message or "").strip() or None
    bookings = db.query(TindaBooking).filter(TindaBooking.offer_id == offer.id).all()
    notified = []
    for booking in bookings:
        if body.stage == "DEPARTED":
            if booking.status == "PAID":
                booking.status = "DEPARTED"
                svc.add_event(db, booking, "DEPARTED", note=offer.last_message, actor_id=carrier.user_id)
                svc.release(db, booking, actor_id=carrier.user_id)
                notified.append(booking)
            elif booking.status in ("RESERVED", "WEIGHED", "CONTESTED"):
                booking.status = "CANCELLED"
                svc.add_event(db, booking, "CANCELLED", note="Non déposé ou non payé au départ",
                              actor_id=carrier.user_id)
                notified.append(booking)
            continue
        previous = order[target - 1]
        if booking.status != previous:
            continue
        booking.status = body.stage
        if body.stage == "READY":
            booking.recipient_code = rules.recipient_code()
        svc.add_event(db, booking, body.stage, note=offer.last_message, actor_id=carrier.user_id)
        notified.append(booking)
    for booking in notified:
        svc.notify(db, [booking.sender_id, booking.recipient_id], "Ton colis Tinda a changé d'étape",
                   offer.last_message or booking.code, route=f"tinda/booking/{booking.id}")
    db.commit()
    return {"notified": len(notified), "offer": svc.offer_json(db, offer, viewer_id=carrier.user_id, with_counts=True)}


@router.post("/bookings/{booking_id}/deliver")
def deliver(booking_id: int, body: CodeBody, current_user: dict = Depends(get_current_user),
            db: Session = Depends(get_db)):
    """Retrait à l'agence contre le code du destinataire : l'envoi est clos."""
    carrier = _carrier(db, current_user["user_id"])
    booking = db.get(TindaBooking, booking_id)
    offer = db.get(TindaOffer, booking.offer_id) if booking else None
    if booking is None or offer is None or offer.carrier_id != carrier.id:
        raise HTTPException(status_code=404, detail="Colis introuvable")
    deliver_with_code(db, booking, offer, body.code, carrier.user_id)
    db.commit()
    return svc.booking_json(db, booking, viewer_id=carrier.user_id)


@router.post("/departures/{offer_id}/cancel")
def cancel_departure(offer_id: int, body: CancelBody, current_user: dict = Depends(get_current_user),
                     db: Session = Depends(get_db)):
    """Un départ annulé : chaque expéditeur est remboursé en entier (CGV E3)."""
    carrier = _carrier(db, current_user["user_id"])
    offer = _departure(db, carrier, offer_id)
    if offer.status != "OPEN":
        raise HTTPException(status_code=409, detail="Ce départ est déjà parti ou clos")
    outcome = cancel_offer(db, offer, actor_id=carrier.user_id, reason=body.reason or "Départ annulé")
    db.commit()
    return {**outcome, "offer": svc.offer_json(db, offer, viewer_id=carrier.user_id, with_counts=True)}
