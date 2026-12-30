"""Honam Livraison (lot 2) — colis entre deux personnes, achats Assimé
livrés, et les courses correspondantes des coursiers Win Pokou.

Trois publics :

- ``/honam/livraison/...`` : l'expéditeur, le destinataire, l'acheteuse et
  la vendeuse d'un achat Assimé ;
- ``/honam/livraison/courier/...`` : le coursier Win Pokou (mêmes packs,
  mêmes tranches que Honam Pharmacie) ;
- ``/colis/{jeton}`` (routeur public) : le destinataire sans Pokou, venu
  par le lien de son SMS (HLV-01).

Tout est fermé tant que le module `honam_livraison` n'est pas ouvert par
l'équipe ET dans le pays : 404, comme `require_module`. Ce que chacun voit
est découpé dans `_shipment_json` : le code de livraison ne part qu'au
destinataire, le code de retrait qu'à la vendeuse, et le coursier ne voit
la position du destinataire que pendant la course.
"""
from datetime import datetime, timedelta
from html import escape
from typing import Literal, Optional

from fastapi import APIRouter, Depends, HTTPException, Query
from fastapi.responses import HTMLResponse
from pydantic import BaseModel, Field
from sqlalchemy import func, or_
from sqlalchemy.orm import Session

from app.api.v1.modules.common import payment_json
from app.core.config import get_settings
from app.core.countries import country_of_phone
from app.core.database import get_db
from app.core.security import get_current_user
from app.models import (
    AssimeMessage,
    AssimeThread,
    CourierProfile,
    LivraisonEvent,
    LivraisonIncident,
    LivraisonPayout,
    LivraisonProductOption,
    LivraisonShipment,
    MarketplacePayment,
    MarketplaceProduct,
    User,
)
from app.services.honam import rules as honam_rules
from app.services.livraison import rules
from app.utils.phone import normalize_e164

router = APIRouter(prefix="/honam/livraison", tags=["Honam Livraison"])
public_router = APIRouter(tags=["Honam Livraison (lien SMS)"])

PAYMENT_KIND = "HONAM_LIVRAISON"


# ── Corps de requêtes ───────────────────────────────────────────────────


class Position(BaseModel):
    latitude: float = Field(..., ge=-90, le=90)
    longitude: float = Field(..., ge=-180, le=180)


class ShipmentCreate(BaseModel):
    pickup_address: str = Field(..., min_length=2, max_length=255)
    pickup_landmark: Optional[str] = Field(None, max_length=255)
    pickup_latitude: float = Field(..., ge=-90, le=90)
    pickup_longitude: float = Field(..., ge=-180, le=180)
    #: Un contact Pokou, ou un numéro (sans Pokou : SMS avec un lien).
    recipient_user_id: Optional[int] = None
    recipient_phone: Optional[str] = Field(None, max_length=32)
    recipient_name: Optional[str] = Field(None, max_length=120)
    #: Facultatif : sans position, le destinataire la confirme (HLV-01).
    dropoff_address: Optional[str] = Field(None, max_length=255)
    dropoff_landmark: Optional[str] = Field(None, max_length=255)
    dropoff_latitude: Optional[float] = Field(None, ge=-90, le=90)
    dropoff_longitude: Optional[float] = Field(None, ge=-180, le=180)
    size: Literal["SMALL", "MEDIUM", "LARGE"] = "SMALL"
    content: str = Field(..., min_length=2, max_length=255)
    no_forbidden_ack: bool = False
    payer: Literal["SENDER", "RECIPIENT"] = "SENDER"
    #: Pays du service, pour un expéditeur d'Europe (sinon déduit).
    country: Optional[str] = Field(None, pattern=r"^[A-Za-z]{2}$")


class ConfirmBody(BaseModel):
    latitude: float = Field(..., ge=-90, le=90)
    longitude: float = Field(..., ge=-180, le=180)
    address: Optional[str] = Field(None, max_length=255)
    landmark: Optional[str] = Field(None, max_length=255)


class PayBody(BaseModel):
    method: Literal["mobile_money", "card"] = "mobile_money"
    #: Le compte Mobile Money qui paie, s'il n'est pas celui du compte.
    phone: Optional[str] = Field(None, max_length=32)


class RateBody(BaseModel):
    stars: int = Field(..., ge=1, le=5)


class IncidentBody(BaseModel):
    kind: Literal["DAMAGED", "NOT_DELIVERED", "WRONG_CODE", "LATE", "FORBIDDEN", "BEHAVIOUR", "OTHER"]
    note: Optional[str] = Field(None, max_length=500)


class ProductDeliveryBody(BaseModel):
    delivery_allowed: bool
    pickup_landmark: Optional[str] = Field(None, max_length=255)
    pickup_latitude: Optional[float] = Field(None, ge=-90, le=90)
    pickup_longitude: Optional[float] = Field(None, ge=-180, le=180)


class AgreedPriceBody(BaseModel):
    price: int = Field(..., gt=0, le=50_000_000)


class AssimeOrderBody(BaseModel):
    dropoff_address: str = Field(..., min_length=2, max_length=255)
    dropoff_landmark: Optional[str] = Field(None, max_length=255)
    dropoff_latitude: float = Field(..., ge=-90, le=90)
    dropoff_longitude: float = Field(..., ge=-180, le=180)


class PrefsBody(BaseModel):
    types: list[Literal["PHARMACIE", "COLIS", "ASSIME"]] = Field(..., max_length=3)


class PickupBody(BaseModel):
    size_ok: bool = False
    nothing_forbidden: bool = False
    #: Achat Assimé : le code de retrait donné par la vendeuse.
    pickup_code: Optional[str] = Field(None, max_length=6)


class RefuseBody(BaseModel):
    reason: Literal["TOO_BIG", "PACKAGING", "FORBIDDEN", "NOT_SHOWN", "OTHER"]
    note: Optional[str] = Field(None, max_length=255)


class CodeBody(BaseModel):
    code: str = Field(..., min_length=3, max_length=6)


class CourierIncidentBody(BaseModel):
    kind: Literal["ACCIDENT", "ADDRESS", "OTHER"]
    note: Optional[str] = Field(None, max_length=500)


# ── Outils ──────────────────────────────────────────────────────────────


def _user(db: Session, current_user: dict) -> User:
    user = db.query(User).filter(User.id == current_user["user_id"]).first()
    if user is None:
        raise HTTPException(status_code=401, detail="Compte introuvable")
    return user


def _open_user(db: Session, current_user: dict) -> User:
    user = _user(db, current_user)
    rules.require_open(db, user)
    return user


def _iso(value: Optional[datetime]) -> Optional[str]:
    return value.isoformat() if value else None


def _first_name(db: Session, user_id: Optional[int], fallback: Optional[str] = None) -> Optional[str]:
    """« Kossi M. » : le prénom et l'initiale, jamais le numéro."""
    user = db.get(User, user_id) if user_id else None
    name = (user.full_name if user else None) or fallback
    if not name:
        return None
    parts = name.split()
    return parts[0] if len(parts) == 1 else f"{parts[0]} {parts[-1][0]}."


def _roles(shipment: LivraisonShipment, user_id: int) -> set[str]:
    roles = set()
    if user_id == shipment.sender_id:
        roles.add("sender")
    if user_id == shipment.payer_id:
        roles.add("payer")
    if user_id == shipment.recipient_id:
        roles.add("recipient")
    if user_id == shipment.seller_id:
        roles.add("seller")
    if user_id == shipment.courier_id:
        roles.add("courier")
    return roles


def _amounts(shipment: LivraisonShipment) -> dict:
    cur = shipment.currency or "XOF"
    return {
        "currency": cur,
        "item_price": rules.to_display(shipment.item_price, cur),
        "course_price": rules.to_display(shipment.course_price, cur),
        "large_fee": rules.to_display(shipment.large_fee, cur),
        "service_fee": rules.to_display(shipment.service_fee, cur),
        "total": rules.to_display(shipment.total, cur),
        "total_fcfa": shipment.total,
    }


def _courier_json(db: Session, shipment: LivraisonShipment) -> Optional[dict]:
    if not shipment.courier_id:
        return None
    profile = db.query(CourierProfile).filter(CourierProfile.user_id == shipment.courier_id).first()
    return {
        "user_id": shipment.courier_id,
        "name": _first_name(db, shipment.courier_id),
        "transport": profile.transport if profile else None,
        "verified": bool(profile and profile.validated_at),
    }


def _shipment_json(db: Session, shipment: LivraisonShipment, viewer_id: int) -> dict:
    """Ce que voit chaque partie. Codes et positions découpés à la main."""
    roles = _roles(shipment, viewer_id)
    now = datetime.utcnow()
    low, high = (rules.tier_label(shipment.country, shipment.distance_km)
                 if shipment.distance_km is not None else (None, None))
    product = db.get(MarketplaceProduct, shipment.product_id) if shipment.product_id else None
    data = {
        "id": shipment.id,
        "kind": shipment.kind,
        "status": shipment.status,
        "roles": sorted(roles),
        "country": shipment.country,
        "payer": shipment.payer,
        "i_pay": viewer_id == shipment.payer_id,
        "sender_name": _first_name(db, shipment.sender_id),
        "recipient_name": _first_name(db, shipment.recipient_id, shipment.recipient_name),
        "recipient_on_pokou": shipment.recipient_id is not None,
        "recipient_confirmed": shipment.recipient_confirmed_at is not None,
        "seller_name": _first_name(db, shipment.seller_id) if shipment.seller_id else None,
        "product_title": product.name if product else None,
        "thread_id": shipment.thread_id,
        "pickup_address": shipment.pickup_address,
        "dropoff_address": shipment.dropoff_address,
        "size": shipment.size,
        "content": shipment.content,
        "distance_km": shipment.distance_km,
        "tier": {"from_km": low, "to_km": high} if low is not None else None,
        "credits": shipment.credits,
        **_amounts(shipment),
        "escrow_status": shipment.escrow_status,
        "courier": _courier_json(db, shipment),
        "eta_minutes": None,
        "no_courier": rules.no_courier_yet(shipment, now),
        "item_ready": shipment.item_ready_at is not None,
        "refusal_reason": shipment.refusal_reason,
        "rating": shipment.rating if roles & {"sender", "payer"} else None,
        "created_at": _iso(shipment.created_at),
        "paid_at": _iso(shipment.paid_at),
        "accepted_at": _iso(shipment.accepted_at),
        "picked_up_at": _iso(shipment.picked_up_at),
        "delivered_at": _iso(shipment.delivered_at),
        "cancelled_at": _iso(shipment.cancelled_at),
    }
    # Les repères : la vendeuse et l'expéditeur voient le leur ; le coursier
    # les voit pendant la course.
    if roles & {"sender", "seller", "courier"}:
        data["pickup_landmark"] = shipment.pickup_landmark
    # La position du destinataire n'est partagée qu'avec le coursier (LIV-8).
    if roles & {"recipient", "courier"}:
        data["dropoff_landmark"] = shipment.dropoff_landmark
    # Le code de livraison : au destinataire seul (pour un achat, l'acheteuse).
    if "recipient" in roles and shipment.escrow_status == "HELD" and shipment.status in (
            "SEARCHING", "ASSIGNED", "PICKED_UP"):
        data["delivery_code"] = shipment.delivery_code
    # Le code de retrait : à la vendeuse seule, jusqu'au retrait.
    if "seller" in roles and shipment.status in ("SEARCHING", "ASSIGNED"):
        data["pickup_code"] = shipment.pickup_code
    # Ce que chacun recevra (LIV-13, LIV-14).
    if shipment.kind == "ASSIME" and roles & {"seller", "payer", "recipient"}:
        split = rules.seller_split(shipment.item_price)
        data["seller_receives"] = rules.to_display(split["seller_due"], shipment.currency)
        data["commission"] = rules.to_display(split["commission"], shipment.currency)
        data["payment_fee"] = rules.to_display(split["payment_fee"], shipment.currency)
        data["courier_receives"] = rules.to_display(rules.course_total(shipment), shipment.currency)
    if "courier" in roles:
        data["courier_earns"] = rules.course_total(shipment)
        data["pickup_latitude"] = shipment.pickup_latitude
        data["pickup_longitude"] = shipment.pickup_longitude
        if shipment.status in rules.COURIER_ACTIVE:
            data["dropoff_latitude"] = shipment.dropoff_latitude
            data["dropoff_longitude"] = shipment.dropoff_longitude
        data["absent_started_at"] = _iso(shipment.absent_started_at)
        data["absent_calls"] = shipment.absent_calls
        data["absent_can_declare"] = _absent_can_declare(shipment, now)
        data["recipient_user_id"] = shipment.recipient_id
        data["seller_user_id"] = shipment.seller_id
        data["sender_user_id"] = shipment.sender_id
    if roles & {"sender", "payer", "recipient"} and shipment.status in ("ASSIGNED", "PICKED_UP"):
        data["courier_position"] = (
            {"latitude": shipment.courier_latitude, "longitude": shipment.courier_longitude,
             "at": _iso(shipment.courier_location_at)}
            if shipment.courier_latitude is not None else None
        )
        if shipment.courier_latitude is not None and shipment.dropoff_latitude is not None:
            profile = db.query(CourierProfile).filter(CourierProfile.user_id == shipment.courier_id).first()
            data["eta_minutes"] = honam_rules.eta_minutes(
                honam_rules.distance_km(shipment.courier_latitude, shipment.courier_longitude,
                                        shipment.dropoff_latitude, shipment.dropoff_longitude),
                profile.transport if profile else None)
    return data


def _absent_can_declare(shipment: LivraisonShipment, now: datetime) -> bool:
    return (shipment.absent_started_at is not None
            and shipment.absent_started_at + timedelta(minutes=rules.ABSENT_WAIT_MINUTES) <= now
            and shipment.absent_calls >= rules.ABSENT_MIN_CALLS)


def _move(db: Session, shipment: LivraisonShipment, status: str, actor_id: Optional[int],
          note: Optional[str] = None) -> None:
    try:
        rules.transition(db, shipment, status, actor_id, note)
    except rules.TransitionError as exc:
        raise HTTPException(status_code=409, detail=str(exc)) from exc


def _shipment_for(db: Session, shipment_id: int, user_id: int) -> LivraisonShipment:
    shipment = db.query(LivraisonShipment).filter(LivraisonShipment.id == shipment_id).first()
    if shipment is None or not _roles(shipment, user_id):
        raise HTTPException(status_code=404, detail="Envoi introuvable")
    if rules.expire_if_due(db, shipment):
        db.commit()
    return shipment


def _notify(db: Session, user_ids, title: str, body: str, route: Optional[str] = None) -> None:
    from app.services.notifications.inbox import notify

    notify(db, [u for u in user_ids if u], service="honam", title=title, body=body, route=route)


def _send_sms(db: Session, phone: Optional[str], text: str) -> None:
    if not phone:
        return
    from app.services.notifications import sms_service

    try:
        sms_service.send_sms(db, phone, text, get_settings().sms_sender_id)
    except Exception:  # SMS best-effort : l'envoi reste enregistré
        pass


def _fcfa(amount: int) -> str:
    return f"{amount:,}".replace(",", " ") + " FCFA"


def _size_label(size: str) -> str:
    return {"SMALL": "petit", "MEDIUM": "moyen", "LARGE": "grand"}.get(size, "")


# ── Configuration ───────────────────────────────────────────────────────


@router.get("/config")
def livraison_config(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Ce que l'application montre avant de commander : tranches, frais,
    interdits. 404 quand le service est fermé : aucune tuile, aucun écran."""
    user = _open_user(db, current_user)
    home = country_of_phone(user.phone)
    country = rules.pick_service_country(db, home) or "TG"
    currency = rules.payer_currency(db, user)
    fee = rules.service_fee_for(db, country, user)
    return {
        "open": True,
        "country": country,
        "service_country": rules.is_service_country(db, home),
        "currency": currency,
        "tiers": [{"to_km": int(limit), "price": rules.to_display(price, currency)}
                  for limit, price in rules.tiers_for(country)],
        "large_fee": rules.to_display(rules.LARGE_FEE, currency),
        "service_fee": rules.to_display(fee, currency),
        "max_km": rules.MAX_DISTANCE_KM,
        "double_credit_km": rules.DOUBLE_CREDIT_KM,
        "forbidden": list(rules.FORBIDDEN_ITEMS),
        "commission_rate": rules.COMMISSION_RATE,
    }


# ── Colis : créer, confirmer, payer ─────────────────────────────────────


def _resolve_recipient(db: Session, sender: User, body: ShipmentCreate) -> tuple[Optional[User], Optional[str]]:
    if body.recipient_user_id is not None:
        recipient = db.get(User, body.recipient_user_id)
        if recipient is None or not recipient.is_active:
            raise HTTPException(status_code=404, detail="Destinataire introuvable")
        return recipient, recipient.phone
    if not body.recipient_phone:
        raise HTTPException(status_code=422, detail="Choisis à qui remettre le colis")
    region = country_of_phone(sender.phone) or "TG"
    phone = normalize_e164(body.recipient_phone, default_region=region)
    if not phone:
        raise HTTPException(status_code=422, detail="Numéro du destinataire invalide")
    recipient = db.query(User).filter(User.phone == phone, User.is_active.is_(True)).first()
    return recipient, phone


@router.post("/shipments", status_code=201)
def create_shipment(body: ShipmentCreate, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Faire livrer un colis (LIV-2 à LIV-5)."""
    user = _open_user(db, current_user)
    if not body.no_forbidden_ack:
        raise HTTPException(status_code=422, detail="Confirme que ton colis ne contient rien d'interdit")
    if rules.contains_medicine(body.content):
        # HLV-05, AC-HLV-02 : pas de médicaments hors pharmacie.
        raise HTTPException(status_code=422, detail={
            "code": "use_honam",
            "message": "Médicaments : passe par Honam Pharmacie. Honam Livraison ne transporte pas de médicaments.",
        })
    recipient, phone = _resolve_recipient(db, user, body)
    if (recipient is not None and recipient.id == user.id) or phone == user.phone:
        raise HTTPException(status_code=422, detail="Le destinataire doit être une autre personne")
    if body.payer == "RECIPIENT" and recipient is None:
        raise HTTPException(status_code=422, detail="Sans Pokou, le destinataire ne peut pas payer : paie maintenant")
    country = rules.pick_service_country(
        db, body.country, country_of_phone(user.phone), country_of_phone(phone))
    if country is None:
        raise HTTPException(status_code=422, detail="Honam Livraison n'est pas encore ouvert dans ce pays")
    now = datetime.utcnow()
    shipment = LivraisonShipment(
        kind="COLIS", country=country, status="AWAITING_RECIPIENT", sender_id=user.id,
        payer=body.payer, payer_id=user.id if body.payer == "SENDER" else recipient.id,
        pickup_address=body.pickup_address.strip(), pickup_landmark=(body.pickup_landmark or "").strip() or None,
        pickup_latitude=body.pickup_latitude, pickup_longitude=body.pickup_longitude,
        recipient_id=recipient.id if recipient else None, recipient_phone=phone,
        recipient_name=(body.recipient_name or "").strip() or None,
        dropoff_address=(body.dropoff_address or "").strip() or None,
        dropoff_landmark=(body.dropoff_landmark or "").strip() or None,
        dropoff_latitude=body.dropoff_latitude, dropoff_longitude=body.dropoff_longitude,
        size=body.size, content=body.content.strip(), no_forbidden_ack_at=now, created_at=now,
    )
    db.add(shipment)
    db.flush()
    db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=user.id, status=shipment.status, note="Envoi créé"))
    payer = db.get(User, shipment.payer_id)
    token = None
    if shipment.dropoff_latitude is not None and shipment.dropoff_longitude is not None:
        rules.quote(db, shipment, payer)
        shipment.recipient_confirmed_at = None
        _move(db, shipment, "AWAITING_PAYMENT", user.id, "Prix fixé")
    elif recipient is None:
        token, shipment.recipient_token_hash = rules.new_recipient_token()
    sender_name = _first_name(db, user.id) or "Quelqu'un"
    if recipient is not None and shipment.status == "AWAITING_RECIPIENT":
        _notify(db, [recipient.id], "Honam Livraison",
                f"{sender_name} t'envoie un colis {_size_label(shipment.size)} : confirme où tu te trouves.",
                route=f"livraison/{shipment.id}")
    elif recipient is not None and shipment.payer_id == recipient.id:
        _notify(db, [recipient.id], "Honam Livraison",
                f"{sender_name} t'envoie un colis et te demande de payer la livraison avant le départ du coursier.",
                route=f"livraison/{shipment.id}")
    elif token:
        link = f"{get_settings().public_link_base_url}/colis/{token}"
        _send_sms(db, phone, f"{sender_name} t'envoie un colis par Pokou. Confirme où tu te trouves : {link}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.get("/shipments")
def my_shipments(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _open_user(db, current_user)
    rows = db.query(LivraisonShipment).filter(or_(
        LivraisonShipment.sender_id == user.id, LivraisonShipment.payer_id == user.id,
        LivraisonShipment.recipient_id == user.id, LivraisonShipment.seller_id == user.id,
    )).order_by(LivraisonShipment.created_at.desc()).limit(100).all()
    changed = False
    for shipment in rows:
        changed = rules.expire_if_due(db, shipment) or changed
    if changed:
        db.commit()
    return {"items": [_shipment_json(db, s, user.id) for s in rows]}


@router.get("/shipments/{shipment_id}")
def shipment_detail(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _open_user(db, current_user)
    shipment = _shipment_for(db, shipment_id, user.id)
    data = _shipment_json(db, shipment, user.id)
    data["events"] = [
        {"status": e.status, "note": e.note, "at": _iso(e.created_at)}
        for e in db.query(LivraisonEvent).filter(LivraisonEvent.shipment_id == shipment.id)
        .order_by(LivraisonEvent.created_at, LivraisonEvent.id).all()
    ]
    return data


def _confirm_position(db: Session, shipment: LivraisonShipment, body: ConfirmBody, actor_id: Optional[int]) -> None:
    """Le destinataire confirme où il se trouve (HLV-01). Avant le paiement,
    le prix se fixe ; après, il ne monte jamais (HLV-02)."""
    if shipment.status not in ("AWAITING_RECIPIENT", "AWAITING_PAYMENT", "SEARCHING", "ASSIGNED"):
        raise HTTPException(status_code=409, detail="Le colis n'attend plus ta position")
    if shipment.pickup_latitude is not None:
        distance = honam_rules.distance_km(shipment.pickup_latitude, shipment.pickup_longitude,
                                           body.latitude, body.longitude)
        if distance > rules.MAX_DISTANCE_KM:
            raise HTTPException(status_code=422, detail="Trop loin : Honam Livraison livre à 15 km au plus")
        if shipment.escrow_status != "NONE" and rules.credits_for(distance) > shipment.credits:
            raise HTTPException(status_code=422, detail="Cette position change la tranche déjà payée")
    shipment.dropoff_latitude, shipment.dropoff_longitude = body.latitude, body.longitude
    if body.address:
        shipment.dropoff_address = body.address.strip()
    if body.landmark is not None:
        shipment.dropoff_landmark = body.landmark.strip() or None
    shipment.recipient_confirmed_at = datetime.utcnow()
    if shipment.escrow_status == "NONE":
        rules.quote(db, shipment, db.get(User, shipment.payer_id))
        _move(db, shipment, "AWAITING_PAYMENT", actor_id, "Position du destinataire confirmée : prix fixé")
        payer_id = shipment.payer_id
        if payer_id:
            _notify(db, [payer_id], "Honam Livraison",
                    f"Le prix de la livraison est fixé : {_fcfa(shipment.total)}. Tu peux payer.",
                    route=f"livraison/{shipment.id}")
    else:
        db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=actor_id, status=shipment.status,
                              note="Position du destinataire confirmée"))


@router.post("/shipments/{shipment_id}/recipient/confirm")
def recipient_confirm(shipment_id: int, body: ConfirmBody, current_user: dict = Depends(get_current_user),
                      db: Session = Depends(get_db)):
    user = _user(db, current_user)
    rules.require_enabled(db)
    shipment = _shipment_for(db, shipment_id, user.id)
    if user.id != shipment.recipient_id:
        raise HTTPException(status_code=404, detail="Envoi introuvable")
    _confirm_position(db, shipment, body, user.id)
    db.commit()
    return _shipment_json(db, shipment, user.id)


class PayerBody(BaseModel):
    payer: Literal["SENDER", "RECIPIENT"]


@router.post("/shipments/{shipment_id}/payer")
def choose_payer(shipment_id: int, body: PayerBody, current_user: dict = Depends(get_current_user),
                 db: Session = Depends(get_db)):
    """« Qui paie ? » (LIV-5) : moi maintenant, ou le destinataire avant le
    départ du coursier (HLV-04, destinataire sur Pokou seulement)."""
    user = _user(db, current_user)
    rules.require_enabled(db)
    shipment = _shipment_for(db, shipment_id, user.id)
    if user.id != shipment.sender_id or shipment.kind != "COLIS":
        raise HTTPException(status_code=403, detail="Seul l'expéditeur choisit qui paie")
    if shipment.status not in ("AWAITING_RECIPIENT", "AWAITING_PAYMENT") or shipment.escrow_status != "NONE":
        raise HTTPException(status_code=409, detail="Le paiement est déjà engagé")
    if body.payer == "RECIPIENT" and shipment.recipient_id is None:
        raise HTTPException(status_code=422, detail="Sans Pokou, le destinataire ne peut pas payer : paie maintenant")
    shipment.payer = body.payer
    shipment.payer_id = user.id if body.payer == "SENDER" else shipment.recipient_id
    rules.quote(db, shipment, db.get(User, shipment.payer_id))
    if body.payer == "RECIPIENT" and shipment.status == "AWAITING_PAYMENT":
        sender = _first_name(db, user.id) or "Quelqu'un"
        _notify(db, [shipment.recipient_id], "Honam Livraison",
                f"{sender} te demande de payer la livraison de ton colis avant le départ du coursier.",
                route=f"livraison/{shipment.id}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/shipments/{shipment_id}/pay")
def pay_shipment(shipment_id: int, body: PayBody, current_user: dict = Depends(get_current_user),
                 db: Session = Depends(get_db)):
    """Payer dans Pokou : Mobile Money ou carte, par l'infrastructure
    existante. L'argent est retenu jusqu'au code (séquestre)."""
    from app.services.marketplace.marketplace_monetization_service import create_payment

    user = _user(db, current_user)
    rules.require_enabled(db)
    shipment = _shipment_for(db, shipment_id, user.id)
    if user.id != shipment.payer_id:
        raise HTTPException(status_code=403, detail="Seul le payeur règle cet envoi")
    if shipment.status != "AWAITING_PAYMENT" or shipment.total <= 0:
        raise HTTPException(status_code=409, detail="Cet envoi n'attend pas de paiement")
    phone = normalize_e164(body.phone, default_region=country_of_phone(user.phone) or "TG") if body.phone else None
    label = "Honam Livraison — achat Assimé livré" if shipment.kind == "ASSIME" else "Honam Livraison — colis"
    try:
        payment = create_payment(
            db, user, kind=PAYMENT_KIND, amount=shipment.total, description=label,
            metadata={"shipment_id": shipment.id}, client_phone=phone, method=body.method,
        )
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc)) from exc
    shipment = db.get(LivraisonShipment, shipment.id)
    shipment.payment_id = payment.id
    db.commit()
    return {**payment_json(payment), "shipment": _shipment_json(db, shipment, user.id)}


def apply_confirmed_payment(db: Session, payment: MarketplacePayment) -> dict | None:
    """Le paiement confirmé (webhook signé ou mode test) : l'argent est
    retenu, les codes sont émis, la recherche d'un coursier commence."""
    shipment_id = (payment.metadata_json or {}).get("shipment_id")
    shipment = db.query(LivraisonShipment).filter(LivraisonShipment.id == shipment_id).first()
    if shipment is None:
        return None
    if shipment.escrow_status != "NONE":
        return {"shipment_id": shipment.id, "already_held": True}
    rules.hold(shipment, payment.amount)
    shipment.payment_id = payment.id
    if shipment.status != "AWAITING_PAYMENT" or payment.amount != shipment.total:
        # Annulé entre-temps, ou montant inattendu : tout est rendu.
        rules.refund_all(db, shipment)
        db.add(LivraisonEvent(shipment_id=shipment.id, status=shipment.status,
                              note="Paiement reçu après l'annulation : remboursement dû"))
        return {"shipment_id": shipment.id, "refunded": True}
    shipment.delivery_code = rules.new_code(4)
    if shipment.kind == "ASSIME":
        shipment.pickup_code = rules.new_code(3)
    shipment.dispatch_started_at = datetime.utcnow()
    rules.transition(db, shipment, "SEARCHING", payment.user_id, "Payé : l'argent est retenu jusqu'au code")
    _announce_paid(db, shipment)
    _offer_to_couriers(db, shipment)
    return {"shipment_id": shipment.id, "status": shipment.status}


def _announce_paid(db: Session, shipment: LivraisonShipment) -> None:
    sender = _first_name(db, shipment.sender_id) or "Quelqu'un"
    if shipment.kind == "COLIS":
        if shipment.recipient_id:
            _notify(db, [shipment.recipient_id], "Honam Livraison",
                    f"{sender} t'envoie un colis {_size_label(shipment.size)}. "
                    "Ton code de livraison est dans Pokou : donne-le seulement colis en main.",
                    route=f"livraison/{shipment.id}")
        else:
            _send_sms(db, shipment.recipient_phone,
                      f"{sender} t'envoie un colis par Pokou. Ton code de livraison : {shipment.delivery_code}. "
                      "Donne-le au coursier seulement quand le colis est entre tes mains.")
        return
    # Achat Assimé : la vendeuse prépare l'article (LIV-13).
    _notify(db, [shipment.seller_id], "Honam Livraison",
            f"{sender} a payé : {_fcfa(shipment.item_price)} sont bloqués pour toi. Prépare l'article.",
            route=f"livraison/{shipment.id}")
    thread = db.get(AssimeThread, shipment.thread_id) if shipment.thread_id else None
    if thread is not None:
        from app.api.v1.marketplace.threads import post_sale_step

        post_sale_step(db, thread, sender_id=shipment.sender_id, kind="livraison",
                       body="Livraison payée : l'argent est bloqué jusqu'au code.",
                       payload={"shipment_id": shipment.id}, now=datetime.utcnow())


def _offer_to_couriers(db: Session, shipment: LivraisonShipment) -> None:
    """Prévient les premiers coursiers de la liste (le plus proche d'abord)."""
    first = rules.candidates(db, shipment)[:3]
    if not first:
        return
    _notify(db, [c.user_id for c in first], "Nouvelle course Honam Livraison",
            f"{_fcfa(rules.course_total(shipment))} · {'achat Assimé' if shipment.kind == 'ASSIME' else 'colis'}"
            f"{' · ' + str(shipment.distance_km).replace('.', ',') + ' km' if shipment.distance_km else ''}",
            route="livraison/courier")


@router.post("/shipments/{shipment_id}/cancel")
def cancel_shipment(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Annuler avant qu'un coursier n'accepte : sans frais. Payé, tout est
    remboursé (LIV-6). Ensuite, seul le support peut annuler."""
    user = _user(db, current_user)
    rules.require_enabled(db)
    shipment = _shipment_for(db, shipment_id, user.id)
    if user.id not in (shipment.sender_id, shipment.payer_id):
        raise HTTPException(status_code=403, detail="Seul l'expéditeur annule un envoi")
    if shipment.status not in ("AWAITING_RECIPIENT", "AWAITING_PAYMENT", "SEARCHING"):
        raise HTTPException(status_code=409, detail="Un coursier a déjà accepté : écris au support")
    shipment.cancelled_at = datetime.utcnow()
    shipment.cancel_reason = "Annulé par l'expéditeur"
    _move(db, shipment, "CANCELLED", user.id, shipment.cancel_reason)
    rules.refund_all(db, shipment)
    if shipment.seller_id:
        _notify(db, [shipment.seller_id], "Honam Livraison", "La livraison de ton article est annulée.",
                route=f"livraison/{shipment.id}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/shipments/{shipment_id}/relaunch")
def relaunch_search(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Réessayer » après 10 minutes sans coursier (LIV-6)."""
    user = _user(db, current_user)
    rules.require_enabled(db)
    shipment = _shipment_for(db, shipment_id, user.id)
    if user.id not in (shipment.sender_id, shipment.payer_id):
        raise HTTPException(status_code=403, detail="Seul l'expéditeur relance la recherche")
    if shipment.status != "SEARCHING":
        raise HTTPException(status_code=409, detail="Aucune recherche en cours")
    shipment.dispatch_started_at = datetime.utcnow()
    shipment.declined_courier_ids = []
    db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=user.id, status=shipment.status, note="Recherche relancée"))
    _offer_to_couriers(db, shipment)
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/shipments/{shipment_id}/rate")
def rate_shipment(shipment_id: int, body: RateBody, current_user: dict = Depends(get_current_user),
                  db: Session = Depends(get_db)):
    """La note de la course (LIV-9), anonyme pour le coursier."""
    user = _user(db, current_user)
    rules.require_enabled(db)
    shipment = _shipment_for(db, shipment_id, user.id)
    if user.id not in (shipment.sender_id, shipment.payer_id):
        raise HTTPException(status_code=403, detail="Seul l'expéditeur note la course")
    if shipment.status != "DELIVERED":
        raise HTTPException(status_code=409, detail="La course n'est pas livrée")
    if shipment.rated_at is not None:
        raise HTTPException(status_code=409, detail="Course déjà notée")
    shipment.rating = body.stars
    shipment.rated_at = datetime.utcnow()
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/shipments/{shipment_id}/incident", status_code=201)
def report_incident(shipment_id: int, body: IncidentBody, current_user: dict = Depends(get_current_user),
                    db: Session = Depends(get_db)):
    """« Un problème avec ce colis ? » : traité par le support (console)."""
    user = _user(db, current_user)
    rules.require_enabled(db)
    shipment = _shipment_for(db, shipment_id, user.id)
    roles = _roles(shipment, user.id)
    role = next((r.upper() for r in ("courier", "seller", "recipient", "sender") if r in roles), "SENDER")
    incident = LivraisonIncident(shipment_id=shipment.id, reporter_id=user.id, reporter_role=role,
                                 kind=body.kind, note=(body.note or "").strip() or None)
    db.add(incident)
    db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=user.id, status=shipment.status,
                          note=f"Problème signalé : {body.kind}"))
    db.commit()
    return {"id": incident.id, "status": incident.status}


# ── Achat Assimé livré ──────────────────────────────────────────────────


def _product_option(db: Session, product_id: int) -> Optional[LivraisonProductOption]:
    return db.query(LivraisonProductOption).filter(LivraisonProductOption.product_id == product_id).first()


def _option_json(option: Optional[LivraisonProductOption], *, seller: bool) -> dict:
    data = {"delivery_allowed": bool(option and option.delivery_allowed)}
    if seller:
        data["pickup_landmark"] = option.pickup_landmark if option else None
    return data


@router.get("/assime/products/{product_id}/delivery")
def product_delivery(product_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user = _open_user(db, current_user)
    product = db.get(MarketplaceProduct, product_id)
    if product is None or product.deleted_at is not None:
        raise HTTPException(status_code=404, detail="Annonce introuvable")
    return _option_json(_product_option(db, product_id), seller=product.seller_id == user.id)


@router.put("/assime/products/{product_id}/delivery")
def set_product_delivery(product_id: int, body: ProductDeliveryBody, current_user: dict = Depends(get_current_user),
                         db: Session = Depends(get_db)):
    """LIV-10 : « En main propre seulement » ou « En main propre ou par
    Honam Livraison », avec le repère de retrait (vu du seul coursier)."""
    user = _open_user(db, current_user)
    product = db.get(MarketplaceProduct, product_id)
    if product is None or product.deleted_at is not None or product.seller_id != user.id:
        raise HTTPException(status_code=404, detail="Annonce introuvable")
    if body.delivery_allowed and (body.pickup_latitude is None and product.latitude is None):
        raise HTTPException(status_code=422, detail="Il faut la position du retrait pour faire livrer")
    option = _product_option(db, product_id)
    if option is None:
        option = LivraisonProductOption(product_id=product_id, seller_id=user.id)
        db.add(option)
    option.delivery_allowed = body.delivery_allowed
    option.pickup_landmark = (body.pickup_landmark or "").strip() or None
    if body.pickup_latitude is not None and body.pickup_longitude is not None:
        option.pickup_latitude, option.pickup_longitude = body.pickup_latitude, body.pickup_longitude
    option.updated_at = datetime.utcnow()
    db.commit()
    return _option_json(option, seller=True)


def _assime_thread(db: Session, thread_id: int, user_id: int) -> AssimeThread:
    thread = db.query(AssimeThread).filter(AssimeThread.id == thread_id).first()
    if thread is None or user_id not in (thread.seller_id, thread.buyer_id):
        raise HTTPException(status_code=404, detail="Discussion introuvable")
    return thread


def _agreed(db: Session, thread: AssimeThread) -> Optional[AssimeMessage]:
    return db.query(AssimeMessage).filter(
        AssimeMessage.thread_id == thread.id, AssimeMessage.kind == "agreed",
    ).order_by(AssimeMessage.id.desc()).first()


def _thread_shipment(db: Session, thread: AssimeThread) -> Optional[LivraisonShipment]:
    return db.query(LivraisonShipment).filter(
        LivraisonShipment.thread_id == thread.id, LivraisonShipment.status != "CANCELLED",
    ).order_by(LivraisonShipment.id.desc()).first()


@router.get("/assime/threads/{thread_id}")
def thread_delivery(thread_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Ce que le fil Assimé montre de Honam Livraison : prix convenu, remise
    possible par Honam Livraison, envoi en cours."""
    user = _open_user(db, current_user)
    thread = _assime_thread(db, thread_id, user.id)
    agreed = _agreed(db, thread)
    option = _product_option(db, thread.product_id)
    shipment = _thread_shipment(db, thread)
    return {
        "agreed_price": (agreed.payload or {}).get("price") if agreed else None,
        "delivery_allowed": bool(option and option.delivery_allowed),
        "shipment": _shipment_json(db, shipment, user.id) if shipment else None,
    }


@router.post("/assime/threads/{thread_id}/agreed-price", status_code=201)
def set_agreed_price(thread_id: int, body: AgreedPriceBody, current_user: dict = Depends(get_current_user),
                     db: Session = Depends(get_db)):
    """La vendeuse pose le prix convenu (LIV-11) : la carte « Se retrouver »
    / « Faire livrer » n'apparaît qu'une fois dans le fil."""
    from app.api.v1.marketplace.threads import post_sale_step

    user = _open_user(db, current_user)
    thread = _assime_thread(db, thread_id, user.id)
    if user.id != thread.seller_id:
        raise HTTPException(status_code=403, detail="Seule la vendeuse fixe le prix convenu")
    if _agreed(db, thread) is not None:
        raise HTTPException(status_code=409, detail="Le prix convenu est déjà posé dans cette discussion")
    product = db.get(MarketplaceProduct, thread.product_id)
    if product is None or product.sold_at is not None or product.deleted_at is not None:
        raise HTTPException(status_code=409, detail="Cette annonce n'est plus en vente")
    message = post_sale_step(db, thread, sender_id=user.id, kind="agreed",
                             body=f"Prix convenu : {_fcfa(body.price)}", payload={"price": body.price},
                             now=datetime.utcnow())
    db.commit()
    return {"message_id": message.id, "agreed_price": body.price}


@router.post("/assime/threads/{thread_id}/order", status_code=201)
def order_assime_delivery(thread_id: int, body: AssimeOrderBody, current_user: dict = Depends(get_current_user),
                          db: Session = Depends(get_db)):
    """« Faire livrer » (LIV-12) : article, course et frais, payés à la
    commande par l'acheteuse ; le prix vient du prix convenu, jamais de la
    requête."""
    user = _open_user(db, current_user)
    thread = _assime_thread(db, thread_id, user.id)
    if user.id != thread.buyer_id:
        raise HTTPException(status_code=403, detail="Seule l'acheteuse fait livrer l'article")
    agreed = _agreed(db, thread)
    price = int((agreed.payload or {}).get("price") or 0) if agreed else 0
    if price <= 0:
        raise HTTPException(status_code=409, detail="Il faut d'abord un prix convenu avec la vendeuse")
    option = _product_option(db, thread.product_id)
    product = db.get(MarketplaceProduct, thread.product_id)
    if product is None or product.sold_at is not None or product.deleted_at is not None:
        raise HTTPException(status_code=409, detail="Cette annonce n'est plus en vente")
    if option is None or not option.delivery_allowed:
        raise HTTPException(status_code=409, detail="La vendeuse remet cet article en main propre seulement")
    existing = _thread_shipment(db, thread)
    if existing is not None and existing.status not in rules.FINAL:
        return _shipment_json(db, existing, user.id)
    seller = db.get(User, thread.seller_id)
    country = rules.pick_service_country(db, country_of_phone(seller.phone if seller else None),
                                         country_of_phone(user.phone))
    if country is None:
        raise HTTPException(status_code=422, detail="Honam Livraison n'est pas encore ouvert dans ce pays")
    now = datetime.utcnow()
    shipment = LivraisonShipment(
        kind="ASSIME", country=country, status="AWAITING_PAYMENT", sender_id=user.id, payer="SENDER",
        payer_id=user.id, pickup_address=product.location or (product.name or "")[:255] or "Boutique",
        pickup_landmark=option.pickup_landmark,
        pickup_latitude=option.pickup_latitude if option.pickup_latitude is not None else product.latitude,
        pickup_longitude=option.pickup_longitude if option.pickup_longitude is not None else product.longitude,
        recipient_id=user.id, recipient_phone=user.phone,
        dropoff_address=body.dropoff_address.strip(), dropoff_landmark=(body.dropoff_landmark or "").strip() or None,
        dropoff_latitude=body.dropoff_latitude, dropoff_longitude=body.dropoff_longitude,
        recipient_confirmed_at=now, size="MEDIUM", content=(product.name or "")[:255],
        no_forbidden_ack_at=now, product_id=product.id, thread_id=thread.id, seller_id=thread.seller_id,
        item_price=price, created_at=now,
    )
    db.add(shipment)
    db.flush()
    rules.quote(db, shipment, user)
    db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=user.id, status=shipment.status,
                          note="Livraison d'un achat Assimé : prix fixé"))
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/shipments/{shipment_id}/ready")
def item_ready(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Article prêt » (LIV-13) : la vendeuse l'a emballé."""
    user = _user(db, current_user)
    rules.require_enabled(db)
    shipment = _shipment_for(db, shipment_id, user.id)
    if user.id != shipment.seller_id:
        raise HTTPException(status_code=403, detail="Seule la vendeuse prépare l'article")
    if shipment.status not in ("SEARCHING", "ASSIGNED"):
        raise HTTPException(status_code=409, detail="L'article n'est plus à préparer")
    shipment.item_ready_at = shipment.item_ready_at or datetime.utcnow()
    db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=user.id, status=shipment.status, note="Article prêt"))
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/shipments/{shipment_id}/refuse-item")
def refuse_item(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Article non conforme (HLV-06) : l'acheteuse le refuse devant le
    coursier ; elle est remboursée, la course est à la charge de la boutique."""
    user = _user(db, current_user)
    rules.require_enabled(db)
    shipment = _shipment_for(db, shipment_id, user.id)
    if shipment.kind != "ASSIME" or user.id != shipment.recipient_id:
        raise HTTPException(status_code=403, detail="Seule l'acheteuse refuse l'article")
    if shipment.status != "PICKED_UP":
        raise HTTPException(status_code=409, detail="Le coursier n'a pas encore l'article")
    _move(db, shipment, "REFUSED_DELIVERY", user.id, "Article refusé par l'acheteuse : retour à la boutique")
    rules.settle_refused_delivery(db, shipment)
    _notify(db, [shipment.courier_id], "Honam Livraison",
            "L'acheteuse a refusé l'article : rapporte-le à la boutique. Ta course est payée.",
            route="livraison/courier")
    _notify(db, [shipment.seller_id], "Honam Livraison",
            "L'acheteuse a refusé l'article : il revient. La course est à ta charge.",
            route=f"livraison/{shipment.id}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


# ── Coursier ────────────────────────────────────────────────────────────


def _courier(db: Session, user: User) -> CourierProfile:
    courier = db.query(CourierProfile).filter(CourierProfile.user_id == user.id).first()
    if courier is None:
        raise HTTPException(status_code=404, detail="Pas de mode coursier")
    return courier


def _courier_ready(db: Session, current_user: dict) -> tuple[User, CourierProfile]:
    """Un coursier d'un pays où Honam Livraison est ouvert."""
    user = _user(db, current_user)
    courier = _courier(db, user)
    rules.require_enabled(db)
    if not rules.country_open(db, courier.country):
        raise HTTPException(status_code=404, detail="Service indisponible")
    return user, courier


def _courier_shipment(db: Session, shipment_id: int, user_id: int) -> LivraisonShipment:
    shipment = db.query(LivraisonShipment).filter(
        LivraisonShipment.id == shipment_id, LivraisonShipment.courier_id == user_id).first()
    if shipment is None:
        raise HTTPException(status_code=404, detail="Course introuvable")
    return shipment


def _offer_json(db: Session, shipment: LivraisonShipment, courier: CourierProfile) -> dict:
    """La proposition (LIV-16) : prix, tranche, crédits, retrait et livraison
    avec les distances — sans adresse exacte du destinataire avant
    l'acceptation."""
    now = datetime.utcnow()
    low, high = rules.tier_label(shipment.country, shipment.distance_km or 0)
    to_pickup = None
    if courier.latitude is not None and shipment.pickup_latitude is not None:
        to_pickup = round(honam_rules.distance_km(courier.latitude, courier.longitude,
                                                  shipment.pickup_latitude, shipment.pickup_longitude), 1)
    started = shipment.dispatch_started_at or now
    elapsed = (now - started).total_seconds()
    return {
        "id": shipment.id,
        "kind": shipment.kind,
        "size": shipment.size,
        "earns": rules.course_total(shipment),
        "credits": shipment.credits,
        "tier": {"from_km": low, "to_km": high},
        "distance_km": shipment.distance_km,
        "to_pickup_km": to_pickup,
        "pickup_name": _first_name(db, shipment.seller_id) if shipment.kind == "ASSIME"
        else _first_name(db, shipment.sender_id),
        "pickup_area": shipment.pickup_address,
        "dropoff_name": _first_name(db, shipment.recipient_id, shipment.recipient_name),
        "dropoff_area": shipment.dropoff_address,
        "payer_name": _first_name(db, shipment.payer_id),
        "seconds_left": max(0, rules.OFFER_SECONDS - int(elapsed) % rules.OFFER_SECONDS),
    }


def _month_earnings(db: Session, user_id: int) -> dict:
    now = datetime.utcnow()
    start = datetime(now.year, now.month, 1)
    rows = db.query(LivraisonShipment.kind, func.count(LivraisonShipment.id),
                    func.coalesce(func.sum(LivraisonShipment.courier_due), 0)).filter(
        LivraisonShipment.courier_id == user_id, LivraisonShipment.settled_at >= start,
        LivraisonShipment.courier_due > 0,
    ).group_by(LivraisonShipment.kind).all()
    by_kind = {kind: {"rides": int(count), "amount": int(total)} for kind, count, total in rows}
    return {
        "month": start.strftime("%Y-%m"),
        "total": sum(v["amount"] for v in by_kind.values()),
        "colis": by_kind.get("COLIS", {"rides": 0, "amount": 0}),
        "assime": by_kind.get("ASSIME", {"rides": 0, "amount": 0}),
    }


@router.get("/courier/prefs")
def courier_prefs(current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """LIV-15 : les types de courses que le coursier accepte."""
    user, courier = _courier_ready(db, current_user)
    return {"types": rules.accepted_types(db, courier), "all": list(rules.RIDE_TYPES)}


@router.put("/courier/prefs")
def set_courier_prefs(body: PrefsBody, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user, courier = _courier_ready(db, current_user)
    types = rules.set_accepted_types(db, courier, body.types)
    db.commit()
    return {"types": types, "all": list(rules.RIDE_TYPES)}


@router.get("/courier/rides")
def courier_rides(
    lat: Optional[float] = Query(None, ge=-90, le=90),
    lng: Optional[float] = Query(None, ge=-180, le=180),
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    """Les courses colis et achats proposées à ce coursier (le plus proche
    d'abord, 30 s chacun), et les siennes. Les ordonnances Honam Pharmacie
    passent avant (WIN-02) : l'application les montre en premier."""
    user, courier = _courier_ready(db, current_user)
    now = datetime.utcnow()
    if lat is not None and lng is not None and courier.available:
        courier.latitude, courier.longitude, courier.located_at = lat, lng, now
        db.commit()
    available = []
    if courier.available:
        searching = db.query(LivraisonShipment).filter(
            LivraisonShipment.status == "SEARCHING", LivraisonShipment.courier_id.is_(None),
            LivraisonShipment.country == courier.country,
        ).order_by(LivraisonShipment.dispatch_started_at).limit(50).all()
        available = [s for s in searching if rules.offered_to(db, s, courier, now)]
    mine = db.query(LivraisonShipment).filter(
        LivraisonShipment.courier_id == user.id,
        LivraisonShipment.status.in_(rules.COURIER_ACTIVE + ("DELIVERED", "RETURNED", "REFUSED_DELIVERY")),
    ).order_by(LivraisonShipment.updated_at.desc()).limit(30).all()
    db.commit()
    return {
        "available": [_offer_json(db, s, courier) for s in available],
        "mine": [_shipment_json(db, s, user.id) for s in mine],
        "types": rules.accepted_types(db, courier),
        "earnings": _month_earnings(db, user.id),
    }


@router.post("/courier/rides/{shipment_id}/decline")
def decline_ride(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """« Passer » : la course va au coursier suivant tout de suite."""
    user, courier = _courier_ready(db, current_user)
    shipment = db.query(LivraisonShipment).filter(LivraisonShipment.id == shipment_id).first()
    if shipment is None or shipment.status != "SEARCHING":
        return {"declined": courier.declined_rides or 0}
    declined = list(shipment.declined_courier_ids or [])
    if user.id not in declined:
        declined.append(user.id)
        shipment.declined_courier_ids = declined
        courier.declined_rides = (courier.declined_rides or 0) + 1
    db.commit()
    return {"declined": courier.declined_rides}


@router.post("/courier/rides/{shipment_id}/accept")
def accept_ride(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    user, courier = _courier_ready(db, current_user)
    shipment = db.query(LivraisonShipment).filter(LivraisonShipment.id == shipment_id).with_for_update().first()
    if shipment is None or shipment.status != "SEARCHING" or shipment.courier_id is not None:
        raise HTTPException(status_code=409, detail="Course déjà prise")
    allowed, reason = rules.courier_can_take(db, courier, shipment)
    if not allowed:
        raise HTTPException(status_code=402, detail=reason)
    if not rules.offered_to(db, shipment, courier):
        raise HTTPException(status_code=409, detail="Cette course est proposée à un autre coursier")
    shipment.courier_id = user.id
    shipment.accepted_at = datetime.utcnow()
    _move(db, shipment, "ASSIGNED", user.id, "Coursier en route vers le retrait")
    who = [shipment.sender_id, shipment.recipient_id if shipment.kind == "COLIS" else None, shipment.seller_id]
    _notify(db, [u for u in who if u and u != user.id], "Honam Livraison",
            f"{_first_name(db, user.id)} prend ta course.", route=f"livraison/{shipment.id}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/courier/rides/{shipment_id}/pickup")
def pickup_ride(shipment_id: int, body: PickupBody, current_user: dict = Depends(get_current_user),
                db: Session = Depends(get_db)):
    """« Colis récupéré » (LIV-17) : la taille correspond, rien d'interdit.
    Pour un achat Assimé, le code de retrait de la vendeuse le prouve."""
    user, courier = _courier_ready(db, current_user)
    shipment = _courier_shipment(db, shipment_id, user.id)
    if shipment.status != "ASSIGNED":
        raise HTTPException(status_code=409, detail="Course pas au retrait")
    if not (body.size_ok and body.nothing_forbidden):
        raise HTTPException(status_code=422, detail="Vérifie la taille et le contenu avant de partir")
    if shipment.kind == "ASSIME":
        if (shipment.pickup_code_attempts or 0) >= rules.MAX_CODE_ATTEMPTS:
            raise HTTPException(status_code=429, detail="Trop d'essais : écris au support")
        if (body.pickup_code or "") != shipment.pickup_code:
            shipment.pickup_code_attempts = (shipment.pickup_code_attempts or 0) + 1
            db.commit()
            raise HTTPException(status_code=422, detail="Code de retrait incorrect")
    shipment.picked_up_at = datetime.utcnow()
    _move(db, shipment, "PICKED_UP", user.id, "Colis récupéré : il est sous la responsabilité du coursier")
    recipient = shipment.recipient_id
    if recipient:
        _notify(db, [recipient], "Honam Livraison", "Ton colis est en route.", route=f"livraison/{shipment.id}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/courier/rides/{shipment_id}/refuse")
def refuse_ride(shipment_id: int, body: RefuseBody, current_user: dict = Depends(get_current_user),
                db: Session = Depends(get_db)):
    """Refus motivé au retrait (LIV-17, CGV D6) : trop grand, mal emballé,
    contenu interdit ou refus de le montrer. Ce n'est pas un défaut ; un
    contenu interdit compte comme un signalement. L'expéditeur est remboursé."""
    user, courier = _courier_ready(db, current_user)
    shipment = _courier_shipment(db, shipment_id, user.id)
    if shipment.status != "ASSIGNED":
        raise HTTPException(status_code=409, detail="On refuse un colis au retrait")
    shipment.refusal_reason = body.reason
    shipment.refusal_note = (body.note or "").strip() or None
    _move(db, shipment, "REFUSED_PICKUP", user.id, f"Refusé au retrait : {body.reason}")
    rules.refund_all(db, shipment)
    if body.reason == "FORBIDDEN":
        db.add(LivraisonIncident(shipment_id=shipment.id, reporter_id=user.id, reporter_role="COURIER",
                                 kind="FORBIDDEN", note=shipment.refusal_note))
    _notify(db, [shipment.sender_id, shipment.seller_id], "Honam Livraison",
            "Le coursier a refusé le colis au retrait. Tu es remboursé.", route=f"livraison/{shipment.id}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/courier/rides/{shipment_id}/deliver")
def deliver_ride(shipment_id: int, body: CodeBody, current_user: dict = Depends(get_current_user),
                 db: Session = Depends(get_db)):
    """La remise : le destinataire donne son code. Le séquestre est libéré
    (coursier payé, vendeuse payée moins 10 %) et la course décomptée du
    pack, 2 crédits au-delà de 10 km (BM-04, WIN-01)."""
    user, courier = _courier_ready(db, current_user)
    shipment = _courier_shipment(db, shipment_id, user.id)
    if shipment.status != "PICKED_UP":
        raise HTTPException(status_code=409, detail="Colis pas encore récupéré")
    if (shipment.code_attempts or 0) >= rules.MAX_CODE_ATTEMPTS:
        raise HTTPException(status_code=429, detail="Trop d'essais : écris au support")
    if body.code != shipment.delivery_code:
        shipment.code_attempts = (shipment.code_attempts or 0) + 1
        db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=user.id, status=shipment.status,
                              note=f"Code refusé (essai {shipment.code_attempts} sur {rules.MAX_CODE_ATTEMPTS})"))
        db.commit()
        raise HTTPException(status_code=422, detail="Code de livraison incorrect")
    shipment.delivered_at = datetime.utcnow()
    _move(db, shipment, "DELIVERED", user.id, "Code de livraison validé")
    rules.release_on_delivery(db, shipment)
    rules.record_ride(db, courier, shipment)
    if shipment.kind == "ASSIME" and shipment.product_id:
        product = db.get(MarketplaceProduct, shipment.product_id)
        if product is not None and product.sold_at is None:
            product.sold_at = shipment.delivered_at
            product.buyer_id = shipment.recipient_id
            product.final_price = shipment.item_price
    who = [shipment.sender_id, shipment.seller_id]
    _notify(db, [u for u in who if u], "Honam Livraison",
            "Colis livré : le code a été validé.", route=f"livraison/{shipment.id}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/courier/rides/{shipment_id}/absent")
def start_absent(shipment_id: int, body: Position, current_user: dict = Depends(get_current_user),
                 db: Session = Depends(get_db)):
    """Destinataire absent (LIV-18) : l'attente de 10 minutes commence, la
    position du coursier est enregistrée."""
    user, courier = _courier_ready(db, current_user)
    shipment = _courier_shipment(db, shipment_id, user.id)
    if shipment.status != "PICKED_UP":
        raise HTTPException(status_code=409, detail="Aucun colis en cours de remise")
    if shipment.absent_started_at is None:
        shipment.absent_started_at = datetime.utcnow()
        shipment.absent_latitude, shipment.absent_longitude = body.latitude, body.longitude
        db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=user.id, status=shipment.status,
                              note="Destinataire injoignable : attente de 10 minutes"))
        _notify(db, [shipment.recipient_id], "Honam Livraison",
                "Ton coursier est devant chez toi et n'arrive pas à te joindre : réponds-lui vite.",
                route=f"livraison/{shipment.id}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/courier/rides/{shipment_id}/call")
def absent_call(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Un appel relayé par Pokou (sans voir le numéro), compté pour l'absence."""
    user, courier = _courier_ready(db, current_user)
    shipment = _courier_shipment(db, shipment_id, user.id)
    if shipment.status not in rules.COURIER_ACTIVE:
        raise HTTPException(status_code=409, detail="Aucune course en cours")
    if shipment.absent_started_at is not None:
        shipment.absent_calls = (shipment.absent_calls or 0) + 1
        db.add(LivraisonEvent(shipment_id=shipment.id, actor_id=user.id, status=shipment.status,
                              note=f"Appel relayé {shipment.absent_calls}"))
    db.commit()
    return {"recipient_user_id": shipment.recipient_id, "calls": shipment.absent_calls,
            "can_declare": _absent_can_declare(shipment, datetime.utcnow())}


@router.post("/courier/rides/{shipment_id}/absent/declare")
def declare_absent(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """Après 10 minutes et deux appels, l'article repart (WIN-04)."""
    user, courier = _courier_ready(db, current_user)
    shipment = _courier_shipment(db, shipment_id, user.id)
    if shipment.status != "PICKED_UP" or not _absent_can_declare(shipment, datetime.utcnow()):
        raise HTTPException(status_code=409, detail="Attends 10 minutes et passe deux appels")
    _move(db, shipment, "RETURNING", user.id, "Destinataire absent : retour au point de retrait")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/courier/rides/{shipment_id}/returned")
def returned(shipment_id: int, current_user: dict = Depends(get_current_user), db: Session = Depends(get_db)):
    """L'article est revenu au point de retrait : l'aller et le retour sont
    payés au coursier, le payeur est remboursé du reste."""
    user, courier = _courier_ready(db, current_user)
    shipment = _courier_shipment(db, shipment_id, user.id)
    if shipment.status != "RETURNING":
        raise HTTPException(status_code=409, detail="Aucun retour en cours")
    shipment.returned_at = datetime.utcnow()
    _move(db, shipment, "RETURNED", user.id, "Article revenu au point de retrait")
    rules.settle_return(db, shipment)
    _notify(db, [shipment.sender_id, shipment.seller_id], "Honam Livraison",
            "Le destinataire était absent : l'article est revenu.", route=f"livraison/{shipment.id}")
    db.commit()
    return _shipment_json(db, shipment, user.id)


@router.post("/courier/rides/{shipment_id}/incident")
def courier_incident(shipment_id: int, body: CourierIncidentBody, current_user: dict = Depends(get_current_user),
                     db: Session = Depends(get_db)):
    """Accident ou panne avant le retrait : la course repart à la recherche,
    sans défaut. Après le retrait : un incident pour le support."""
    user, courier = _courier_ready(db, current_user)
    shipment = _courier_shipment(db, shipment_id, user.id)
    if shipment.status not in rules.COURIER_ACTIVE:
        raise HTTPException(status_code=409, detail="Aucune course en cours")
    db.add(LivraisonIncident(shipment_id=shipment.id, reporter_id=user.id, reporter_role="COURIER",
                             kind="OTHER",
                             note=f"{body.kind} — {(body.note or '').strip()}"[:500]))
    if body.kind == "ACCIDENT" and shipment.status == "ASSIGNED":
        shipment.courier_id = None
        shipment.accepted_at = None
        shipment.dispatch_started_at = datetime.utcnow()
        declined = list(shipment.declined_courier_ids or [])
        declined.append(user.id)
        shipment.declined_courier_ids = declined
        _move(db, shipment, "SEARCHING", user.id, "Accident ou panne du coursier : course à réattribuer")
        _offer_to_couriers(db, shipment)
    db.commit()
    return _shipment_json(db, shipment, user.id) if shipment.courier_id == user.id else {"id": shipment.id,
                                                                                          "status": shipment.status}


@router.post("/courier/rides/{shipment_id}/location")
def courier_location(shipment_id: int, body: Position, current_user: dict = Depends(get_current_user),
                     db: Session = Depends(get_db)):
    """Une seule position, écrasée, effacée à la remise (carte légère)."""
    user, courier = _courier_ready(db, current_user)
    shipment = _courier_shipment(db, shipment_id, user.id)
    if shipment.status not in ("ASSIGNED", "PICKED_UP"):
        raise HTTPException(status_code=409, detail="Le suivi s'arrête à la remise")
    shipment.courier_latitude, shipment.courier_longitude = body.latitude, body.longitude
    shipment.courier_location_at = datetime.utcnow()
    db.commit()
    return {"ok": True}


# ── Lien SMS du destinataire sans Pokou (HLV-01) ────────────────────────


def _by_token(db: Session, token: str) -> LivraisonShipment:
    rules.require_enabled(db)
    shipment = db.query(LivraisonShipment).filter(
        LivraisonShipment.recipient_token_hash == rules.token_hash(token)).first()
    if shipment is None or shipment.status in rules.FINAL:
        raise HTTPException(status_code=404, detail="Lien expiré")
    return shipment


_PAGE = """<!doctype html><html lang="fr"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1"><title>Honam Livraison</title>
<style>body{{font-family:system-ui,sans-serif;background:#FBF4EC;color:#2B1A10;margin:0;padding:24px}}
.c{{max-width:420px;margin:auto;background:#fff;border-radius:16px;padding:20px}}
h1{{font-size:20px}}button{{width:100%;padding:14px;border:0;border-radius:12px;background:#B5532A;color:#fff;
font-size:16px}}input{{width:100%;padding:10px;margin:8px 0 14px;border:1px solid #ddd;border-radius:10px;
box-sizing:border-box}}p.s{{color:#6b5a4e;font-size:13px}}</style></head><body><div class="c">
<h1>{sender} t'envoie un colis</h1><p>Confirme où tu te trouves : seul le coursier verra ta position,
jusqu'à la remise.</p><label>Un repère (facultatif)<input id="l" maxlength="200" placeholder="Portail bleu face au kiosque"></label>
<button id="b">Partager ma position</button><p id="m" class="s"></p></div><script>
document.getElementById('b').onclick=function(){{var m=document.getElementById('m');
if(!navigator.geolocation){{m.textContent='Position indisponible sur ce téléphone.';return;}}
m.textContent='Recherche de ta position…';navigator.geolocation.getCurrentPosition(function(p){{
fetch(location.pathname+'/position',{{method:'POST',headers:{{'Content-Type':'application/json'}},
body:JSON.stringify({{latitude:p.coords.latitude,longitude:p.coords.longitude,landmark:document.getElementById('l').value}})}})
.then(function(r){{m.textContent=r.ok?'Merci ! Ta position est confirmée. Le code de livraison t\\'arrivera par SMS.':'Impossible de confirmer : réessaie.';}});
}},function(){{m.textContent='Autorise la position pour confirmer.';}});}};</script></body></html>"""


@public_router.get("/colis/{token}", response_class=HTMLResponse)
def recipient_page(token: str, db: Session = Depends(get_db)):
    shipment = _by_token(db, token)
    sender = escape(_first_name(db, shipment.sender_id) or "Quelqu'un")
    return HTMLResponse(_PAGE.format(sender=sender), headers={"Cache-Control": "no-store"})


@public_router.post("/colis/{token}/position")
def recipient_page_position(token: str, body: ConfirmBody, db: Session = Depends(get_db)):
    shipment = _by_token(db, token)
    _confirm_position(db, shipment, body, None)
    db.commit()
    return {"ok": True, "status": shipment.status}


# ── Pour la console : versements dus ────────────────────────────────────


def payouts_of(db: Session, shipment_id: int) -> list[LivraisonPayout]:
    return db.query(LivraisonPayout).filter(LivraisonPayout.shipment_id == shipment_id).order_by(
        LivraisonPayout.id).all()
