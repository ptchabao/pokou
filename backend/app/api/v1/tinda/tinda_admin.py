"""Tinda — la console : module, badges Voyageur, transporteurs Tinda Pro,
offres, réservations, pesées et photos, séquestres et versements,
provisions de douane, incidents et suspensions.

Permissions : `tinda.view` (voir) et `tinda.manage` (décider, verser,
rembourser). Chaque geste part au journal d'audit.
"""
from __future__ import annotations

from datetime import datetime, timedelta
from typing import Optional

from fastapi import APIRouter, Depends, HTTPException, Query
from pydantic import BaseModel, Field
from sqlalchemy import func, or_
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.permissions import require_permission_claims
from app.models import (
    AppModule, AuditLog, MarketplacePayment, TindaBooking, TindaCarrier, TindaIncident, TindaOffer, TindaPayout,
    TindaTravelerBadge, TindaTravelerRecord, User,
)
from app.services.settings_service import set_setting
from app.services.tinda import rules
from app.services.tinda import service as svc
from app.utils.phone import normalize_e164

router = APIRouter(prefix="/admin/tinda", tags=["Admin Tinda"])

VIEW = "tinda.view"
MANAGE = "tinda.manage"
#: Tinda Pro : 3 mois offerts (décision du 17 déc.).
PRO_TRIAL_DAYS = 90


def _audit(db: Session, actor_id: int, action: str, entity_type: str, entity_id: Optional[int], changes: dict) -> None:
    db.add(AuditLog(user_id=actor_id, action=action, entity_type=entity_type, entity_id=entity_id, changes=changes))


def _person(db: Session, user_id: Optional[int]) -> dict:
    user = db.get(User, user_id) if user_id else None
    return {"id": user_id, "name": user.full_name if user else None, "phone": user.phone if user else None}


# ── Vue d'ensemble et module ───────────────────────────────────────────


@router.get("/overview")
def overview(current_user: dict = Depends(require_permission_claims(VIEW)), db: Session = Depends(get_db)):
    modules = {m.slug: bool(m.is_enabled) for m in db.query(AppModule).filter(
        AppModule.slug.in_((svc.MODULE_SLUG, svc.PRO_SLUG))).all()}
    held = (
        db.query(TindaBooking.currency, func.sum(TindaBooking.amount + TindaBooking.customs_provision))
        .filter(TindaBooking.escrow_status == "HELD")
        .group_by(TindaBooking.currency)
        .all()
    )
    due = (
        db.query(TindaPayout.currency, func.count(TindaPayout.id), func.sum(TindaPayout.amount))
        .filter(TindaPayout.status == "DUE", ~TindaPayout.kind.in_(("FEES_DUE", "CUSTOMS_DUE")))
        .group_by(TindaPayout.currency)
        .all()
    )
    return {
        "modules": {"tinda": modules.get(svc.MODULE_SLUG, False), "tinda_pro": modules.get(svc.PRO_SLUG, False)},
        "badge_launch_offer": svc.launch_offer_active(db),
        "counts": {
            "badges_pending": db.query(TindaTravelerBadge).filter(TindaTravelerBadge.status == "PENDING").count(),
            "carriers_active": db.query(TindaCarrier).filter(TindaCarrier.status == "ACTIVE").count(),
            "offers_open": db.query(TindaOffer).filter(TindaOffer.status == "OPEN").count(),
            "bookings": db.query(TindaBooking).count(),
            "contested": db.query(TindaBooking).filter(TindaBooking.status == "CONTESTED").count(),
            "incidents_open": db.query(TindaIncident).filter(TindaIncident.status == "OPEN").count(),
            "customs_receipts": db.query(TindaBooking).filter(TindaBooking.customs_status == "RECEIPT").count(),
            "travelers_suspended": db.query(TindaTravelerRecord).filter(
                TindaTravelerRecord.suspended_at.isnot(None)).count(),
        },
        "held": [{"currency": c, "amount": int(a or 0)} for c, a in held],
        "payouts_due": [{"currency": c, "count": n, "amount": int(a or 0)} for c, n, a in due],
    }


class SettingsBody(BaseModel):
    badge_launch_offer: Optional[bool] = None


@router.post("/settings")
def update_settings(body: SettingsBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                    db: Session = Depends(get_db)):
    if body.badge_launch_offer is not None:
        set_setting(db, "tinda.badge_launch_offer", "1" if body.badge_launch_offer else "0",
                    updated_by_admin_id=current_user["user_id"])
        _audit(db, current_user["user_id"], "tinda_settings", "system_setting", None,
               {"badge_launch_offer": body.badge_launch_offer})
    db.commit()
    return {"badge_launch_offer": svc.launch_offer_active(db)}


# ── Badges Voyageur : pièce et billet ─────────────────────────────────


def _badge_row(db: Session, badge: TindaTravelerBadge) -> dict:
    user = db.get(User, badge.user_id)
    from app.models import CertifiedIdentity

    identity = db.query(CertifiedIdentity).filter(CertifiedIdentity.user_id == badge.user_id).first()
    return {
        **(svc.badge_json(db, badge) or {}),
        "user_id": badge.user_id,
        "phone": user.phone if user else None,
        "profile_name": user.full_name if user else None,
        "verified_name": user.verified_name if user else None,
        "identity_status": identity.status if identity else "NONE",
        "identity_id": identity.id if identity else None,
        "identity_front_media_id": identity.front_media_id if identity else None,
        "ticket_media_id": badge.ticket_media_id,
        "certified": svc.is_certified(db, badge.user_id),
        "review_note": badge.review_note,
        "reviewed_at": badge.reviewed_at.isoformat() if badge.reviewed_at else None,
    }


@router.get("/badges")
def badges(status: str = Query("PENDING", max_length=12), current_user: dict = Depends(require_permission_claims(VIEW)),
           db: Session = Depends(get_db)):
    query = db.query(TindaTravelerBadge)
    if status != "all":
        query = query.filter(TindaTravelerBadge.status == status.upper())
    rows = query.order_by(TindaTravelerBadge.submitted_at.desc()).limit(200).all()
    return {"items": [_badge_row(db, b) for b in rows]}


class BadgeReviewBody(BaseModel):
    decision: str = Field(..., pattern="^(APPROVE|REJECT)$")
    note: Optional[str] = Field(None, max_length=500)


def _open_badge_payment(db: Session, badge: TindaTravelerBadge, user: User) -> Optional[MarketplacePayment]:
    """Un achat EN ATTENTE sur pokou.app (Mon compte › achats en attente) :
    l'appli n'en montre que le statut, sans prix ni lien (BM-15)."""
    from app.api.v1.tinda.tinda import BADGE_PAYMENT_KIND, BADGE_PRICE
    from app.services.payments import checkout

    currency = svc.currency_of(db, user)
    price = BADGE_PRICE.get(currency, BADGE_PRICE["EUR"])
    vat = rules.vat_rate_for(svc.country_of(user), kind=rules.TRAVELER)
    total = rules._round(rules.Decimal(price) * (1 + vat))
    payment = MarketplacePayment(
        user_id=user.id, kind=BADGE_PAYMENT_KIND, amount=rules.to_fcfa(total, currency), currency="XOF",
        status="PENDING",
        metadata_json={"badge_id": badge.id, "checkout_label": f"Badge Pokou certifié Voyageur · {badge.month}",
                       "price_minor": total, "currency_minor": currency},
    )
    db.add(payment)
    db.flush()
    payment.provider = "web"
    payment.provider_reference = f"web-payment-{payment.id}"
    payment.payment_url = checkout.page_url(checkout.issue_token(db, payment))
    db.flush()
    return payment


@router.post("/badges/{badge_id}/review")
def review_badge(badge_id: int, body: BadgeReviewBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                 db: Session = Depends(get_db)):
    """Valider le billet (et vérifier que la pièce l'est). Premier badge
    offert au lancement ; sinon, le mois se règle sur pokou.app ou, sur
    iPhone, par l'App Store."""
    badge = db.get(TindaTravelerBadge, badge_id)
    if badge is None or badge.status != "PENDING":
        raise HTTPException(status_code=404, detail="Billet en attente introuvable")
    user = svc.user_or_404(db, badge.user_id)
    note = (body.note or "").strip() or None
    if body.decision == "REJECT" and not note:
        raise HTTPException(status_code=422, detail="Dis au voyageur ce qui ne va pas (billet illisible, nom différent…)")
    if body.decision == "APPROVE" and svc.identity_status(db, user.id) != "APPROVED" \
            and not svc.is_certified(db, user.id):
        raise HTTPException(status_code=409, detail="Valide d'abord la pièce d'identité (Pokou certifié › Pièces)")
    now = datetime.utcnow()
    badge.status = "APPROVED" if body.decision == "APPROVE" else "REJECTED"
    badge.review_note = note
    badge.reviewed_at = now
    badge.reviewer_id = current_user["user_id"]
    if badge.status == "APPROVED":
        first = not db.query(TindaTravelerBadge.id).filter(
            TindaTravelerBadge.user_id == user.id, TindaTravelerBadge.paid_via.isnot(None)).first()
        if first and svc.launch_offer_active(db):
            badge.paid_via = "LAUNCH_OFFER"
            badge.paid_at = now
            message = "Ton billet est vérifié : ton badge Pokou certifié Voyageur s'active le mois de ton voyage."
        else:
            payment = _open_badge_payment(db, badge, user)
            badge.payment_id = payment.id if payment else None
            message = "Ton billet est vérifié. Ton badge s'active dès que le mois du voyage est réglé."
    else:
        message = f"Ton billet n'a pas pu être vérifié : {note}"
    _audit(db, current_user["user_id"], "tinda_badge_review", "tinda_badge", badge.id,
           {"decision": body.decision, "note": note, "paid_via": badge.paid_via})
    svc.notify(db, [badge.user_id], "Badge Voyageur", message, route="tinda/badge")
    db.commit()
    return _badge_row(db, badge)


@router.post("/badges/{badge_id}/mark-paid")
def mark_badge_paid(badge_id: int, current_user: dict = Depends(require_permission_claims(MANAGE)),
                    db: Session = Depends(get_db)):
    """Le voyageur a réglé auprès de l'équipe (commercial, guichet)."""
    badge = db.get(TindaTravelerBadge, badge_id)
    if badge is None or badge.status != "APPROVED" or badge.paid_via:
        raise HTTPException(status_code=409, detail="Ce badge n'attend pas de règlement")
    badge.paid_via = "CONSOLE"
    badge.paid_at = datetime.utcnow()
    _audit(db, current_user["user_id"], "tinda_badge_paid", "tinda_badge", badge.id, {"paid_via": "CONSOLE"})
    db.commit()
    return _badge_row(db, badge)


# ── Transporteurs Tinda Pro ───────────────────────────────────────────


def _carrier_row(db: Session, carrier: TindaCarrier) -> dict:
    offers = db.query(TindaOffer).filter(TindaOffer.carrier_id == carrier.id).count()
    return {
        **(svc.carrier_json(carrier) or {}),
        "user": _person(db, carrier.user_id),
        "country": carrier.country,
        "paid_until": carrier.paid_until.isoformat() if carrier.paid_until else None,
        "activated_at": carrier.activated_at.isoformat() if carrier.activated_at else None,
        "opened_at": carrier.opened_at.isoformat() if carrier.opened_at else None,
        "suspended_reason": carrier.suspended_reason,
        "departures": offers,
    }


@router.get("/carriers")
def carriers(current_user: dict = Depends(require_permission_claims(VIEW)), db: Session = Depends(get_db)):
    rows = db.query(TindaCarrier).order_by(TindaCarrier.created_at.desc()).all()
    return {"items": [_carrier_row(db, c) for c in rows]}


class CarrierBody(BaseModel):
    phone: str = Field(..., max_length=32)
    company_name: str = Field(..., min_length=2, max_length=160)
    documents_note: str = Field(..., min_length=3, max_length=300)
    sales_rep_name: Optional[str] = Field(None, max_length=80)
    lines: list[str] = Field(default_factory=list, max_length=20)
    deposit_point: Optional[str] = Field(None, max_length=200)
    arrival_agency: Optional[str] = Field(None, max_length=200)


@router.post("/carriers")
def activate_carrier(body: CarrierBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                     db: Session = Depends(get_db)):
    """Ouvrir l'espace Tinda Pro d'une société, après que le commercial a vu
    l'immatriculation, l'assurance et le contrat signé. Le compte valide
    ensuite l'ouverture avec lui dans l'appli (TIN-P1)."""
    phone = normalize_e164(body.phone)
    user = db.query(User).filter(User.phone == phone).first() if phone else None
    if user is None:
        raise HTTPException(status_code=404, detail="Aucun compte Pokou à ce numéro")
    if svc.carrier_of(db, user.id):
        raise HTTPException(status_code=409, detail="Ce compte a déjà un espace Tinda Pro")
    now = datetime.utcnow()
    carrier = TindaCarrier(
        user_id=user.id, company_name=body.company_name.strip(), documents_note=body.documents_note.strip(),
        sales_rep_name=(body.sales_rep_name or "").strip() or None,
        lines=[line.strip() for line in body.lines if line.strip()] or None,
        deposit_point=body.deposit_point, arrival_agency=body.arrival_agency, status="PENDING_OPENING",
        country=svc.country_of(user), trial_until=now + timedelta(days=PRO_TRIAL_DAYS),
        activated_by_id=current_user["user_id"], activated_at=now,
    )
    db.add(carrier)
    db.flush()
    _audit(db, current_user["user_id"], "tinda_carrier_activate", "tinda_carrier", carrier.id,
           {"company": carrier.company_name, "user_id": user.id})
    svc.notify(db, [user.id], "Espace Tinda Pro", "Votre espace Tinda Pro est prêt : validez l'ouverture avec votre commercial.",
               route="tinda/pro")
    db.commit()
    return _carrier_row(db, carrier)


class ReasonBody(BaseModel):
    reason: str = Field(..., min_length=3, max_length=300)


@router.post("/carriers/{carrier_id}/suspend")
def suspend_carrier(carrier_id: int, body: ReasonBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                    db: Session = Depends(get_db)):
    carrier = db.get(TindaCarrier, carrier_id)
    if carrier is None:
        raise HTTPException(status_code=404, detail="Transporteur introuvable")
    carrier.status = "SUSPENDED"
    carrier.suspended_reason = body.reason.strip()
    db.query(TindaOffer).filter(TindaOffer.carrier_id == carrier.id, TindaOffer.status == "OPEN").update(
        {TindaOffer.hidden_by_team: True})
    _audit(db, current_user["user_id"], "tinda_carrier_suspend", "tinda_carrier", carrier.id, {"reason": body.reason})
    db.commit()
    return _carrier_row(db, carrier)


@router.post("/carriers/{carrier_id}/reactivate")
def reactivate_carrier(carrier_id: int, current_user: dict = Depends(require_permission_claims(MANAGE)),
                       db: Session = Depends(get_db)):
    carrier = db.get(TindaCarrier, carrier_id)
    if carrier is None:
        raise HTTPException(status_code=404, detail="Transporteur introuvable")
    carrier.status = "ACTIVE" if carrier.opened_at else "PENDING_OPENING"
    carrier.suspended_reason = None
    db.query(TindaOffer).filter(TindaOffer.carrier_id == carrier.id, TindaOffer.status == "OPEN").update(
        {TindaOffer.hidden_by_team: False})
    _audit(db, current_user["user_id"], "tinda_carrier_reactivate", "tinda_carrier", carrier.id, {})
    db.commit()
    return _carrier_row(db, carrier)


class PaidUntilBody(BaseModel):
    paid_until: datetime


@router.post("/carriers/{carrier_id}/paid-until")
def carrier_paid_until(carrier_id: int, body: PaidUntilBody,
                       current_user: dict = Depends(require_permission_claims(MANAGE)), db: Session = Depends(get_db)):
    """L'abonnement Tinda Pro réglé au commercial (facture PayDunya) : la
    date de fin de la période réglée."""
    carrier = db.get(TindaCarrier, carrier_id)
    if carrier is None:
        raise HTTPException(status_code=404, detail="Transporteur introuvable")
    carrier.paid_until = body.paid_until
    _audit(db, current_user["user_id"], "tinda_carrier_paid_until", "tinda_carrier", carrier.id,
           {"paid_until": body.paid_until.isoformat()})
    db.commit()
    return _carrier_row(db, carrier)


# ── Offres ────────────────────────────────────────────────────────────


@router.get("/offers")
def offers(status: str = Query("all", max_length=10), kind: Optional[str] = Query(None, max_length=10),
           current_user: dict = Depends(require_permission_claims(VIEW)), db: Session = Depends(get_db)):
    query = db.query(TindaOffer)
    if status != "all":
        query = query.filter(TindaOffer.status == status.upper())
    if kind:
        query = query.filter(TindaOffer.kind == kind.upper())
    rows = query.order_by(TindaOffer.created_at.desc()).limit(300).all()
    return {"items": [{**svc.offer_json(db, o, with_counts=True), "hidden_by_team": bool(o.hidden_by_team),
                       "owner": _person(db, o.owner_id),
                       "commitments_accepted_at": o.commitments_accepted_at.isoformat() if o.commitments_accepted_at else None}
                      for o in rows]}


class HideBody(BaseModel):
    hidden: bool
    reason: Optional[str] = Field(None, max_length=300)


@router.post("/offers/{offer_id}/hide")
def hide_offer(offer_id: int, body: HideBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
               db: Session = Depends(get_db)):
    offer = db.get(TindaOffer, offer_id)
    if offer is None:
        raise HTTPException(status_code=404, detail="Offre introuvable")
    offer.hidden_by_team = body.hidden
    _audit(db, current_user["user_id"], "tinda_offer_hide", "tinda_offer", offer.id,
           {"hidden": body.hidden, "reason": body.reason})
    db.commit()
    return {"id": offer.id, "hidden_by_team": offer.hidden_by_team}


@router.post("/offers/{offer_id}/cancel")
def cancel_offer_admin(offer_id: int, body: ReasonBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                       db: Session = Depends(get_db)):
    """Le voyage n'a pas lieu et le voyageur ne l'a pas dit : l'équipe
    l'annule pour lui (mêmes conséquences, CGV E3)."""
    from app.api.v1.tinda.tinda import cancel_offer

    offer = db.get(TindaOffer, offer_id)
    if offer is None or offer.status in ("CANCELLED", "CLOSED"):
        raise HTTPException(status_code=404, detail="Offre en cours introuvable")
    outcome = cancel_offer(db, offer, actor_id=current_user["user_id"], reason=body.reason)
    _audit(db, current_user["user_id"], "tinda_offer_cancel", "tinda_offer", offer.id, {"reason": body.reason, **outcome})
    db.commit()
    return outcome


# ── Réservations, pesées, photos ──────────────────────────────────────


def _booking_row(db: Session, booking: TindaBooking, *, detail: bool = False) -> dict:
    offer = db.get(TindaOffer, booking.offer_id)
    data = svc.booking_json(db, booking, viewer_id=offer.owner_id if offer else None)
    data["photo_media_id"] = booking.photo_media_id
    data["recipient_code"] = None
    data["sender"] = _person(db, booking.sender_id)
    data["owner"] = _person(db, offer.owner_id) if offer else None
    data["recipient_phone"] = booking.recipient_phone
    data["customs_receipt_media_id"] = booking.customs_receipt_media_id
    data["customs_receipt_amount"] = booking.customs_receipt_amount
    payment = svc.payment_of(db, booking)
    data["payment"] = {"id": payment.id, "status": payment.status, "provider": payment.provider,
                       "amount_fcfa": payment.amount} if payment else None
    if detail:
        payouts = db.query(TindaPayout).filter(TindaPayout.booking_id == booking.id).order_by(TindaPayout.id).all()
        data["payouts"] = [svc.payout_json(db, p) for p in payouts]
        incidents = db.query(TindaIncident).filter(TindaIncident.booking_id == booking.id).all()
        data["incidents"] = [_incident_row(db, i) for i in incidents]
    return data


@router.get("/bookings")
def bookings(status: str = Query("all", max_length=10), escrow: Optional[str] = Query(None, max_length=10),
             customs: Optional[str] = Query(None, max_length=8), q: Optional[str] = Query(None, max_length=40),
             current_user: dict = Depends(require_permission_claims(VIEW)), db: Session = Depends(get_db)):
    query = db.query(TindaBooking)
    if status != "all":
        query = query.filter(TindaBooking.status == status.upper())
    if escrow:
        query = query.filter(TindaBooking.escrow_status == escrow.upper())
    if customs:
        query = query.filter(TindaBooking.customs_status == customs.upper())
    if q:
        like = f"%{q.strip()}%"
        query = query.filter(or_(TindaBooking.code.ilike(like), TindaBooking.recipient_name.ilike(like)))
    rows = query.order_by(TindaBooking.created_at.desc()).limit(300).all()
    return {"items": [_booking_row(db, b) for b in rows]}


@router.get("/bookings/{booking_id}")
def booking_detail(booking_id: int, current_user: dict = Depends(require_permission_claims(VIEW)),
                   db: Session = Depends(get_db)):
    booking = db.get(TindaBooking, booking_id)
    if booking is None:
        raise HTTPException(status_code=404, detail="Colis introuvable")
    return _booking_row(db, booking, detail=True)


@router.post("/bookings/{booking_id}/refund")
def refund_booking(booking_id: int, body: ReasonBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                   db: Session = Depends(get_db)):
    """Rembourser l'expéditeur en entier (colis non parti, litige tranché).
    Le remboursement devient une ligne à exécuter chez le prestataire."""
    booking = db.get(TindaBooking, booking_id)
    if booking is None:
        raise HTTPException(status_code=404, detail="Colis introuvable")
    if booking.escrow_status != "HELD":
        raise HTTPException(status_code=409, detail="Seul un paiement encore gardé se rembourse ici")
    svc.refund(db, booking, reason=body.reason, actor_id=current_user["user_id"])
    _audit(db, current_user["user_id"], "tinda_booking_refund", "tinda_booking", booking.id, {"reason": body.reason})
    svc.notify(db, [booking.sender_id], "Remboursement Tinda", f"{booking.code} : tu es remboursé en entier.",
               route=f"tinda/booking/{booking.id}")
    db.commit()
    return _booking_row(db, booking, detail=True)


class ContestDecision(BaseModel):
    decision: str = Field(..., pattern="^(KEEP|REWEIGH|CANCEL)$")
    weight_kg: Optional[float] = Field(None, gt=0, le=10_000)
    note: str = Field(..., min_length=3, max_length=300)


@router.post("/bookings/{booking_id}/contest")
def resolve_contest(booking_id: int, body: ContestDecision,
                    current_user: dict = Depends(require_permission_claims(MANAGE)), db: Session = Depends(get_db)):
    """Pesée contestée : la garder, corriger le poids, ou annuler le colis."""
    booking = db.get(TindaBooking, booking_id)
    if booking is None or booking.status != "CONTESTED":
        raise HTTPException(status_code=404, detail="Pesée contestée introuvable")
    offer = db.get(TindaOffer, booking.offer_id)
    if body.decision == "CANCEL":
        booking.status = "CANCELLED"
    else:
        if body.decision == "REWEIGH":
            if not body.weight_kg:
                raise HTTPException(status_code=422, detail="Le poids corrigé est nécessaire")
            booking.weight = int(round(body.weight_kg * 1000))
            booking.volumetric_weight = None
            booking.amount = rules.transport_amount(booking.weight, offer.unit_price, offer.price_unit) \
                if offer.price_unit == "KG" else booking.amount
        booking.status = "WEIGHED"
    svc.add_event(db, booking, booking.status, note=body.note, actor_id=current_user["user_id"])
    db.query(TindaIncident).filter(TindaIncident.booking_id == booking.id, TindaIncident.status == "OPEN",
                                   TindaIncident.kind == "WEIGHT_CONTEST").update({
        TindaIncident.status: "RESOLVED", TindaIncident.resolution: f"{body.decision} : {body.note}",
        TindaIncident.resolved_by_id: current_user["user_id"], TindaIncident.resolved_at: datetime.utcnow(),
    })
    _audit(db, current_user["user_id"], "tinda_contest_resolve", "tinda_booking", booking.id,
           {"decision": body.decision, "weight_kg": body.weight_kg, "note": body.note})
    svc.notify(db, [booking.sender_id, offer.owner_id], "Pesée contestée", f"{booking.code} : {body.note}",
               route=f"tinda/booking/{booking.id}")
    db.commit()
    return _booking_row(db, booking, detail=True)


class CustomsBody(BaseModel):
    #: Le montant de la quittance retenu par l'équipe (sinon celui envoyé).
    receipt_amount: Optional[int] = Field(None, ge=0, le=100_000_000)


@router.post("/bookings/{booking_id}/customs/settle")
def settle_customs(booking_id: int, body: CustomsBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                   db: Session = Depends(get_db)):
    """Provision de douane, sur la quittance : reversée au voyageur jusqu'au
    montant payé, la différence remboursée ou demandée à l'expéditeur."""
    booking = db.get(TindaBooking, booking_id)
    if booking is None or booking.customs_status != "RECEIPT":
        raise HTTPException(status_code=404, detail="Aucune quittance à régulariser")
    offer = db.get(TindaOffer, booking.offer_id)
    receipt = body.receipt_amount if body.receipt_amount is not None else (booking.customs_receipt_amount or 0)
    outcome = rules.settle_customs(booking.customs_provision or 0, receipt)
    lines = [("CUSTOMS", offer.owner_id, outcome.to_traveler), ("CUSTOMS_REFUND", booking.sender_id, outcome.refund_sender),
             ("CUSTOMS_DUE", booking.sender_id, outcome.due_from_sender)]
    for kind, user_id, amount in lines:
        if amount:
            db.add(TindaPayout(booking_id=booking.id, offer_id=offer.id, kind=kind, user_id=user_id, amount=amount,
                               currency=booking.currency, note=f"Quittance {receipt} / provision {booking.customs_provision}"))
    booking.customs_receipt_amount = receipt
    booking.customs_status = "SETTLED"
    svc.add_event(db, booking, "CUSTOMS", note="Provision de douane régularisée", actor_id=current_user["user_id"])
    _audit(db, current_user["user_id"], "tinda_customs_settle", "tinda_booking", booking.id,
           {"receipt": receipt, "to_traveler": outcome.to_traveler, "refund": outcome.refund_sender,
            "due": outcome.due_from_sender})
    db.commit()
    return _booking_row(db, booking, detail=True)


# ── Séquestres et versements ──────────────────────────────────────────


@router.get("/payouts")
def payouts(status: str = Query("DUE", max_length=9), kind: Optional[str] = Query(None, max_length=14),
            current_user: dict = Depends(require_permission_claims(VIEW)), db: Session = Depends(get_db)):
    query = db.query(TindaPayout)
    if status != "all":
        query = query.filter(TindaPayout.status == status.upper())
    if kind:
        query = query.filter(TindaPayout.kind == kind.upper())
    rows = query.order_by(TindaPayout.created_at.desc()).limit(300).all()
    return {"items": [svc.payout_json(db, p) for p in rows]}


class PayoutDoneBody(BaseModel):
    reference: str = Field(..., min_length=2, max_length=120)
    note: Optional[str] = Field(None, max_length=300)


@router.post("/payouts/{payout_id}/done")
def payout_done(payout_id: int, body: PayoutDoneBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                db: Session = Depends(get_db)):
    """Le mouvement est exécuté chez le prestataire : sa référence, qui et
    quand. Un versement au transporteur ou au voyageur clôt la séquestre."""
    payout = db.get(TindaPayout, payout_id)
    if payout is None or payout.status != "DUE":
        raise HTTPException(status_code=404, detail="Versement à faire introuvable")
    payout.status = "DONE"
    payout.reference = body.reference.strip()
    payout.note = (body.note or payout.note)
    payout.done_at = datetime.utcnow()
    payout.done_by_id = current_user["user_id"]
    if payout.kind in (rules.CARRIER, rules.TRAVELER) and payout.booking_id:
        booking = db.get(TindaBooking, payout.booking_id)
        if booking is not None and booking.escrow_status == "RELEASED":
            booking.escrow_status = "PAID_OUT"
    _audit(db, current_user["user_id"], "tinda_payout_done", "tinda_payout", payout.id,
           {"kind": payout.kind, "amount": payout.amount, "currency": payout.currency, "reference": payout.reference})
    db.commit()
    return svc.payout_json(db, payout)


# ── Incidents et suspensions ──────────────────────────────────────────


def _incident_row(db: Session, incident: TindaIncident) -> dict:
    booking = db.get(TindaBooking, incident.booking_id) if incident.booking_id else None
    return {
        "id": incident.id, "kind": incident.kind, "status": incident.status, "note": incident.note,
        "booking_id": incident.booking_id, "booking_code": booking.code if booking else None,
        "offer_id": incident.offer_id, "reporter": _person(db, incident.reporter_id),
        "against": _person(db, incident.against_id), "resolution": incident.resolution,
        "created_at": incident.created_at.isoformat(),
        "resolved_at": incident.resolved_at.isoformat() if incident.resolved_at else None,
    }


@router.get("/incidents")
def incidents(status: str = Query("OPEN", max_length=8), current_user: dict = Depends(require_permission_claims(VIEW)),
              db: Session = Depends(get_db)):
    query = db.query(TindaIncident)
    if status != "all":
        query = query.filter(TindaIncident.status == status.upper())
    return {"items": [_incident_row(db, i) for i in query.order_by(TindaIncident.created_at.desc()).limit(300).all()]}


class ResolveBody(BaseModel):
    resolution: str = Field(..., min_length=3, max_length=500)


@router.post("/incidents/{incident_id}/resolve")
def resolve_incident(incident_id: int, body: ResolveBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                     db: Session = Depends(get_db)):
    incident = db.get(TindaIncident, incident_id)
    if incident is None or incident.status != "OPEN":
        raise HTTPException(status_code=404, detail="Incident ouvert introuvable")
    incident.status = "RESOLVED"
    incident.resolution = body.resolution.strip()
    incident.resolved_by_id = current_user["user_id"]
    incident.resolved_at = datetime.utcnow()
    _audit(db, current_user["user_id"], "tinda_incident_resolve", "tinda_incident", incident.id,
           {"resolution": incident.resolution})
    db.commit()
    return _incident_row(db, incident)


@router.get("/travelers")
def travelers(current_user: dict = Depends(require_permission_claims(VIEW)), db: Session = Depends(get_db)):
    rows = db.query(TindaTravelerRecord).order_by(TindaTravelerRecord.updated_at.desc()).limit(300).all()
    return {"items": [{
        "user": _person(db, r.user_id), "cancelled_trips": r.cancelled_trips,
        "warned_at": r.warned_at.isoformat() if r.warned_at else None,
        "suspended_at": r.suspended_at.isoformat() if r.suspended_at else None,
        "suspended_reason": r.suspended_reason,
        "fees_due": [svc.payout_json(db, p) for p in svc.fees_due(db, r.user_id)],
    } for r in rows]}


@router.post("/travelers/{user_id}/suspend")
def suspend_traveler(user_id: int, body: ReasonBody, current_user: dict = Depends(require_permission_claims(MANAGE)),
                     db: Session = Depends(get_db)):
    svc.user_or_404(db, user_id)
    record = svc.record_of(db, user_id)
    if record is None:
        record = TindaTravelerRecord(user_id=user_id, cancelled_trips=0)
        db.add(record)
    record.suspended_at = datetime.utcnow()
    record.suspended_reason = body.reason.strip()
    db.query(TindaTravelerBadge).filter(TindaTravelerBadge.user_id == user_id,
                                        TindaTravelerBadge.status == "APPROVED").update(
        {TindaTravelerBadge.status: "SUSPENDED"})
    _audit(db, current_user["user_id"], "tinda_traveler_suspend", "user", user_id, {"reason": body.reason})
    svc.notify(db, [user_id], "Badge Voyageur suspendu", body.reason.strip(), route="tinda/badge")
    db.commit()
    return {"user_id": user_id, "suspended": True}


@router.post("/travelers/{user_id}/unsuspend")
def unsuspend_traveler(user_id: int, current_user: dict = Depends(require_permission_claims(MANAGE)),
                       db: Session = Depends(get_db)):
    record = svc.record_of(db, user_id)
    if record is None or record.suspended_at is None:
        raise HTTPException(status_code=404, detail="Voyageur suspendu introuvable")
    record.suspended_at = None
    record.suspended_reason = None
    db.query(TindaTravelerBadge).filter(TindaTravelerBadge.user_id == user_id,
                                        TindaTravelerBadge.status == "SUSPENDED").update(
        {TindaTravelerBadge.status: "APPROVED"})
    _audit(db, current_user["user_id"], "tinda_traveler_unsuspend", "user", user_id, {})
    db.commit()
    return {"user_id": user_id, "suspended": False}
