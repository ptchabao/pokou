"""Grocery — les règles, écrites une fois (cahier 15, CGU art. 12, CGV F3
et D5).

Ce que paie le client : les courses, la course (tranche de distance de
Win Pokou), le supplément de panier lourd et 200 FCFA de frais de service.
Ce que reçoit le magasin, chaque soir : ses ventes livrées, moins 200 FCFA
par livraison après 2 mois offerts, moins les frais de paiement de ses
ventes. Le coursier reçoit la course entière au code : Pokou ne prélève
rien sur la course (D5).
"""
from datetime import datetime, timedelta
from typing import Optional

from app.services.honam.rules import DELIVERY_TIERS, distance_km

#: Frais de service payés par le client, par commande (décidé le 20 déc.).
SERVICE_FEE = 200
#: Forfait Pokou retenu au magasin par livraison, après 2 mois offerts.
STORE_FEE_PER_DELIVERY = 200
STORE_FREE_MONTHS = 2
#: La réponse du magasin est valable 1 h (GRC-02).
ANSWER_TTL = timedelta(hours=1)
#: Codes faux saisis par le coursier : 5 au plus, comme Honam.
MAX_CODE_ATTEMPTS = 5
#: Rayon autour du magasin où la course est proposée (coursier situé).
DISPATCH_RADIUS_KM = 8.0
COURIER_POSITION_TTL = timedelta(minutes=30)

#: Panier lourd (D5) : plus de 10 kg, puis plus de 25 kg (voiture seulement).
HEAVY_KG = 10.0
VERY_HEAVY_KG = 25.0
HEAVY_SUPPLEMENTS = {
    "TG": (500, 1000),
    "CI": (750, 1500),
}
#: Au-delà de 10 km, la course compte double, en prix et en crédits (D5).
DOUBLE_BEYOND_KM = 10.0

ITEM_STATUSES = ("OK", "EQUIVALENT", "MISSING")
DELIVER_TO = ("ME", "ADDRESS", "CONTACT")


def add_months(at: datetime, months: int) -> datetime:
    month = at.month - 1 + months
    year = at.year + month // 12
    month = month % 12 + 1
    day = min(at.day, [31, 29 if year % 4 == 0 and (year % 100 or year % 400 == 0) else 28,
                       31, 30, 31, 30, 31, 31, 30, 31, 30, 31][month - 1])
    return at.replace(year=year, month=month, day=day)


def delivery_price(country: Optional[str], distance: Optional[float]) -> tuple[int, int]:
    """(prix de la course, crédits de pack). La tranche de distance de
    Win Pokou (D5) ; au-delà de 10 km, le double de la première tranche et
    deux crédits."""
    tiers = DELIVERY_TIERS.get((country or "").upper(), DELIVERY_TIERS["default"])
    if distance is None:
        return tiers[0][1], 1
    if distance > DOUBLE_BEYOND_KM:
        return tiers[0][1] * 2, 2
    for limit, price in tiers:
        if distance <= limit:
            return price, 1
    return tiers[-1][1], 1


def heavy_supplement(country: Optional[str], weight_kg: Optional[float]) -> int:
    """+500 FCFA au-delà de 10 kg, +1 000 FCFA au-delà de 25 kg au Togo ;
    +750 / +1 500 FCFA en Côte d'Ivoire (D5)."""
    if not weight_kg or weight_kg <= HEAVY_KG:
        return 0
    over_10, over_25 = HEAVY_SUPPLEMENTS.get((country or "").upper(), HEAVY_SUPPLEMENTS["TG"])
    return over_25 if weight_kg > VERY_HEAVY_KG else over_10


def vehicle_for(weight_kg: Optional[float]) -> str:
    """ANY ; MOTO_BOX (plus de 10 kg : moto avec coffre ou voiture) ; CAR
    (plus de 25 kg : voiture seulement)."""
    if not weight_kg or weight_kg <= HEAVY_KG:
        return "ANY"
    return "CAR" if weight_kg > VERY_HEAVY_KG else "MOTO_BOX"


def courier_fits(vehicle: str, transport: Optional[str]) -> bool:
    if vehicle == "CAR":
        return transport == "AUTO"
    if vehicle == "MOTO_BOX":
        return transport in ("MOTO", "AUTO")
    return True


def groceries_total(items: list[dict]) -> int:
    return sum(int(i.get("price") or 0) for i in items if i.get("status") != "MISSING")


def order_distance(store, order) -> Optional[float]:
    if order.delivery_latitude is None or order.delivery_longitude is None:
        return None
    return round(distance_km(store.latitude, store.longitude, order.delivery_latitude, order.delivery_longitude), 1)


def store_fee(store, at: datetime) -> int:
    """0 pendant les 2 mois offerts, puis 200 FCFA par livraison (F3)."""
    return 0 if at < store.free_until else STORE_FEE_PER_DELIVERY


def answer_expired(order, now: datetime) -> bool:
    return order.status == "ANSWERED" and order.answer_expires_at is not None and order.answer_expires_at < now
