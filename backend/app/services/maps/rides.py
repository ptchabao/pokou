"""Qui voit quoi sur la carte d'une course.

Le tracé n'est jamais demandé pour des points libres : l'appli donne une
course (`honam`, `livraison`, `grocery`) et son identifiant, le serveur en
déduit les étapes que CETTE personne a le droit de voir, et seulement
pendant la course :

- le coursier de la course : sa position (celle de son téléphone), le point
  de retrait tant qu'il n'a pas retiré, puis le point de remise ;
- le client : la position du coursier (celle qu'il envoie déjà pour le
  suivi) et SON adresse. L'expéditeur d'un colis ne voit jamais où habite
  le destinataire (LIV-8), le destinataire jamais où le colis a été retiré.

Toute autre personne : 404, comme les routes de suivi existantes.
"""
from dataclasses import dataclass, field
from datetime import datetime
from typing import Literal, Optional

from fastapi import HTTPException
from sqlalchemy.orm import Session

from app.models import CourierProfile, GroceryOrder, GroceryStore, HonamOrder, LivraisonShipment, Pharmacy, User

Point = tuple[float, float]
RideKind = Literal["honam", "livraison", "grocery"]

HONAM_TRACKABLE = ("READY", "IN_DELIVERY")


@dataclass
class Stop:
    kind: str  # courier | pickup | dropoff
    lat: float
    lng: float

    def json(self) -> dict:
        return {"kind": self.kind, "lat": self.lat, "lng": self.lng}


@dataclass
class RideView:
    role: str  # courier | client
    transport: Optional[str]
    #: Les repères visibles (marqueurs).
    stops: list[Stop] = field(default_factory=list)
    #: Le trajet à tracer, dans l'ordre (départ d'abord).
    path: list[Stop] = field(default_factory=list)
    #: L'étape suivante du coursier (bouton « Itinéraire »).
    next_stop: Optional[Stop] = None
    courier_at: Optional[datetime] = None


def _not_found() -> HTTPException:
    return HTTPException(status_code=404, detail="Course introuvable")


def _point(lat, lng) -> Optional[Point]:
    return (float(lat), float(lng)) if lat is not None and lng is not None else None


def _transport(db: Session, user_id: Optional[int]) -> Optional[str]:
    if not user_id:
        return None
    profile = db.query(CourierProfile.transport).filter(CourierProfile.user_id == user_id).first()
    return profile[0] if profile else None


def _build(role: str, transport: Optional[str], origin: Optional[Point], route: list[tuple[str, Optional[Point]]],
           extra: list[tuple[str, Optional[Point]]] = (), courier_at: Optional[datetime] = None) -> RideView:
    """`route` : les étapes à tracer après le départ ; `extra` : des repères
    visibles hors trajet."""
    view = RideView(role=role, transport=transport, courier_at=courier_at)
    if origin is not None:
        view.stops.append(Stop("courier", *origin))
        view.path.append(Stop("courier", *origin))
    for kind, point in route:
        if point is None:
            continue
        stop = Stop(kind, *point)
        view.stops.append(stop)
        view.path.append(stop)
        if view.next_stop is None and role == "courier":
            view.next_stop = stop
    for kind, point in extra:
        if point is not None:
            view.stops.append(Stop(kind, *point))
    if origin is None or len(view.path) < 2:
        # Sans position du coursier ou sans étape, rien à tracer : les
        # repères seulement.
        view.path = []
    return view


# ── Honam Pharmacie ──────────────────────────────────────────────────────


def _honam(db: Session, user: User, ride_id: int, origin: Optional[Point]) -> RideView:
    from app.api.v1.honam.honam import _user as honam_user

    honam_user(db, {"user_id": user.id})
    order = db.get(HonamOrder, ride_id)
    if order is None or order.status not in HONAM_TRACKABLE or order.courier_id is None:
        raise _not_found()
    pharmacy = db.get(Pharmacy, order.pharmacy_id)
    pickup = _point(pharmacy.latitude, pharmacy.longitude) if pharmacy else None
    dropoff = _point(order.delivery_latitude, order.delivery_longitude)
    picked = order.status == "IN_DELIVERY"
    transport = _transport(db, order.courier_id)
    if order.courier_id == user.id:
        here = origin or _point(order.courier_latitude, order.courier_longitude)
        route = [("dropoff", dropoff)] if picked else [("pickup", pickup), ("dropoff", dropoff)]
        return _build("courier", transport, here, route)
    if order.patient_id == user.id:
        courier = _point(order.courier_latitude, order.courier_longitude) if order.courier_location_at else None
        # La pharmacie est publique ; l'adresse est celle que la patiente a donnée.
        route = [("dropoff", dropoff)] if picked else [("pickup", pickup), ("dropoff", dropoff)]
        return _build("client", transport, courier, route, courier_at=order.courier_location_at)
    raise _not_found()


# ── Honam Livraison ──────────────────────────────────────────────────────


def _livraison(db: Session, user: User, ride_id: int, origin: Optional[Point]) -> RideView:
    from app.services.livraison import rules

    rules.require_enabled(db)
    shipment = db.get(LivraisonShipment, ride_id)
    if shipment is None:
        raise _not_found()
    pickup = _point(shipment.pickup_latitude, shipment.pickup_longitude)
    dropoff = _point(shipment.dropoff_latitude, shipment.dropoff_longitude)
    transport = _transport(db, shipment.courier_id)
    if shipment.courier_id == user.id and shipment.status in rules.COURIER_ACTIVE:
        here = origin or _point(shipment.courier_latitude, shipment.courier_longitude)
        route = {
            "ASSIGNED": [("pickup", pickup), ("dropoff", dropoff)],
            "PICKED_UP": [("dropoff", dropoff)],
            "RETURNING": [("pickup", pickup)],
        }[shipment.status]
        return _build("courier", transport, here, route)
    is_recipient = user.id == shipment.recipient_id
    is_sender = user.id in (shipment.sender_id, shipment.payer_id, shipment.seller_id)
    if (is_recipient or is_sender) and shipment.status in ("ASSIGNED", "PICKED_UP") and shipment.courier_id:
        courier = (_point(shipment.courier_latitude, shipment.courier_longitude)
                   if shipment.courier_location_at else None)
        at = shipment.courier_location_at
        if is_recipient:
            # Le destinataire : son adresse ; le tracé seulement une fois le
            # colis retiré (avant, il passerait par l'adresse de retrait).
            if shipment.status == "PICKED_UP":
                return _build("client", transport, courier, [("dropoff", dropoff)], courier_at=at)
            return _build("client", transport, courier, [], extra=[("dropoff", dropoff)], courier_at=at)
        # L'expéditeur : le coursier qui vient chercher le colis, puis plus
        # que sa position (jamais l'adresse du destinataire).
        if shipment.status == "ASSIGNED":
            return _build("client", transport, courier, [("pickup", pickup)], courier_at=at)
        return _build("client", transport, courier, [], courier_at=at)
    raise _not_found()


# ── Grocery ──────────────────────────────────────────────────────────────


def _grocery(db: Session, user: User, ride_id: int, origin: Optional[Point]) -> RideView:
    from app.api.v1.grocery.grocery import _user as grocery_user

    grocery_user(db, {"user_id": user.id})
    order = db.get(GroceryOrder, ride_id)
    if order is None or order.courier_id is None or order.status not in ("READY", "IN_DELIVERY"):
        raise _not_found()
    store = db.get(GroceryStore, order.store_id)
    pickup = _point(store.latitude, store.longitude) if store else None
    dropoff = _point(order.delivery_latitude, order.delivery_longitude)
    transport = _transport(db, order.courier_id)
    if order.courier_id == user.id:
        route = [("dropoff", dropoff)] if order.status == "IN_DELIVERY" else [("pickup", pickup), ("dropoff", dropoff)]
        return _build("courier", transport, origin, route)
    if user.id in (order.client_id, order.recipient_user_id):
        # Pas de suivi de position pour une course Grocery : l'adresse seule.
        return _build("client", transport, None, [], extra=[("dropoff", dropoff)])
    raise _not_found()


RESOLVERS = {"honam": _honam, "livraison": _livraison, "grocery": _grocery}


def resolve(db: Session, user: User, kind: str, ride_id: int, origin: Optional[Point]) -> RideView:
    resolver = RESOLVERS.get(kind)
    if resolver is None:
        raise _not_found()
    return resolver(db, user, ride_id, origin)
