"""Frais du prestataire de paiement sur les sommes gardées en séquestre
(Djembé, Grocery — chantier 28E).

Les commissions de Pokou se calculent HORS frais de paiement ; les frais du
prestataire sont déduits EN PLUS au versement (CGV F1 et F3, BM-16). Leur
taux réel dépend du prestataire et du moyen choisi (« [à préciser] ») : la
maquette du 28 décembre les montre à 2 % (Djembé 5 : 41 600 FCFA sur
2 080 000 ; Grocery 9 : 4 768 FCFA sur 238 400). C'est la valeur par défaut,
réglable sans publication par le réglage système `escrow.payment_fee_rate`.
"""
from decimal import ROUND_HALF_UP, Decimal

from sqlalchemy.orm import Session

from app.services.settings_service import get_setting

DEFAULT_PAYMENT_FEE_RATE = Decimal("0.02")
SETTING_KEY = "escrow.payment_fee_rate"


def payment_fee_rate(db: Session) -> Decimal:
    raw = get_setting(db, SETTING_KEY)
    try:
        rate = Decimal(str(raw)) if raw not in (None, "") else DEFAULT_PAYMENT_FEE_RATE
    except Exception:
        return DEFAULT_PAYMENT_FEE_RATE
    # Un réglage absurde ne doit ni rendre de l'argent ni tout confisquer.
    if rate < 0 or rate > Decimal("0.2"):
        return DEFAULT_PAYMENT_FEE_RATE
    return rate


def percent_of(amount: int, rate: Decimal) -> int:
    """Un pourcentage d'un montant entier, arrondi au franc le plus proche."""
    return int((Decimal(amount) * rate).quantize(Decimal("1"), rounding=ROUND_HALF_UP))


def payment_fee(db: Session, amount: int) -> int:
    return percent_of(amount, payment_fee_rate(db))
