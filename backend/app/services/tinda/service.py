"""Tinda — ce que les routes de l'appli, de l'espace Pro et de la console
partagent : l'interrupteur, le badge Voyageur, la séquestre, les
serializations.

Les règles de calcul vivent dans `rules.py` (sans base) ; ici, ce qui lit ou
écrit la base.
"""
from __future__ import annotations

import json
from datetime import date, datetime
from typing import Iterable, Optional

from fastapi import Depends, HTTPException
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.core.countries import country_config, country_of_phone
from app.core.database import get_db
from app.models import (
    AppModule, CertifiedIdentity, MarketplacePayment, TindaBooking, TindaBookingEvent, TindaCarrier, TindaIncident,
    TindaOffer, TindaPayout, TindaTravelerBadge, TindaTravelerRecord, User,
)
from app.services.settings_service import get_setting
from app.services.tinda import rules

MODULE_SLUG = "tinda"
PRO_SLUG = "tinda_pro"
SERVICE = "tinda"

#: Les colis qui comptent dans la capacité d'une offre.
ACTIVE_BOOKING = ("RESERVED", "WEIGHED", "CONTESTED", "PAID", "DEPARTED", "ARRIVED", "CLEARED", "READY", "DELIVERED")


# ── Interrupteurs ───────────────────────────────────────────────────────


def module_enabled(db: Session, slug: str) -> bool:
    """Ouvert par l'équipe (console › Modules). Fermé par défaut : la
    migration 0067 crée les lignes `tinda` et `tinda_pro` éteintes."""
    row = db.query(AppModule.is_enabled).filter(AppModule.slug == slug).first()
    return bool(row and row[0])


def require_open(db: Session, slug: str = MODULE_SLUG) -> None:
    """404 et non 403 quand c'est fermé, comme `require_module` : un refus
    distinct révélerait un service non publié. Tinda est un service, pas une
    extension à activer : aucune activation par personne n'est demandée."""
    if not module_enabled(db, MODULE_SLUG) or (slug != MODULE_SLUG and not module_enabled(db, slug)):
        raise HTTPException(status_code=404, detail="Module indisponible")


def require_tinda_open(db: Session = Depends(get_db)) -> None:
    """Dépendance de routeur : posée AVANT le contrôle d'âge, pour qu'un
    service fermé réponde 404 à tout le monde."""
    require_open(db, MODULE_SLUG)


def require_tinda_pro_open(db: Session = Depends(get_db)) -> None:
    require_open(db, PRO_SLUG)


# ── Réglages ────────────────────────────────────────────────────────────


def _json_setting(db: Session, key: str) -> Optional[dict]:
    raw = get_setting(db, key)
    if not raw:
        return None
    try:
        value = json.loads(raw)
    except ValueError:
        return None
    return value if isinstance(value, dict) else None


def fee_grid(db: Session) -> dict:
    return _json_setting(db, "tinda.payment_fees") or rules.DEFAULT_FEES


def customs_rates(db: Session) -> dict:
    return _json_setting(db, "tinda.customs_rates") or rules.DEFAULT_CUSTOMS_RATES


def launch_offer_active(db: Session) -> bool:
    """« Premier mois offert au lancement » (CGV E1) : ouvert par défaut,
    l'équipe le ferme depuis la console à la fin du lancement."""
    return (get_setting(db, "tinda.badge_launch_offer") or "1") not in ("0", "false", "False")


# ── Personnes ───────────────────────────────────────────────────────────


def user_or_404(db: Session, user_id: int) -> User:
    user = db.get(User, user_id)
    if user is None:
        raise HTTPException(status_code=404, detail="Utilisateur introuvable")
    return user


def country_of(user: Optional[User]) -> Optional[str]:
    return country_of_phone(user.phone) if user and user.phone else None


def currency_of(db: Session, user: User) -> str:
    return rules.offer_currency(country_config(db, country_of(user)).get("currency"))


def short_name(user: Optional[User]) -> str:
    """« Edem K. » : le prénom et l'initiale, comme sur les cartes."""
    if user is None:
        return ""
    name = (user.verified_name or user.full_name or "").strip()
    if not name:
        return ""
    parts = name.split()
    return parts[0] if len(parts) == 1 else f"{parts[0]} {parts[-1][0].upper()}."


def identity_status(db: Session, user_id: int) -> str:
    row = db.query(CertifiedIdentity.status).filter(CertifiedIdentity.user_id == user_id).first()
    return row[0] if row else "NONE"


def is_certified(db: Session, user_id: int) -> bool:
    from app.api.v1.certified.certified import is_certified as certified_now

    return certified_now(db, user_id)


# ── Voyageurs : badge, dossier, frais dus ──────────────────────────────


def record_of(db: Session, user_id: int) -> Optional[TindaTravelerRecord]:
    return db.query(TindaTravelerRecord).filter(TindaTravelerRecord.user_id == user_id).first()


def is_suspended(db: Session, user_id: int) -> bool:
    record = record_of(db, user_id)
    return bool(record and record.suspended_at)


def fees_due(db: Session, user_id: int) -> list[TindaPayout]:
    """Les frais de paiement des remboursements d'un voyage annulé, à régler
    avant le prochain voyage (CGV E3)."""
    return (
        db.query(TindaPayout)
        .filter(TindaPayout.user_id == user_id, TindaPayout.kind == "FEES_DUE", TindaPayout.status == "DUE")
        .all()
    )


def current_month(today: Optional[date] = None) -> str:
    return rules.badge_month(today or datetime.utcnow().date())


def latest_badge(db: Session, user_id: int) -> Optional[TindaTravelerBadge]:
    return (
        db.query(TindaTravelerBadge)
        .filter(TindaTravelerBadge.user_id == user_id)
        .order_by(TindaTravelerBadge.id.desc())
        .first()
    )


def badge_is_active(db: Session, badge: Optional[TindaTravelerBadge], today: Optional[date] = None) -> bool:
    """Actif : billet validé, mois réglé (ou offert), c'est le mois du vol,
    et le voyageur n'est pas suspendu."""
    return bool(
        badge is not None
        and badge.status == "APPROVED"
        and badge.paid_via
        and badge.month == current_month(today)
        and not is_suspended(db, badge.user_id)
    )


def active_badge(db: Session, user_id: int, today: Optional[date] = None) -> Optional[TindaTravelerBadge]:
    month = current_month(today)
    badges = (
        db.query(TindaTravelerBadge)
        .filter(TindaTravelerBadge.user_id == user_id, TindaTravelerBadge.month == month,
                TindaTravelerBadge.status == "APPROVED")
        .order_by(TindaTravelerBadge.id.desc())
        .all()
    )
    return next((b for b in badges if badge_is_active(db, b, today)), None)


def badge_json(db: Session, badge: Optional[TindaTravelerBadge]) -> Optional[dict]:
    if badge is None:
        return None
    return {
        "id": badge.id,
        "status": badge.status,
        "active": badge_is_active(db, badge),
        "awaiting_payment": badge.status == "APPROVED" and not badge.paid_via,
        "paid_via": badge.paid_via,
        "passenger_name": badge.passenger_name,
        "flight_number": badge.flight_number,
        "origin": badge.origin,
        "destination": badge.destination,
        "flight_date": badge.flight_date.isoformat(),
        "month": badge.month,
        "review_note": badge.review_note if badge.status == "REJECTED" else None,
        "submitted_at": badge.submitted_at.isoformat(),
    }


# ── Transporteurs ──────────────────────────────────────────────────────


def carrier_of(db: Session, user_id: int) -> Optional[TindaCarrier]:
    return db.query(TindaCarrier).filter(TindaCarrier.user_id == user_id).first()


def carrier_json(carrier: Optional[TindaCarrier]) -> Optional[dict]:
    if carrier is None:
        return None
    return {
        "id": carrier.id,
        "company_name": carrier.company_name,
        "status": carrier.status,
        "documents_note": carrier.documents_note,
        "sales_rep_name": carrier.sales_rep_name,
        "lines": carrier.lines or [],
        "deposit_point": carrier.deposit_point,
        "arrival_agency": carrier.arrival_agency,
        "opened": carrier.opened_at is not None,
        "trial_until": carrier.trial_until.isoformat() if carrier.trial_until else None,
    }


# ── Offres et colis ────────────────────────────────────────────────────


def reserved_quantity(db: Session, offer_id: int, exclude_booking: Optional[int] = None) -> int:
    """Ce qui est réservé sur une offre : le poids pesé quand il l'est,
    l'estimation sinon."""
    query = db.query(TindaBooking).filter(TindaBooking.offer_id == offer_id, TindaBooking.status.in_(ACTIVE_BOOKING))
    if exclude_booking:
        query = query.filter(TindaBooking.id != exclude_booking)
    total = 0
    for booking in query.all():
        total += booking.volume if booking.volume else (booking.weight or booking.estimated_weight or 0)
    return total


def owner_rating(db: Session, owner_id: int) -> tuple[Optional[float], int]:
    row = (
        db.query(func.avg(TindaBooking.rating), func.count(TindaBooking.rating))
        .join(TindaOffer, TindaOffer.id == TindaBooking.offer_id)
        .filter(TindaOffer.owner_id == owner_id, TindaBooking.rating.isnot(None))
        .first()
    )
    if not row or not row[1]:
        return None, 0
    return round(float(row[0]), 1), int(row[1])


def trips_count(db: Session, owner_id: int) -> int:
    return (
        db.query(func.count(TindaOffer.id))
        .filter(TindaOffer.owner_id == owner_id, TindaOffer.kind == rules.TRAVELER, TindaOffer.status != "CANCELLED")
        .scalar()
        or 0
    )


def unique_code(db: Session, kind: str) -> str:
    for _ in range(20):
        code = rules.booking_code(kind)
        if not db.query(TindaBooking.id).filter(TindaBooking.code == code).first():
            return code
    raise HTTPException(status_code=503, detail="Réessaie dans un instant")


def kg(grams: Optional[int]) -> Optional[float]:
    return None if grams is None else round(grams / 1000, 1)


def offer_json(db: Session, offer: TindaOffer, *, viewer_id: Optional[int] = None, with_counts: bool = False) -> dict:
    owner = db.get(User, offer.owner_id)
    carrier = db.get(TindaCarrier, offer.carrier_id) if offer.carrier_id else None
    rating, reviews = owner_rating(db, offer.owner_id)
    reserved = reserved_quantity(db, offer.id)
    data = {
        "id": offer.id,
        "kind": offer.kind,
        "mode": offer.mode,
        "origin": offer.origin,
        "destination": offer.destination,
        "owner_id": offer.owner_id,
        "owner_name": carrier.company_name if carrier else short_name(owner),
        "verified": True,
        "rating": rating,
        "reviews": reviews,
        "trips": trips_count(db, offer.owner_id) if offer.kind == rules.TRAVELER else None,
        "deposit_deadline": offer.deposit_deadline.isoformat() if offer.deposit_deadline else None,
        "departure_date": offer.departure_date.isoformat(),
        "arrival_date": offer.arrival_date.isoformat() if offer.arrival_date else None,
        "price_unit": offer.price_unit,
        "unit_price": offer.unit_price,
        "currency": offer.currency,
        "capacity": offer.capacity,
        "available": max(offer.capacity - reserved, 0),
        "capacity_kg": kg(offer.capacity) if offer.price_unit == "KG" else None,
        "available_kg": kg(max(offer.capacity - reserved, 0)) if offer.price_unit == "KG" else None,
        "deposit_point": offer.deposit_point,
        "arrival_point": offer.arrival_point,
        "flight_label": offer.flight_label,
        "customs_provision": bool(offer.customs_provision),
        "value_cap": rules.traveler_value_cap(offer.currency) if offer.kind == rules.TRAVELER else None,
        "status": offer.status,
        "last_message": offer.last_message,
        "mine": viewer_id == offer.owner_id,
    }
    if with_counts:
        bookings = db.query(TindaBooking).filter(TindaBooking.offer_id == offer.id).all()
        data["counts"] = {
            "bookings": sum(1 for b in bookings if b.status in ACTIVE_BOOKING),
            "deposited": sum(1 for b in bookings if b.weighed_at is not None and b.status in ACTIVE_BOOKING),
            "paid": sum(1 for b in bookings if b.paid_at is not None and b.status not in ("REFUNDED",)),
            "to_deposit": sum(1 for b in bookings if b.status == "RESERVED"),
            "to_pay": sum(1 for b in bookings if b.status in ("WEIGHED", "CONTESTED")),
        }
        data["reserved"] = reserved
        data["reserved_kg"] = kg(reserved) if offer.price_unit == "KG" else None
    return data


def events_of(db: Session, booking_id: int) -> list[dict]:
    rows = (
        db.query(TindaBookingEvent)
        .filter(TindaBookingEvent.booking_id == booking_id)
        .order_by(TindaBookingEvent.at, TindaBookingEvent.id)
        .all()
    )
    return [{"status": e.status, "note": e.note, "at": e.at.isoformat()} for e in rows]


def booking_json(db: Session, booking: TindaBooking, *, viewer_id: Optional[int] = None) -> dict:
    offer = db.get(TindaOffer, booking.offer_id)
    sender = db.get(User, booking.sender_id)
    is_sender = viewer_id == booking.sender_id
    is_recipient = viewer_id is not None and viewer_id == booking.recipient_id
    is_owner = offer is not None and viewer_id == offer.owner_id
    show_code = booking.recipient_code and (is_sender or is_recipient) and booking.status not in ("DELIVERED",)
    data = {
        "id": booking.id,
        "code": booking.code,
        "status": booking.status,
        "offer": offer_json(db, offer, viewer_id=viewer_id) if offer else None,
        "sender_id": booking.sender_id,
        "sender_name": short_name(sender),
        "recipient_id": booking.recipient_id,
        "recipient_name": booking.recipient_name,
        "estimated_weight_kg": kg(booking.estimated_weight),
        "content": booking.content,
        "declared_value": booking.declared_value,
        "goods_for_sale": bool(booking.goods_for_sale),
        "goods_category": booking.goods_category,
        "customs_provision": booking.customs_provision,
        "customs_status": booking.customs_status,
        "arrival_option": booking.arrival_option,
        "weight_kg": kg(booking.weight),
        "volumetric_weight_kg": kg(booking.volumetric_weight),
        "volume_m3": None if booking.volume is None else round(booking.volume / 1_000_000, 3),
        "photo_media_id": booking.photo_media_id if (is_sender or is_owner) else None,
        "weighed_at": booking.weighed_at.isoformat() if booking.weighed_at else None,
        "checks": booking.checks or {},
        "amount": booking.amount,
        "total_to_pay": (booking.amount or 0) + (booking.customs_provision or 0) if booking.amount is not None else None,
        "currency": booking.currency,
        "paid_at": booking.paid_at.isoformat() if booking.paid_at else None,
        "payment_method": booking.payment_method,
        "escrow_status": booking.escrow_status,
        "recipient_code": booking.recipient_code if show_code else None,
        "delivered_at": booking.delivered_at.isoformat() if booking.delivered_at else None,
        "refusal_reason": booking.refusal_reason,
        "contest_reason": booking.contest_reason,
        "rating": booking.rating,
        "owner_rating": booking.owner_rating,
        "role": "sender" if is_sender else "recipient" if is_recipient else "owner" if is_owner else None,
        "events": events_of(db, booking.id),
        "created_at": booking.created_at.isoformat(),
    }
    # Le décompte du versement : à celui qui est payé, et à l'équipe.
    if is_owner and booking.amount is not None:
        owner = db.get(User, offer.owner_id)
        preview = settlement_for(db, booking, offer, owner)
        data["settlement"] = {
            "commission": booking.commission if booking.commission is not None else preview.commission,
            "commission_vat": booking.commission_vat if booking.commission_vat is not None else preview.commission_vat,
            "payment_fee": booking.payment_fee if booking.payment_fee is not None else preview.payment_fee,
            "net": booking.net_amount if booking.net_amount is not None else preview.net,
            "final": booking.net_amount is not None,
        }
    return data


def add_event(db: Session, booking: TindaBooking, status: str, *, note: Optional[str] = None,
              actor_id: Optional[int] = None) -> None:
    db.add(TindaBookingEvent(booking_id=booking.id, status=status, note=note, actor_id=actor_id))


def notify(db: Session, user_ids: Iterable[Optional[int]], title: str, body: str, route: Optional[str] = None) -> None:
    from app.services.notifications.inbox import notify as inbox_notify

    inbox_notify(db, [u for u in user_ids if u], service=SERVICE, title=title, body=body, route=route)


# ── Séquestre ──────────────────────────────────────────────────────────


def settlement_for(db: Session, booking: TindaBooking, offer: TindaOffer, owner: Optional[User]) -> rules.Settlement:
    return rules.settle(
        booking.amount or 0, booking.currency, kind=offer.kind, method=booking.payment_method,
        owner_country=country_of(owner), fees=fee_grid(db),
    )


def release(db: Session, booking: TindaBooking, *, actor_id: Optional[int] = None) -> Optional[TindaPayout]:
    """Libère la séquestre : départ du colis (transporteur) ou code du
    destinataire (voyageur). Le versement devient une ligne `DUE`, exécutée
    depuis la console."""
    if booking.escrow_status != "HELD":
        return None
    offer = db.get(TindaOffer, booking.offer_id)
    owner = db.get(User, offer.owner_id)
    settlement = settlement_for(db, booking, offer, owner)
    booking.commission = settlement.commission
    booking.commission_vat = settlement.commission_vat
    booking.payment_fee = settlement.payment_fee
    booking.net_amount = settlement.net
    booking.escrow_status = "RELEASED"
    booking.released_at = datetime.utcnow()
    payout = TindaPayout(
        booking_id=booking.id, offer_id=offer.id, kind=offer.kind, user_id=offer.owner_id,
        amount=settlement.net, currency=booking.currency,
        note=f"{booking.code} : {settlement.amount} − commission {settlement.commission}"
             f" − TVA {settlement.commission_vat} − frais {settlement.payment_fee}",
    )
    db.add(payout)
    db.flush()
    return payout


def refund(db: Session, booking: TindaBooking, *, reason: str, actor_id: Optional[int] = None,
           fees_payer_id: Optional[int] = None) -> Optional[TindaPayout]:
    """Remboursement intégral de l'expéditeur (transport et provision) ;
    Pokou ne prend rien. `fees_payer_id` : le voyageur qui doit les frais de
    paiement du remboursement (voyage annulé, CGV E3)."""
    if booking.escrow_status not in ("HELD",):
        if booking.status in ("RESERVED", "WEIGHED", "CONTESTED"):
            booking.status = "CANCELLED"
            add_event(db, booking, "CANCELLED", note=reason[:300], actor_id=actor_id)
        return None
    total = (booking.amount or 0) + (booking.customs_provision or 0)
    booking.status = "REFUNDED"
    booking.escrow_status = "REFUNDED"
    booking.commission = 0
    booking.commission_vat = 0
    booking.net_amount = 0
    if booking.customs_status == "HELD":
        booking.customs_status = "SETTLED"
    add_event(db, booking, "REFUNDED", note=reason[:300], actor_id=actor_id)
    payout = TindaPayout(
        booking_id=booking.id, offer_id=booking.offer_id, kind="REFUND", user_id=booking.sender_id,
        amount=total, currency=booking.currency, note=reason[:300],
    )
    db.add(payout)
    if fees_payer_id:
        fee = rules.payment_fee(total, booking.currency, booking.payment_method, fee_grid(db))
        if fee:
            db.add(TindaPayout(
                booking_id=booking.id, offer_id=booking.offer_id, kind="FEES_DUE", user_id=fees_payer_id,
                amount=fee, currency=booking.currency,
                note=f"Frais de paiement du remboursement de {booking.code}",
            ))
    db.flush()
    return payout


def payout_json(db: Session, payout: TindaPayout) -> dict:
    user = db.get(User, payout.user_id) if payout.user_id else None
    booking = db.get(TindaBooking, payout.booking_id) if payout.booking_id else None
    done_by = db.get(User, payout.done_by_id) if payout.done_by_id else None
    return {
        "id": payout.id,
        "kind": payout.kind,
        "booking_id": payout.booking_id,
        "booking_code": booking.code if booking else None,
        "offer_id": payout.offer_id,
        "user_id": payout.user_id,
        "user_name": (user.full_name if user else None),
        "phone": user.phone if user else None,
        "amount": payout.amount,
        "currency": payout.currency,
        "status": payout.status,
        "reference": payout.reference,
        "note": payout.note,
        "created_at": payout.created_at.isoformat(),
        "done_at": payout.done_at.isoformat() if payout.done_at else None,
        "done_by": (done_by.full_name or done_by.email) if done_by else None,
    }


def open_incident(db: Session, kind: str, *, booking: Optional[TindaBooking] = None, offer_id: Optional[int] = None,
                  reporter_id: Optional[int] = None, against_id: Optional[int] = None,
                  note: Optional[str] = None) -> TindaIncident:
    incident = TindaIncident(
        kind=kind, booking_id=booking.id if booking else None,
        offer_id=offer_id or (booking.offer_id if booking else None),
        reporter_id=reporter_id, against_id=against_id, note=note,
    )
    db.add(incident)
    db.flush()
    return incident


def payment_of(db: Session, booking: TindaBooking) -> Optional[MarketplacePayment]:
    return db.get(MarketplacePayment, booking.payment_id) if booking.payment_id else None
