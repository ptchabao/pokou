"""Djembé — les règles, écrites une fois (cahier 14, CGV F1 et F2).

- Commission de 8 % par billet vendu, HORS frais de paiement, qui sont
  déduits en plus ; spectacles gratuits sur réservation : sans commission.
- L'argent reste au séquestre jusqu'au spectacle ; versement 48 h après.
- Annulation par l'organisateur : acheteurs remboursés en entier ; il doit
  les 8 % sur les billets vendus et les frais de paiement des
  remboursements ; pas de nouvelle billetterie tant qu'ils sont dus.
  Annulation imposée par les autorités : frais de paiement seulement.
- Report : billets valables ; remboursement à la demande jusqu'à 7 jours
  avant la nouvelle date.
- Code du billet : un HMAC de la fenêtre de 30 secondes en cours, avec le
  secret du billet (DJB-03). Une capture ne passe plus à la fenêtre suivante.
"""
import hashlib
import hmac
import re
import secrets
from dataclasses import dataclass
from datetime import datetime, timedelta, timezone
from decimal import Decimal
from typing import Optional

from sqlalchemy.orm import Session

from app.models import DjembeCharge, DjembeOrder, DjembeOrganizer, DjembeShow
from app.services.escrow_fees import payment_fee, percent_of

COMMISSION_RATE = Decimal("0.08")
PAYOUT_DELAY = timedelta(hours=48)
POSTPONED_REFUND_LIMIT = timedelta(days=7)
#: La 1re année, l'organisateur ne paie que la commission ; ensuite, aussi
#: Pokou certifié Pro les mois où sa billetterie est ouverte (F1).
FIRST_YEAR = timedelta(days=365)
#: Pokou certifié Pro, facturé par le commercial (jamais dans l'application).
PRO_MONTHLY_XOF = 3500
PRO_MONTHLY_EUR_HT = "6,99"
MAX_TICKETS_PER_ORDER = 10
#: Un paiement ouvert garde ses places ce temps-là ; au-delà, elles
#: reviennent à la vente.
PENDING_HOLD = timedelta(minutes=30)

CATEGORIES = ("CONCERT", "HUMOUR", "THEATRE", "FESTIVAL", "AUTRE")
OPEN_STATUSES = ("ON_SALE", "POSTPONED")
CANCELLED_STATUSES = ("CANCELLED", "CANCELLED_AUTHORITIES")

# ── Code tournant ────────────────────────────────────────────────────────

CODE_PREFIX = "DJB1"
WINDOW_SECONDS = 30
#: Une fenêtre de tolérance de chaque côté : l'horloge du téléphone et celle
#: du contrôle ne sont jamais exactement d'accord.
WINDOW_TOLERANCE = 1
_CODE = re.compile(r"^DJB1:(\d{1,12}):(\d{1,12}):([0-9a-f]{12})$")


def new_secret() -> str:
    return secrets.token_hex(32)


def window_at(at: datetime) -> int:
    """La fenêtre de 30 s. Une date sans fuseau est en UTC (comme toutes
    les dates en base) — jamais l'heure locale du serveur, qui décalerait
    les codes de ceux calculés par le téléphone."""
    if at.tzinfo is None:
        at = at.replace(tzinfo=timezone.utc)
    return int(at.timestamp()) // WINDOW_SECONDS


def otp(secret: str, ticket_id: int, window: int) -> str:
    digest = hmac.new(bytes.fromhex(secret), f"{ticket_id}:{window}".encode(), hashlib.sha256).hexdigest()
    return digest[:12]


def ticket_code(secret: str, ticket_id: int, at: datetime) -> str:
    window = window_at(at)
    return f"{CODE_PREFIX}:{ticket_id}:{window}:{otp(secret, ticket_id, window)}"


@dataclass(frozen=True)
class ParsedCode:
    ticket_id: int
    window: int
    otp: str


def parse_code(raw: str) -> Optional[ParsedCode]:
    match = _CODE.match((raw or "").strip())
    if not match:
        return None
    return ParsedCode(int(match.group(1)), int(match.group(2)), match.group(3))


def code_matches(secret: str, parsed: ParsedCode, now: datetime) -> bool:
    """Vrai si le code est celui du billet ET de la fenêtre en cours (à une
    fenêtre près). Une capture d'écran rejouée plus tard échoue ici."""
    if abs(window_at(now) - parsed.window) > WINDOW_TOLERANCE:
        return False
    return hmac.compare_digest(otp(secret, parsed.ticket_id, parsed.window), parsed.otp)


# ── Argent ───────────────────────────────────────────────────────────────


def commission_for(amount: int) -> int:
    return percent_of(amount, COMMISSION_RATE)


def settle_order_amounts(db: Session, order: DjembeOrder) -> None:
    """Au paiement : la commission (8 % hors frais) et les frais du
    prestataire, retenus au versement. Un billet gratuit : rien."""
    if order.amount <= 0:
        order.commission = 0
        order.payment_fee = 0
        return
    order.commission = commission_for(order.amount)
    order.payment_fee = payment_fee(db, order.amount)


def payout_due_at(show: DjembeShow) -> datetime:
    return (show.ends_at or show.starts_at) + PAYOUT_DELAY


def first_year_until(organizer: DjembeOrganizer) -> datetime:
    return organizer.opened_at + FIRST_YEAR


def open_charges(db: Session, organizer_id: int) -> list[DjembeCharge]:
    return db.query(DjembeCharge).filter(
        DjembeCharge.organizer_id == organizer_id, DjembeCharge.status == "OPEN",
    ).order_by(DjembeCharge.id).all()


def amount_owed(db: Session, organizer_id: int) -> int:
    return sum(c.amount for c in open_charges(db, organizer_id))


def can_open_box_office(db: Session, organizer: DjembeOrganizer) -> tuple[bool, Optional[str]]:
    """F2 : tant que les sommes dues après une annulation ne sont pas
    réglées, pas de nouvelle billetterie."""
    if organizer.status != "ACTIVE":
        return False, "Espace organisateur suspendu : contactez votre commercial."
    owed = amount_owed(db, organizer.id)
    if owed > 0:
        return False, f"Vous devez encore {owed} FCFA après une annulation : réglez-les avant d'ouvrir une billetterie."
    return True, None


def cancellation_charges(db: Session, show: DjembeShow, paid_amount: int, by_authorities: bool) -> list[tuple[str, int]]:
    """Ce que l'organisateur doit pour un spectacle annulé : les 8 % sur
    les billets vendus (sauf annulation imposée par les autorités) et les
    frais de paiement des remboursements."""
    if paid_amount <= 0:
        return []
    charges = []
    if not by_authorities:
        charges.append(("COMMISSION", commission_for(paid_amount)))
    charges.append(("REFUND_FEES", payment_fee(db, paid_amount)))
    return [(kind, amount) for kind, amount in charges if amount > 0]


def refund_allowed_after_postponement(show: DjembeShow, now: datetime) -> bool:
    return show.status == "POSTPONED" and now <= show.starts_at - POSTPONED_REFUND_LIMIT


@dataclass
class PayoutFigures:
    gross: int
    commission: int
    payment_fees: int
    deductions: int
    net: int
    charge_ids: list[int]


def payout_figures(db: Session, show: DjembeShow, orders: list[DjembeOrder]) -> PayoutFigures:
    """Ce que reçoit l'organisateur : ventes − 8 % − frais de paiement,
    moins ce qu'il doit encore après une annulation, tant que ça tient
    dans le versement (le reste reste dû et lui sera facturé)."""
    gross = sum(o.amount for o in orders)
    commission = sum(o.commission for o in orders)
    fees = sum(o.payment_fee for o in orders)
    available = gross - commission - fees
    deductions, charge_ids = 0, []
    for charge in open_charges(db, show.organizer_id):
        if deductions + charge.amount > available:
            break
        deductions += charge.amount
        charge_ids.append(charge.id)
    return PayoutFigures(gross, commission, fees, deductions, available - deductions, charge_ids)
