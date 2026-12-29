"""Tinda — les règles d'argent et de poids, sans base ni réseau.

Tout ce qui se calcule ici vient des CGV, partie E, et des décisions de la
maquette (p. 3 à 9) :

- commission Pokou HT, hors frais de paiement : 12 % pour un voyageur, avec
  un minimum de 2,10 € HT (1 378 FCFA) par colis ; 8 % pour un transporteur ;
- TVA du pays ajoutée à la commission d'un voyageur particulier de l'Union
  européenne (en France 20 % de la commission) ; un transporteur établi dans
  l'UE l'autoliquide ;
- frais du prestataire de paiement déduits en plus, selon le moyen choisi ;
- 500 € au plus de valeur déclarée par colis confié à un voyageur ;
- provision de douane estimée par catégorie de marchandise ;
- montant final selon le poids réel ou volumétrique, le plus élevé des deux.

Exemple de l'écran K6 (vérifié par les tests) : 19,6 kg × 8 € = 156,80 € ;
commission 18,82 € ; TVA 3,76 € ; frais de carte 2,60 € ; versé 131,62 €.

Montants en unités mineures (centimes d'euro, francs CFA entiers).
"""
from __future__ import annotations

import secrets
from dataclasses import dataclass
from datetime import date
from decimal import ROUND_HALF_UP, Decimal
from typing import Optional

#: Parité fixe du franc CFA (voir services/payments/registry.py).
XOF_PER_EUR = Decimal("655.957")
CFA = frozenset({"XOF", "XAF"})
#: Les devises où Tinda se paie : un départ d'Europe en euros, un départ de
#: la zone franc en francs CFA (CGV A3).
CURRENCIES = frozenset({"EUR", "XOF", "XAF"})

TRAVELER = "TRAVELER"
CARRIER = "CARRIER"

TRAVELER_RATE = Decimal("0.12")
CARRIER_RATE = Decimal("0.08")
#: 2,10 € HT, ou 1 378 FCFA, par colis confié à un voyageur.
TRAVELER_MINIMUM = {"EUR": 210, "XOF": 1378, "XAF": 1378}
#: 500 € de valeur déclarée au plus par colis confié à un voyageur.
TRAVELER_MAX_VALUE_EUR_CENTS = 50_000

#: TVA des pays de l'Union européenne (taux normal), ajoutée à la commission
#: d'un voyageur particulier qui y réside. [Taux à faire valider par
#: l'expert-comptable.]
EU_VAT = {
    "AT": "0.20", "BE": "0.21", "BG": "0.20", "CY": "0.19", "CZ": "0.21", "DE": "0.19", "DK": "0.25",
    "EE": "0.22", "ES": "0.21", "FI": "0.255", "FR": "0.20", "GR": "0.24", "HR": "0.25", "HU": "0.27",
    "IE": "0.23", "IT": "0.22", "LT": "0.21", "LU": "0.17", "LV": "0.21", "MT": "0.18", "NL": "0.21",
    "PL": "0.23", "PT": "0.23", "RO": "0.19", "SE": "0.25", "SI": "0.22", "SK": "0.23",
}

#: Frais du prestataire de paiement par moyen : taux et part fixe (unités
#: mineures). Valeurs par défaut : carte en Europe 1,5 % + 0,25 € (exemple
#: K6), carte en francs CFA 2,9 %, Mobile Money 3 %. Surchargeables par le
#: réglage système `tinda.payment_fees`. [Grille à confirmer avec le
#: prestataire.]
DEFAULT_FEES = {
    "card": {"EUR": ["0.015", 25], "XOF": ["0.029", 0], "XAF": ["0.029", 0]},
    "mobile_money": {"EUR": ["0.03", 0], "XOF": ["0.03", 0], "XAF": ["0.03", 0]},
}

#: Provision de douane, en part de la valeur déclarée, par catégorie de
#: marchandise à vendre (K2 : vêtements d'une collection, 400 € → 140 €).
#: Surchargeable par le réglage `tinda.customs_rates`. [Grille à valider.]
DEFAULT_CUSTOMS_RATES = {
    "CLOTHING": "0.35",
    "SHOES": "0.35",
    "COSMETICS": "0.30",
    "ELECTRONICS": "0.25",
    "FOOD": "0.20",
    "OTHER": "0.30",
}

#: Ce qu'un voyageur s'engage à respecter avant de publier (K4b, TDA-06).
TRAVELER_COMMITMENTS = (
    "responsible",     # Tu es responsable de ce que tu transportes
    "open_check",      # Tu ouvres et vérifies chaque colis
    "no_forbidden",    # Aucun objet interdit
    "allowance",       # Tes kilos restent dans ta franchise
    "declare_goods",   # Tu déclares la marchandise à la douane
    "right_recipient",  # Tu remets chaque colis au bon destinataire
    "warn_cancel",     # Si tu ne pars pas, tu préviens aussitôt
)
#: Les deux cases du formulaire K4 (compagnie, vérification des colis).
TRAVELER_OFFER_CHECKS = ("airline_allows", "open_each")


def _round(value: Decimal) -> int:
    return int(value.quantize(Decimal("1"), rounding=ROUND_HALF_UP))


def offer_currency(local_currency: Optional[str]) -> str:
    """La devise d'une offre : celle du pays de son auteur si Tinda s'y
    paie, l'euro sinon (un voyageur de Londres vend ses kilos en euros)."""
    code = (local_currency or "").upper()
    return code if code in CURRENCIES else "EUR"


def to_fcfa(amount: int, currency: str) -> int:
    """Le montant d'un paiement, en francs CFA : c'est l'unité du registre
    des paiements (MarketplacePayment.amount) ; le prestataire facture
    ensuite dans la devise de l'acheteur, à la parité fixe."""
    if currency in CFA:
        return int(amount)
    if currency == "EUR":
        return _round(Decimal(amount) / 100 * XOF_PER_EUR)
    raise ValueError(f"Devise non prise en charge : {currency}")


def traveler_value_cap(currency: str) -> int:
    """500 €, dans la devise de l'offre (327 979 FCFA)."""
    if currency == "EUR":
        return TRAVELER_MAX_VALUE_EUR_CENTS
    return _round(Decimal(TRAVELER_MAX_VALUE_EUR_CENTS) / 100 * XOF_PER_EUR)


def within_traveler_cap(declared_value: int, currency: str) -> bool:
    return 0 <= declared_value <= traveler_value_cap(currency)


def chargeable(weight: Optional[int], volumetric: Optional[int]) -> int:
    """Poids réel ou volumétrique, le plus élevé des deux (TIN-P2)."""
    return max(int(weight or 0), int(volumetric or 0))


def transport_amount(quantity: int, unit_price: int, price_unit: str = "KG") -> int:
    """Le prix du transport : grammes × prix au kg, ou cm³ × prix au m³."""
    divisor = 1_000_000 if price_unit == "M3" else 1000
    return _round(Decimal(quantity) * Decimal(unit_price) / divisor)


def vat_rate_for(country: Optional[str], *, kind: str) -> Decimal:
    """TVA ajoutée à la commission : seulement pour un voyageur particulier
    résidant dans l'UE. Le transporteur établi dans l'UE l'autoliquide."""
    if kind != TRAVELER:
        return Decimal("0")
    return Decimal(EU_VAT.get((country or "").upper(), "0"))


def payment_fee(amount: int, currency: str, method: Optional[str], fees: Optional[dict] = None) -> int:
    grid = fees or DEFAULT_FEES
    rule = (grid.get(method or "card") or grid.get("card") or {}).get(currency)
    if not rule:
        return 0
    rate, fixed = Decimal(str(rule[0])), int(rule[1])
    return _round(Decimal(amount) * rate) + fixed


@dataclass(frozen=True)
class Settlement:
    amount: int
    commission: int
    commission_vat: int
    payment_fee: int
    net: int


def commission(amount: int, currency: str, *, kind: str) -> int:
    if kind == TRAVELER:
        return max(_round(Decimal(amount) * TRAVELER_RATE), TRAVELER_MINIMUM.get(currency, 0))
    return _round(Decimal(amount) * CARRIER_RATE)


def settle(
    amount: int, currency: str, *, kind: str, method: Optional[str], owner_country: Optional[str],
    fees: Optional[dict] = None,
) -> Settlement:
    """Le décompte du versement (CGV E2, écran K6). La commission ne dépasse
    jamais le montant, et le net n'est jamais négatif."""
    fee_ = payment_fee(amount, currency, method, fees)
    com = min(commission(amount, currency, kind=kind), amount)
    vat = _round(Decimal(com) * vat_rate_for(owner_country, kind=kind))
    net = max(amount - com - vat - fee_, 0)
    return Settlement(amount=amount, commission=com, commission_vat=vat, payment_fee=fee_, net=net)


def customs_provision(declared_value: int, category: Optional[str], rates: Optional[dict] = None) -> int:
    grid = rates or DEFAULT_CUSTOMS_RATES
    rate = Decimal(str(grid.get((category or "OTHER").upper(), grid.get("OTHER", "0.30"))))
    return _round(Decimal(declared_value) * rate)


@dataclass(frozen=True)
class CustomsSettlement:
    to_traveler: int
    refund_sender: int
    due_from_sender: int


def settle_customs(provision: int, receipt: int) -> CustomsSettlement:
    """Sur la quittance : la provision va au voyageur jusqu'au montant payé ;
    la différence est remboursée ou demandée à l'expéditeur (CGV E2)."""
    receipt = max(int(receipt), 0)
    return CustomsSettlement(
        to_traveler=min(provision, receipt),
        refund_sender=max(provision - receipt, 0),
        due_from_sender=max(receipt - provision, 0),
    )


def badge_month(flight_date: date) -> str:
    return f"{flight_date.year:04d}-{flight_date.month:02d}"


def booking_code(kind: str) -> str:
    """TND-48271 chez un transporteur, TNK-20519 chez un voyageur."""
    prefix = "TNK" if kind == TRAVELER else "TND"
    return f"{prefix}-{secrets.randbelow(90000) + 10000}"


def recipient_code() -> str:
    """Le code du destinataire : 6 chiffres, imprévisibles."""
    return f"{secrets.randbelow(1_000_000):06d}"


#: Essais d'un code de destinataire avant blocage (le support débloque).
RECIPIENT_CODE_MAX_ATTEMPTS = 5

#: Les étapes d'un départ de transporteur, dans l'ordre (TIN-P5).
DEPARTURE_STAGES = ("DEPARTED", "ARRIVED", "CLEARED", "READY")
