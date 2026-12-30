"""Grocery — courses commandées par message, livrées par Win Pokou (lot 3,
chantier 28E).

Quatre publics :
- le client (`/grocery/...`) : magasins partenaires, envoi de la liste
  (écrite, photo, vocal), réponse du magasin valable 1 h, paiement de tout
  dans Pokou (Mobile Money ou carte), suivi et code de livraison ;
- le magasin (`/grocery/store/...`) : espace ouvert par un commercial —
  listes reçues, réponse avec le montant, commande prête, versements du
  soir avec le relevé commande par commande ;
- le coursier Win Pokou (`/grocery/courier/...`) : la course Grocery,
  ajoutée ici de façon AUTONOME, en réutilisant le profil coursier, son
  pack de courses et son registre (services/honam/rules.py). Point de
  jonction avec Honam Livraison (28C), qui généralise les types de courses :
  voir docs/grocery-courses-jonction.md ;
- la console (`/admin/grocery/...`) : magasins, commandes, séquestre,
  versements quotidiens des magasins, courses à verser, remboursements.

FERMÉ par défaut : module d'équipe `grocery` (console, Modules) ET module
du pays (console, Pays). Fermé, chaque route hors console répond 404 ;
réservé aux 18 ans (routeur, `require_adult`).
"""
import csv
import io
from datetime import date, datetime, timedelta
from typing import List, Literal, Optional

from fastapi import APIRouter, Depends, HTTPException, Query, Request
from fastapi.responses import Response
from pydantic import BaseModel, Field
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.api.v1.admin.admin import _audit
from app.core.countries import country_of_phone, module_open
from app.core.database import get_db
from app.core.permissions import require_permission
from app.core.security import get_current_user
from app.models import (
    Contact,
    CourierLedgerEntry,
    CourierProfile,
    GroceryOrder,
    GroceryStore,
    GroceryStorePayout,
    MarketplacePayment,
    MediaAsset,
    User,
)
from app.services.escrow_fees import payment_fee
from app.services.grocery import rules
from app.services.honam import rules as honam_rules
from app.services.notifications.inbox import notify

router = APIRouter(prefix="/grocery", tags=["Grocery"])
admin_router = APIRouter(prefix="/admin/grocery", tags=["Administration — Grocery"])

MODULE = "grocery"
PAYMENT_KIND = "GROCERY_ORDER"
ACTIVE_STATUSES = ("SENT", "ANSWERED", "PAID", "READY", "IN_DELIVERY")


# ── Accès ────────────────────────────────────────────────────────────────


def _user(db: Session, current_user: dict) -> User:
    user = db.get(User, current_user["user_id"])
    if user is None or not module_open(db, user.phone, MODULE):
        raise HTTPException(status_code=404, detail="Module indisponible")
    return user


def _my_store(db: Session, user: User) -> GroceryStore:
    store = db.query(GroceryStore).filter(GroceryStore.owner_id == user.id).first()
    if store is None:
        raise HTTPException(status_code=404, detail="Espace magasin introuvable")
    return store


def _iso(value) -> Optional[str]:
    return value.isoformat() if value else None


def _name(db: Session, user_id: Optional[int]) -> Optional[str]:
    user = db.get(User, user_id) if user_id else None
    return user.full_name if user else None


def _reference(order: GroceryOrder) -> str:
    return f"GRC-{order.id:04d}"


def _expire_if_due(db: Session, order: GroceryOrder, now: datetime) -> None:
    if rules.answer_expired(order, now):
        order.status = "EXPIRED"
        db.flush()


# ── Sérialisation ────────────────────────────────────────────────────────


def _response_minutes(db: Session, store: GroceryStore) -> Optional[int]:
    """« Répond en 15 min » : la moyenne des 30 dernières réponses."""
    rows = db.query(GroceryOrder.created_at, GroceryOrder.answered_at).filter(
        GroceryOrder.store_id == store.id, GroceryOrder.answered_at.isnot(None),
    ).order_by(GroceryOrder.id.desc()).limit(30).all()
    if not rows:
        return None
    minutes = [max((answered - created).total_seconds() / 60, 1) for created, answered in rows]
    return int(round(sum(minutes) / len(minutes)))


def _store_json(db: Session, store: GroceryStore) -> dict:
    return {
        "id": store.id, "name": store.name, "description": store.description, "city": store.city,
        "area": store.area, "address": store.address, "status": store.status,
        "response_minutes": _response_minutes(db, store),
    }


def _order_json(db: Session, order: GroceryOrder, viewer: str) -> dict:
    """`viewer` : client | recipient | store | courier | admin. Le code de
    livraison ne va qu'au client et au destinataire."""
    store = db.get(GroceryStore, order.store_id)
    data = {
        "id": order.id,
        "reference": _reference(order),
        "status": order.status,
        "store": _store_json(db, store) if store else None,
        "list_text": order.list_text,
        "list_photo_media_id": order.list_photo_media_id if viewer in ("client", "store", "admin") else None,
        "list_voice_media_id": order.list_voice_media_id if viewer in ("client", "store", "admin") else None,
        "accept_equivalents": order.accept_equivalents,
        "deliver_to": order.deliver_to,
        "recipient_name": order.recipient_name or (_name(db, order.client_id) if order.deliver_to == "ME" else None),
        "delivery_address": order.delivery_address,
        "slot_label": order.slot_label,
        "answer_items": order.answer_items or [],
        "answer_note": order.answer_note,
        "answered_at": _iso(order.answered_at),
        "answer_expires_at": _iso(order.answer_expires_at),
        "groceries_total": order.groceries_total,
        "weight_kg": order.weight_kg,
        "distance_km": order.distance_km,
        "delivery_price": order.delivery_price,
        "heavy_supplement": order.heavy_supplement,
        "service_fee": order.service_fee,
        "total": order.total,
        "ride_credits": order.ride_credits,
        "vehicle": order.vehicle,
        "escrow": order.escrow,
        "paid_at": _iso(order.paid_at),
        "ready_at": _iso(order.ready_at),
        "picked_up_at": _iso(order.picked_up_at),
        "delivered_at": _iso(order.delivered_at),
        "courier_name": _name(db, order.courier_id),
        "courier_transport": None,
        "failure_reason": order.failure_reason,
        "refunded_at": _iso(order.refunded_at),
        "created_at": _iso(order.created_at),
    }
    if order.courier_id:
        courier = db.query(CourierProfile).filter(CourierProfile.user_id == order.courier_id).first()
        data["courier_transport"] = courier.transport if courier else None
    if viewer in ("client", "recipient") and order.status in ("PAID", "READY", "IN_DELIVERY"):
        data["delivery_code"] = order.delivery_code
    if viewer == "client":
        data["recipient_phone"] = order.recipient_phone
    if viewer in ("store", "admin"):
        data["client_name"] = _name(db, order.client_id)
        data["payment_fee"] = order.payment_fee
        data["store_fee"] = order.store_fee
    if viewer == "courier":
        # Ce dont le coursier a besoin, et rien de plus : où retirer, où
        # livrer, à qui, combien et avec quel véhicule.
        data["store_address"] = store.address if store else None
        data["store_latitude"] = store.latitude if store else None
        data["store_longitude"] = store.longitude if store else None
        data["courier_amount"] = (order.delivery_price or 0) + (order.heavy_supplement or 0)
        data["list_text"] = None
        data["answer_items"] = []
        data["recipient_phone"] = order.recipient_phone if order.status == "IN_DELIVERY" else None
        # Pendant SA course seulement (acceptée, pas encore livrée) : le
        # point de remise pour la carte, et le compte à joindre par l'appel
        # relayé de Pokou (jamais son numéro).
        on_ride = order.courier_id is not None and order.status in ("READY", "IN_DELIVERY")
        data["delivery_latitude"] = order.delivery_latitude if on_ride else None
        data["delivery_longitude"] = order.delivery_longitude if on_ride else None
        data["contact_user_id"] = (
            (order.recipient_user_id if order.deliver_to == "CONTACT" else order.client_id) if on_ride else None
        )
    if viewer == "admin":
        data["client_id"] = order.client_id
        data["courier_payout_status"] = order.courier_payout_status
        data["courier_paid_at"] = _iso(order.courier_paid_at)
        data["store_payout_id"] = order.store_payout_id
    return data


# ── Le client ────────────────────────────────────────────────────────────


@router.get("/stores")
def list_stores(city: Optional[str] = Query(None, max_length=80),
                current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """GRO-1 : les magasins partenaires du pays (de la ville), avec leur
    délai de réponse."""
    user = _user(db, current_user)
    query = db.query(GroceryStore).filter(GroceryStore.status == "ACTIVE")
    country = country_of_phone(user.phone)
    if country:
        query = query.filter(GroceryStore.country == country)
    if city:
        query = query.filter(func.lower(GroceryStore.city) == city.strip().lower())
    stores = query.order_by(GroceryStore.name).all()
    cities = sorted({s.city for s in db.query(GroceryStore).filter(
        GroceryStore.status == "ACTIVE", *([GroceryStore.country == country] if country else []))})
    return {"items": [_store_json(db, s) for s in stores], "cities": cities, "service_fee": rules.SERVICE_FEE}


class OrderCreate(BaseModel):
    store_id: int
    list_text: Optional[str] = Field(None, max_length=2000)
    list_photo_media_id: Optional[int] = None
    list_voice_media_id: Optional[int] = None
    accept_equivalents: bool = True
    deliver_to: Literal["ME", "ADDRESS", "CONTACT"] = "ME"
    recipient_name: Optional[str] = Field(None, max_length=120)
    recipient_phone: Optional[str] = Field(None, max_length=32)
    recipient_user_id: Optional[int] = None
    delivery_address: str = Field(..., min_length=3, max_length=255)
    delivery_latitude: Optional[float] = Field(None, ge=-90, le=90)
    delivery_longitude: Optional[float] = Field(None, ge=-180, le=180)
    slot_label: Optional[str] = Field(None, max_length=80)


def _own_media(db: Session, media_id: Optional[int], user: User) -> Optional[int]:
    if media_id is None:
        return None
    media = db.get(MediaAsset, media_id)
    if media is None or media.uploader_id != user.id:
        raise HTTPException(status_code=422, detail="Pièce jointe introuvable")
    return media.id


@router.post("/orders", status_code=201)
def send_list(body: OrderCreate, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """GRO-2 : la liste part au magasin — écrite, en photo ou en message
    vocal (GRC-01) — avec l'adresse et le créneau, chez soi ou chez un
    proche."""
    user = _user(db, current_user)
    store = db.get(GroceryStore, body.store_id)
    if store is None or store.status != "ACTIVE":
        raise HTTPException(status_code=404, detail="Magasin introuvable")
    text = (body.list_text or "").strip() or None
    photo = _own_media(db, body.list_photo_media_id, user)
    voice = _own_media(db, body.list_voice_media_id, user)
    if not (text or photo or voice):
        raise HTTPException(status_code=422, detail="Écris ta liste, ou joins une photo ou un message vocal")
    recipient_user_id = None
    recipient_name = (body.recipient_name or "").strip() or None
    recipient_phone = (body.recipient_phone or "").strip() or None
    if body.deliver_to == "CONTACT":
        if body.recipient_user_id:
            contact = db.query(Contact).filter(
                Contact.owner_user_id == user.id, Contact.contact_user_id == body.recipient_user_id).first()
            if contact is None:
                raise HTTPException(status_code=422, detail="Choisis un contact Pokou")
            recipient_user_id = body.recipient_user_id
            recipient_name = recipient_name or contact.display_name
            recipient_phone = recipient_phone or contact.phone
        if not (recipient_name and recipient_phone):
            raise HTTPException(status_code=422, detail="Le nom et le numéro du proche sont nécessaires")
    order = GroceryOrder(
        client_id=user.id, store_id=store.id, list_text=text, list_photo_media_id=photo, list_voice_media_id=voice,
        accept_equivalents=body.accept_equivalents, deliver_to=body.deliver_to,
        recipient_name=recipient_name, recipient_phone=recipient_phone, recipient_user_id=recipient_user_id,
        delivery_address=body.delivery_address.strip(), delivery_latitude=body.delivery_latitude,
        delivery_longitude=body.delivery_longitude, slot_label=body.slot_label,
    )
    db.add(order)
    db.flush()
    notify(db, [store.owner_id], service="grocery", title="Grocery",
           body=f"Nouvelle liste de {_name(db, user.id) or 'un client'} ({_reference(order)}).", route="grocery/store")
    db.commit()
    return _order_json(db, order, "client")


def _viewer_order(db: Session, order_id: int, user: User) -> tuple[GroceryOrder, str]:
    order = db.get(GroceryOrder, order_id)
    if order is not None and order.client_id == user.id:
        return order, "client"
    if order is not None and order.recipient_user_id == user.id:
        return order, "recipient"
    raise HTTPException(status_code=404, detail="Commande introuvable")


@router.get("/orders")
def my_orders(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _user(db, current_user)
    now = datetime.utcnow()
    orders = db.query(GroceryOrder).filter(
        (GroceryOrder.client_id == user.id) | (GroceryOrder.recipient_user_id == user.id)
    ).order_by(GroceryOrder.id.desc()).limit(50).all()
    for order in orders:
        _expire_if_due(db, order, now)
    db.commit()
    return {"items": [_order_json(db, o, "client" if o.client_id == user.id else "recipient") for o in orders]}


@router.get("/orders/{order_id}")
def order_detail(order_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _user(db, current_user)
    order, viewer = _viewer_order(db, order_id, user)
    _expire_if_due(db, order, datetime.utcnow())
    db.commit()
    return _order_json(db, order, viewer)


@router.post("/orders/{order_id}/decline")
def decline_answer(order_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Refuser » la réponse du magasin (GRO-3) : rien n'a été payé."""
    user = _user(db, current_user)
    order, viewer = _viewer_order(db, order_id, user)
    if viewer != "client" or order.status not in ("SENT", "ANSWERED"):
        raise HTTPException(status_code=409, detail="Cette commande ne peut plus être refusée")
    order.status = "DECLINED"
    store = db.get(GroceryStore, order.store_id)
    notify(db, [store.owner_id], service="grocery", title="Grocery",
           body=f"{_reference(order)} : le client a refusé la réponse.", route="grocery/store")
    db.commit()
    return _order_json(db, order, "client")


class PayBody(BaseModel):
    method: Literal["mobile_money", "card"] = "mobile_money"
    client_phone: Optional[str] = Field(None, max_length=32)


@router.post("/orders/{order_id}/pay")
def pay_order(order_id: int, body: PayBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """GRO-4 : courses, course et frais de service en une fois, par Mobile
    Money ou carte, aussi depuis l'étranger. Le prestataire garde l'argent
    jusqu'au code."""
    from app.api.v1.modules.common import payment_json
    from app.services.marketplace.marketplace_monetization_service import create_payment

    user = _user(db, current_user)
    order, viewer = _viewer_order(db, order_id, user)
    if viewer != "client":
        raise HTTPException(status_code=404, detail="Commande introuvable")
    _expire_if_due(db, order, datetime.utcnow())
    if order.status == "EXPIRED":
        db.commit()
        raise HTTPException(status_code=409, detail="La réponse du magasin a expiré : renvoie ta liste")
    if order.status != "ANSWERED" or not order.total:
        raise HTTPException(status_code=409, detail="Rien à payer pour cette commande")
    store = db.get(GroceryStore, order.store_id)
    try:
        payment = create_payment(
            db, user, kind=PAYMENT_KIND, amount=order.total,
            description=f"Grocery · {store.name} · {_reference(order)}",
            metadata={"grocery_order_id": order.id}, client_phone=body.client_phone, method=body.method,
        )
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    order = db.get(GroceryOrder, order.id)
    order.payment_id = payment.id
    order.method = body.method
    db.commit()
    return {"order": _order_json(db, order, "client"), "payment": payment_json(payment)}


def apply_confirmed_payment(db: Session, payment: MarketplacePayment) -> dict | None:
    """Le paiement est reçu : l'argent est retenu, le code existe, le
    magasin prépare. Appelé une seule fois par paiement."""
    if payment.kind != PAYMENT_KIND:
        return None
    order_id = (payment.metadata_json or {}).get("grocery_order_id")
    order = db.get(GroceryOrder, order_id) if order_id else None
    if order is None or order.client_id != payment.user_id or order.status not in ("ANSWERED", "EXPIRED"):
        return None
    now = datetime.utcnow()
    order.payment_id = payment.id
    order.status = "PAID"
    order.paid_at = now
    order.escrow = "HELD"
    order.delivery_code = honam_rules.new_delivery_code()
    # Les frais du prestataire sur les courses, retenus au versement du
    # magasin (F3) ; ceux de la course et des frais de service restent à
    # Pokou (la course n'est jamais entamée, D5).
    order.payment_fee = payment_fee(db, order.groceries_total or 0)
    store = db.get(GroceryStore, order.store_id)
    notify(db, [store.owner_id], service="grocery", title="Grocery",
           body=f"{_reference(order)} payée : préparez les courses.", route="grocery/store")
    if order.recipient_user_id:
        notify(db, [order.recipient_user_id], service="grocery", title="Grocery",
               body=f"{_name(db, order.client_id) or 'Un proche'} t'envoie des courses. Ton code de livraison : {order.delivery_code}.",
               route="grocery")
    db.flush()
    return {"grocery_order_id": order.id}


# ── Le magasin ───────────────────────────────────────────────────────────


@router.get("/store/me")
def store_me(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """L'espace magasin, ou 404 : l'entrée de Plus ne s'affiche que pour un
    magasin ouvert par un commercial."""
    user = _user(db, current_user)
    store = _my_store(db, user)
    now = datetime.utcnow()
    today = now.date()
    return {
        **_store_json(db, store),
        "free_until": _iso(store.free_until),
        "fee_per_delivery": rules.STORE_FEE_PER_DELIVERY,
        "payout_account": store.payout_account,
        "today": _day_statement(db, store, today),
    }


@router.get("/store/orders")
def store_orders(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """GRO-6 : nouvelles listes, à livrer, livrées (du jour)."""
    user = _user(db, current_user)
    store = _my_store(db, user)
    now = datetime.utcnow()
    orders = db.query(GroceryOrder).filter(GroceryOrder.store_id == store.id).order_by(GroceryOrder.id.desc()).limit(200).all()
    for order in orders:
        _expire_if_due(db, order, now)
    db.commit()
    today = now.date()
    return {
        "new": [_order_json(db, o, "store") for o in orders if o.status in ("SENT", "ANSWERED")],
        "to_deliver": [_order_json(db, o, "store") for o in orders if o.status in ("PAID", "READY", "IN_DELIVERY")],
        "delivered": [_order_json(db, o, "store") for o in orders
                      if o.status == "DELIVERED" and o.delivered_at and o.delivered_at.date() == today],
    }


def _store_order(db: Session, store: GroceryStore, order_id: int) -> GroceryOrder:
    order = db.get(GroceryOrder, order_id)
    if order is None or order.store_id != store.id:
        raise HTTPException(status_code=404, detail="Commande introuvable")
    return order


class AnswerItem(BaseModel):
    name: str = Field(..., min_length=1, max_length=120)
    detail: Optional[str] = Field(None, max_length=120)
    price: int = Field(0, ge=0, le=5_000_000)
    status: Literal["OK", "EQUIVALENT", "MISSING"] = "OK"


class AnswerBody(BaseModel):
    items: List[AnswerItem] = Field(..., min_length=1, max_length=100)
    weight_kg: float = Field(..., gt=0, le=200)
    note: Optional[str] = Field(None, max_length=500)


@router.post("/store/orders/{order_id}/answer")
def answer_list(order_id: int, body: AnswerBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Répondre avec le montant » (GRO-3, GRC-02) : prix, équivalents,
    produits plus en rayon, poids du panier ; Pokou ajoute la course, le
    supplément de panier lourd et les frais de service. Valable 1 h."""
    user = _user(db, current_user)
    store = _my_store(db, user)
    order = _store_order(db, store, order_id)
    if order.status not in ("SENT", "ANSWERED", "EXPIRED"):
        raise HTTPException(status_code=409, detail="Cette liste n'attend plus de réponse")
    items = [i.model_dump() for i in body.items]
    if not order.accept_equivalents and any(i["status"] == "EQUIVALENT" for i in items):
        raise HTTPException(status_code=422, detail="Le client n'accepte pas d'équivalent")
    groceries = rules.groceries_total(items)
    if groceries <= 0:
        raise HTTPException(status_code=422, detail="Aucun produit disponible : annulez plutôt la commande")
    now = datetime.utcnow()
    distance = rules.order_distance(store, order)
    delivery, credits = rules.delivery_price(store.country, distance)
    supplement = rules.heavy_supplement(store.country, body.weight_kg)
    order.answer_items = items
    order.answer_note = body.note
    order.weight_kg = round(body.weight_kg, 1)
    order.distance_km = distance
    order.groceries_total = groceries
    order.delivery_price = delivery
    order.heavy_supplement = supplement
    order.service_fee = rules.SERVICE_FEE
    order.total = groceries + delivery + supplement + rules.SERVICE_FEE
    order.ride_credits = credits
    order.vehicle = rules.vehicle_for(body.weight_kg)
    order.answered_at = now
    order.answer_expires_at = now + rules.ANSWER_TTL
    order.status = "ANSWERED"
    notify(db, [order.client_id], service="grocery", title="Grocery",
           body=f"{store.name} a répondu : {order.total} FCFA. Réponse valable 1 h.", route="grocery")
    db.commit()
    return _order_json(db, order, "store")


@router.post("/store/orders/{order_id}/ready")
def order_ready(order_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Les courses sont prêtes : la course est proposée aux coursiers Win
    Pokou proches du magasin."""
    user = _user(db, current_user)
    store = _my_store(db, user)
    order = _store_order(db, store, order_id)
    if order.status != "PAID":
        raise HTTPException(status_code=409, detail="La commande doit être payée")
    order.status = "READY"
    order.ready_at = datetime.utcnow()
    db.commit()
    return _order_json(db, order, "store")


class CancelBody(BaseModel):
    reason: str = Field(..., min_length=3, max_length=255)


@router.post("/store/orders/{order_id}/cancel")
def store_cancel(order_id: int, body: CancelBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Le magasin ne peut pas servir : avant paiement, la commande s'arrête ;
    après, le client est remboursé en entier."""
    user = _user(db, current_user)
    store = _my_store(db, user)
    order = _store_order(db, store, order_id)
    if order.status not in ("SENT", "ANSWERED", "PAID", "READY") or order.courier_id is not None:
        raise HTTPException(status_code=409, detail="Cette commande ne peut plus être annulée")
    order.status = "CANCELLED"
    order.failure_reason = body.reason.strip()
    if order.escrow == "HELD":
        order.escrow = "REFUND_PENDING"
    notify(db, [order.client_id], service="grocery", title="Grocery",
           body=f"{store.name} a annulé {_reference(order)}." + (" Tu es remboursé en entier." if order.escrow == "REFUND_PENDING" else ""),
           route="grocery")
    db.commit()
    return _order_json(db, order, "store")


def _day_statement(db: Session, store: GroceryStore, day: date) -> dict:
    """Le relevé d'une journée (GRO-9) : ventes livrées, forfait Pokou,
    frais de paiement, versé. Le relevé d'un versement fait reste figé."""
    start = datetime(day.year, day.month, day.day)
    end = start + timedelta(days=1)
    orders = db.query(GroceryOrder).filter(
        GroceryOrder.store_id == store.id, GroceryOrder.status == "DELIVERED",
        GroceryOrder.delivered_at >= start, GroceryOrder.delivered_at < end,
    ).order_by(GroceryOrder.delivered_at).all()
    payout = db.query(GroceryStorePayout).filter(GroceryStorePayout.store_id == store.id, GroceryStorePayout.day == day).first()
    sales = sum(o.groceries_total or 0 for o in orders)
    pokou = sum(o.store_fee for o in orders)
    fees = sum(o.payment_fee for o in orders)
    return {
        "day": day.isoformat(),
        "orders_count": len(orders),
        "sales_total": sales,
        "pokou_fees": pokou,
        "payment_fees": fees,
        "net": sales - pokou - fees,
        "paid": payout is not None,
        "paid_at": _iso(payout.paid_at) if payout else None,
        "reference": payout.reference if payout else None,
        "orders": [
            {"id": o.id, "reference": _reference(o), "recipient_name": o.recipient_name or _name(db, o.client_id),
             "amount": o.groceries_total, "store_fee": o.store_fee, "payment_fee": o.payment_fee,
             "delivered_at": _iso(o.delivered_at)}
            for o in orders
        ],
    }


@router.get("/store/payouts")
def store_payouts(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """GRO-9 : le versement du soir et les précédents. Aucune facture."""
    user = _user(db, current_user)
    store = _my_store(db, user)
    today = datetime.utcnow().date()
    past = db.query(GroceryStorePayout).filter(GroceryStorePayout.store_id == store.id).order_by(
        GroceryStorePayout.day.desc()).limit(60).all()
    return {
        "today": _day_statement(db, store, today),
        "payout_account": store.payout_account,
        "items": [
            {"day": p.day.isoformat(), "orders_count": p.orders_count, "sales_total": p.sales_total,
             "pokou_fees": p.pokou_fees, "payment_fees": p.payment_fees, "net": p.net, "paid_at": _iso(p.paid_at)}
            for p in past
        ],
    }


@router.get("/store/payouts/{day}")
def store_statement(day: date, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _user(db, current_user)
    return _day_statement(db, _my_store(db, user), day)


@router.get("/store/payouts/{day}/statement.csv")
def store_statement_csv(day: date, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Télécharger le relevé » : commande par commande."""
    user = _user(db, current_user)
    statement = _day_statement(db, _my_store(db, user), day)
    buffer = io.StringIO()
    writer = csv.writer(buffer, delimiter=";")
    writer.writerow(["Commande", "Destinataire", "Livrée", "Ventes (FCFA)", "Forfait Pokou", "Frais de paiement", "Net"])
    for o in statement["orders"]:
        writer.writerow([o["reference"], o["recipient_name"] or "", o["delivered_at"] or "", o["amount"],
                         o["store_fee"], o["payment_fee"], (o["amount"] or 0) - o["store_fee"] - o["payment_fee"]])
    writer.writerow(["Total", "", "", statement["sales_total"], statement["pokou_fees"], statement["payment_fees"], statement["net"]])
    return Response(content=buffer.getvalue(), media_type="text/csv; charset=utf-8",
                    headers={"Content-Disposition": f'attachment; filename="releve-grocery-{day.isoformat()}.csv"'})


# ── Le coursier Win Pokou ────────────────────────────────────────────────


def _courier(db: Session, user: User) -> CourierProfile:
    courier = db.query(CourierProfile).filter(CourierProfile.user_id == user.id).first()
    if courier is None:
        raise HTTPException(status_code=404, detail="Mode coursier introuvable")
    return courier


def _near(courier: CourierProfile, store: GroceryStore, now: datetime) -> bool:
    if courier.latitude is None or courier.located_at is None or courier.located_at < now - rules.COURIER_POSITION_TTL:
        return True
    return honam_rules.distance_km(courier.latitude, courier.longitude, store.latitude, store.longitude) <= rules.DISPATCH_RADIUS_KM


@router.get("/courier/rides")
def courier_rides(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """GRO-7 : les courses Grocery prêtes près du coursier, avec le
    véhicule qu'il faut (plus de 10 kg : moto avec coffre ou voiture ; plus
    de 25 kg : voiture seulement), et les siennes."""
    user = _user(db, current_user)
    courier = _courier(db, user)
    now = datetime.utcnow()
    available = []
    if courier.available:
        stores = {s.id: s for s in db.query(GroceryStore).filter(GroceryStore.country == courier.country)}
        ready = db.query(GroceryOrder).filter(
            GroceryOrder.status == "READY", GroceryOrder.courier_id.is_(None),
            GroceryOrder.store_id.in_(list(stores) or [0]),
        ).order_by(GroceryOrder.ready_at).limit(50).all()
        available = [o for o in ready if rules.courier_fits(o.vehicle, courier.transport) and _near(courier, stores[o.store_id], now)]
    mine = db.query(GroceryOrder).filter(
        GroceryOrder.courier_id == user.id, GroceryOrder.status.in_(("READY", "IN_DELIVERY", "DELIVERED")),
    ).order_by(GroceryOrder.id.desc()).limit(30).all()
    return {"available": [_order_json(db, o, "courier") for o in available],
            "mine": [_order_json(db, o, "courier") for o in mine]}


def _courier_order(db: Session, order_id: int, user: User) -> GroceryOrder:
    order = db.get(GroceryOrder, order_id)
    if order is None or order.courier_id != user.id:
        raise HTTPException(status_code=404, detail="Course introuvable")
    return order


@router.post("/courier/rides/{order_id}/accept")
def accept_ride(order_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Accepter » (GRO-7) : mêmes conditions qu'une course Honam (essai
    ou adhésion Win Pokou, assez de crédits dans le pack, GRC-03)."""
    user = _user(db, current_user)
    courier = _courier(db, user)
    allowed, reason = honam_rules.courier_can_accept(db, courier)
    if not allowed:
        raise HTTPException(status_code=402, detail=reason)
    order = db.query(GroceryOrder).filter(GroceryOrder.id == order_id).with_for_update().first()
    if order is None or order.status != "READY" or order.courier_id is not None:
        raise HTTPException(status_code=409, detail="Course déjà prise")
    store = db.get(GroceryStore, order.store_id)
    if store is None or store.country != courier.country:
        raise HTTPException(status_code=404, detail="Course introuvable")
    if not rules.courier_fits(order.vehicle, courier.transport):
        raise HTTPException(status_code=409, detail="Ce panier demande une voiture" if order.vehicle == "CAR"
                            else "Ce panier demande une moto avec coffre ou une voiture")
    if honam_rules.rides_left(db, courier) < order.ride_credits:
        raise HTTPException(status_code=402, detail="Pas assez de courses dans ton pack")
    order.courier_id = user.id
    order.accepted_at = datetime.utcnow()
    db.commit()
    return _order_json(db, order, "courier")


@router.post("/courier/rides/{order_id}/decline")
def decline_ride(order_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Passer » : comptée comme une course Honam laissée passer (report
    du crédit, D4)."""
    user = _user(db, current_user)
    courier = _courier(db, user)
    order = db.get(GroceryOrder, order_id)
    if order is not None and order.status == "READY" and order.courier_id is None:
        courier.declined_rides = (courier.declined_rides or 0) + 1
        db.commit()
    return {"declined": courier.declined_rides or 0}


@router.post("/courier/rides/{order_id}/pickup")
def pickup_ride(order_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _user(db, current_user)
    order = _courier_order(db, order_id, user)
    if order.status != "READY":
        raise HTTPException(status_code=409, detail="Course pas prête")
    order.status = "IN_DELIVERY"
    order.picked_up_at = datetime.utcnow()
    notify(db, [order.client_id] + ([order.recipient_user_id] if order.recipient_user_id else []),
           service="grocery", title="Grocery", body=f"{_reference(order)} est en route.", route="grocery")
    db.commit()
    return _order_json(db, order, "courier")


class DeliverBody(BaseModel):
    code: str = Field(..., pattern=r"^\d{6}$")


@router.post("/courier/rides/{order_id}/deliver")
def deliver_ride(order_id: int, body: DeliverBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """La remise contre le code du destinataire : la course est due au
    coursier (D5), décomptée de son pack (1 crédit, 2 au-delà de 10 km), et
    les courses entrent dans le versement du soir du magasin (F3)."""
    user = _user(db, current_user)
    courier = _courier(db, user)
    order = _courier_order(db, order_id, user)
    if order.status != "IN_DELIVERY":
        raise HTTPException(status_code=409, detail="Course pas encore récupérée")
    if (order.code_attempts or 0) >= rules.MAX_CODE_ATTEMPTS:
        raise HTTPException(status_code=429, detail="Trop d'essais : contacte le support")
    if body.code != order.delivery_code:
        order.code_attempts = (order.code_attempts or 0) + 1
        db.commit()
        raise HTTPException(status_code=422, detail="Code de livraison incorrect")
    now = datetime.utcnow()
    store = db.get(GroceryStore, order.store_id)
    order.status = "DELIVERED"
    order.delivered_at = now
    order.store_fee = rules.store_fee(store, now)
    order.courier_payout_status = "DUE"
    db.add(CourierLedgerEntry(
        courier_id=courier.id, kind="RIDE", rides=-order.ride_credits, grocery_order_id=order.id,
        period_end=courier.pack_until or courier.trial_ends_at,
    ))
    honam_rules.reward_referrer(db, courier)
    notify(db, [order.client_id, store.owner_id], service="grocery", title="Grocery",
           body=f"{_reference(order)} est livrée.", route="grocery")
    db.commit()
    return _order_json(db, order, "courier")


class FailBody(BaseModel):
    reason: str = Field(..., min_length=3, max_length=255)


@router.post("/courier/rides/{order_id}/fail")
def fail_ride(order_id: int, body: FailBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Livraison ratée (destinataire absent, adresse introuvable) : le
    client est remboursé en entier, les produits reviennent au magasin
    (CGU art. 12, F3). Aucun crédit décompté."""
    user = _user(db, current_user)
    order = _courier_order(db, order_id, user)
    if order.status not in ("READY", "IN_DELIVERY"):
        raise HTTPException(status_code=409, detail="Cette course ne peut plus échouer")
    _fail(db, order, body.reason.strip())
    db.commit()
    return _order_json(db, order, "courier")


def _fail(db: Session, order: GroceryOrder, reason: str) -> None:
    order.status = "FAILED"
    order.failure_reason = reason
    if order.escrow == "HELD":
        order.escrow = "REFUND_PENDING"
    store = db.get(GroceryStore, order.store_id)
    notify(db, [order.client_id, store.owner_id], service="grocery", title="Grocery",
           body=f"{_reference(order)} : livraison ratée ({reason}). Le client est remboursé en entier.", route="grocery")


# ── Console ──────────────────────────────────────────────────────────────

VIEW = "grocery.view"
MANAGE = "grocery.manage"


def _admin_store_json(db: Session, store: GroceryStore) -> dict:
    owner = db.get(User, store.owner_id)
    return {
        **_store_json(db, store), "country": store.country, "latitude": store.latitude, "longitude": store.longitude,
        "owner_id": store.owner_id, "owner_name": owner.full_name if owner else None,
        "owner_phone": owner.phone if owner else None, "payout_account": store.payout_account,
        "opened_at": _iso(store.opened_at), "opened_by": _name(db, store.opened_by_id),
        "free_until": _iso(store.free_until), "note": store.note,
        "orders": db.query(func.count(GroceryOrder.id)).filter(GroceryOrder.store_id == store.id).scalar(),
    }


@admin_router.get("/overview")
def admin_overview(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    from app.models import AppModule

    module = db.query(AppModule).filter(AppModule.slug == MODULE).first()

    def total(*criteria) -> int:
        return int(db.query(func.coalesce(func.sum(GroceryOrder.total), 0)).filter(*criteria).scalar() or 0)

    return {
        "module_enabled": bool(module and module.is_enabled),
        "stores": db.query(func.count(GroceryStore.id)).scalar(),
        "orders_active": db.query(func.count(GroceryOrder.id)).filter(GroceryOrder.status.in_(ACTIVE_STATUSES)).scalar(),
        "orders_delivered": db.query(func.count(GroceryOrder.id)).filter(GroceryOrder.status == "DELIVERED").scalar(),
        "escrow_held": total(GroceryOrder.escrow == "HELD"),
        "refunds_pending": total(GroceryOrder.escrow == "REFUND_PENDING"),
        "store_payouts_due": len(_due_store_days(db)),
        "courier_payouts_due": db.query(func.count(GroceryOrder.id)).filter(GroceryOrder.courier_payout_status == "DUE").scalar(),
        "service_fee": rules.SERVICE_FEE,
        "store_fee": rules.STORE_FEE_PER_DELIVERY,
    }


@admin_router.get("/stores")
def admin_stores(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    return {"items": [_admin_store_json(db, s) for s in db.query(GroceryStore).order_by(GroceryStore.id.desc())]}


class StoreOpenBody(BaseModel):
    phone: str = Field(..., min_length=6, max_length=32)
    name: str = Field(..., min_length=2, max_length=160)
    description: Optional[str] = Field(None, max_length=160)
    city: str = Field(..., min_length=2, max_length=80)
    area: Optional[str] = Field(None, max_length=80)
    address: str = Field(..., min_length=3, max_length=255)
    latitude: float = Field(..., ge=-90, le=90)
    longitude: float = Field(..., ge=-180, le=180)
    payout_account: Optional[str] = Field(None, max_length=120)
    note: Optional[str] = Field(None, max_length=500)


@admin_router.post("/stores", status_code=201)
def admin_open_store(body: StoreOpenBody, request: Request,
                     user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Le commercial ouvre l'espace magasin (F3) ; les 2 mois offerts
    commencent à l'ouverture."""
    from app.services.auth.otp_service import normalize_phone

    owner = db.query(User).filter(User.phone == normalize_phone(body.phone)).first()
    if owner is None:
        raise HTTPException(status_code=404, detail="Aucun compte Pokou avec ce numéro")
    if db.query(GroceryStore.id).filter(GroceryStore.owner_id == owner.id).first():
        raise HTTPException(status_code=409, detail="Ce compte a déjà un espace magasin")
    now = datetime.utcnow()
    store = GroceryStore(
        owner_id=owner.id, name=body.name.strip(), description=body.description, country=country_of_phone(owner.phone) or "TG",
        city=body.city.strip(), area=body.area, address=body.address.strip(), latitude=body.latitude,
        longitude=body.longitude, payout_account=body.payout_account, note=body.note, opened_by_id=user.id,
        opened_at=now, free_until=rules.add_months(now, rules.STORE_FREE_MONTHS),
    )
    db.add(store)
    db.flush()
    _audit(db, user, "grocery_store_open", "grocery_store", store.id, {"owner_id": owner.id, "name": store.name}, request)
    notify(db, [owner.id], service="grocery", title="Grocery",
           body="Votre espace magasin Grocery est ouvert : les listes des clients arrivent ici.", route="grocery/store")
    db.commit()
    return _admin_store_json(db, store)


class StoreUpdateBody(BaseModel):
    status: Literal["ACTIVE", "SUSPENDED", "CLOSED"]
    payout_account: Optional[str] = Field(None, max_length=120)
    note: Optional[str] = Field(None, max_length=500)


@admin_router.post("/stores/{store_id}")
def admin_update_store(store_id: int, body: StoreUpdateBody, request: Request,
                       user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    store = db.get(GroceryStore, store_id)
    if store is None:
        raise HTTPException(status_code=404, detail="Magasin introuvable")
    changes = {"status": {"from": store.status, "to": body.status}}
    store.status = body.status
    if body.payout_account is not None:
        store.payout_account = body.payout_account or None
        changes["payout_account"] = "modifié"
    if body.note is not None:
        store.note = body.note or None
    _audit(db, user, "grocery_store_update", "grocery_store", store.id, changes, request)
    db.commit()
    return _admin_store_json(db, store)


@admin_router.get("/orders")
def admin_orders(status: Optional[str] = Query(None, max_length=12),
                 user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    query = db.query(GroceryOrder)
    if status:
        query = query.filter(GroceryOrder.status == status)
    return {"items": [_order_json(db, o, "admin") for o in query.order_by(GroceryOrder.id.desc()).limit(200)]}


@admin_router.post("/orders/{order_id}/fail")
def admin_fail(order_id: int, body: FailBody, request: Request,
               user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Le support constate une livraison ratée : remboursement intégral."""
    order = db.get(GroceryOrder, order_id)
    if order is None or order.status not in ("PAID", "READY", "IN_DELIVERY"):
        raise HTTPException(status_code=409, detail="Cette commande ne peut pas être déclarée ratée")
    _fail(db, order, body.reason.strip())
    _audit(db, user, "grocery_order_fail", "grocery_order", order.id, {"reason": order.failure_reason}, request)
    db.commit()
    return _order_json(db, order, "admin")


def _due_store_days(db: Session) -> list[tuple[GroceryStore, date]]:
    """Les journées terminées dont les courses livrées attendent le
    versement du soir (GRC-04). La journée du jour se verse le soir même :
    elle est proposée dès qu'elle a une commande livrée."""
    rows = db.query(GroceryOrder.store_id, GroceryOrder.delivered_at).filter(
        GroceryOrder.status == "DELIVERED", GroceryOrder.escrow == "HELD", GroceryOrder.store_payout_id.is_(None),
    ).all()
    keys = sorted({(store_id, delivered.date()) for store_id, delivered in rows if delivered})
    stores = {s.id: s for s in db.query(GroceryStore).filter(GroceryStore.id.in_({k[0] for k in keys} or {0}))}
    return [(stores[sid], day) for sid, day in keys if sid in stores]


@admin_router.get("/payouts/due")
def admin_store_payouts_due(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    items = []
    for store, day in _due_store_days(db):
        statement = _day_statement(db, store, day)
        items.append({"store_id": store.id, "store": store.name, "payout_account": store.payout_account, **statement})
    return {"items": items}


class StorePayoutBody(BaseModel):
    store_id: int
    day: date
    reference: str = Field(..., min_length=2, max_length=80)


@admin_router.post("/payouts")
def admin_store_payout(body: StorePayoutBody, request: Request,
                       user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Le versement du soir d'un magasin, tracé : les courses livrées de la
    journée sont libérées du séquestre, nettes du forfait et des frais."""
    store = db.get(GroceryStore, body.store_id)
    if store is None:
        raise HTTPException(status_code=404, detail="Magasin introuvable")
    if db.query(GroceryStorePayout.id).filter(GroceryStorePayout.store_id == store.id, GroceryStorePayout.day == body.day).first():
        raise HTTPException(status_code=409, detail="Versement déjà fait pour cette journée")
    start = datetime(body.day.year, body.day.month, body.day.day)
    orders = db.query(GroceryOrder).filter(
        GroceryOrder.store_id == store.id, GroceryOrder.status == "DELIVERED", GroceryOrder.escrow == "HELD",
        GroceryOrder.store_payout_id.is_(None), GroceryOrder.delivered_at >= start,
        GroceryOrder.delivered_at < start + timedelta(days=1),
    ).all()
    if not orders:
        raise HTTPException(status_code=409, detail="Aucune commande livrée à verser ce jour-là")
    sales = sum(o.groceries_total or 0 for o in orders)
    pokou = sum(o.store_fee for o in orders)
    fees = sum(o.payment_fee for o in orders)
    payout = GroceryStorePayout(
        store_id=store.id, day=body.day, orders_count=len(orders), sales_total=sales, pokou_fees=pokou,
        payment_fees=fees, net=sales - pokou - fees, reference=body.reference.strip(), paid_by_id=user.id,
    )
    db.add(payout)
    db.flush()
    for order in orders:
        order.escrow = "RELEASED"
        order.store_payout_id = payout.id
    _audit(db, user, "grocery_store_payout", "grocery_store", store.id,
           {"day": body.day.isoformat(), "net": payout.net, "orders": len(orders), "reference": payout.reference}, request)
    notify(db, [store.owner_id], service="grocery", title="Grocery",
           body=f"Versement de ce soir : {payout.net} FCFA ({len(orders)} commandes livrées).", route="grocery/store")
    db.commit()
    return {"id": payout.id, "net": payout.net, "orders_count": payout.orders_count}


@admin_router.get("/payouts")
def admin_store_payouts(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    rows = db.query(GroceryStorePayout).order_by(GroceryStorePayout.id.desc()).limit(200).all()
    stores = {s.id: s.name for s in db.query(GroceryStore)}
    return {"items": [
        {"id": p.id, "store": stores.get(p.store_id), "day": p.day.isoformat(), "orders_count": p.orders_count,
         "sales_total": p.sales_total, "pokou_fees": p.pokou_fees, "payment_fees": p.payment_fees, "net": p.net,
         "reference": p.reference, "paid_at": _iso(p.paid_at), "paid_by": _name(db, p.paid_by_id)}
        for p in rows
    ]}


@admin_router.get("/courier-payouts")
def admin_courier_payouts(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    """Les courses dues aux coursiers au code (D5), à verser et tracer."""
    rows = db.query(GroceryOrder).filter(GroceryOrder.courier_payout_status == "DUE").order_by(GroceryOrder.delivered_at).all()
    items = []
    for o in rows:
        courier = db.query(CourierProfile).filter(CourierProfile.user_id == o.courier_id).first()
        items.append({
            "order_id": o.id, "reference": _reference(o), "courier": _name(db, o.courier_id),
            "wallet_phone": courier.wallet_phone if courier else None,
            "amount": (o.delivery_price or 0) + (o.heavy_supplement or 0), "delivered_at": _iso(o.delivered_at),
        })
    return {"items": items}


class ReferenceBody(BaseModel):
    reference: str = Field(..., min_length=2, max_length=80)


@admin_router.post("/orders/{order_id}/courier-paid")
def admin_courier_paid(order_id: int, body: ReferenceBody, request: Request,
                       user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    order = db.get(GroceryOrder, order_id)
    if order is None or order.courier_payout_status != "DUE":
        raise HTTPException(status_code=409, detail="Aucune course à verser pour cette commande")
    order.courier_payout_status = "PAID"
    order.courier_paid_at = datetime.utcnow()
    order.courier_payout_reference = body.reference.strip()
    amount = (order.delivery_price or 0) + (order.heavy_supplement or 0)
    _audit(db, user, "grocery_courier_paid", "grocery_order", order.id, {"amount": amount, "reference": order.courier_payout_reference}, request)
    notify(db, [order.courier_id], service="grocery", title="Grocery",
           body=f"Course {_reference(order)} versée : {amount} FCFA.", route="courier")
    db.commit()
    return _order_json(db, order, "admin")


@admin_router.get("/refunds")
def admin_refunds(user: User = Depends(require_permission(VIEW)), db: Session = Depends(get_db)):
    rows = db.query(GroceryOrder).filter(GroceryOrder.escrow == "REFUND_PENDING").order_by(GroceryOrder.updated_at).all()
    return {"items": [_order_json(db, o, "admin") for o in rows]}


@admin_router.post("/orders/{order_id}/refund")
def admin_refund(order_id: int, body: ReferenceBody, request: Request,
                 user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Trace le remboursement intégral fait depuis le séquestre."""
    order = db.get(GroceryOrder, order_id)
    if order is None or order.escrow != "REFUND_PENDING":
        raise HTTPException(status_code=409, detail="Aucun remboursement à faire pour cette commande")
    order.escrow = "REFUNDED"
    order.refunded_at = datetime.utcnow()
    order.refund_reference = body.reference.strip()
    _audit(db, user, "grocery_refund", "grocery_order", order.id, {"amount": order.total, "reference": order.refund_reference}, request)
    notify(db, [order.client_id], service="grocery", title="Grocery",
           body=f"Remboursement de {order.total} FCFA effectué ({_reference(order)}).", route="grocery")
    db.commit()
    return _order_json(db, order, "admin")
