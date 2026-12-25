"""Les règles de HONAM qui ne dépendent pas d'une route.

Tarifs (section 4 du cahier des charges), visibilité des officines (BM-02,
BM-11, BM-12, HON-35), registre des coursiers (BM-03, BM-04, BM-05, BM-07)
et transitions de commande.
"""
import calendar
import math
import secrets
from datetime import date, datetime, timedelta
from typing import Optional

from sqlalchemy import func
from sqlalchemy.orm import Session

from app.core.countries import country_config, demo_pharmacies_visible
from app.models import (
    CourierDefault,
    CourierLedgerEntry,
    CourierProfile,
    HonamOrder,
    HonamOrderEvent,
    MarketplacePayment,
    Pharmacy,
)
from app.services.events.outbox import record_event

EVENTS_TOPIC = "honam.events"

#: Crédit officine : 100 FCFA HT par commande payée (BM-11).
CREDIT_PER_ORDER = 100
#: Alerte à 10 commandes restantes.
CREDIT_ALERT_ORDERS = 10
#: À crédit épuisé, l'officine reçoit encore ses ordonnances 7 jours.
CREDIT_GRACE_DAYS = 7
#: Hypothèse (BM-02 : « délai de grâce à fixer ») : 7 jours après la fin de
#: l'abonnement.
SUBSCRIPTION_GRACE_DAYS = 7
#: Hypothèse : un devis sans réponse expire au bout de 24 heures.
QUOTE_TTL_HOURS = 24
#: Le remboursement d'un produit manquant se fait sous 2 h (maquette A2) ;
#: au-delà, l'officine est suspendue jusqu'à régularisation (HON-35).
REFUND_DEADLINE_HOURS = 2
#: Hypothèse : une course impayée au coursier depuis 72 h suspend l'officine.
UNPAID_SUSPENSION_HOURS = 72
#: Suspension automatique au 3e défaut de livraison (BM-05).
MAX_COURIER_DEFAULTS = 3

COURIER_MEMBERSHIP_HT = 1000
COURIER_TRIAL_RIDES = 5
UNLIMITED = 9999
#: Hypothèse (maquette Coursiers 15, montant non dit) : le parrain reçoit
#: 2 courses offertes à la première course livrée de son filleul.
REFERRAL_GIFT_RIDES = 2
#: Les livreurs habituels d'une officine (Officine 6) voient ses courses
#: seuls pendant 30 secondes (HON-42, HON-45, HON-47), puis tous les
#: coursiers de la zone.
ATTACHED_PRIORITY_SECONDS = 30
#: Une position plus vieille que ça est montrée « position non à jour ».
LOCATION_STALE_SECONDS = 60
#: Maquette Honam patient 6 : sans choix de la patiente sous 15 minutes
#: après un produit manquant, tout est annulé et remboursé.
MISSING_CHOICE_MINUTES = 15
#: Maquette Coursiers 11 : 5 essais au plus pour le code de remise.
MAX_CODE_ATTEMPTS = 5
#: Maquette Coursiers 19 : le coursier attend 10 minutes un patient
#: injoignable, puis rapporte le colis à l'officine, sans défaut.
NO_ANSWER_WAIT_MINUTES = 10
#: Maquette Coursiers 20 : un défaut se conteste pendant 48 heures.
DEFAULT_CONTEST_HOURS = 48
#: Maquettes Officine 2b et 4b : l'original se rapporte à l'officine « au
#: prochain passage du coursier, sans frais, au plus tard sous 48 h ».
ORIGINAL_RETURN_HOURS = 48
#: Maquette Coursiers 2 : le mode coursier est réservé aux 18 ans et plus.
MIN_COURIER_AGE = 18
#: Maquettes Officine 8 et 9 : la course est proposée aux coursiers à
#: moins de 5 km de l'officine (hypothèse), puis, si l'officine élargit la
#: zone, à moins de 8 km. Un coursier dont la position est inconnue reçoit
#: toutes les courses de son pays, comme avant.
DISPATCH_RADIUS_KM = 5.0
WIDE_DISPATCH_RADIUS_KM = 8.0
#: Une position de coursier plus vieille ne sert plus à situer les courses.
COURIER_POSITION_TTL_MINUTES = 30
#: Maquette Officine 9 : passé ce délai sans preneur, « Aucun coursier
#: disponible ».
NO_COURIER_MINUTES = 10
#: Maquette Officine 10 : la discussion avec le coursier se ferme 24 heures
#: après la livraison.
COURIER_CHAT_HOURS = 24
#: Maquette Coursiers 2 : la distance des courses proposées selon le moyen
#: de transport (« jusqu'à 8 km »…), et l'allure qui sert à estimer une
#: heure d'arrivée. Hypothèse pour l'allure : moto 25 km/h, vélo 12, à pied 5.
TRANSPORTS = {
    "MOTO": {"range_km": 15.0, "speed_kmh": 25.0},
    "AUTO": {"range_km": 15.0, "speed_kmh": 30.0},
    "VELO": {"range_km": 4.0, "speed_kmh": 12.0},
    "PIED": {"range_km": 1.5, "speed_kmh": 5.0},
}

#: Maquette du 21 déc. (Coursiers 2) : le permis A ouvre la moto, le B la
#: voiture ; sans permis, on livre à vélo ou à pied.
LICENCE_FOR_TRANSPORT = {"MOTO": "A", "AUTO": "B"}

#: Honam est ouvert à tous les pays de la CEDEAO et de la CEMAC (la France :
#: tests seulement, pour commander pour un proche). Une commande peut viser
#: une pharmacie d'un autre pays que celui de l'utilisateur (proche ailleurs).
CEDEAO = ("BJ", "BF", "CV", "CI", "GM", "GH", "GN", "GW", "LR", "ML", "NE", "NG", "SN", "SL", "TG")
CEMAC = ("CM", "CF", "TD", "CG", "GQ", "GA")
HONAM_COUNTRIES = frozenset(CEDEAO + CEMAC + ("FR",))

#: Nombre de courses et prix HT au Togo. La Côte d'Ivoire paie 1,5 fois,
#: comme le prix de sa course (1 500 FCFA contre 1 000).
PACKS = {
    "ABLAVI": {"label": "ABLAVI 1er", "rides": 5, "price_tg": 500},
    "POKOU_VI": {"label": "Pokou Vi", "rides": 10, "price_tg": 900},
    "OSEI_TUTU": {"label": "Oseï Tutu", "rides": 20, "price_tg": 1600},
    "QUEEN": {"label": "Queen Pokou", "rides": 35, "price_tg": 3000},
}


def offered_rides(code: str) -> int:
    """Les courses offertes d'un pack : celles qui dépassent le prix payé
    (1 course = 100 FCFA HT au Togo) — « 1 course offerte » pour Pokou Vi,
    4 pour Oseï Tutu, 5 pour Queen Pokou."""
    pack = PACKS[code]
    return max(pack["rides"] - pack["price_tg"] // 100, 0)


#: Après 3 courses proposées et refusées dans le mois, le crédit reste
#: reporté mais l'adhésion du mois suivant est due (pas de mois offert).
MAX_DECLINES_FOR_FREE_MONTH = 3
CARRY_OVER_DAYS = 30
PACK_ORDER = ["ABLAVI", "POKOU_VI", "OSEI_TUTU", "QUEEN"]


def pack_price(country: str, pack: str) -> int:
    base = PACKS[pack]["price_tg"]
    return base * 3 // 2 if country == "CI" else base


def pharmacy_prices(db: Session, country: str) -> dict:
    config = country_config(db, country)
    return {
        "WETRI": config.get("pharmacy_monthly_price"),
        "EPE": config.get("pharmacy_yearly_price"),
        #: Après l'offre de lancement : Wétri au bout de `launch_months` mois,
        #: ÉPÉ au renouvellement de la première année. `None` : non fixé.
        "after": {
            "WETRI": config.get("pharmacy_monthly_price_after"),
            "EPE": config.get("pharmacy_yearly_price_after"),
        },
        "launch_months": config.get("pharmacy_launch_months"),
        "vat_rate": config.get("vat_rate") or 0,
        "delivery_price": config.get("delivery_price"),
    }


def _add_months(at: datetime, months: int) -> datetime:
    """Le même jour, `months` mois plus tard (le dernier jour du mois s'il
    n'existe pas : 31 août + 6 mois → 28 ou 29 février)."""
    index = at.month - 1 + months
    year, month = at.year + index // 12, index % 12 + 1
    day = min(at.day, calendar.monthrange(year, month)[1])
    return at.replace(year=year, month=month, day=day)


def pharmacy_launch_ends_on(db: Session, pharmacy: Pharmacy, launch_months: Optional[int]) -> Optional[date]:
    """Fin de l'offre de lancement Wétri : `launch_months` mois après le
    premier paiement Wétri confirmé de la pharmacie. Sans ce paiement (ou
    sans durée configurée), elle ne se calcule pas : `None`, jamais une date
    supposée."""
    if not launch_months or launch_months <= 0:
        return None
    rows = (
        db.query(MarketplacePayment.confirmed_at, MarketplacePayment.metadata_json)
        .filter(
            MarketplacePayment.kind == "HONAM_PHARMACY_SUB",
            MarketplacePayment.status == "CONFIRMED",
            MarketplacePayment.confirmed_at.isnot(None),
        )
        .order_by(MarketplacePayment.confirmed_at.asc())
        .all()
    )
    for confirmed_at, metadata in rows:
        metadata = metadata or {}
        if metadata.get("pharmacy_id") == pharmacy.id and metadata.get("plan") == "WETRI":
            return _add_months(confirmed_at, launch_months).date()
    return None


#: Décision du 7 décembre (maquette du 21 déc., Pharmacie 2, 8 et 9) : la
#: course Honam Pharmacie se facture par tranches de distance, comme Honam
#: Livraison. (km maximum, FCFA). Côte d'Ivoire : 1 500 / 2 000 / 3 000.
DELIVERY_TIERS = {
    "default": [(5.0, 1000), (10.0, 1500)],
    "CI": [(5.0, 1500), (10.0, 2000), (15.0, 3000)],
}


def delivery_tiers(country: Optional[str]) -> list[int]:
    """Les prix des tranches du pays, du plus court au plus long (ce que le
    coursier gagne par course, Coursiers 1)."""
    return [price for _, price in DELIVERY_TIERS.get((country or "").upper(), DELIVERY_TIERS["default"])]


def delivery_price_for(country: Optional[str], distance: Optional[float], fallback: Optional[int] = None) -> Optional[int]:
    """Le prix de la course selon la distance officine -> adresse. Sans
    distance connue, la première tranche. Au-delà de la dernière tranche, le
    prix de la dernière."""
    tiers = DELIVERY_TIERS.get((country or "").upper(), DELIVERY_TIERS["default"])
    if distance is None:
        return fallback if fallback else tiers[0][1]
    for limit, price in tiers:
        if distance <= limit:
            return price
    return tiers[-1][1]


def ttc(amount_ht: int, vat_rate: float) -> int:
    return int(round(amount_ht * (1 + vat_rate)))


def distance_km(lat1: float, lon1: float, lat2: float, lon2: float) -> float:
    """Distance à vol d'oiseau. Suffit à trier un annuaire de quartier."""
    r = 6371.0
    p1, p2 = math.radians(lat1), math.radians(lat2)
    dp, dl = p2 - p1, math.radians(lon2 - lon1)
    a = math.sin(dp / 2) ** 2 + math.cos(p1) * math.cos(p2) * math.sin(dl / 2) ** 2
    return 2 * r * math.asin(math.sqrt(a))


# ── Officines ────────────────────────────────────────────────────────────


def _has_overdue_obligation(db: Session, pharmacy: Pharmacy, now: datetime) -> Optional[str]:
    cutoff = now - timedelta(hours=UNPAID_SUSPENSION_HOURS)
    refund = db.query(HonamOrder.id).filter(
        HonamOrder.pharmacy_id == pharmacy.id,
        HonamOrder.refund_due > 0,
        HonamOrder.refund_confirmed_at.is_(None),
        HonamOrder.refund_requested_at < now - timedelta(hours=REFUND_DEADLINE_HOURS),
    ).first()
    if refund:
        return "Remboursement patient en attente"
    unpaid = db.query(HonamOrder.id).filter(
        HonamOrder.pharmacy_id == pharmacy.id,
        HonamOrder.status == "DELIVERED",
        HonamOrder.courier_id.isnot(None),
        HonamOrder.courier_paid_at.is_(None),
        HonamOrder.delivered_at < cutoff,
    ).first()
    if unpaid:
        return "Course non payée au coursier"
    return None


def refresh_pharmacy_status(db: Session, pharmacy: Pharmacy, now: Optional[datetime] = None) -> str:
    """Suspend ou rétablit l'officine selon ses obligations (HON-35).

    L'exclusion, elle, reste une décision de l'équipe : elle ne se lève pas
    toute seule.
    """
    now = now or datetime.utcnow()
    if pharmacy.status == "EXCLUDED":
        return pharmacy.status
    reason = _has_overdue_obligation(db, pharmacy, now)
    if reason and pharmacy.status != "SUSPENDED":
        pharmacy.status = "SUSPENDED"
        pharmacy.suspension_reason = reason
        record_event(db, EVENTS_TOPIC, "honam.pharmacy.suspended",
                     {"pharmacy_id": pharmacy.id, "reason": reason}, key=f"pharmacy-{pharmacy.id}")
    elif not reason and pharmacy.status == "SUSPENDED" and pharmacy.suspension_reason in (
        "Remboursement patient en attente", "Course non payée au coursier"
    ):
        pharmacy.status = "ACTIVE"
        pharmacy.suspension_reason = None
    return pharmacy.status


def pharmacy_accepts_orders(db: Session, pharmacy: Pharmacy, now: Optional[datetime] = None) -> bool:
    """Visible dans l'annuaire et destinataire d'ordonnances (BM-02, BM-11)."""
    now = now or datetime.utcnow()
    # Une officine de démonstration n'existe que là où le pays l'autorise.
    if getattr(pharmacy, "is_demo", False) and not demo_pharmacies_visible(db, pharmacy.country):
        return False
    if refresh_pharmacy_status(db, pharmacy, now) != "ACTIVE":
        return False
    if not pharmacy.wallet_verified or not pharmacy.wallet_phone:
        return False
    if pharmacy.subscription_until is None:
        return False
    if pharmacy.subscription_until + timedelta(days=SUBSCRIPTION_GRACE_DAYS) < now:
        return False
    if pharmacy.credit_exhausted_at and pharmacy.credit_exhausted_at + timedelta(days=CREDIT_GRACE_DAYS) < now:
        return False
    # « Fermer temporairement » (maquette Officine 13).
    if pharmacy.temporarily_closed_at is not None:
        return False
    return True


def charge_order_credit(db: Session, pharmacy: Pharmacy, order: HonamOrder) -> None:
    """100 FCFA HT à la commande PAYÉE — jamais pour un devis refusé,
    expiré ou annulé avant paiement (BM-11)."""
    if pharmacy.credit_balance >= CREDIT_PER_ORDER:
        pharmacy.credit_balance -= CREDIT_PER_ORDER
        if pharmacy.credit_balance < CREDIT_PER_ORDER:
            pharmacy.credit_exhausted_at = datetime.utcnow()
    elif pharmacy.credit_exhausted_at is None:
        pharmacy.credit_exhausted_at = datetime.utcnow()
    remaining = pharmacy.credit_balance // CREDIT_PER_ORDER
    if remaining == CREDIT_ALERT_ORDERS:
        record_event(db, EVENTS_TOPIC, "honam.pharmacy.credit_low",
                     {"pharmacy_id": pharmacy.id, "orders_left": remaining}, key=f"pharmacy-{pharmacy.id}")


# ── Coursiers ────────────────────────────────────────────────────────────


def rides_left(db: Session, courier: CourierProfile, now: Optional[datetime] = None) -> int:
    """Le solde de courses, RECALCULÉ depuis le registre (BM-07)."""
    now = now or datetime.utcnow()
    total = db.query(func.coalesce(func.sum(CourierLedgerEntry.rides), 0)).filter(
        CourierLedgerEntry.courier_id == courier.id,
        (CourierLedgerEntry.period_end.is_(None)) | (CourierLedgerEntry.period_end > now),
    ).scalar()
    return max(int(total or 0), 0)


def refresh_courier_status(courier: CourierProfile, now: Optional[datetime] = None) -> str:
    now = now or datetime.utcnow()
    if courier.status == "TRIAL" and courier.trial_ends_at and courier.trial_ends_at < now:
        courier.status = "ENDED"
    elif courier.status == "MEMBER" and courier.membership_until and courier.membership_until < now:
        courier.status = "ENDED"
    return courier.status


def carry_over_credit(db: Session, courier: CourierProfile, now: Optional[datetime] = None) -> bool:
    """Fin du mois d'un pack : si Honam n'a pas proposé assez de courses, le
    crédit restant passe au mois suivant et Honam offre un mois de Win Pokou.
    Si le coursier a laissé passer 3 courses proposées, le crédit reste
    reporté mais l'adhésion du mois est due (pas de mois offert). Une seule
    fois par période. Renvoie vrai quand un report a eu lieu."""
    now = now or datetime.utcnow()
    ended = courier.pack_until
    if courier.status not in ("MEMBER", "ENDED") or ended is None or ended > now:
        return False
    if courier.credit_carried_until == ended:
        return False
    remaining = int(db.query(func.coalesce(func.sum(CourierLedgerEntry.rides), 0)).filter(
        CourierLedgerEntry.courier_id == courier.id,
        CourierLedgerEntry.period_end == ended,
    ).scalar() or 0)
    courier.credit_carried_until = ended
    declined = courier.declined_rides or 0
    courier.declined_rides = 0
    if remaining <= 0:
        return False
    new_end = now + timedelta(days=CARRY_OVER_DAYS)
    db.add(CourierLedgerEntry(
        courier_id=courier.id, kind="CARRY", rides=remaining, pack=courier.current_pack, period_end=new_end,
    ))
    courier.pack_until = new_end
    db.flush()
    if declined < MAX_DECLINES_FOR_FREE_MONTH:
        # Le mois d'adhésion offert : l'adhésion court avec le crédit.
        courier.membership_until = new_end
        courier.status = "MEMBER"
    return True


def launch_active(db: Session, country: str, now: Optional[datetime] = None) -> bool:
    """Les deux premiers mois de Honam dans le pays (« ville qui ouvre ») :
    l'adhésion Win Pokou est offerte ; les 5 courses d'essai sont gratuites,
    ensuite le coursier prend un pack (maquette du 21 déc.). Fixé par l'équipe (`honam_launch_until` dans la
    configuration du pays), jamais déduit."""
    until = country_config(db, country).get("honam_launch_until")
    if not until:
        return False
    try:
        return (now or datetime.utcnow()) < datetime.fromisoformat(str(until))
    except ValueError:
        return False


def refresh_courier(db: Session, courier: CourierProfile, now: Optional[datetime] = None) -> str:
    """Le report du crédit d'abord, puis l'état (essai ou adhésion échus)."""
    carry_over_credit(db, courier, now)
    return refresh_courier_status(courier, now)


def courier_can_accept(db: Session, courier: CourierProfile) -> tuple[bool, Optional[str]]:
    """BM-03 : essai en cours, ou adhésion Win Pokou active, ET au moins une
    course dans le pack. Pendant le lancement, l'adhésion est offerte mais
    les courses se décomptent toujours (5 gratuites, puis le pack)."""
    status = refresh_courier(db, courier)
    if status == "SUSPENDED":
        return False, "Compte coursier suspendu"
    if status in ("PENDING", "INCOMPLETE"):
        return False, "Candidature en cours de vérification"
    if status == "REJECTED":
        # Candidature refusée par l'équipe : pas de course, même pendant
        # la période de lancement.
        return False, "Candidature non retenue"
    if status == "ENDED" and not launch_active(db, courier.country):
        return False, "Adhésion Win Pokou nécessaire"
    if rides_left(db, courier) <= 0:
        return False, "Plus de course dans votre pack : passez au pack supérieur"
    return True, None


def start_trial(db: Session, courier: CourierProfile) -> None:
    now = datetime.utcnow()
    courier.status = "TRIAL"
    courier.trial_ends_at = now + timedelta(days=30)
    db.add(CourierLedgerEntry(
        courier_id=courier.id, kind="TRIAL", rides=COURIER_TRIAL_RIDES,
        pack="TRIAL", period_end=courier.trial_ends_at,
    ))


def record_ride(db: Session, courier: CourierProfile, order: HonamOrder) -> None:
    """BM-04 : une course n'est décomptée qu'à la remise validée par le code.
    Pendant le lancement aussi (seule l'adhésion y est offerte). Une adhésion expirée entre-temps ne change rien : on ne coupe jamais une
    course en cours."""
    db.add(CourierLedgerEntry(
        courier_id=courier.id, kind="RIDE", rides=-1, order_id=order.id,
        period_end=courier.pack_until or courier.trial_ends_at,
    ))


def record_default(db: Session, courier: CourierProfile, order: HonamOrder, reason: Optional[str] = None) -> bool:
    """Renvoie vrai si ce défaut suspend le coursier (BM-05). Le défaut est
    daté et motivé : le coursier le voit et peut le contester 48 h
    (maquettes Coursiers 20 et 21)."""
    courier.defaults_count += 1
    db.add(CourierLedgerEntry(courier_id=courier.id, kind="DEFAULT", rides=0, order_id=order.id))
    now = datetime.utcnow()
    db.add(CourierDefault(
        courier_id=courier.id, order_id=order.id, pharmacy_id=order.pharmacy_id,
        reason=(reason or "Défaut de livraison").strip()[:255],
        contest_until=now + timedelta(hours=DEFAULT_CONTEST_HOURS), created_at=now,
    ))
    if courier.defaults_count >= MAX_COURIER_DEFAULTS and courier.status != "SUSPENDED":
        courier.status = "SUSPENDED"
        courier.suspended_at = datetime.utcnow()
        record_event(db, EVENTS_TOPIC, "honam.courier.suspended",
                     {"courier_user_id": courier.user_id, "defaults": courier.defaults_count},
                     key=f"courier-{courier.user_id}")
        return True
    return False


def queen_unlocked(db: Session, courier: CourierProfile, now: Optional[datetime] = None) -> bool:
    """Queen Pokou : débloqué sans défaut de livraison le mois précédent."""
    now = now or datetime.utcnow()
    month_start = datetime(now.year, now.month, 1)
    previous_start = (month_start - timedelta(days=1)).replace(day=1)
    return db.query(CourierLedgerEntry.id).filter(
        CourierLedgerEntry.courier_id == courier.id,
        CourierLedgerEntry.kind == "DEFAULT",
        CourierLedgerEntry.created_at >= previous_start,
        CourierLedgerEntry.created_at < month_start,
    ).first() is None


def served_cities(db: Session, country: Optional[str]) -> list[str]:
    return list(country_config(db, country).get("honam_cities") or [])


def city_served_key(value: str) -> str:
    """La clé de comparaison d'un nom de ville, sans casse ni accents."""
    import unicodedata

    return unicodedata.normalize("NFKD", value).encode("ascii", "ignore").decode().strip().lower()


def city_served(db: Session, country: Optional[str], city: Optional[str]) -> bool:
    """Comparaison sans casse ni accents : « lome » vaut « Lomé »."""
    return bool(city) and city_served_key(city) in {city_served_key(c) for c in served_cities(db, country)}


def new_referral_code(db: Session) -> str:
    alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
    while True:
        code = "".join(secrets.choice(alphabet) for _ in range(6))
        if not db.query(CourierProfile.id).filter(CourierProfile.referral_code == code).first():
            return code


def reward_referrer(db: Session, courier: CourierProfile) -> bool:
    """À la PREMIÈRE course livrée du filleul, une seule fois : le parrain
    reçoit ses courses offertes. Écrites au registre comme le reste."""
    if courier.referred_by_id is None or courier.referral_rewarded_at is not None:
        return False
    referrer = db.query(CourierProfile).filter(CourierProfile.id == courier.referred_by_id).first()
    courier.referral_rewarded_at = datetime.utcnow()
    if referrer is None or referrer.status == "SUSPENDED":
        return False
    now = datetime.utcnow()
    period_end = max(
        [d for d in (referrer.pack_until, referrer.trial_ends_at) if d and d > now],
        default=now + timedelta(days=30),
    )
    db.add(CourierLedgerEntry(courier_id=referrer.id, kind="GIFT", rides=REFERRAL_GIFT_RIDES,
                              pack="GIFT", period_end=period_end))
    record_event(db, EVENTS_TOPIC, "honam.courier.referral_rewarded",
                 {"courier_user_id": referrer.user_id, "rides": REFERRAL_GIFT_RIDES}, key=f"courier-{referrer.user_id}")
    return True


def recommended_pack(db: Session, courier: CourierProfile, now: Optional[datetime] = None) -> str:
    """Fin d'essai (maquette Coursiers 12) : le pack qui couvre l'activité
    RÉELLE des 30 derniers jours, pas le plus cher."""
    now = now or datetime.utcnow()
    delivered = db.query(func.count(CourierLedgerEntry.id)).filter(
        CourierLedgerEntry.courier_id == courier.id,
        CourierLedgerEntry.kind.in_(("RIDE", "LAUNCH")),
        CourierLedgerEntry.created_at >= now - timedelta(days=30),
    ).scalar() or 0
    for code in PACK_ORDER[:-1]:
        if delivered <= PACKS[code]["rides"]:
            return code
    return "QUEEN" if queen_unlocked(db, courier, now) else "OSEI_TUTU"


def upgrade_price(country: str, current: Optional[str], target: str) -> int:
    """Passer au pack supérieur en payant la différence (BM-03)."""
    if current and current in PACKS and PACK_ORDER.index(target) > PACK_ORDER.index(current):
        return pack_price(country, target) - pack_price(country, current)
    return pack_price(country, target)


# ── Commandes ────────────────────────────────────────────────────────────

#: Les transitions permises. Toute autre est refusée par `transition`.
TRANSITIONS = {
    "SUBMITTED": {"QUOTED", "REJECTED", "CANCELLED"},
    "QUOTED": {"ACCEPTED", "EXPIRED", "CANCELLED", "QUOTED"},
    "ACCEPTED": {"PAID", "CANCELLED"},
    "PAID": {"READY", "CANCELLED"},
    # READY → DELIVERED : le retrait à l'officine, sans coursier.
    "READY": {"IN_DELIVERY", "DELIVERED"},
    "IN_DELIVERY": {"DELIVERED", "READY"},
    "DELIVERED": set(),
    "REJECTED": set(),
    "EXPIRED": set(),
    "CANCELLED": set(),
}


class TransitionError(Exception):
    pass


def transition(db: Session, order: HonamOrder, status: str, actor_id: Optional[int], note: Optional[str] = None) -> None:
    if status not in TRANSITIONS.get(order.status, set()):
        raise TransitionError(f"Impossible de passer de {order.status} à {status}")
    order.status = status
    order.updated_at = datetime.utcnow()
    if status not in ("READY", "IN_DELIVERY"):
        # Hors de la course, plus aucune position du coursier : jamais
        # conservée après la livraison (livrée, annulée, expirée...).
        order.courier_latitude = order.courier_longitude = order.courier_location_at = None
    if status == "READY":
        # Prête (ou revenue prête après un défaut) : une nouvelle recherche
        # de coursier commence.
        order.dispatch_started_at = order.updated_at
        order.dispatch_cancelled_at = None
    db.add(HonamOrderEvent(order_id=order.id, actor_id=actor_id, status=status, note=note))
    # Aucune donnée de santé dans le flux : ni ordonnance, ni médicament.
    record_event(db, EVENTS_TOPIC, f"honam.order.{status.lower()}", {
        "order_id": order.id, "pharmacy_id": order.pharmacy_id,
        "patient_id": order.patient_id, "courier_id": order.courier_id,
    }, key=f"order-{order.id}")


def expire_quote_if_due(db: Session, order: HonamOrder) -> None:
    """Les délais qui font bouger une commande sans que personne n'agisse :
    le devis sans réponse, et le produit manquant sans choix de la patiente
    (tout est alors annulé et remboursé)."""
    now = datetime.utcnow()
    if order.status == "QUOTED" and order.quote_expires_at and order.quote_expires_at < now:
        transition(db, order, "EXPIRED", None, "Devis sans réponse")
    elif (
        order.status == "PAID"
        and order.missing_amount is not None
        and order.missing_choice is None
        and order.missing_reported_at is not None
        and order.missing_reported_at + timedelta(minutes=MISSING_CHOICE_MINUTES) < now
    ):
        order.missing_choice = "CANCEL"
        order.refund_requested_at = now
        order.refund_reason = order.missing_reason
        order.refund_due = (order.medicines_total or 0) + (order.delivery_price or 0)
        transition(db, order, "CANCELLED", None, "Sans réponse après un produit manquant : commande annulée et remboursée")


def courier_age(birth_date, today=None) -> int:
    today = today or datetime.utcnow().date()
    return today.year - birth_date.year - ((today.month, today.day) < (birth_date.month, birth_date.day))


def eta_minutes(distance: Optional[float], transport: Optional[str]) -> Optional[int]:
    """Une estimation, pas une promesse : la distance à vol d'oiseau à
    l'allure du moyen de transport, arrondie à la minute supérieure."""
    if distance is None:
        return None
    speed = TRANSPORTS.get(transport or "MOTO", TRANSPORTS["MOTO"])["speed_kmh"]
    return max(1, math.ceil(distance / speed * 60))


def courier_chat_open(order: HonamOrder, now: Optional[datetime] = None) -> bool:
    """La discussion avec le coursier (et l'appel relayé) : pendant la
    course, puis 24 heures après la livraison (maquette Officine 10)."""
    if order.courier_id is None or order.status not in ("READY", "IN_DELIVERY", "DELIVERED"):
        return False
    if order.status == "DELIVERED" and order.delivered_at is not None:
        return order.delivered_at + timedelta(hours=COURIER_CHAT_HOURS) > (now or datetime.utcnow())
    return True


def new_delivery_code() -> str:
    return f"{secrets.randbelow(10 ** 6):06d}"
