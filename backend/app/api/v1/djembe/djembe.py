"""Djembé — billetterie de spectacles (lot 3, chantier 28E).

Trois publics :
- le public (`/djembe/...`) : spectacles de la ville, achat pour soi ou pour
  un proche, mes billets au code tournant, don d'un billet à un contact,
  remboursement après un report ;
- l'organisateur (`/djembe/organizer/...`) : espace ouvert par un commercial
  sur un compte Pokou certifié Pro — créer un spectacle, suivre ventes,
  commission, frais et versement prévu, reporter ou annuler, contrôler les
  entrées (en ligne, ou hors ligne avec la liste chargée avant l'ouverture) ;
- la console (`/admin/djembe/...`) : organisateurs, spectacles, séquestre,
  versements 48 h après le spectacle, remboursements, sommes dues.

Le service est FERMÉ par défaut : module d'équipe `djembe` (console,
Modules) ET module du pays (console, Pays). Fermé, chaque route du public et
de l'organisateur répond 404 ; les routes sont réservées aux 18 ans
(routeur, `require_adult`).
"""
from datetime import datetime, timedelta, timezone
from typing import List, Literal, Optional

from fastapi import APIRouter, Depends, HTTPException, Query, Request
from pydantic import BaseModel, Field, model_validator
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.api.v1.admin.admin import _audit
from app.core.countries import country_of_phone, module_open
from app.core.database import get_db
from app.core.permissions import require_permission
from app.core.security import get_current_user
from app.models import (
    CertifiedProApplication,
    Contact,
    DjembeCharge,
    DjembeEntry,
    DjembeOrder,
    DjembeOrganizer,
    DjembePayout,
    DjembeShow,
    DjembeTicket,
    DjembeTicketCategory,
    MarketplacePayment,
    User,
)
from app.services.djembe import rules
from app.services.notifications.inbox import notify

router = APIRouter(prefix="/djembe", tags=["Djembé"])
admin_router = APIRouter(prefix="/admin/djembe", tags=["Administration — Djembé"])

MODULE = "djembe"
PAYMENT_KIND = "DJEMBE_TICKETS"
#: La liste du contrôle hors ligne se charge à partir de 24 h avant le
#: spectacle, et jusqu'à 6 h après sa fin.
CONTROL_LIST_FROM = timedelta(hours=24)
CONTROL_LIST_UNTIL = timedelta(hours=6)


# ── Accès ────────────────────────────────────────────────────────────────


def _user(db: Session, current_user: dict) -> User:
    """Le service doit être ouvert par l'équipe ET dans le pays : sinon 404,
    comme `require_module` (un refus distinct révélerait un module fermé)."""
    user = db.get(User, current_user["user_id"])
    if user is None or not module_open(db, user.phone, MODULE):
        raise HTTPException(status_code=404, detail="Module indisponible")
    return user


def _organizer(db: Session, user: User) -> DjembeOrganizer:
    organizer = db.query(DjembeOrganizer).filter(DjembeOrganizer.user_id == user.id).first()
    if organizer is None:
        raise HTTPException(status_code=404, detail="Espace organisateur introuvable")
    return organizer


def _own_show(db: Session, organizer: DjembeOrganizer, show_id: int) -> DjembeShow:
    show = db.get(DjembeShow, show_id)
    if show is None or show.organizer_id != organizer.id:
        raise HTTPException(status_code=404, detail="Spectacle introuvable")
    return show


def _iso(value: Optional[datetime]) -> Optional[str]:
    return value.isoformat() if value else None


def _name(db: Session, user_id: Optional[int]) -> Optional[str]:
    user = db.get(User, user_id) if user_id else None
    return (user.full_name or None) if user else None


def _is_contact(db: Session, owner_id: int, other_id: int) -> bool:
    return db.query(Contact.id).filter(
        Contact.owner_user_id == owner_id, Contact.contact_user_id == other_id, Contact.is_blocked.is_(False),
    ).first() is not None


# ── Sérialisation ────────────────────────────────────────────────────────


def _sold(db: Session, category_id: int, now: datetime) -> int:
    """Places prises : billets payés, et paiements ouverts depuis moins de
    30 minutes (pour ne pas vendre deux fois la dernière place)."""
    paid = db.query(func.coalesce(func.sum(DjembeOrder.quantity), 0)).filter(
        DjembeOrder.category_id == category_id, DjembeOrder.status == "PAID",
    ).scalar() or 0
    held = db.query(func.coalesce(func.sum(DjembeOrder.quantity), 0)).filter(
        DjembeOrder.category_id == category_id, DjembeOrder.status == "PENDING",
        DjembeOrder.created_at > now - rules.PENDING_HOLD,
    ).scalar() or 0
    return int(paid) + int(held)


def _categories(db: Session, show: DjembeShow) -> list[DjembeTicketCategory]:
    return db.query(DjembeTicketCategory).filter(DjembeTicketCategory.show_id == show.id).order_by(
        DjembeTicketCategory.position, DjembeTicketCategory.id).all()


def _show_json(db: Session, show: DjembeShow, *, detail: bool = False) -> dict:
    now = datetime.utcnow()
    organizer = db.get(DjembeOrganizer, show.organizer_id)
    categories = _categories(db, show)
    prices = [c.price for c in categories]
    data = {
        "id": show.id,
        "title": show.title,
        "artist": show.artist,
        "category": show.category,
        "city": show.city,
        "venue": show.venue,
        "starts_at": _iso(show.starts_at),
        "ends_at": _iso(show.ends_at),
        "doors_at": _iso(show.doors_at),
        "currency": show.currency,
        "status": show.status,
        "postponed_from": _iso(show.postponed_from),
        "min_price": min(prices) if prices else 0,
        "free": bool(prices) and max(prices) == 0,
        "organizer": {"id": organizer.id, "name": organizer.name, "certified_pro": True} if organizer else None,
        "on_sale": show.status in rules.OPEN_STATUSES and now < (show.sales_close_at or show.starts_at),
    }
    if detail:
        data["description"] = show.description
        data["cancel_reason"] = show.cancel_reason
        data["categories"] = [
            {
                "id": c.id, "name": c.name, "description": c.description, "price": c.price,
                "remaining": max(c.capacity - _sold(db, c.id, now), 0),
            }
            for c in categories
        ]
    return data


def _ticket_json(db: Session, ticket: DjembeTicket, *, with_secret: bool) -> dict:
    show = db.get(DjembeShow, ticket.show_id)
    category = db.get(DjembeTicketCategory, ticket.category_id)
    order = db.get(DjembeOrder, ticket.order_id)
    data = {
        "id": ticket.id,
        "seq": ticket.seq,
        "count": order.quantity if order else 1,
        "status": ticket.status,
        "category": category.name if category else None,
        "holder_name": _name(db, ticket.holder_id),
        "used_at": _iso(ticket.used_at),
        "given_by": _name(db, ticket.given_by_id),
        "given": ticket.given_by_id is not None,
        "show": _show_json(db, show) if show else None,
    }
    # Le secret du code tournant : au détenteur actuel seulement, pour
    # afficher le code même sans réseau (NFR-14).
    if with_secret and ticket.status == "VALID":
        data["secret"] = ticket.secret
        data["window_seconds"] = rules.WINDOW_SECONDS
    # Spectacle reporté : l'acheteur qui détient le billet peut demander le
    # remboursement de sa commande jusqu'à 7 jours avant la nouvelle date.
    if order and show and order.buyer_id == ticket.holder_id and order.status == "PAID" \
            and rules.refund_allowed_after_postponement(show, datetime.utcnow()):
        data["refund_order_id"] = order.id
    return data


def _order_json(db: Session, order: DjembeOrder) -> dict:
    show = db.get(DjembeShow, order.show_id)
    category = db.get(DjembeTicketCategory, order.category_id)
    now = datetime.utcnow()
    return {
        "id": order.id,
        "status": order.status,
        "escrow": order.escrow,
        "quantity": order.quantity,
        "unit_price": order.unit_price,
        "amount": order.amount,
        "currency": order.currency,
        "category": category.name if category else None,
        "beneficiary": _name(db, order.beneficiary_id) if order.beneficiary_id else None,
        "paid_at": _iso(order.paid_at),
        "refunded_at": _iso(order.refunded_at),
        "refund_requested_at": _iso(order.refund_requested_at),
        "show": _show_json(db, show) if show else None,
        "refundable": bool(show and order.status == "PAID" and rules.refund_allowed_after_postponement(show, now)),
    }


# ── Le public ────────────────────────────────────────────────────────────


@router.get("/shows")
def list_shows(
    city: Optional[str] = Query(None, max_length=80),
    category: Optional[str] = Query(None, max_length=10),
    q: Optional[str] = Query(None, max_length=80),
    week: bool = False,
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    """DJE-1 : les spectacles à venir du pays (de la ville choisie), les plus
    proches d'abord. Chaque organisateur est un compte Pokou certifié Pro."""
    user = _user(db, current_user)
    now = datetime.utcnow()
    country = country_of_phone(user.phone)
    query = db.query(DjembeShow).join(DjembeOrganizer, DjembeOrganizer.id == DjembeShow.organizer_id).filter(
        DjembeShow.status.in_(rules.OPEN_STATUSES), DjembeShow.starts_at > now,
        DjembeOrganizer.status == "ACTIVE",
    )
    if country:
        query = query.filter(DjembeShow.country == country)
    if city:
        query = query.filter(func.lower(DjembeShow.city) == city.strip().lower())
    if category:
        query = query.filter(DjembeShow.category == category.upper())
    if week:
        query = query.filter(DjembeShow.starts_at <= now + timedelta(days=7))
    if q:
        like = f"%{q.strip().lower()}%"
        query = query.filter(
            func.lower(DjembeShow.title).like(like) | func.lower(func.coalesce(DjembeShow.artist, "")).like(like)
            | func.lower(DjembeShow.venue).like(like)
        )
    shows = query.order_by(DjembeShow.starts_at).limit(100).all()
    cities = sorted({c for (c,) in db.query(DjembeShow.city).filter(
        DjembeShow.status.in_(rules.OPEN_STATUSES), DjembeShow.starts_at > now,
        *( [DjembeShow.country == country] if country else []),
    )})
    return {"items": [_show_json(db, s) for s in shows], "cities": cities, "categories": list(rules.CATEGORIES)}


@router.get("/shows/{show_id}")
def show_detail(show_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    _user(db, current_user)
    show = db.get(DjembeShow, show_id)
    if show is None:
        raise HTTPException(status_code=404, detail="Spectacle introuvable")
    return _show_json(db, show, detail=True)


class OrderBody(BaseModel):
    category_id: int
    quantity: int = Field(..., ge=1, le=rules.MAX_TICKETS_PER_ORDER)
    #: « Offrir à un proche » : un contact Pokou, qui reçoit les billets à
    #: son nom (DJB-02).
    beneficiary_user_id: Optional[int] = None
    method: Literal["mobile_money", "card"] = "mobile_money"
    #: Le compte Mobile Money choisi, s'il n'est pas le numéro du compte.
    client_phone: Optional[str] = Field(None, max_length=32)


@router.post("/shows/{show_id}/orders", status_code=201)
def buy_tickets(show_id: int, body: OrderBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """DJE-3 : le prix affiché est le prix payé (DJB-01) — aucun frais en
    plus pour l'acheteur. L'argent part au séquestre à la confirmation."""
    from app.services.marketplace.marketplace_monetization_service import create_payment

    user = _user(db, current_user)
    now = datetime.utcnow()
    show = db.get(DjembeShow, show_id)
    if show is None:
        raise HTTPException(status_code=404, detail="Spectacle introuvable")
    if show.status not in rules.OPEN_STATUSES or now >= (show.sales_close_at or show.starts_at):
        raise HTTPException(status_code=409, detail="La billetterie de ce spectacle est fermée")
    category = db.get(DjembeTicketCategory, body.category_id)
    if category is None or category.show_id != show.id:
        raise HTTPException(status_code=404, detail="Catégorie introuvable")
    if _sold(db, category.id, now) + body.quantity > category.capacity:
        raise HTTPException(status_code=409, detail="Plus assez de places dans cette catégorie")
    beneficiary_id = None
    if body.beneficiary_user_id and body.beneficiary_user_id != user.id:
        if not _is_contact(db, user.id, body.beneficiary_user_id):
            raise HTTPException(status_code=422, detail="Choisis un contact Pokou")
        beneficiary_id = body.beneficiary_user_id
    amount = category.price * body.quantity
    order = DjembeOrder(
        buyer_id=user.id, show_id=show.id, category_id=category.id, quantity=body.quantity,
        unit_price=category.price, amount=amount, currency=show.currency, beneficiary_id=beneficiary_id,
        method="free" if amount == 0 else body.method,
    )
    db.add(order)
    db.flush()
    if amount == 0:
        # Gratuit, sur réservation : pas de paiement, pas de commission.
        _confirm_order(db, order, now)
        db.commit()
        return {"order": _order_json(db, order), "payment": None}
    try:
        payment = create_payment(
            db, user, kind=PAYMENT_KIND, amount=amount,
            description=f"Djembé · {show.title} · {body.quantity} billet(s)",
            metadata={"djembe_order_id": order.id, "show_id": show.id},
            client_phone=body.client_phone, method=body.method,
        )
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    order = db.get(DjembeOrder, order.id)
    order.payment_id = payment.id
    db.commit()
    from app.api.v1.modules.common import payment_json

    return {"order": _order_json(db, order), "payment": payment_json(payment)}


def _confirm_order(db: Session, order: DjembeOrder, now: datetime) -> None:
    """Le paiement est reçu (ou la réservation gratuite faite) : l'argent est
    retenu au séquestre, les billets nominatifs existent."""
    if order.status == "PAID":
        return
    order.status = "PAID"
    order.paid_at = now
    order.escrow = "HELD" if order.amount > 0 else "NONE"
    rules.settle_order_amounts(db, order)
    holder = order.beneficiary_id or order.buyer_id
    for seq in range(1, order.quantity + 1):
        db.add(DjembeTicket(
            order_id=order.id, show_id=order.show_id, category_id=order.category_id, holder_id=holder,
            seq=seq, secret=rules.new_secret(),
        ))
    db.flush()
    show = db.get(DjembeShow, order.show_id)
    if order.beneficiary_id:
        notify(db, [order.beneficiary_id], service="djembe", title="Djembé",
               body=f"{_name(db, order.buyer_id) or 'Un proche'} t'offre {order.quantity} billet(s) pour {show.title}.",
               route="djembe/tickets")


def apply_confirmed_payment(db: Session, payment: MarketplacePayment) -> dict | None:
    """Appelé par `confirm_payment`, une seule fois par paiement."""
    if payment.kind != PAYMENT_KIND:
        return None
    order_id = (payment.metadata_json or {}).get("djembe_order_id")
    order = db.get(DjembeOrder, order_id) if order_id else None
    if order is None or order.payment_id not in (None, payment.id) or order.buyer_id != payment.user_id:
        return None
    order.payment_id = payment.id
    _confirm_order(db, order, datetime.utcnow())
    return {"djembe_order_id": order.id}


@router.get("/tickets")
def my_tickets(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """DJE-4 : mes billets, avec le secret du code tournant (chargés avant
    usage pour s'afficher sans réseau, NFR-14)."""
    user = _user(db, current_user)
    tickets = db.query(DjembeTicket).filter(DjembeTicket.holder_id == user.id).order_by(DjembeTicket.id).all()
    return {"items": [_ticket_json(db, t, with_secret=True) for t in tickets], "server_time": _iso(datetime.utcnow())}


@router.get("/orders")
def my_orders(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _user(db, current_user)
    orders = db.query(DjembeOrder).filter(
        DjembeOrder.buyer_id == user.id, DjembeOrder.status != "PENDING",
    ).order_by(DjembeOrder.id.desc()).limit(100).all()
    return {"items": [_order_json(db, o) for o in orders]}


class GiveBody(BaseModel):
    user_id: int


@router.post("/tickets/{ticket_id}/give")
def give_ticket(ticket_id: int, body: GiveBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Donner le 2e billet à un contact » : gratuit, à un contact Pokou,
    qui le reçoit à son nom. Le secret change : l'ancien code ne passe plus.
    Aucun transfert payant (revente hors Pokou interdite, CGU art. 11)."""
    user = _user(db, current_user)
    ticket = db.get(DjembeTicket, ticket_id)
    if ticket is None or ticket.holder_id != user.id:
        raise HTTPException(status_code=404, detail="Billet introuvable")
    if ticket.status != "VALID":
        raise HTTPException(status_code=409, detail="Ce billet n'est plus valable")
    show = db.get(DjembeShow, ticket.show_id)
    if show.status in rules.CANCELLED_STATUSES or datetime.utcnow() >= (show.ends_at or show.starts_at):
        raise HTTPException(status_code=409, detail="Le spectacle est passé ou annulé")
    if body.user_id == user.id or not _is_contact(db, user.id, body.user_id) or db.get(User, body.user_id) is None:
        raise HTTPException(status_code=422, detail="Choisis un contact Pokou")
    ticket.given_by_id = user.id
    ticket.given_at = datetime.utcnow()
    ticket.holder_id = body.user_id
    ticket.secret = rules.new_secret()
    notify(db, [body.user_id], service="djembe", title="Djembé",
           body=f"{_name(db, user.id) or 'Un contact'} te donne un billet pour {show.title}.", route="djembe/tickets")
    db.commit()
    return _ticket_json(db, ticket, with_secret=False)


@router.post("/orders/{order_id}/refund")
def request_refund(order_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Spectacle reporté : remboursement à la demande, jusqu'à 7 jours avant
    la nouvelle date (F2). Les billets de la commande sont annulés."""
    user = _user(db, current_user)
    order = db.get(DjembeOrder, order_id)
    if order is None or order.buyer_id != user.id:
        raise HTTPException(status_code=404, detail="Commande introuvable")
    show = db.get(DjembeShow, order.show_id)
    if order.status != "PAID" or not rules.refund_allowed_after_postponement(show, datetime.utcnow()):
        raise HTTPException(status_code=409, detail="Remboursement impossible pour cette commande")
    if db.query(DjembeTicket.id).filter(DjembeTicket.order_id == order.id, DjembeTicket.status == "USED").first():
        raise HTTPException(status_code=409, detail="Un billet a déjà servi")
    _refund_order(db, order, "Spectacle reporté : remboursement demandé")
    db.commit()
    return _order_json(db, order)


def _refund_order(db: Session, order: DjembeOrder, reason: str) -> None:
    now = datetime.utcnow()
    order.status = "REFUNDED"
    order.refund_requested_at = now
    order.refund_reason = reason
    if order.escrow == "HELD":
        # Le remboursement intégral se fait depuis le séquestre ; la console
        # le trace (référence du prestataire).
        order.escrow = "REFUND_PENDING"
    order.commission = 0
    order.payment_fee = 0
    db.query(DjembeTicket).filter(DjembeTicket.order_id == order.id, DjembeTicket.status == "VALID").update(
        {DjembeTicket.status: "CANCELLED"}, synchronize_session=False)


# ── L'organisateur ───────────────────────────────────────────────────────


def _show_sales(db: Session, show: DjembeShow) -> dict:
    orders = db.query(DjembeOrder).filter(DjembeOrder.show_id == show.id, DjembeOrder.status == "PAID").all()
    categories = _categories(db, show)
    by_category = {c.id: 0 for c in categories}
    for order in orders:
        by_category[order.category_id] = by_category.get(order.category_id, 0) + order.quantity
    gross = sum(o.amount for o in orders)
    commission = sum(o.commission for o in orders)
    fees = sum(o.payment_fee for o in orders)
    payout = db.query(DjembePayout).filter(DjembePayout.show_id == show.id).first()
    entries = db.query(func.count(DjembeTicket.id)).filter(
        DjembeTicket.show_id == show.id, DjembeTicket.status == "USED").scalar() or 0
    sold = sum(by_category.values())
    return {
        "sold": sold,
        "capacity": sum(c.capacity for c in categories),
        "by_category": [
            {"id": c.id, "name": c.name, "price": c.price, "capacity": c.capacity, "sold": by_category.get(c.id, 0)}
            for c in categories
        ],
        "gross": gross,
        "commission": commission,
        "payment_fees": fees,
        "net": gross - commission - fees,
        "payout_due_at": _iso(rules.payout_due_at(show)),
        "payout": {"net": payout.net, "deductions": payout.deductions, "paid_at": _iso(payout.paid_at)} if payout else None,
        "entries": int(entries),
    }


def _organizer_json(db: Session, organizer: DjembeOrganizer) -> dict:
    owed = rules.amount_owed(db, organizer.id)
    allowed, reason = rules.can_open_box_office(db, organizer)
    return {
        "id": organizer.id,
        "name": organizer.name,
        "city": organizer.city,
        "country": organizer.country,
        "status": organizer.status,
        "opened_at": _iso(organizer.opened_at),
        "first_year_until": _iso(rules.first_year_until(organizer)),
        "commission_rate": float(rules.COMMISSION_RATE),
        "pro_monthly_price": rules.PRO_MONTHLY_XOF,
        "amount_owed": owed,
        "can_open_box_office": allowed,
        "blocked_reason": reason,
        "payout_account": organizer.payout_account,
    }


@router.get("/organizer/me")
def organizer_me(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """L'espace organisateur, ou 404 : l'entrée de Plus ne s'affiche que
    pour un compte ouvert par un commercial."""
    user = _user(db, current_user)
    organizer = _organizer(db, user)
    shows = db.query(DjembeShow).filter(DjembeShow.organizer_id == organizer.id).order_by(DjembeShow.starts_at.desc()).all()
    return {
        "organizer": _organizer_json(db, organizer),
        "shows": [{**_show_json(db, s), "sales": _show_sales(db, s)} for s in shows],
    }


class CategoryBody(BaseModel):
    name: str = Field(..., min_length=1, max_length=60)
    description: Optional[str] = Field(None, max_length=160)
    price: int = Field(..., ge=0, le=10_000_000)
    capacity: int = Field(..., ge=1, le=200_000)


class ShowBody(BaseModel):
    title: str = Field(..., min_length=2, max_length=160)
    artist: Optional[str] = Field(None, max_length=160)
    category: Literal["CONCERT", "HUMOUR", "THEATRE", "FESTIVAL", "AUTRE"] = "CONCERT"
    city: str = Field(..., min_length=2, max_length=80)
    venue: str = Field(..., min_length=2, max_length=200)
    description: Optional[str] = Field(None, max_length=4000)
    starts_at: datetime
    ends_at: Optional[datetime] = None
    doors_at: Optional[datetime] = None
    categories: List[CategoryBody] = Field(..., min_length=1, max_length=8)

    @model_validator(mode="after")
    def _dates(self):
        if self.ends_at and self.ends_at <= self.starts_at:
            raise ValueError("La fin doit suivre le début")
        if self.doors_at and self.doors_at > self.starts_at:
            raise ValueError("Les portes ouvrent avant le début")
        return self


def _naive(value: Optional[datetime]) -> Optional[datetime]:
    """Une date reçue avec son fuseau, ramenée en UTC sans fuseau (comme
    toutes les dates en base)."""
    if value is None or value.tzinfo is None:
        return value
    return value.astimezone(timezone.utc).replace(tzinfo=None)


@router.post("/organizer/shows", status_code=201)
def create_show(body: ShowBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Créer un spectacle » : la billetterie s'ouvre tout de suite, sauf
    si l'organisateur doit encore les sommes d'une annulation (F2)."""
    user = _user(db, current_user)
    organizer = _organizer(db, user)
    allowed, reason = rules.can_open_box_office(db, organizer)
    if not allowed:
        raise HTTPException(status_code=403, detail=reason)
    starts_at = _naive(body.starts_at)
    if starts_at <= datetime.utcnow():
        raise HTTPException(status_code=422, detail="La date du spectacle est passée")
    show = DjembeShow(
        organizer_id=organizer.id, title=body.title.strip(), artist=(body.artist or "").strip() or None,
        category=body.category, country=organizer.country, city=body.city.strip(), venue=body.venue.strip(),
        description=body.description, starts_at=starts_at, ends_at=_naive(body.ends_at), doors_at=_naive(body.doors_at),
        currency="XOF",
    )
    db.add(show)
    db.flush()
    for position, category in enumerate(body.categories):
        db.add(DjembeTicketCategory(
            show_id=show.id, name=category.name.strip(), description=category.description,
            price=category.price, capacity=category.capacity, position=position,
        ))
    db.commit()
    return {**_show_json(db, show, detail=True), "sales": _show_sales(db, show)}


@router.get("/organizer/shows/{show_id}")
def organizer_show(show_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """DJE-5 : billets vendus par catégorie, ventes, commission 8 %, frais
    de paiement, versé 48 h après le spectacle."""
    user = _user(db, current_user)
    show = _own_show(db, _organizer(db, user), show_id)
    return {**_show_json(db, show, detail=True), "sales": _show_sales(db, show)}


class PostponeBody(BaseModel):
    starts_at: datetime
    ends_at: Optional[datetime] = None
    doors_at: Optional[datetime] = None


@router.post("/organizer/shows/{show_id}/postpone")
def postpone_show(show_id: int, body: PostponeBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Report : les billets restent valables ; chaque acheteur peut demander
    son remboursement jusqu'à 7 jours avant la nouvelle date (F2)."""
    user = _user(db, current_user)
    show = _own_show(db, _organizer(db, user), show_id)
    new_start = _naive(body.starts_at)
    if show.status not in rules.OPEN_STATUSES:
        raise HTTPException(status_code=409, detail="Ce spectacle ne peut plus être reporté")
    if new_start <= show.starts_at:
        raise HTTPException(status_code=422, detail="La nouvelle date doit suivre l'ancienne")
    show.postponed_from = show.postponed_from or show.starts_at
    show.starts_at = new_start
    show.ends_at = _naive(body.ends_at)
    show.doors_at = _naive(body.doors_at)
    show.status = "POSTPONED"
    holders = {h for (h,) in db.query(DjembeTicket.holder_id).filter(
        DjembeTicket.show_id == show.id, DjembeTicket.status == "VALID")}
    buyers = {b for (b,) in db.query(DjembeOrder.buyer_id).filter(
        DjembeOrder.show_id == show.id, DjembeOrder.status == "PAID")}
    notify(db, holders | buyers, service="djembe", title="Djembé",
           body=f"{show.title} est reporté. Ton billet reste valable ; tu peux demander ton remboursement jusqu'à 7 jours avant la nouvelle date.",
           route="djembe/tickets")
    db.commit()
    return {**_show_json(db, show, detail=True), "sales": _show_sales(db, show)}


class CancelBody(BaseModel):
    reason: str = Field(..., min_length=3, max_length=255)


def _cancel_show(db: Session, show: DjembeShow, reason: str, *, by_authorities: bool) -> None:
    """Chaque acheteur est remboursé en entier ; l'organisateur doit les
    8 % sur les billets vendus (sauf autorités) et les frais de paiement
    des remboursements."""
    now = datetime.utcnow()
    orders = db.query(DjembeOrder).filter(DjembeOrder.show_id == show.id, DjembeOrder.status == "PAID").all()
    paid_amount = sum(o.amount for o in orders if o.escrow == "HELD")
    buyers = {o.buyer_id for o in orders}
    holders = {h for (h,) in db.query(DjembeTicket.holder_id).filter(
        DjembeTicket.show_id == show.id, DjembeTicket.status == "VALID")}
    for order in orders:
        _refund_order(db, order, f"Spectacle annulé : {reason}")
    show.status = "CANCELLED_AUTHORITIES" if by_authorities else "CANCELLED"
    show.cancelled_at = now
    show.cancel_reason = reason
    for kind, amount in rules.cancellation_charges(db, show, paid_amount, by_authorities):
        db.add(DjembeCharge(organizer_id=show.organizer_id, show_id=show.id, kind=kind, amount=amount))
    db.flush()
    notify(db, buyers | holders, service="djembe", title="Djembé",
           body=f"{show.title} est annulé. Tu es remboursé en entier.", route="djembe/tickets")


@router.post("/organizer/shows/{show_id}/cancel")
def cancel_show(show_id: int, body: CancelBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _user(db, current_user)
    show = _own_show(db, _organizer(db, user), show_id)
    if show.status not in rules.OPEN_STATUSES:
        raise HTTPException(status_code=409, detail="Ce spectacle ne peut plus être annulé")
    if datetime.utcnow() >= (show.ends_at or show.starts_at):
        raise HTTPException(status_code=409, detail="Le spectacle a déjà eu lieu")
    _cancel_show(db, show, body.reason.strip(), by_authorities=False)
    db.commit()
    return {**_show_json(db, show, detail=True), "sales": _show_sales(db, show),
            "amount_owed": rules.amount_owed(db, show.organizer_id)}


def _control_window_open(show: DjembeShow, now: datetime) -> bool:
    return show.starts_at - CONTROL_LIST_FROM <= now <= (show.ends_at or show.starts_at) + CONTROL_LIST_UNTIL


@router.get("/organizer/shows/{show_id}/control-list")
def control_list(show_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """La liste du contrôle hors ligne (DJB-05) : chaque billet et son
    secret, à charger avant l'ouverture des portes. Réservée à
    l'organisateur du spectacle, de 24 h avant à 6 h après."""
    user = _user(db, current_user)
    show = _own_show(db, _organizer(db, user), show_id)
    now = datetime.utcnow()
    if show.status in rules.CANCELLED_STATUSES:
        raise HTTPException(status_code=409, detail="Spectacle annulé")
    if not _control_window_open(show, now):
        raise HTTPException(status_code=409, detail="La liste se charge à partir de 24 h avant le spectacle")
    tickets = db.query(DjembeTicket).filter(DjembeTicket.show_id == show.id, DjembeTicket.status.in_(("VALID", "USED"))).all()
    categories = {c.id: c.name for c in _categories(db, show)}
    counts = dict(db.query(DjembeOrder.id, DjembeOrder.quantity).filter(DjembeOrder.show_id == show.id).all())
    return {
        "show_id": show.id,
        "generated_at": _iso(now),
        "window_seconds": rules.WINDOW_SECONDS,
        "tolerance": rules.WINDOW_TOLERANCE,
        "items": [
            {
                "ticket_id": t.id, "secret": t.secret, "category": categories.get(t.category_id),
                "holder_name": _name(db, t.holder_id), "seq": t.seq, "count": counts.get(t.order_id, 1),
                "status": t.status, "used_at": _iso(t.used_at), "used_gate": t.used_gate,
            }
            for t in tickets
        ],
    }


def _entry_result(db: Session, show: DjembeShow, ticket: Optional[DjembeTicket], gate: Optional[str],
                  scanned_by: int, at: datetime, offline: bool) -> dict:
    """Vise un billet : VALID (entrée validée), ALREADY_USED (avec l'heure
    et la porte de la première entrée), CANCELLED ou INVALID."""
    if ticket is None or ticket.show_id != show.id:
        result = "INVALID"
    elif ticket.status == "CANCELLED":
        result = "CANCELLED"
    elif ticket.status == "USED":
        result = "ALREADY_USED"
    else:
        ticket.status = "USED"
        ticket.used_at = at
        ticket.used_gate = gate
        result = "VALID"
    db.add(DjembeEntry(show_id=show.id, ticket_id=ticket.id if ticket else None, result=result, gate=gate,
                       offline=offline, scanned_by_id=scanned_by, scanned_at=at))
    category = db.get(DjembeTicketCategory, ticket.category_id) if ticket else None
    order = db.get(DjembeOrder, ticket.order_id) if ticket else None
    return {
        "result": result,
        "ticket_id": ticket.id if ticket else None,
        "category": category.name if category else None,
        "holder_name": _name(db, ticket.holder_id) if ticket else None,
        "seq": ticket.seq if ticket else None,
        "count": order.quantity if order else None,
        "used_at": _iso(ticket.used_at) if ticket else None,
        "used_gate": ticket.used_gate if ticket else None,
    }


class CheckBody(BaseModel):
    code: str = Field(..., max_length=80)
    gate: Optional[str] = Field(None, max_length=40)


@router.post("/organizer/shows/{show_id}/check")
def check_ticket(show_id: int, body: CheckBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Viser le code » en ligne : le code doit être celui de la fenêtre de
    30 s en cours ; une capture ou une photo d'un billet revendu échoue."""
    user = _user(db, current_user)
    show = _own_show(db, _organizer(db, user), show_id)
    now = datetime.utcnow()
    parsed = rules.parse_code(body.code)
    ticket = db.get(DjembeTicket, parsed.ticket_id) if parsed else None
    if ticket is not None and not rules.code_matches(ticket.secret, parsed, now):
        ticket = None
    result = _entry_result(db, show, ticket, body.gate, user.id, now, offline=False)
    db.commit()
    return result


class OfflineEntry(BaseModel):
    ticket_id: int
    scanned_at: datetime
    gate: Optional[str] = Field(None, max_length=40)


class SyncBody(BaseModel):
    entries: List[OfflineEntry] = Field(..., max_length=5000)


@router.post("/organizer/shows/{show_id}/entries/sync")
def sync_entries(show_id: int, body: SyncBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Les entrées validées hors ligne, rejouées au retour du réseau
    (NFR-14) : dans l'ordre des heures ; un billet entré à deux portes
    garde la première entrée, la seconde est notée « déjà utilisé »."""
    user = _user(db, current_user)
    show = _own_show(db, _organizer(db, user), show_id)
    results = []
    for entry in sorted(body.entries, key=lambda e: _naive(e.scanned_at)):
        ticket = db.get(DjembeTicket, entry.ticket_id)
        results.append(_entry_result(db, show, ticket, entry.gate, user.id, _naive(entry.scanned_at), offline=True))
    db.commit()
    return {"items": results}


@router.get("/organizer/shows/{show_id}/entries")
def list_entries(show_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _user(db, current_user)
    show = _own_show(db, _organizer(db, user), show_id)
    entries = db.query(DjembeEntry).filter(DjembeEntry.show_id == show.id).order_by(DjembeEntry.id.desc()).limit(50).all()
    used = db.query(func.count(DjembeTicket.id)).filter(DjembeTicket.show_id == show.id, DjembeTicket.status == "USED").scalar()
    sold = db.query(func.count(DjembeTicket.id)).filter(
        DjembeTicket.show_id == show.id, DjembeTicket.status.in_(("VALID", "USED"))).scalar()
    items = []
    for e in entries:
        ticket = db.get(DjembeTicket, e.ticket_id) if e.ticket_id else None
        category = db.get(DjembeTicketCategory, ticket.category_id) if ticket else None
        items.append({
            "result": e.result, "gate": e.gate, "offline": e.offline, "scanned_at": _iso(e.scanned_at),
            "category": category.name if category else None,
            "holder_name": _name(db, ticket.holder_id) if ticket else None,
            "used_at": _iso(ticket.used_at) if ticket else None, "used_gate": ticket.used_gate if ticket else None,
        })
    return {"entered": int(used or 0), "sold": int(sold or 0), "items": items}


# ── Console ──────────────────────────────────────────────────────────────

VIEW = "djembe.view"
MANAGE = "djembe.manage"


def _admin_organizer_json(db: Session, organizer: DjembeOrganizer) -> dict:
    user = db.get(User, organizer.user_id)
    return {
        **_organizer_json(db, organizer),
        "user_id": organizer.user_id,
        "user_name": user.full_name if user else None,
        "user_phone": user.phone if user else None,
        "opened_by": _name(db, organizer.opened_by_id),
        "note": organizer.note,
        "shows": db.query(func.count(DjembeShow.id)).filter(DjembeShow.organizer_id == organizer.id).scalar(),
    }


@admin_router.get("/overview")
def admin_overview(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    from app.models import AppModule

    module = db.query(AppModule).filter(AppModule.slug == MODULE).first()
    held = db.query(func.coalesce(func.sum(DjembeOrder.amount), 0)).filter(DjembeOrder.escrow == "HELD").scalar()
    to_refund = db.query(func.coalesce(func.sum(DjembeOrder.amount), 0)).filter(DjembeOrder.escrow == "REFUND_PENDING").scalar()
    sold = db.query(func.coalesce(func.sum(DjembeOrder.quantity), 0)).filter(DjembeOrder.status == "PAID").scalar()
    entered = db.query(func.count(DjembeTicket.id)).filter(DjembeTicket.status == "USED").scalar()
    return {
        "module_enabled": bool(module and module.is_enabled),
        "organizers": db.query(func.count(DjembeOrganizer.id)).scalar(),
        "shows_on_sale": db.query(func.count(DjembeShow.id)).filter(DjembeShow.status.in_(rules.OPEN_STATUSES)).scalar(),
        "shows_cancelled": db.query(func.count(DjembeShow.id)).filter(DjembeShow.status.in_(rules.CANCELLED_STATUSES)).scalar(),
        "tickets_sold": int(sold or 0),
        "tickets_entered": int(entered or 0),
        "escrow_held": int(held or 0),
        "refunds_pending": int(to_refund or 0),
        "charges_open": int(db.query(func.coalesce(func.sum(DjembeCharge.amount), 0)).filter(DjembeCharge.status == "OPEN").scalar() or 0),
        "payouts_due": len(_due_shows(db)),
        "commission_rate": float(rules.COMMISSION_RATE),
    }


@admin_router.get("/organizers")
def admin_organizers(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    rows = db.query(DjembeOrganizer).order_by(DjembeOrganizer.id.desc()).all()
    return {"items": [_admin_organizer_json(db, o) for o in rows]}


class OrganizerOpenBody(BaseModel):
    #: Le compte de l'organisateur : son numéro (format international).
    phone: str = Field(..., min_length=6, max_length=32)
    name: Optional[str] = Field(None, max_length=160)
    city: Optional[str] = Field(None, max_length=80)
    payout_account: Optional[str] = Field(None, max_length=120)
    note: Optional[str] = Field(None, max_length=500)


@admin_router.post("/organizers", status_code=201)
def admin_open_organizer(body: OrganizerOpenBody, request: Request,
                         user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Le commercial ouvre l'espace organisateur (DJB-04), jamais en libre
    inscription : il faut un compte Pokou certifié Pro au dossier validé
    (CGV B2 et F1)."""
    from app.services.auth.otp_service import normalize_phone

    phone = normalize_phone(body.phone)
    target = db.query(User).filter(User.phone == phone).first()
    if target is None:
        raise HTTPException(status_code=404, detail="Aucun compte Pokou avec ce numéro")
    pro = db.query(CertifiedProApplication).filter(CertifiedProApplication.user_id == target.id).first()
    if pro is None or pro.status != "APPROVED":
        raise HTTPException(status_code=422, detail="Le compte doit être Pokou certifié Pro (dossier validé)")
    if db.query(DjembeOrganizer.id).filter(DjembeOrganizer.user_id == target.id).first():
        raise HTTPException(status_code=409, detail="Espace organisateur déjà ouvert")
    organizer = DjembeOrganizer(
        user_id=target.id, name=(body.name or pro.business_name).strip(), country=country_of_phone(target.phone) or "TG",
        city=body.city or pro.city, payout_account=body.payout_account, note=body.note, opened_by_id=user.id,
    )
    db.add(organizer)
    db.flush()
    _audit(db, user, "djembe_organizer_open", "djembe_organizer", organizer.id,
           {"user_id": target.id, "name": organizer.name}, request)
    notify(db, [target.id], service="djembe", title="Djembé",
           body="Votre espace organisateur Djembé est ouvert : créez votre premier spectacle.", route="djembe/organizer")
    db.commit()
    return _admin_organizer_json(db, organizer)


class OrganizerStatusBody(BaseModel):
    status: Literal["ACTIVE", "SUSPENDED"]
    payout_account: Optional[str] = Field(None, max_length=120)
    note: Optional[str] = Field(None, max_length=500)


@admin_router.post("/organizers/{organizer_id}")
def admin_update_organizer(organizer_id: int, body: OrganizerStatusBody, request: Request,
                           user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    organizer = db.get(DjembeOrganizer, organizer_id)
    if organizer is None:
        raise HTTPException(status_code=404, detail="Organisateur introuvable")
    changes = {"status": {"from": organizer.status, "to": body.status}}
    organizer.status = body.status
    if body.payout_account is not None:
        changes["payout_account"] = "modifié"
        organizer.payout_account = body.payout_account or None
    if body.note is not None:
        organizer.note = body.note or None
    _audit(db, user, "djembe_organizer_update", "djembe_organizer", organizer.id, changes, request)
    db.commit()
    return _admin_organizer_json(db, organizer)


@admin_router.get("/shows")
def admin_shows(status: Optional[str] = Query(None, max_length=24),
                user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    query = db.query(DjembeShow)
    if status:
        query = query.filter(DjembeShow.status == status)
    shows = query.order_by(DjembeShow.starts_at.desc()).limit(200).all()
    return {"items": [{**_show_json(db, s), "sales": _show_sales(db, s)} for s in shows]}


@admin_router.get("/shows/{show_id}")
def admin_show(show_id: int, user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    show = db.get(DjembeShow, show_id)
    if show is None:
        raise HTTPException(status_code=404, detail="Spectacle introuvable")
    orders = db.query(DjembeOrder).filter(DjembeOrder.show_id == show.id, DjembeOrder.status != "PENDING").order_by(DjembeOrder.id).all()
    return {
        **_show_json(db, show, detail=True), "sales": _show_sales(db, show),
        "orders": [{**_order_json(db, o), "buyer": _name(db, o.buyer_id), "commission": o.commission,
                    "payment_fee": o.payment_fee} for o in orders],
        "charges": [_charge_json(db, c) for c in db.query(DjembeCharge).filter(DjembeCharge.show_id == show.id)],
    }


class AuthoritiesBody(BaseModel):
    note: str = Field(..., min_length=3, max_length=255)


@admin_router.post("/shows/{show_id}/authorities")
def admin_requalify_authorities(show_id: int, body: AuthoritiesBody, request: Request,
                                user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Annulation imposée par les autorités (F2) : la commission de 8 % due
    par l'organisateur tombe, il ne doit que les frais de paiement."""
    show = db.get(DjembeShow, show_id)
    if show is None or show.status != "CANCELLED":
        raise HTTPException(status_code=409, detail="Seul un spectacle annulé par l'organisateur se requalifie")
    show.status = "CANCELLED_AUTHORITIES"
    waived = db.query(DjembeCharge).filter(DjembeCharge.show_id == show.id, DjembeCharge.kind == "COMMISSION",
                                           DjembeCharge.status == "OPEN").all()
    for charge in waived:
        charge.status = "WAIVED"
        charge.settled_at = datetime.utcnow()
        charge.settled_by_id = user.id
        charge.note = body.note
    _audit(db, user, "djembe_show_authorities", "djembe_show", show.id,
           {"note": body.note, "waived": sum(c.amount for c in waived)}, request)
    db.commit()
    return {**_show_json(db, show, detail=True), "sales": _show_sales(db, show)}


def _due_shows(db: Session) -> list[DjembeShow]:
    """Les spectacles passés depuis 48 h dont l'argent est encore retenu."""
    now = datetime.utcnow()
    candidates = db.query(DjembeShow).filter(
        DjembeShow.status.in_(rules.OPEN_STATUSES),
        DjembeShow.id.in_(db.query(DjembeOrder.show_id).filter(DjembeOrder.escrow == "HELD")),
    ).all()
    return [s for s in candidates if rules.payout_due_at(s) <= now]


def _payout_proposal(db: Session, show: DjembeShow) -> dict:
    orders = db.query(DjembeOrder).filter(DjembeOrder.show_id == show.id, DjembeOrder.escrow == "HELD").all()
    figures = rules.payout_figures(db, show, orders)
    organizer = db.get(DjembeOrganizer, show.organizer_id)
    return {
        "show_id": show.id, "title": show.title, "starts_at": _iso(show.starts_at),
        "organizer": organizer.name if organizer else None,
        "payout_account": organizer.payout_account if organizer else None,
        "due_at": _iso(rules.payout_due_at(show)),
        "orders": len(orders), "gross": figures.gross, "commission": figures.commission,
        "payment_fees": figures.payment_fees, "deductions": figures.deductions, "net": figures.net,
    }


@admin_router.get("/payouts/due")
def admin_payouts_due(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    return {"items": [_payout_proposal(db, s) for s in _due_shows(db)]}


class PayoutBody(BaseModel):
    #: La référence du virement chez le prestataire.
    reference: str = Field(..., min_length=2, max_length=80)


@admin_router.post("/shows/{show_id}/payout")
def admin_payout(show_id: int, body: PayoutBody, request: Request,
                 user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Le versement de l'organisateur, 48 h après le spectacle (F1) : le
    séquestre est libéré, la commission et les frais retenus, les sommes
    dues après une annulation retirées si elles tiennent (F2)."""
    show = db.get(DjembeShow, show_id)
    if show is None:
        raise HTTPException(status_code=404, detail="Spectacle introuvable")
    if show not in _due_shows(db):
        raise HTTPException(status_code=409, detail="Versement pas encore dû (48 h après le spectacle) ou déjà fait")
    orders = db.query(DjembeOrder).filter(DjembeOrder.show_id == show.id, DjembeOrder.escrow == "HELD").all()
    figures = rules.payout_figures(db, show, orders)
    now = datetime.utcnow()
    payout = DjembePayout(
        organizer_id=show.organizer_id, show_id=show.id, gross=figures.gross, commission=figures.commission,
        payment_fees=figures.payment_fees, deductions=figures.deductions, net=figures.net,
        reference=body.reference.strip(), paid_by_id=user.id, paid_at=now,
    )
    db.add(payout)
    db.flush()
    for order in orders:
        order.escrow = "RELEASED"
        order.payout_id = payout.id
    for charge in db.query(DjembeCharge).filter(DjembeCharge.id.in_(figures.charge_ids or [0])):
        charge.status = "DEDUCTED"
        charge.payout_id = payout.id
        charge.settled_at = now
    show.status = "ENDED"
    organizer = db.get(DjembeOrganizer, show.organizer_id)
    _audit(db, user, "djembe_payout", "djembe_show", show.id,
           {"net": figures.net, "gross": figures.gross, "deductions": figures.deductions, "reference": payout.reference}, request)
    if organizer:
        notify(db, [organizer.user_id], service="djembe", title="Djembé",
               body=f"Versement de {figures.net} FCFA pour {show.title}.", route="djembe/organizer")
    db.commit()
    return {"id": payout.id, "net": payout.net, "deductions": payout.deductions, "reference": payout.reference}


@admin_router.get("/payouts")
def admin_payouts(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    rows = db.query(DjembePayout).order_by(DjembePayout.id.desc()).limit(200).all()
    items = []
    for p in rows:
        show = db.get(DjembeShow, p.show_id)
        organizer = db.get(DjembeOrganizer, p.organizer_id)
        items.append({
            "id": p.id, "show": show.title if show else None, "organizer": organizer.name if organizer else None,
            "gross": p.gross, "commission": p.commission, "payment_fees": p.payment_fees, "deductions": p.deductions,
            "net": p.net, "reference": p.reference, "paid_at": _iso(p.paid_at), "paid_by": _name(db, p.paid_by_id),
        })
    return {"items": items}


@admin_router.get("/refunds")
def admin_refunds(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    rows = db.query(DjembeOrder).filter(DjembeOrder.escrow == "REFUND_PENDING").order_by(DjembeOrder.refund_requested_at).all()
    return {"items": [{**_order_json(db, o), "buyer": _name(db, o.buyer_id), "reason": o.refund_reason} for o in rows]}


class RefundBody(BaseModel):
    reference: str = Field(..., min_length=2, max_length=80)


@admin_router.post("/orders/{order_id}/refund")
def admin_refund(order_id: int, body: RefundBody, request: Request,
                 user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Trace le remboursement intégral fait par le prestataire depuis le
    séquestre (spectacle annulé, ou remboursement demandé après un report)."""
    order = db.get(DjembeOrder, order_id)
    if order is None or order.escrow != "REFUND_PENDING":
        raise HTTPException(status_code=409, detail="Aucun remboursement à faire pour cette commande")
    order.escrow = "REFUNDED"
    order.refunded_at = datetime.utcnow()
    order.refunded_by_id = user.id
    order.refund_reference = body.reference.strip()
    _audit(db, user, "djembe_refund", "djembe_order", order.id,
           {"amount": order.amount, "reference": order.refund_reference}, request)
    notify(db, [order.buyer_id], service="djembe", title="Djembé",
           body=f"Remboursement de {order.amount} FCFA effectué.", route="djembe/tickets")
    db.commit()
    return _order_json(db, order)


def _charge_json(db: Session, charge: DjembeCharge) -> dict:
    show = db.get(DjembeShow, charge.show_id)
    organizer = db.get(DjembeOrganizer, charge.organizer_id)
    return {
        "id": charge.id, "kind": charge.kind, "amount": charge.amount, "status": charge.status,
        "show": show.title if show else None, "organizer": organizer.name if organizer else None,
        "created_at": _iso(charge.created_at), "settled_at": _iso(charge.settled_at), "note": charge.note,
    }


@admin_router.get("/charges")
def admin_charges(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    rows = db.query(DjembeCharge).order_by(DjembeCharge.id.desc()).limit(200).all()
    return {"items": [_charge_json(db, c) for c in rows]}


class SettleBody(BaseModel):
    note: str = Field(..., min_length=2, max_length=255)


@admin_router.post("/charges/{charge_id}/settle")
def admin_settle_charge(charge_id: int, body: SettleBody, request: Request,
                        user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """La somme due a été facturée et réglée : la billetterie se rouvre."""
    charge = db.get(DjembeCharge, charge_id)
    if charge is None or charge.status != "OPEN":
        raise HTTPException(status_code=409, detail="Rien à régler")
    charge.status = "SETTLED"
    charge.settled_at = datetime.utcnow()
    charge.settled_by_id = user.id
    charge.note = body.note
    _audit(db, user, "djembe_charge_settle", "djembe_charge", charge.id, {"amount": charge.amount, "note": body.note}, request)
    db.commit()
    return _charge_json(db, charge)
