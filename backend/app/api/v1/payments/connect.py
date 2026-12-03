"""Stripe Connect des officines — PRÉPARÉ, FERMÉ (STRIPE_CONNECT_ENABLED).

Tant que Connect est fermé, ces routes répondent 404, comme si elles
n'existaient pas. Aucune n'est appelée par l'application : ouvrir Connect
est une décision de la cliente (voir docs/paiements.md et
services/payments/connect.py).
"""
from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session

from app.core.database import get_db
from app.core.security import get_current_user
from app.models import Pharmacy, PharmacyStaff
from app.services.payments import connect
from app.services.payments.base import PaymentProviderError

router = APIRouter(prefix="/payments/connect", tags=["paiements"])


def _titulaire_pharmacy(db: Session, user_id: int) -> Pharmacy:
    """Seul le pharmacien titulaire inscrit son officine : c'est lui qui
    engage l'officine auprès de Stripe."""
    if not connect.enabled():
        raise HTTPException(status_code=404, detail="Introuvable")
    staff = (
        db.query(PharmacyStaff)
        .filter(PharmacyStaff.user_id == user_id, PharmacyStaff.role == "TITULAIRE")
        .first()
    )
    pharmacy = db.get(Pharmacy, staff.pharmacy_id) if staff else None
    if pharmacy is None:
        raise HTTPException(status_code=403, detail="Réservé au pharmacien titulaire")
    return pharmacy


@router.post("/pharmacy/onboarding")
def pharmacy_onboarding(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Le lien d'inscription Stripe Express de l'officine."""
    pharmacy = _titulaire_pharmacy(db, current_user["user_id"])
    try:
        url = connect.onboarding_link(db, pharmacy)
    except PaymentProviderError as exc:
        db.rollback()
        raise HTTPException(status_code=502, detail=str(exc)) from exc
    db.commit()
    return {"url": url}


@router.get("/pharmacy/status")
def pharmacy_status(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    pharmacy = _titulaire_pharmacy(db, current_user["user_id"])
    row = connect.refresh_account(db, pharmacy.id)
    db.commit()
    return connect.account_status(row)
