"""Tinda — l'appli : chercher un transport, réserver, payer, suivre ; vendre
ses kilos avec le badge Pokou certifié Voyageur.

Écrans TIN-0 à TIN-5 et TIN-K1 à TIN-K7 (cahier v4.0, section 13 ; maquette
du 28 déc., section 39). Le routeur entier est fermé tant que le module
`tinda` l'est (404), puis réservé aux 18 ans et plus (voir app/api/router.py).

Règles tenues ici, côté serveur :
- confier un colis à un voyageur demande Pokou certifié (TIN-K1) ; les
  clients des transporteurs réservent sans badge ;
- vendre ses kilos demande le badge Voyageur actif le mois du vol, et les
  engagements du voyageur acceptés avant chaque publication (TDA-06) ;
- 500 € au plus de valeur déclarée par colis confié à un voyageur (TDA-05,
  AC-TDA-01) ;
- le prix final suit la pesée, le paiement reste en séquestre jusqu'au code
  du destinataire (voyageur) ou au départ (transporteur) (TDA-03, TDA-04) ;
- voyage annulé : remboursement intégral, frais dus par le voyageur avant son
  prochain voyage, avertissement puis suspension (CGV E3).
"""
from __future__ import annotations

import hmac
from datetime import date, datetime, timedelta
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException, Query
from pydantic import BaseModel, Field
from sqlalchemy import or_
from sqlalchemy.orm import Session

from app.api.v1.modules.common import open_payment, payment_json
from app.core.database import get_db
from app.core.security import get_current_user
from app.models import (
    MediaAsset, TindaAlert, TindaBooking, TindaOffer, TindaTravelerBadge, TindaTravelerRecord, User,
)
from app.services.events.outbox import record_event
from app.services.tinda import rules
from app.services.tinda import service as svc
from app.utils.phone import normalize_e164

router = APIRouter(prefix="/tinda", tags=["Tinda"])

PAYMENT_KIND = "TINDA_SHIPMENT"
BADGE_PAYMENT_KIND = "TINDA_TRAVELER_BADGE"
#: Prix du badge Voyageur pour le mois du voyage (CGV E1) : 3 000 FCFA, ou
#: 5,99 € HT en Europe (TVA du pays en sus pour un particulier). Réglé sur
#: pokou.app ; l'appli n'en montre que le statut.
BADGE_PRICE = {"XOF": 3000, "XAF": 3000, "EUR": 599}
GOODS_CATEGORIES = tuple(rules.DEFAULT_CUSTOMS_RATES)


def _own_media(db: Session, media_id: Optional[int], user_id: int) -> None:
    if media_id is None:
        return
    found = db.query(MediaAsset.id).filter(MediaAsset.id == media_id, MediaAsset.uploader_id == user_id).first()
    if not found:
        raise HTTPException(status_code=404, detail="Photo introuvable")


def _grams(kg_value: float) -> int:
    return int(round(kg_value * 1000))


# ── État (Plus, badge, espace Pro) ─────────────────────────────────────


@router.get("/status")
def status(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Ce que l'appli doit savoir pour montrer Tinda : la réponse elle-même
    (200) dit que le service est ouvert ; fermé, c'est un 404 et l'appli ne
    montre rien (règle des stores)."""
    user = svc.user_or_404(db, current_user["user_id"])
    carrier = svc.carrier_of(db, user.id)
    pro_open = svc.module_enabled(db, svc.PRO_SLUG)
    record = svc.record_of(db, user.id)
    return {
        "enabled": True,
        "pro_enabled": pro_open,
        "certified": svc.is_certified(db, user.id),
        "identity_status": svc.identity_status(db, user.id),
        "badge": svc.badge_json(db, svc.active_badge(db, user.id) or svc.latest_badge(db, user.id)),
        "badge_active": svc.active_badge(db, user.id) is not None,
        # L'espace transporteur n'existe que sur un compte ouvert par un
        # commercial, et seulement si Tinda Pro est ouvert.
        "carrier": svc.carrier_json(carrier) if (carrier and pro_open and carrier.status != "SUSPENDED") else None,
        "suspended": bool(record and record.suspended_at),
        "warned": bool(record and record.warned_at),
        "fees_due": [svc.payout_json(db, p) | {"user_name": None, "phone": None} for p in svc.fees_due(db, user.id)],
        "currency": svc.currency_of(db, user),
        "value_cap_eur_cents": rules.TRAVELER_MAX_VALUE_EUR_CENTS,
        "goods_categories": list(GOODS_CATEGORIES),
    }


# ── Recherche (TIN-1, 1b, 1c) ──────────────────────────────────────────


@router.get("/offers")
def search_offers(
    origin: Optional[str] = Query(None, max_length=80),
    destination: Optional[str] = Query(None, max_length=80),
    mode: Optional[str] = Query(None, pattern="^(PLANE|BOAT)$"),
    kind: Optional[str] = Query(None, pattern="^(CARRIER|TRAVELER)$"),
    arrive_before: Optional[date] = None,
    weight_kg: Optional[float] = Query(None, gt=0, le=1000),
    sort: str = Query("price", pattern="^(price|date|rating)$"),
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    today = datetime.utcnow().date()
    query = db.query(TindaOffer).filter(
        TindaOffer.status == "OPEN", TindaOffer.hidden_by_team.is_(False), TindaOffer.departure_date >= today,
    )
    if origin:
        query = query.filter(TindaOffer.origin.ilike(f"%{origin.strip()}%"))
    if destination:
        query = query.filter(TindaOffer.destination.ilike(f"%{destination.strip()}%"))
    if mode:
        query = query.filter(TindaOffer.mode == mode)
    if kind:
        query = query.filter(TindaOffer.kind == kind)
    if arrive_before:
        query = query.filter(or_(TindaOffer.arrival_date.is_(None), TindaOffer.arrival_date <= arrive_before))
    if not svc.module_enabled(db, svc.PRO_SLUG):
        query = query.filter(TindaOffer.kind == rules.TRAVELER)
    viewer = current_user["user_id"]
    items = [svc.offer_json(db, o, viewer_id=viewer) for o in query.limit(200).all()]
    # Fin des dépôts passée : l'offre ne prend plus de colis.
    now = datetime.utcnow()
    items = [i for i in items if not i["deposit_deadline"] or datetime.fromisoformat(i["deposit_deadline"]) >= now]
    if weight_kg:
        need = _grams(weight_kg)
        items = [i for i in items if i["price_unit"] == "M3" or i["available"] >= need]
    if sort == "date":
        items.sort(key=lambda i: (i["departure_date"], i["unit_price"]))
    elif sort == "rating":
        items.sort(key=lambda i: (-(i["rating"] or 0), i["unit_price"]))
    else:
        items.sort(key=lambda i: (i["unit_price"], i["departure_date"]))
    return {"items": items}


@router.get("/offers/{offer_id}")
def get_offer(offer_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    offer = db.get(TindaOffer, offer_id)
    if offer is None or offer.hidden_by_team:
        raise HTTPException(status_code=404, detail="Offre introuvable")
    return svc.offer_json(db, offer, viewer_id=current_user["user_id"])


# ── Réserver (TIN-2, TIN-K2) ───────────────────────────────────────────


class BookingBody(BaseModel):
    offer_id: int
    estimated_weight_kg: float = Field(..., gt=0, le=1000)
    content: str = Field(..., min_length=2, max_length=200)
    declared_value: int = Field(..., ge=0, le=100_000_000)
    goods_for_sale: bool = False
    goods_category: Optional[str] = Field(None, max_length=20)
    recipient_name: str = Field(..., min_length=2, max_length=120)
    recipient_phone: Optional[str] = Field(None, max_length=32)
    arrival_option: str = Field("AGENCY", pattern="^(AGENCY|HONAM|HAND)$")
    #: « Mon colis ne contient aucun objet interdit » ; chez un voyageur,
    #: « Le colis reste ouvert jusqu'à la remise ».
    accept_commitments: bool


@router.post("/bookings")
def create_booking(body: BookingBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = svc.user_or_404(db, current_user["user_id"])
    offer = db.get(TindaOffer, body.offer_id)
    if offer is None or offer.hidden_by_team or offer.status != "OPEN":
        raise HTTPException(status_code=404, detail="Offre introuvable")
    if offer.kind == rules.CARRIER and not svc.module_enabled(db, svc.PRO_SLUG):
        raise HTTPException(status_code=404, detail="Offre introuvable")
    if offer.owner_id == user.id:
        raise HTTPException(status_code=409, detail="Tu ne peux pas réserver ta propre offre")
    if offer.deposit_deadline and offer.deposit_deadline < datetime.utcnow():
        raise HTTPException(status_code=409, detail="Les dépôts sont clos pour ce départ")
    if not body.accept_commitments:
        raise HTTPException(status_code=422, detail={
            "code": "commitments_required", "message": "Coche l'engagement sur le contenu du colis.",
        })
    if offer.kind == rules.TRAVELER:
        # TIN-K1 : confier un colis à un voyageur demande Pokou certifié.
        if not svc.is_certified(db, user.id):
            raise HTTPException(status_code=403, detail={
                "code": "certified_required",
                "message": "Pour confier un colis à un voyageur, ton identité doit être vérifiée.",
            })
        # TDA-05, AC-TDA-01 : 500 € au plus par colis confié à un voyageur.
        if not rules.within_traveler_cap(body.declared_value, offer.currency):
            raise HTTPException(status_code=422, detail={
                "code": "value_cap",
                "message": "500 € au plus par colis confié à un voyageur. Au-delà, passe par un transporteur.",
                "cap": rules.traveler_value_cap(offer.currency),
            })
    category = (body.goods_category or "").upper() or None
    if body.goods_for_sale and category not in GOODS_CATEGORIES:
        category = "OTHER"
    weight = _grams(body.estimated_weight_kg)
    if offer.price_unit == "KG" and svc.reserved_quantity(db, offer.id) + weight > offer.capacity:
        raise HTTPException(status_code=409, detail={
            "code": "not_enough_room", "message": "Il ne reste pas assez de kilos sur cette offre.",
        })
    provision = 0
    if offer.kind == rules.TRAVELER and offer.customs_provision and body.goods_for_sale:
        provision = rules.customs_provision(body.declared_value, category, svc.customs_rates(db))
    recipient_phone = normalize_e164(body.recipient_phone) if body.recipient_phone else None
    recipient = db.query(User).filter(User.phone == recipient_phone).first() if recipient_phone else None
    booking = TindaBooking(
        code=svc.unique_code(db, offer.kind),
        offer_id=offer.id,
        sender_id=user.id,
        recipient_id=recipient.id if recipient and recipient.id != user.id else None,
        recipient_name=body.recipient_name.strip(),
        recipient_phone=recipient_phone,
        estimated_weight=weight,
        content=body.content.strip(),
        declared_value=body.declared_value,
        goods_for_sale=body.goods_for_sale,
        goods_category=category if body.goods_for_sale else None,
        customs_provision=provision,
        arrival_option="HAND" if offer.kind == rules.TRAVELER else body.arrival_option,
        sender_commitments_at=datetime.utcnow(),
        currency=offer.currency,
        status="RESERVED",
    )
    db.add(booking)
    db.flush()
    svc.add_event(db, booking, "RESERVED", actor_id=user.id)
    svc.notify(
        db, [offer.owner_id], "Nouvelle réservation Tinda",
        f"{svc.short_name(user)} a réservé {svc.kg(weight)} kg ({booking.code}).", route=f"tinda/booking/{booking.id}",
    )
    record_event(db, "analytics.events", "tinda.booking.created",
                 {"booking_id": booking.id, "kind": offer.kind, "offer_id": offer.id}, key=f"tinda-{booking.id}")
    db.commit()
    return svc.booking_json(db, booking, viewer_id=user.id)


def _sender_booking(db: Session, booking_id: int, user_id: int) -> TindaBooking:
    booking = db.get(TindaBooking, booking_id)
    if booking is None or booking.sender_id != user_id:
        raise HTTPException(status_code=404, detail="Colis introuvable")
    return booking


@router.get("/bookings")
def my_bookings(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Mes colis (envoyés) et ceux qui me sont destinés (je les suis aussi)."""
    user_id = current_user["user_id"]
    sent = db.query(TindaBooking).filter(TindaBooking.sender_id == user_id).order_by(TindaBooking.id.desc()).all()
    received = (
        db.query(TindaBooking)
        .filter(TindaBooking.recipient_id == user_id, TindaBooking.status != "CANCELLED")
        .order_by(TindaBooking.id.desc())
        .all()
    )
    return {
        "sent": [svc.booking_json(db, b, viewer_id=user_id) for b in sent],
        "received": [svc.booking_json(db, b, viewer_id=user_id) for b in received],
    }


@router.get("/bookings/{booking_id}")
def get_booking(booking_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user_id = current_user["user_id"]
    booking = db.get(TindaBooking, booking_id)
    offer = db.get(TindaOffer, booking.offer_id) if booking else None
    if booking is None or user_id not in (booking.sender_id, booking.recipient_id, offer.owner_id if offer else None):
        raise HTTPException(status_code=404, detail="Colis introuvable")
    return svc.booking_json(db, booking, viewer_id=user_id)


class PayBody(BaseModel):
    #: « Payer avec » : carte bancaire ou Mobile Money. [Wero : pas encore
    #: chez nos prestataires.]
    method: str = Field("card", pattern="^(card|mobile_money)$")
    phone: Optional[str] = Field(None, max_length=32)


@router.post("/bookings/{booking_id}/pay")
def pay_booking(booking_id: int, body: PayBody, current_user: dict = Depends(get_current_user),
                db: Session = Depends(get_db)):
    """TIN-4 : payer le poids pesé (et la provision de douane, s'il y en a).
    Rien n'est accordé ici : la séquestre commence à la confirmation signée
    du paiement (`apply_confirmed_payment`)."""
    user = svc.user_or_404(db, current_user["user_id"])
    booking = _sender_booking(db, booking_id, user.id)
    if booking.status != "WEIGHED" or booking.amount is None:
        raise HTTPException(status_code=409, detail="Ce colis n'attend pas de paiement")
    total = booking.amount + (booking.customs_provision or 0)
    from app.models import MarketplacePayment
    from app.services.marketplace.marketplace_monetization_service import create_payment

    try:
        payment = create_payment(
            db, user, kind=PAYMENT_KIND, amount=rules.to_fcfa(total, booking.currency),
            description=f"Tinda {booking.code}",
            metadata={"booking_id": booking.id, "amount_minor": total, "currency_minor": booking.currency,
                      "method": body.method},
            client_phone=normalize_e164(body.phone) if body.phone else None, method=body.method,
        )
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    payment = db.get(MarketplacePayment, payment.id)
    if payment.status != "FAILED":
        booking.payment_id = payment.id
        booking.payment_method = body.method
        db.commit()
    return {**payment_json(payment), "booking": svc.booking_json(db, booking, viewer_id=user.id)}


def apply_confirmed_payment(db: Session, payment) -> dict | None:
    """Appelé par `confirm_payment`, à la confirmation signée du paiement :
    la séquestre commence. Pour un voyageur, le code du destinataire naît
    ici (il clôt l'envoi et libère le versement)."""
    metadata = payment.metadata_json or {}
    if payment.kind == BADGE_PAYMENT_KIND:
        return _apply_badge_payment(db, payment)
    booking = db.get(TindaBooking, int(metadata.get("booking_id") or 0))
    if booking is None or booking.status != "WEIGHED":
        return None
    offer = db.get(TindaOffer, booking.offer_id)
    now = datetime.utcnow()
    booking.status = "PAID"
    booking.paid_at = now
    booking.payment_id = payment.id
    booking.payment_method = metadata.get("method") or booking.payment_method or "card"
    booking.escrow_status = "HELD"
    if booking.customs_provision:
        booking.customs_status = "HELD"
    if offer.kind == rules.TRAVELER:
        booking.recipient_code = rules.recipient_code()
    svc.add_event(db, booking, "PAID", actor_id=booking.sender_id)
    svc.notify(db, [offer.owner_id], "Colis payé", f"{booking.code} est payé : l'argent est gardé jusqu'à la remise.",
               route=f"tinda/booking/{booking.id}")
    if booking.recipient_id and offer.kind == rules.TRAVELER:
        svc.notify(db, [booking.recipient_id], "Un colis Tinda arrive pour toi",
                   "Ton code de remise est dans Pokou : donne-le seulement quand tu as le colis.",
                   route=f"tinda/booking/{booking.id}")
    db.flush()
    return {"booking_id": booking.id, "status": booking.status}


class ContestBody(BaseModel):
    reason: str = Field(..., min_length=3, max_length=300)


@router.post("/bookings/{booking_id}/contest")
def contest_weighing(booking_id: int, body: ContestBody, current_user: dict = Depends(get_current_user),
                     db: Session = Depends(get_db)):
    """« Contester la pesée » (TIN-4, TDA-03) : le support tranche avec la
    photo datée ; rien n'est payé entre-temps."""
    booking = _sender_booking(db, booking_id, current_user["user_id"])
    if booking.status != "WEIGHED":
        raise HTTPException(status_code=409, detail="Seule une pesée en attente de paiement se conteste")
    offer = db.get(TindaOffer, booking.offer_id)
    booking.status = "CONTESTED"
    booking.contest_reason = body.reason.strip()
    svc.add_event(db, booking, "CONTESTED", note=booking.contest_reason, actor_id=booking.sender_id)
    svc.open_incident(db, "WEIGHT_CONTEST", booking=booking, reporter_id=booking.sender_id,
                      against_id=offer.owner_id, note=booking.contest_reason)
    db.commit()
    return svc.booking_json(db, booking, viewer_id=booking.sender_id)


@router.post("/bookings/{booking_id}/cancel")
def cancel_booking(booking_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Annuler avant de payer : rien n'a été versé, rien n'est dû."""
    booking = _sender_booking(db, booking_id, current_user["user_id"])
    if booking.status not in ("RESERVED", "WEIGHED"):
        raise HTTPException(status_code=409, detail="Ce colis ne s'annule plus ici : écris au support")
    booking.status = "CANCELLED"
    svc.add_event(db, booking, "CANCELLED", actor_id=booking.sender_id)
    db.commit()
    return svc.booking_json(db, booking, viewer_id=booking.sender_id)


class RateBody(BaseModel):
    stars: int = Field(..., ge=1, le=5)


@router.post("/bookings/{booking_id}/rate")
def rate_booking(booking_id: int, body: RateBody, current_user: dict = Depends(get_current_user),
                 db: Session = Depends(get_db)):
    user_id = current_user["user_id"]
    booking = db.get(TindaBooking, booking_id)
    offer = db.get(TindaOffer, booking.offer_id) if booking else None
    if booking is None or user_id not in (booking.sender_id, offer.owner_id):
        raise HTTPException(status_code=404, detail="Colis introuvable")
    if booking.status != "DELIVERED":
        raise HTTPException(status_code=409, detail="On note une fois le colis remis")
    if user_id == booking.sender_id:
        booking.rating = body.stars
    else:
        booking.owner_rating = body.stars
    db.commit()
    return svc.booking_json(db, booking, viewer_id=user_id)


# ── Badge Pokou certifié Voyageur (TIN-K3, K3b, K3c ; IPH-4) ───────────


class BadgeBody(BaseModel):
    ticket_media_id: int
    passenger_name: str = Field(..., min_length=2, max_length=160)
    flight_number: Optional[str] = Field(None, max_length=20)
    origin: str = Field(..., min_length=2, max_length=80)
    destination: str = Field(..., min_length=2, max_length=80)
    flight_date: date


@router.get("/badge")
def badge_status(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user_id = current_user["user_id"]
    return {
        "certified": svc.is_certified(db, user_id),
        "identity_status": svc.identity_status(db, user_id),
        "badge": svc.badge_json(db, svc.active_badge(db, user_id) or svc.latest_badge(db, user_id)),
        "suspended": svc.is_suspended(db, user_id),
        "fees_due": len(svc.fees_due(db, user_id)),
    }


@router.post("/badge")
def submit_ticket(body: BadgeBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Envoyer son billet. La pièce d'identité est celle de Pokou certifié :
    déjà vérifiée, seul le billet l'est (K3c). Rien n'est à régler avant la
    validation (CGV E1)."""
    user = svc.user_or_404(db, current_user["user_id"])
    if svc.is_suspended(db, user.id):
        raise HTTPException(status_code=403, detail={
            "code": "traveler_suspended", "message": "Ton badge Voyageur est suspendu. Écris au support.",
        })
    if svc.fees_due(db, user.id):
        raise HTTPException(status_code=409, detail={
            "code": "fees_due", "message": "Règle d'abord les frais de ton voyage annulé.",
        })
    if svc.identity_status(db, user.id) not in ("APPROVED", "PENDING") and not svc.is_certified(db, user.id):
        raise HTTPException(status_code=409, detail={
            "code": "identity_required", "message": "Fais d'abord vérifier ta pièce d'identité.",
        })
    today = datetime.utcnow().date()
    if body.flight_date < today or body.flight_date > today + timedelta(days=366):
        raise HTTPException(status_code=422, detail="La date du vol doit être à venir, dans l'année")
    _own_media(db, body.ticket_media_id, user.id)
    pending = (
        db.query(TindaTravelerBadge)
        .filter(TindaTravelerBadge.user_id == user.id, TindaTravelerBadge.status == "PENDING")
        .first()
    )
    if pending is not None:
        raise HTTPException(status_code=409, detail="Ton billet est déjà en cours de vérification")
    badge = TindaTravelerBadge(
        user_id=user.id, ticket_media_id=body.ticket_media_id, passenger_name=body.passenger_name.strip(),
        flight_number=(body.flight_number or "").strip().upper() or None, origin=body.origin.strip(),
        destination=body.destination.strip(), flight_date=body.flight_date, month=rules.badge_month(body.flight_date),
        status="PENDING",
    )
    db.add(badge)
    db.flush()
    record_event(db, "analytics.events", "tinda.badge.submitted", {"user_id": user.id}, key=f"user-{user.id}")
    db.commit()
    return svc.badge_json(db, badge)


def _apply_badge_payment(db: Session, payment) -> dict | None:
    badge = db.get(TindaTravelerBadge, int((payment.metadata_json or {}).get("badge_id") or 0))
    if badge is None or badge.paid_via:
        return None
    badge.paid_via = "POKOU_APP"
    badge.paid_at = datetime.utcnow()
    badge.payment_id = payment.id
    svc.notify(db, [badge.user_id], "Badge Voyageur actif",
               "Ton badge Pokou certifié Voyageur est réglé pour le mois de ton voyage.", route="tinda/badge")
    db.flush()
    return {"badge_id": badge.id, "paid": True}


def _iap_product() -> str:
    from app.core.config import get_settings

    return getattr(get_settings(), "iap_product_tinda_badge", "com.pokou.tinda.traveler_badge")


@router.get("/badge/app-store/products")
def badge_app_store_products(current_user: dict = Depends(get_current_user)):
    """IPH-4 : le produit App Store du badge (iPhone seulement)."""
    return {"products": [{"product_id": _iap_product(), "plan": "TINDA_TRAVELER_BADGE"}]}


class AppStoreBody(BaseModel):
    signed_transaction: str = Field(..., min_length=20, max_length=20000)


@router.post("/badge/app-store/verify")
def badge_app_store_verify(body: AppStoreBody, current_user: dict = Depends(get_current_user),
                           db: Session = Depends(get_db)):
    """Règle le mois du badge après vérification de la signature d'Apple."""
    from app.core.config import get_settings
    from app.services.certified.app_store import InvalidTransaction, verify_signed_transaction

    user = svc.user_or_404(db, current_user["user_id"])
    settings = get_settings()
    try:
        tx = verify_signed_transaction(body.signed_transaction, bundle_id=settings.apple_bundle_id,
                                       products=[_iap_product()])
    except InvalidTransaction as exc:
        raise HTTPException(status_code=422, detail=f"Achat non vérifié : {exc}")
    if tx.get("revocationDate"):
        raise HTTPException(status_code=422, detail="Achat non vérifié : cet achat a été annulé par Apple")
    if str(tx.get("environment") or "").lower() == "sandbox" and not (
        getattr(user, "is_test_account", False) or getattr(user, "is_store_review_account", False)
    ):
        raise HTTPException(status_code=403, detail="Achat de test refusé")
    transaction_id = str(tx.get("transactionId") or tx.get("originalTransactionId"))[:64]
    if db.query(TindaTravelerBadge.id).filter(TindaTravelerBadge.app_store_transaction_id == transaction_id).first():
        raise HTTPException(status_code=409, detail="Cet achat App Store a déjà réglé un badge")
    badge = svc.latest_badge(db, user.id)
    if badge is None or badge.status != "APPROVED" or badge.paid_via:
        raise HTTPException(status_code=409, detail="Aucun badge validé n'attend de règlement")
    badge.paid_via = "APP_STORE"
    badge.paid_at = datetime.utcnow()
    badge.app_store_transaction_id = transaction_id
    db.commit()
    return svc.badge_json(db, badge)


# ── Vendre ses kilos (TIN-K4, K4b) ─────────────────────────────────────


class TravelerOfferBody(BaseModel):
    capacity_kg: float = Field(..., gt=0, le=200)
    #: Prix au kg, en unités mineures (centimes d'euro, ou FCFA).
    unit_price: int = Field(..., gt=0, le=10_000_000)
    deposit_point: str = Field(..., min_length=2, max_length=200)
    deposit_deadline: datetime
    arrival_point: str = Field(..., min_length=2, max_length=200)
    customs_provision: bool = False
    #: Les deux cases du formulaire (K4).
    checks: list[str] = Field(default_factory=list)
    #: Les engagements cochés (K4b) : tous sont exigés.
    commitments: list[str] = Field(default_factory=list)


@router.post("/traveler/offers")
def publish_kilos(body: TravelerOfferBody, current_user: dict = Depends(get_current_user),
                  db: Session = Depends(get_db)):
    user = svc.user_or_404(db, current_user["user_id"])
    badge = svc.active_badge(db, user.id)
    if badge is None:
        raise HTTPException(status_code=403, detail={
            "code": "badge_required",
            "message": "Pour vendre tes kilos, il te faut le badge Pokou certifié Voyageur, actif le mois de ton voyage.",
        })
    if svc.fees_due(db, user.id):
        raise HTTPException(status_code=409, detail={
            "code": "fees_due", "message": "Règle d'abord les frais de ton voyage annulé.",
        })
    missing = [c for c in rules.TRAVELER_COMMITMENTS if c not in body.commitments]
    missing += [c for c in rules.TRAVELER_OFFER_CHECKS if c not in body.checks]
    if missing:
        raise HTTPException(status_code=422, detail={
            "code": "commitments_required", "message": "Lis et accepte tous les engagements avant de publier.",
            "missing": missing,
        })
    existing = (
        db.query(TindaOffer)
        .filter(TindaOffer.badge_id == badge.id, TindaOffer.status == "OPEN")
        .first()
    )
    if existing is not None:
        raise HTTPException(status_code=409, detail="Tes kilos pour ce vol sont déjà en ligne")
    flight = badge.flight_date
    offer = TindaOffer(
        kind=rules.TRAVELER, owner_id=user.id, badge_id=badge.id, mode="PLANE",
        origin=badge.origin, destination=badge.destination,
        deposit_deadline=body.deposit_deadline, departure_date=flight, arrival_date=flight + timedelta(days=1),
        capacity=_grams(body.capacity_kg), price_unit="KG", unit_price=body.unit_price,
        currency=svc.currency_of(db, user), deposit_point=body.deposit_point.strip(),
        arrival_point=body.arrival_point.strip(),
        flight_label=f"{badge.flight_number or ''} {flight.isoformat()}".strip(),
        customs_provision=body.customs_provision, commitments_accepted_at=datetime.utcnow(),
        commitments={"commitments": sorted(set(body.commitments)), "checks": sorted(set(body.checks))},
    )
    db.add(offer)
    db.flush()
    _notify_alerts(db, offer)
    record_event(db, "analytics.events", "tinda.offer.published", {"offer_id": offer.id, "kind": offer.kind},
                 key=f"tinda-offer-{offer.id}")
    db.commit()
    return svc.offer_json(db, offer, viewer_id=user.id, with_counts=True)


def _notify_alerts(db: Session, offer: TindaOffer) -> None:
    alerts = (
        db.query(TindaAlert)
        .filter(TindaAlert.active.is_(True), TindaAlert.user_id != offer.owner_id)
        .all()
    )
    for alert in alerts:
        if alert.origin.lower() not in offer.origin.lower() and offer.origin.lower() not in alert.origin.lower():
            continue
        if alert.destination.lower() not in offer.destination.lower() \
                and offer.destination.lower() not in alert.destination.lower():
            continue
        if alert.arrive_before and offer.arrival_date and offer.arrival_date > alert.arrive_before:
            continue
        alert.last_notified_at = datetime.utcnow()
        svc.notify(db, [alert.user_id], "Un voyageur publie ton trajet",
                   f"{offer.origin} → {offer.destination}, vol du {offer.departure_date.isoformat()}.",
                   route=f"tinda/offer/{offer.id}")


@router.get("/traveler/offers")
def my_kilos(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user_id = current_user["user_id"]
    offers = (
        db.query(TindaOffer)
        .filter(TindaOffer.owner_id == user_id, TindaOffer.kind == rules.TRAVELER)
        .order_by(TindaOffer.id.desc())
        .all()
    )
    items = []
    for offer in offers:
        bookings = db.query(TindaBooking).filter(TindaBooking.offer_id == offer.id).order_by(TindaBooking.id).all()
        items.append({
            **svc.offer_json(db, offer, viewer_id=user_id, with_counts=True),
            "bookings": [svc.booking_json(db, b, viewer_id=user_id) for b in bookings],
        })
    return {"items": items}


def _owned_offer(db: Session, offer_id: int, user_id: int, kind: str) -> TindaOffer:
    offer = db.get(TindaOffer, offer_id)
    if offer is None or offer.owner_id != user_id or offer.kind != kind:
        raise HTTPException(status_code=404, detail="Offre introuvable")
    return offer


class CancelBody(BaseModel):
    reason: Optional[str] = Field(None, max_length=300)


def cancel_offer(db: Session, offer: TindaOffer, *, actor_id: Optional[int], reason: str) -> dict:
    """Le voyage n'a pas lieu : chaque expéditeur est remboursé en entier,
    Pokou ne prend rien ; un voyageur doit les frais de paiement des
    remboursements, puis il est averti, puis suspendu s'il recommence."""
    bookings = db.query(TindaBooking).filter(TindaBooking.offer_id == offer.id).all()
    traveler = offer.kind == rules.TRAVELER
    refunded = 0
    for booking in bookings:
        if booking.status in ("DELIVERED", "REFUNDED", "CANCELLED", "REFUSED"):
            continue
        if svc.refund(db, booking, reason=reason, actor_id=actor_id,
                      fees_payer_id=offer.owner_id if traveler else None):
            refunded += 1
        svc.notify(db, [booking.sender_id], "Voyage annulé",
                   f"{booking.code} ne part pas : tu es remboursé en entier.", route=f"tinda/booking/{booking.id}")
    offer.status = "CANCELLED"
    offer.cancelled_at = datetime.utcnow()
    outcome = {"refunded": refunded, "warned": False, "suspended": False}
    if traveler and any(b.status in ("REFUNDED", "CANCELLED") for b in bookings):
        record = svc.record_of(db, offer.owner_id)
        if record is None:
            record = TindaTravelerRecord(user_id=offer.owner_id, cancelled_trips=0)
            db.add(record)
        record.cancelled_trips = (record.cancelled_trips or 0) + 1
        now = datetime.utcnow()
        if record.cancelled_trips == 1:
            record.warned_at = now
            outcome["warned"] = True
        else:
            record.suspended_at = now
            record.suspended_reason = "Voyages annulés à répétition"
            db.query(TindaTravelerBadge).filter(
                TindaTravelerBadge.user_id == offer.owner_id, TindaTravelerBadge.status == "APPROVED",
            ).update({TindaTravelerBadge.status: "SUSPENDED"})
            outcome["suspended"] = True
        svc.open_incident(db, "TRIP_CANCELLED", offer_id=offer.id, reporter_id=actor_id, against_id=offer.owner_id,
                          note=reason)
    db.flush()
    return outcome


@router.post("/traveler/offers/{offer_id}/cancel")
def cancel_kilos(offer_id: int, body: CancelBody, current_user: dict = Depends(get_current_user),
                 db: Session = Depends(get_db)):
    user_id = current_user["user_id"]
    offer = _owned_offer(db, offer_id, user_id, rules.TRAVELER)
    if offer.status != "OPEN":
        raise HTTPException(status_code=409, detail="Cette offre n'est plus en cours")
    outcome = cancel_offer(db, offer, actor_id=user_id, reason=(body.reason or "Voyage annulé par le voyageur"))
    db.commit()
    return {**outcome, "offer": svc.offer_json(db, offer, viewer_id=user_id, with_counts=True)}


def _owner_booking(db: Session, booking_id: int, user_id: int, kind: str) -> tuple[TindaBooking, TindaOffer]:
    booking = db.get(TindaBooking, booking_id)
    offer = db.get(TindaOffer, booking.offer_id) if booking else None
    if booking is None or offer is None or offer.owner_id != user_id or offer.kind != kind:
        raise HTTPException(status_code=404, detail="Colis introuvable")
    return booking, offer


def find_by_code(db: Session, code: str, user_id: int, kind: str) -> TindaBooking:
    """Le code scanné (« pokou-tinda:TND-48271 » ou tapé) : seulement parmi
    les colis de ses propres offres."""
    value = code.strip().upper()
    if value.startswith("POKOU-TINDA:"):
        value = value.split(":", 1)[1]
    booking = db.query(TindaBooking).filter(TindaBooking.code == value).first()
    offer = db.get(TindaOffer, booking.offer_id) if booking else None
    if booking is None or offer is None or offer.owner_id != user_id or offer.kind != kind:
        raise HTTPException(status_code=404, detail="Code inconnu pour tes départs")
    return booking


@router.get("/traveler/bookings/by-code/{code}")
def traveler_scan(code: str, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """K5 : le voyageur scanne le code de l'acheteur, la remise s'ouvre."""
    booking = find_by_code(db, code, current_user["user_id"], rules.TRAVELER)
    return svc.booking_json(db, booking, viewer_id=current_user["user_id"])


class AcceptBody(BaseModel):
    weight_kg: float = Field(..., gt=0, le=200)
    photo_media_id: int
    seen_all: bool
    no_forbidden: bool
    goods_declared: bool = False


@router.post("/traveler/bookings/{booking_id}/accept")
def traveler_accept(booking_id: int, body: AcceptBody, current_user: dict = Depends(get_current_user),
                    db: Session = Depends(get_db)):
    """« J'accepte ce colis » (K5) : ouvert, vérifié, pesé et photographié
    devant l'expéditeur. Le montant exact part à l'expéditeur, qui paie."""
    user_id = current_user["user_id"]
    booking, offer = _owner_booking(db, booking_id, user_id, rules.TRAVELER)
    if booking.status != "RESERVED":
        raise HTTPException(status_code=409, detail="Ce colis a déjà été remis")
    if not (body.seen_all and body.no_forbidden) or (booking.goods_for_sale and not body.goods_declared):
        raise HTTPException(status_code=422, detail={
            "code": "checks_required", "message": "Coche chaque case après avoir vérifié le colis.",
        })
    _own_media(db, body.photo_media_id, user_id)
    weight = _grams(body.weight_kg)
    if svc.reserved_quantity(db, offer.id, exclude_booking=booking.id) + weight > offer.capacity:
        raise HTTPException(status_code=409, detail={
            "code": "not_enough_room", "message": "Ce poids dépasse les kilos qu'il te reste.",
        })
    booking.weight = weight
    booking.photo_media_id = body.photo_media_id
    booking.weighed_at = datetime.utcnow()
    booking.weighed_by_id = user_id
    booking.checks = {"seen_all": True, "no_forbidden": True, "goods_declared": bool(body.goods_declared)}
    booking.amount = rules.transport_amount(weight, offer.unit_price)
    booking.status = "WEIGHED"
    svc.add_event(db, booking, "WEIGHED", note=f"{svc.kg(weight)} kg", actor_id=user_id)
    svc.notify(db, [booking.sender_id], "Colis pesé", f"{booking.code} : {svc.kg(weight)} kg. Paie le poids exact dans Pokou.",
               route=f"tinda/booking/{booking.id}")
    db.commit()
    return svc.booking_json(db, booking, viewer_id=user_id)


class RefuseBody(BaseModel):
    reason: str = Field(..., min_length=3, max_length=300)


@router.post("/traveler/bookings/{booking_id}/refuse")
def traveler_refuse(booking_id: int, body: RefuseBody, current_user: dict = Depends(get_current_user),
                    db: Session = Depends(get_db)):
    user_id = current_user["user_id"]
    booking, _ = _owner_booking(db, booking_id, user_id, rules.TRAVELER)
    if booking.status not in ("RESERVED", "WEIGHED"):
        raise HTTPException(status_code=409, detail="Ce colis ne se refuse plus")
    booking.status = "REFUSED"
    booking.refusal_reason = body.reason.strip()
    svc.add_event(db, booking, "REFUSED", note=booking.refusal_reason, actor_id=user_id)
    svc.notify(db, [booking.sender_id], "Colis refusé", f"{booking.code} : {booking.refusal_reason}",
               route=f"tinda/booking/{booking.id}")
    db.commit()
    return svc.booking_json(db, booking, viewer_id=user_id)


class CodeBody(BaseModel):
    code: str = Field(..., min_length=4, max_length=12)


def deliver_with_code(db: Session, booking: TindaBooking, offer: TindaOffer, code: str, actor_id: int) -> None:
    """Le code du destinataire clôt l'envoi. Chez un voyageur, il libère le
    versement (la séquestre passe à RELEASED, la ligne de versement naît)."""
    if not booking.recipient_code or booking.status not in ("PAID", "READY", "ARRIVED", "CLEARED"):
        raise HTTPException(status_code=409, detail="Ce colis n'attend pas de code de remise")
    if booking.recipient_code_attempts >= rules.RECIPIENT_CODE_MAX_ATTEMPTS:
        raise HTTPException(status_code=429, detail="Trop d'essais : écris au support")
    if not hmac.compare_digest(booking.recipient_code, code.strip()):
        booking.recipient_code_attempts += 1
        db.commit()
        raise HTTPException(status_code=422, detail={"code": "wrong_code", "message": "Code incorrect"})
    now = datetime.utcnow()
    booking.status = "DELIVERED"
    booking.delivered_at = now
    svc.add_event(db, booking, "DELIVERED", actor_id=actor_id)
    if offer.kind == rules.TRAVELER:
        svc.release(db, booking, actor_id=actor_id)
    svc.notify(db, [booking.sender_id, booking.recipient_id], "Colis remis",
               f"{booking.code} a été remis à {booking.recipient_name}.", route=f"tinda/booking/{booking.id}")


@router.post("/traveler/bookings/{booking_id}/deliver")
def traveler_deliver(booking_id: int, body: CodeBody, current_user: dict = Depends(get_current_user),
                     db: Session = Depends(get_db)):
    """K6 : le destinataire donne son code, le voyageur est payé (versement
    préparé, exécuté depuis la console)."""
    user_id = current_user["user_id"]
    booking, offer = _owner_booking(db, booking_id, user_id, rules.TRAVELER)
    deliver_with_code(db, booking, offer, body.code, user_id)
    if not db.query(TindaBooking.id).filter(
        TindaBooking.offer_id == offer.id, TindaBooking.status.in_(("RESERVED", "WEIGHED", "CONTESTED", "PAID")),
    ).first() and offer.departure_date <= datetime.utcnow().date():
        offer.status = "CLOSED"
    db.commit()
    return svc.booking_json(db, booking, viewer_id=user_id)


class ReceiptBody(BaseModel):
    media_id: int
    amount: int = Field(..., ge=0, le=100_000_000)


@router.post("/traveler/bookings/{booking_id}/customs-receipt")
def customs_receipt(booking_id: int, body: ReceiptBody, current_user: dict = Depends(get_current_user),
                    db: Session = Depends(get_db)):
    """La quittance de la douane : la provision est reversée au voyageur
    après vérification par l'équipe (console), la différence régularisée."""
    user_id = current_user["user_id"]
    booking, _ = _owner_booking(db, booking_id, user_id, rules.TRAVELER)
    if booking.customs_status != "HELD":
        raise HTTPException(status_code=409, detail="Aucune provision de douane n'attend de quittance")
    _own_media(db, body.media_id, user_id)
    booking.customs_receipt_media_id = body.media_id
    booking.customs_receipt_amount = body.amount
    booking.customs_status = "RECEIPT"
    svc.add_event(db, booking, "CUSTOMS", note="Quittance envoyée", actor_id=user_id)
    db.commit()
    return svc.booking_json(db, booking, viewer_id=user_id)


# ── Alertes (TIN-1c) ───────────────────────────────────────────────────


class AlertBody(BaseModel):
    origin: str = Field(..., min_length=2, max_length=80)
    destination: str = Field(..., min_length=2, max_length=80)
    arrive_before: Optional[date] = None
    weight_kg: Optional[float] = Field(None, gt=0, le=200)


@router.post("/alerts")
def create_alert(body: AlertBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user_id = current_user["user_id"]
    if db.query(TindaAlert).filter(TindaAlert.user_id == user_id, TindaAlert.active.is_(True)).count() >= 10:
        raise HTTPException(status_code=409, detail="Dix alertes au plus")
    alert = TindaAlert(
        user_id=user_id, origin=body.origin.strip(), destination=body.destination.strip(),
        arrive_before=body.arrive_before, weight=_grams(body.weight_kg) if body.weight_kg else None,
    )
    db.add(alert)
    db.commit()
    return {"id": alert.id, "origin": alert.origin, "destination": alert.destination,
            "arrive_before": alert.arrive_before.isoformat() if alert.arrive_before else None}


@router.get("/alerts")
def list_alerts(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    rows = db.query(TindaAlert).filter(TindaAlert.user_id == current_user["user_id"], TindaAlert.active.is_(True)).all()
    return {"items": [{"id": a.id, "origin": a.origin, "destination": a.destination,
                       "arrive_before": a.arrive_before.isoformat() if a.arrive_before else None} for a in rows]}


@router.delete("/alerts/{alert_id}")
def delete_alert(alert_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    alert = db.get(TindaAlert, alert_id)
    if alert is None or alert.user_id != current_user["user_id"]:
        raise HTTPException(status_code=404, detail="Alerte introuvable")
    alert.active = False
    db.commit()
    return {"ok": True}
