"""Les règles de Honam Livraison qui ne dépendent pas d'une route.

Sources : cahier v4.0, sections 11.14 (colis), 12.2 (achat Assimé livré),
11.15 (Win Pokou pour trois services) ; maquette du 28 déc., sections 36 à
38 ; CGV A2 (frais de service), B5 (10 % retenus au vendeur, hors frais de
paiement), D5 (tranches, au-delà de 10 km la course compte double), D6
(le coursier peut demander à voir le contenu et refuser).

Tous les montants sont en francs CFA entiers. La contre-valeur en euros
(payeur d'Europe) se calcule à l'affichage, au taux fixe de la parité.
"""
import math
import secrets
import hashlib
import unicodedata
from datetime import datetime, timedelta
from typing import Iterable, Optional

from fastapi import HTTPException
from sqlalchemy.orm import Session

from app.core.countries import country_config, country_of_phone
from app.models import (
    AppModule,
    CourierDefault,
    CourierLedgerEntry,
    CourierProfile,
    LivraisonCourierPrefs,
    LivraisonEvent,
    LivraisonPayout,
    LivraisonShipment,
    User,
)
from app.services.events.outbox import record_event
from app.services.honam import rules as honam_rules
from app.services.payments.registry import XOF_PER_EUR

#: Le module (table `app_modules`, éteint par défaut) ET le module du pays
#: (`country.<CC>.modules`, NAV-01). Les deux doivent être ouverts.
MODULE_SLUG = "honam_livraison"
EVENTS_TOPIC = "honam.livraison"

#: Types de course génériques. GROCERY : réservé (lot 3), sans migration.
KINDS = ("COLIS", "ASSIME")
#: Ce que le coursier peut cocher (LIV-15). PHARMACIE = Honam Pharmacie.
RIDE_TYPES = ("PHARMACIE", "COLIS", "ASSIME")

#: Tranches de distance (km maximum, FCFA) — cahier 11.14, maquette 36 et 38.
#: Au-delà de 10 km, la course vaut deux fois la première tranche et compte
#: deux crédits (WIN-01, CGV D5). 15 km au plus (moto, cahier 4.2).
TIERS = {
    "TG": [(5.0, 1000), (10.0, 1500), (15.0, 2000)],
    "CI": [(5.0, 1500), (10.0, 2000), (15.0, 3000)],
}
#: Un pays de test (la France des testeurs) suit les tarifs du Togo.
DEFAULT_TIERS = TIERS["TG"]
MAX_DISTANCE_KM = 15.0
DOUBLE_CREDIT_KM = 10.0
#: Grand colis : 500 FCFA de plus (Togo comme Côte d'Ivoire).
LARGE_FEE = 500
SIZES = ("SMALL", "MEDIUM", "LARGE")

#: Frais de service par envoi (CGV A2), payés avec la course : 200 FCFA au
#: Togo, 300 en Côte d'Ivoire, 0,49 € HT depuis l'Europe (+ TVA du pays).
SERVICE_FEE = {"TG": 200, "CI": 300}
DEFAULT_SERVICE_FEE = 200
SERVICE_FEE_EUR_HT = 0.49

#: Achat Assimé livré : 10 % du prix de vente retenus au vendeur (CGV B5),
#: HORS frais de paiement, retirés en plus (BM-16).
COMMISSION_RATE = 0.10
#: Hypothèse lue sur la maquette (LIV-13 : 322 FCFA pour 11 500) : 2,8 %
#: du prix de l'article. À remplacer par le barème du prestataire.
PAYMENT_FEE_RATE = 0.028

#: Recherche : proposée d'abord au plus proche, 30 s pour répondre (HON-45),
#: puis au suivant ; « aucun coursier » au bout de 10 min (LIV-6).
OFFER_SECONDS = 30
NO_COURIER_MINUTES = 10
DISPATCH_RADIUS_KM = 5.0
#: Destinataire absent (WIN-04) : 10 minutes et deux appels relayés.
ABSENT_WAIT_MINUTES = 10
ABSENT_MIN_CALLS = 2
MAX_CODE_ATTEMPTS = 5
#: Un envoi non payé s'annule de lui-même au bout de 24 heures (hypothèse).
UNPAID_TTL_HOURS = 24

REFUSAL_REASONS = ("TOO_BIG", "PACKAGING", "FORBIDDEN", "NOT_SHOWN", "OTHER")
INCIDENT_KINDS = ("DAMAGED", "NOT_DELIVERED", "WRONG_CODE", "LATE", "FORBIDDEN", "BEHAVIOUR", "OTHER")

#: Ce qu'on ne livre pas (LIV-4, CGU art. 8). Les clés sont traduites par
#: l'application.
FORBIDDEN_ITEMS = ("MEDICINES", "CASH_JEWELS_PAPERS", "WEAPONS_DRUGS_DANGEROUS", "GAS_FLAMMABLE",
                   "LIVE_ANIMALS", "FRESH_FOOD", "ILLEGAL")

#: HLV-05 : un médicament se refuse et renvoie vers Honam Pharmacie. Repéré
#: dans le contenu déclaré (sans accents ni casse).
_MEDICINE_WORDS = (
    "medicament", "medoc", "comprime", "gelule", "sirop", "ordonnance", "antibiotique",
    "paracetamol", "amoxicilline", "doliprane", "ibuprofene", "pharmacie", "injection",
    "vaccin", "insuline", "medicine", "drug", "pill", "tablet",
)

#: Les transitions permises. Toute autre est refusée.
TRANSITIONS = {
    "AWAITING_RECIPIENT": {"AWAITING_PAYMENT", "CANCELLED"},
    "AWAITING_PAYMENT": {"AWAITING_PAYMENT", "SEARCHING", "CANCELLED"},
    "SEARCHING": {"ASSIGNED", "CANCELLED"},
    "ASSIGNED": {"PICKED_UP", "SEARCHING", "REFUSED_PICKUP", "CANCELLED"},
    "PICKED_UP": {"DELIVERED", "RETURNING", "REFUSED_DELIVERY", "SEARCHING"},
    "RETURNING": {"RETURNED"},
    "DELIVERED": set(),
    "CANCELLED": set(),
    "REFUSED_PICKUP": set(),
    "REFUSED_DELIVERY": set(),
    "RETURNED": set(),
}
FINAL = frozenset({"DELIVERED", "CANCELLED", "REFUSED_PICKUP", "REFUSED_DELIVERY", "RETURNED"})
#: Le coursier a la course : de l'acceptation à la remise ou au retour.
COURIER_ACTIVE = ("ASSIGNED", "PICKED_UP", "RETURNING")


class TransitionError(Exception):
    pass


# ── Interrupteur ─────────────────────────────────────────────────────────


def module_enabled(db: Session) -> bool:
    """L'interrupteur de l'équipe (console, page Modules). Sans ligne : fermé."""
    row = db.query(AppModule.is_enabled).filter(AppModule.slug == MODULE_SLUG).first()
    return bool(row and row[0])


def country_open(db: Session, country: Optional[str]) -> bool:
    return MODULE_SLUG in country_config(db, country).get("modules", [])


def open_for(db: Session, user: Optional[User]) -> bool:
    """Ouvert pour cette personne : module de l'équipe ET pays de son numéro."""
    if user is None or not module_enabled(db):
        return False
    return country_open(db, country_of_phone(user.phone))


def require_open(db: Session, user: Optional[User]) -> None:
    """404 quand c'est fermé, comme `require_module` : un refus distinct
    révélerait un service non publié."""
    if not open_for(db, user):
        raise HTTPException(status_code=404, detail="Service indisponible")


def require_enabled(db: Session) -> None:
    """Pour les routes qui ne dépendent pas du pays du visiteur (lien SMS,
    coursier d'un pays servi)."""
    if not module_enabled(db):
        raise HTTPException(status_code=404, detail="Service indisponible")


# ── Pays, devise et prix ─────────────────────────────────────────────────


def is_service_country(db: Session, country: Optional[str]) -> bool:
    code = (country or "").upper()
    if not code or not country_open(db, code):
        return False
    # Ouvert dans tous les pays (30 déc. 2026) : un pays sans tarifs propres
    # suit ceux du Togo (DEFAULT_TIERS) jusqu'à ce qu'on lui en donne.
    return True


def pick_service_country(db: Session, *candidates: Optional[str]) -> Optional[str]:
    for code in candidates:
        if code and is_service_country(db, code):
            return code.upper()
    return None


def tiers_for(country: Optional[str]) -> list[tuple[float, int]]:
    return TIERS.get((country or "").upper(), DEFAULT_TIERS)


def course_price_for(country: Optional[str], distance: float) -> int:
    """Le prix de la tranche. Au-delà de la dernière : refusé en amont."""
    for limit, price in tiers_for(country):
        if distance <= limit:
            return price
    return tiers_for(country)[-1][1]


def credits_for(distance: Optional[float]) -> int:
    """WIN-01 : 1 crédit par course, 2 au-delà de 10 km."""
    return 2 if distance is not None and distance > DOUBLE_CREDIT_KM else 1


def tier_label(country: Optional[str], distance: float) -> tuple[int, int]:
    """La tranche « 0 à 5 km », « 5 à 10 km »… (bornes en km)."""
    low = 0
    for limit, _ in tiers_for(country):
        if distance <= limit:
            return low, int(limit)
        low = int(limit)
    return low, int(tiers_for(country)[-1][0])


def payer_currency(db: Session, payer: Optional[User]) -> str:
    if payer is None:
        return "XOF"
    return (country_config(db, country_of_phone(payer.phone)).get("currency") or "XOF").upper()


def service_fee_for(db: Session, country: str, payer: Optional[User]) -> int:
    """200 FCFA au Togo, 300 en Côte d'Ivoire ; depuis l'Europe, 0,49 € HT
    plus la TVA du pays du payeur, convertis en FCFA (arrondi supérieur)."""
    if payer_currency(db, payer) == "EUR":
        vat = float(country_config(db, country_of_phone(payer.phone)).get("vat_rate") or 0)
        return int(math.ceil(SERVICE_FEE_EUR_HT * (1 + vat) * XOF_PER_EUR))
    return SERVICE_FEE.get(country.upper(), DEFAULT_SERVICE_FEE)


def to_display(amount_fcfa: int, currency: str) -> float:
    """Un montant dans la devise du payeur : FCFA entiers, ou euros au
    centime supérieur."""
    if currency == "EUR":
        return math.ceil(amount_fcfa * 100 / XOF_PER_EUR) / 100
    return float(int(amount_fcfa))


def contains_medicine(text: Optional[str]) -> bool:
    plain = unicodedata.normalize("NFKD", text or "").encode("ascii", "ignore").decode().lower()
    return any(word in plain for word in _MEDICINE_WORDS)


def quote(db: Session, shipment: LivraisonShipment, payer: Optional[User]) -> None:
    """Fixe le prix avant le paiement (HLV-02). Exige les deux positions ;
    au-delà de 15 km, refusé. Une fois payé, le prix ne bouge plus."""
    if shipment.escrow_status != "NONE":
        return
    if None in (shipment.pickup_latitude, shipment.pickup_longitude,
                shipment.dropoff_latitude, shipment.dropoff_longitude):
        return
    distance = honam_rules.distance_km(shipment.pickup_latitude, shipment.pickup_longitude,
                                       shipment.dropoff_latitude, shipment.dropoff_longitude)
    if distance > MAX_DISTANCE_KM:
        raise HTTPException(status_code=422, detail="Trop loin : Honam Livraison livre à 15 km au plus")
    shipment.distance_km = round(distance, 2)
    shipment.credits = credits_for(distance)
    shipment.course_price = course_price_for(shipment.country, distance)
    shipment.large_fee = LARGE_FEE if shipment.size == "LARGE" else 0
    shipment.service_fee = service_fee_for(db, shipment.country, payer)
    shipment.currency = payer_currency(db, payer)
    shipment.total = shipment.item_price + shipment.course_price + shipment.large_fee + shipment.service_fee
    shipment.quoted_at = datetime.utcnow()


def seller_split(item_price: int) -> dict:
    """Achat Assimé livré : la boutique reçoit son prix moins 10 % et les
    frais de paiement (LIV-13 : 11 500 → 10 028)."""
    commission = int(round(item_price * COMMISSION_RATE))
    fee = int(round(item_price * PAYMENT_FEE_RATE))
    return {"commission": commission, "payment_fee": fee, "seller_due": max(item_price - commission - fee, 0)}


def course_total(shipment: LivraisonShipment) -> int:
    """Ce que gagne le coursier pour un aller (course et grand colis)."""
    return shipment.course_price + shipment.large_fee


# ── Codes ────────────────────────────────────────────────────────────────


def new_code(digits: int) -> str:
    return f"{secrets.randbelow(10 ** digits):0{digits}d}"


def new_recipient_token() -> tuple[str, str]:
    token = secrets.token_urlsafe(18)
    return token, token_hash(token)


def token_hash(token: str) -> str:
    return hashlib.sha256(token.encode()).hexdigest()


# ── Transitions et séquestre ─────────────────────────────────────────────


def transition(db: Session, shipment: LivraisonShipment, status: str, actor_id: Optional[int],
               note: Optional[str] = None) -> None:
    if status not in TRANSITIONS.get(shipment.status, set()):
        raise TransitionError(f"Impossible de passer de {shipment.status} à {status}")
    shipment.status = status
    shipment.updated_at = datetime.utcnow()
    if status in FINAL:
        # Plus aucune position gardée hors de la course.
        shipment.courier_latitude = shipment.courier_longitude = shipment.courier_location_at = None
        shipment.absent_latitude = shipment.absent_longitude = None
    db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=actor_id, status=status, note=note))
    record_event(db, EVENTS_TOPIC, f"livraison.{status.lower()}", {
        "shipment_id": shipment.id, "kind": shipment.kind, "country": shipment.country,
    }, key=f"shipment-{shipment.id}")


def _wallet_of(db: Session, user_id: Optional[int], role: str) -> Optional[str]:
    if user_id is None:
        return None
    if role == "COURIER":
        courier = db.query(CourierProfile).filter(CourierProfile.user_id == user_id).first()
        if courier and courier.wallet_phone:
            return courier.wallet_phone
    user = db.get(User, user_id)
    return user.phone if user else None


def _payout(db: Session, shipment: LivraisonShipment, role: str, user_id: Optional[int], amount: int) -> None:
    if amount <= 0:
        return
    db.add(LivraisonPayout(
        shipment_id=shipment.id, beneficiary_id=user_id, role=role, amount=int(amount),
        wallet_phone=_wallet_of(db, user_id, role), status="DUE",
    ))


def hold(shipment: LivraisonShipment, amount: int) -> None:
    """Payé : l'argent est retenu chez le prestataire jusqu'au code."""
    shipment.escrow_status = "HELD"
    shipment.held_amount = int(amount)
    shipment.paid_at = datetime.utcnow()


def release_on_delivery(db: Session, shipment: LivraisonShipment) -> None:
    """Le code du destinataire libère le séquestre : la course au coursier
    (AC-HLV-01), le prix moins 10 % et les frais de paiement à la boutique ;
    les frais de service et la commission restent à Pokou."""
    if shipment.escrow_status != "HELD":
        return
    shipment.courier_due = course_total(shipment)
    if shipment.kind == "ASSIME":
        split = seller_split(shipment.item_price)
        shipment.commission = split["commission"]
        shipment.payment_fee = split["payment_fee"]
        shipment.seller_due = split["seller_due"]
        _payout(db, shipment, "SELLER", shipment.seller_id, shipment.seller_due)
    _payout(db, shipment, "COURIER", shipment.courier_id, shipment.courier_due)
    shipment.escrow_status = "RELEASED"
    shipment.settled_at = datetime.utcnow()


def refund_all(db: Session, shipment: LivraisonShipment) -> None:
    """Sans remise, le payeur est remboursé (AC-HLV-01) : tout ce qui a été
    retenu, frais de service compris."""
    if shipment.escrow_status != "HELD":
        return
    shipment.refund_due = shipment.held_amount
    _payout(db, shipment, "REFUND", shipment.payer_id, shipment.refund_due)
    shipment.escrow_status = "REFUNDED"
    shipment.settled_at = datetime.utcnow()


def settle_return(db: Session, shipment: LivraisonShipment) -> None:
    """Destinataire absent (WIN-04, LIV-18) ou article refusé (HLV-06) :
    l'aller et le retour sont payés au coursier, le payeur est remboursé du
    reste. Les frais de service restent dus."""
    if shipment.escrow_status != "HELD":
        return
    available = max(shipment.held_amount - shipment.service_fee, 0)
    shipment.courier_due = min(2 * course_total(shipment), available)
    shipment.refund_due = available - shipment.courier_due
    _payout(db, shipment, "COURIER", shipment.courier_id, shipment.courier_due)
    _payout(db, shipment, "REFUND", shipment.payer_id, shipment.refund_due)
    shipment.escrow_status = "SPLIT" if shipment.refund_due else "RELEASED"
    shipment.settled_at = datetime.utcnow()


def settle_refused_delivery(db: Session, shipment: LivraisonShipment) -> None:
    """Article non conforme (HLV-06) : l'acheteuse le refuse devant le
    coursier. Le coursier est payé de l'aller et du retour à la boutique ;
    l'acheteuse est remboursée de tout ce qui reste, et la course, à la
    charge de la boutique, est inscrite comme sa dette (reprise sur un
    prochain versement depuis la console, puis rendue à l'acheteuse)."""
    if shipment.escrow_status != "HELD":
        return
    shipment.courier_due = min(2 * course_total(shipment), shipment.held_amount)
    shipment.refund_due = shipment.held_amount - shipment.courier_due
    shipment.seller_debt = shipment.courier_due
    _payout(db, shipment, "COURIER", shipment.courier_id, shipment.courier_due)
    _payout(db, shipment, "REFUND", shipment.payer_id, shipment.refund_due)
    shipment.escrow_status = "SPLIT"
    shipment.settled_at = datetime.utcnow()


# ── Coursiers ────────────────────────────────────────────────────────────


def accepted_types(db: Session, courier: CourierProfile) -> list[str]:
    row = db.query(LivraisonCourierPrefs).filter(LivraisonCourierPrefs.courier_id == courier.id).first()
    if row is None or not isinstance(row.accepted_types, list):
        return list(RIDE_TYPES)
    return [t for t in RIDE_TYPES if t in row.accepted_types]


def accepts(db: Session, courier: CourierProfile, ride_type: str) -> bool:
    return ride_type in accepted_types(db, courier)


def set_accepted_types(db: Session, courier: CourierProfile, types: Iterable[str]) -> list[str]:
    clean = [t for t in RIDE_TYPES if t in set(types)]
    row = db.query(LivraisonCourierPrefs).filter(LivraisonCourierPrefs.courier_id == courier.id).first()
    if row is None:
        row = LivraisonCourierPrefs(courier_id=courier.id, accepted_types=clean)
        db.add(row)
    else:
        row.accepted_types = clean
        row.updated_at = datetime.utcnow()
    return clean


def courier_can_take(db: Session, courier: CourierProfile, shipment: LivraisonShipment) -> tuple[bool, Optional[str]]:
    """BM-03 comme pour Honam Pharmacie, avec les crédits de la course (2
    au-delà de 10 km), le moyen de transport et le type de course choisi."""
    allowed, reason = honam_rules.courier_can_accept(db, courier)
    if not allowed:
        return False, reason
    if honam_rules.rides_left(db, courier) < shipment.credits:
        return False, "Cette course compte 2 crédits : passe au pack supérieur"
    reach = honam_rules.TRANSPORTS.get(courier.transport or "MOTO", honam_rules.TRANSPORTS["MOTO"])["range_km"]
    if shipment.distance_km is not None and shipment.distance_km > reach:
        return False, "Course trop longue pour ton moyen de transport"
    if not accepts(db, courier, shipment.kind):
        return False, "Tu n'acceptes pas ce type de course"
    return True, None


def _courier_distance(courier: CourierProfile, shipment: LivraisonShipment, now: datetime) -> Optional[float]:
    if courier.latitude is None or courier.located_at is None or shipment.pickup_latitude is None:
        return None
    if courier.located_at < now - timedelta(minutes=honam_rules.COURIER_POSITION_TTL_MINUTES):
        return None
    return honam_rules.distance_km(courier.latitude, courier.longitude,
                                   shipment.pickup_latitude, shipment.pickup_longitude)


def candidates(db: Session, shipment: LivraisonShipment, now: Optional[datetime] = None) -> list[CourierProfile]:
    """Les coursiers à qui la course peut être proposée, du plus proche au
    plus loin (position inconnue : en dernier)."""
    now = now or datetime.utcnow()
    declined = set(shipment.declined_courier_ids or [])
    rows = db.query(CourierProfile).filter(
        CourierProfile.country == shipment.country,
        CourierProfile.available.is_(True),
        CourierProfile.status.in_(("TRIAL", "MEMBER", "ENDED")),
    ).all()
    ranked = []
    for courier in rows:
        if courier.user_id in declined or courier.user_id in (shipment.sender_id, shipment.recipient_id,
                                                              shipment.seller_id):
            continue
        ok, _ = courier_can_take(db, courier, shipment)
        if not ok:
            continue
        distance = _courier_distance(courier, shipment, now)
        if distance is not None and distance > DISPATCH_RADIUS_KM:
            continue
        ranked.append((distance is None, distance or 0.0, courier.id, courier))
    ranked.sort(key=lambda r: r[:3])
    return [r[3] for r in ranked]


def offered_to(db: Session, shipment: LivraisonShipment, courier: CourierProfile,
               now: Optional[datetime] = None) -> bool:
    """Proposée d'abord au plus proche, 30 secondes pour répondre, puis au
    suivant (HON-45) ; chaque refus passe la main tout de suite."""
    now = now or datetime.utcnow()
    if shipment.status != "SEARCHING" or shipment.courier_id is not None:
        return False
    ranked = candidates(db, shipment, now)
    ids = [c.id for c in ranked]
    if courier.id not in ids:
        return False
    started = shipment.dispatch_started_at or shipment.paid_at or now
    window = 1 + int(max((now - started).total_seconds(), 0) // OFFER_SECONDS)
    return ids.index(courier.id) < window


def no_courier_yet(shipment: LivraisonShipment, now: Optional[datetime] = None) -> bool:
    now = now or datetime.utcnow()
    started = shipment.dispatch_started_at or shipment.paid_at
    return (shipment.status == "SEARCHING" and started is not None
            and started + timedelta(minutes=NO_COURIER_MINUTES) < now)


def record_ride(db: Session, courier: CourierProfile, shipment: LivraisonShipment) -> None:
    """BM-04 : décomptée à la remise validée par le code, 1 ou 2 crédits."""
    db.add(CourierLedgerEntry(
        courier_id=courier.id, kind="RIDE", rides=-shipment.credits, shipment_id=shipment.id,
        period_end=courier.pack_until or courier.trial_ends_at,
    ))
    honam_rules.reward_referrer(db, courier)


def record_default(db: Session, courier: CourierProfile, shipment: LivraisonShipment, reason: str) -> bool:
    """Un défaut de livraison sur un colis ou un achat : il compte avec ceux
    d'Honam Pharmacie (WIN-05) et suspend au troisième (BM-05)."""
    courier.defaults_count = (courier.defaults_count or 0) + 1
    now = datetime.utcnow()
    db.add(CourierLedgerEntry(courier_id=courier.id, kind="DEFAULT", rides=0, shipment_id=shipment.id))
    db.add(CourierDefault(
        courier_id=courier.id, order_id=None, pharmacy_id=None, shipment_id=shipment.id,
        reason=(f"Honam Livraison — {reason}".strip())[:255],
        contest_until=now + timedelta(hours=honam_rules.DEFAULT_CONTEST_HOURS), created_at=now,
    ))
    if courier.defaults_count >= honam_rules.MAX_COURIER_DEFAULTS and courier.status != "SUSPENDED":
        courier.status = "SUSPENDED"
        courier.suspended_at = now
        record_event(db, honam_rules.EVENTS_TOPIC, "honam.courier.suspended",
                     {"courier_user_id": courier.user_id, "defaults": courier.defaults_count},
                     key=f"courier-{courier.user_id}")
        return True
    return False


def expire_if_due(db: Session, shipment: LivraisonShipment, now: Optional[datetime] = None) -> bool:
    """Un envoi jamais payé s'annule au bout de 24 heures."""
    now = now or datetime.utcnow()
    if shipment.status in ("AWAITING_RECIPIENT", "AWAITING_PAYMENT") and \
            shipment.created_at + timedelta(hours=UNPAID_TTL_HOURS) < now:
        shipment.cancelled_at = now
        shipment.cancel_reason = "Non payé sous 24 heures"
        transition(db, shipment, "CANCELLED", None, shipment.cancel_reason)
        return True
    return False
