"""Cartes, itinéraires et lieux (Google Maps, repli OpenStreetMap).

- `GET /maps/config` : ce que l'appli peut afficher. Avec la clé des tuiles,
  la session Map Tiles du jour et la clé des tuiles (restreinte à la Map
  Tiles API) ; sinon les tuiles OpenStreetMap actuelles.
- `POST /maps/route` : le tracé d'UNE course, pour la personne qui la
  regarde (voir services/maps/rides.py : seul le coursier de la course et
  son client l'obtiennent, et seulement pendant la course). Google ne
  répond pas, la clé manque ou le plafond du jour est atteint : les mêmes
  étapes, `provider = "straight"` (la ligne droite d'aujourd'hui).
- `GET /maps/places/autocomplete` et `GET /maps/places/{id}` : la saisie
  d'une adresse (Places API (New)). Sans Google : la recherche
  OpenStreetMap existante (`/geo/search`), positions comprises.

La clé serveur ne quitte jamais le serveur. Ce qui part chez Google : des
coordonnées et le texte d'adresse tapé — jamais un nom ni un numéro.
"""
import logging
from typing import Annotated, Literal, Optional

from fastapi import APIRouter, Depends, Header, HTTPException, Path, Query
from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy.orm import Session
from starlette.concurrency import run_in_threadpool

from app.api.v1.config import geo
from app.core.countries import country_of_phone
from app.core.database import get_db
from app.core.security import get_current_user
from app.models import User
from app.services.honam import rules as honam_rules
from app.services.maps import config as maps_config
from app.services.maps import google, rides, usage

logger = logging.getLogger(__name__)

router = APIRouter(prefix="/maps", tags=["Cartes et itinéraires"])

_SESSION_TOKEN = r"^[A-Za-z0-9_\-]{8,64}$"
_PLACE_ID = r"^[A-Za-z0-9_\-]{8,300}$"


def _user(db: Session, current_user: dict) -> User:
    user = db.get(User, current_user["user_id"])
    if user is None:
        raise HTTPException(status_code=401, detail="Session invalide")
    return user


def _language(accept_language: Optional[str]) -> str:
    lang = (accept_language or "fr").split(",")[0].split(";")[0].split("-")[0].strip().lower()
    return lang if lang.isalpha() and 2 <= len(lang) <= 3 else "fr"


def _region(user: User) -> str:
    return country_of_phone(user.phone) or "TG"


# ── Configuration de la carte ────────────────────────────────────────────


@router.get("/config")
def maps_config_for_app(
    platform: Optional[Literal["android", "ios", "other"]] = None,
    accept_language: Optional[str] = Header(None),
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    user = _user(db, current_user)
    config = maps_config.load(db)
    tiles = None
    if config.tiles_active:
        language, region = _language(accept_language), _region(user)
        try:
            session = google.tile_session(config.tiles_key, language, region)
            headers: dict[str, str] = {}
            if platform == "android":
                headers["X-Android-Package"] = maps_config.ANDROID_PACKAGE
                if config.android_cert:
                    headers["X-Android-Cert"] = config.android_cert
            elif platform == "ios":
                headers["X-Ios-Bundle-Identifier"] = maps_config.IOS_BUNDLE
            tiles = {
                "url_template": f"{google.TILE_URL_TEMPLATE}?session={{session}}&key={{key}}",
                "viewport_url": google.VIEWPORT_URL,
                "session": session["session"],
                "key": config.tiles_key,
                "expiry": session["expiry"],
                "headers": headers,
                "max_zoom": 20,
            }
        except google.GoogleMapsError as exc:
            # Repli silencieux : les tuiles OpenStreetMap d'aujourd'hui.
            logger.warning("[MAPS] Session de tuiles refusée : %s", exc)
    return {
        "google": config.active,
        "routes": config.active,
        "places": config.active,
        "tiles": tiles,
        "provider": "google" if tiles else "osm",
    }


# ── Tracé d'une course ───────────────────────────────────────────────────


class LatLng(BaseModel):
    model_config = ConfigDict(extra="forbid")
    lat: float = Field(..., ge=-90, le=90)
    lng: float = Field(..., ge=-180, le=180)


class RouteBody(BaseModel):
    model_config = ConfigDict(extra="forbid")
    kind: Literal["honam", "livraison", "grocery"]
    id: int = Field(..., ge=1)
    #: La position du téléphone du COURSIER (ignorée pour le client, qui
    #: voit la position que le coursier envoie déjà pour le suivi).
    origin: Optional[LatLng] = None


def _straight(view: rides.RideView) -> tuple[Optional[int], Optional[int]]:
    """Distance à vol d'oiseau et durée estimée (repli sans Google)."""
    if len(view.path) < 2:
        return None, None
    km = sum(honam_rules.distance_km(a.lat, a.lng, b.lat, b.lng) for a, b in zip(view.path, view.path[1:]))
    minutes = honam_rules.eta_minutes(km, view.transport if view.transport in ("MOTO", "AUTO", "VELO", "PIED")
                                      else None)
    return int(round(km * 1000)), (minutes * 60 if minutes is not None else None)


@router.post("/route")
def ride_route(
    body: RouteBody,
    accept_language: Optional[str] = Header(None),
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    user = _user(db, current_user)
    origin = (body.origin.lat, body.origin.lng) if body.origin else None
    view = rides.resolve(db, user, body.kind, body.id, origin)
    config = maps_config.load(db)
    distance_m, duration_s = _straight(view)
    result = {
        "provider": "straight" if len(view.path) >= 2 else "none",
        "reason": None,
        "role": view.role,
        "transport": view.transport,
        "stops": [s.json() for s in view.stops],
        "path": [[s.lat, s.lng] for s in view.path],
        "next": view.next_stop.json() if view.next_stop else None,
        "polyline": None,
        "distance_m": distance_m,
        "duration_s": duration_s,
        "courier_at": view.courier_at.isoformat() if view.courier_at else None,
    }
    if len(view.path) < 2:
        return result
    if not config.active:
        result["reason"] = "disabled"
        return result
    mode = google.travel_mode(view.transport, config.two_wheeler)
    points = [(s.lat, s.lng) for s in view.path]
    # Déjà reçu il y a moins de 2 min : ni appel à Google, ni compteur.
    route = google.cached_route(points, mode)
    if route is None:
        if not usage.take(db, config, user.id, "route"):
            result["reason"] = "cap"
            return result
        try:
            route = google.compute_route(config.server_key, points, mode, _language(accept_language))
        except google.GoogleMapsError as exc:
            logger.warning("[MAPS] Itinéraire refusé par Google : %s", exc)
            result["reason"] = "error"
            return result
    result.update({
        "provider": "google",
        "polyline": route["polyline"],
        "distance_m": route["distance_m"] if route["distance_m"] is not None else distance_m,
        "duration_s": route["duration_s"] if route["duration_s"] is not None else duration_s,
        "travel_mode": mode,
    })
    return result


# ── Lieux ────────────────────────────────────────────────────────────────


def _google_autocomplete(db: Session, user_id: int, text: str, session: Optional[str], language: str,
                         regions: list[str], near: Optional[tuple[float, float]]) -> Optional[list]:
    config = maps_config.load(db)
    if not config.active or not usage.take(db, config, user_id, "place"):
        return None
    key = config.server_key
    try:
        return google.autocomplete(key, text, session_token=session, language=language, regions=regions, near=near)
    except google.GoogleMapsError as exc:
        logger.warning("[MAPS] Autocomplétion refusée par Google : %s", exc)
        return None


@router.get("/places/autocomplete")
async def places_autocomplete(
    q: str = Query(..., min_length=2, max_length=120),
    session: Optional[str] = Query(None, pattern=_SESSION_TOKEN),
    country: Optional[str] = Query(None, pattern=r"^[A-Za-z]{2}$"),
    lat: Optional[float] = Query(None, ge=-90, le=90),
    lng: Optional[float] = Query(None, ge=-180, le=180),
    accept_language: Optional[str] = Header(None),
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    user = await run_in_threadpool(_user, db, current_user)
    language = _language(accept_language)
    region = (country or _region(user)).upper()
    near = (lat, lng) if lat is not None and lng is not None else None
    items = None
    if len(q.strip()) >= 3:
        items = await run_in_threadpool(_google_autocomplete, db, user.id, q.strip(), session, language, [region], near)
    if items is not None:
        return {"provider": "google", "items": items}
    # Repli : la recherche OpenStreetMap d'aujourd'hui, avec les positions.
    found = await geo.search(q.strip(), region, language) or []
    return {"provider": "osm", "items": [
        {"place_id": None, "label": i["label"], "secondary": i.get("display"), "lat": i["lat"], "lng": i["lng"],
         "country_code": i.get("country_code")}
        for i in found
    ]}


@router.get("/places/{place_id}")
def place_details(
    place_id: Annotated[str, Path(pattern=_PLACE_ID)],
    session: Optional[str] = Query(None, pattern=_SESSION_TOKEN),
    accept_language: Optional[str] = Header(None),
    current_user: dict = Depends(get_current_user),
    db: Session = Depends(get_db),
):
    user = _user(db, current_user)
    config = maps_config.load(db)
    if not config.active:
        raise HTTPException(status_code=404, detail="Recherche de lieux indisponible")
    if not usage.take(db, config, user.id, "place"):
        raise HTTPException(status_code=429, detail="Trop de recherches aujourd'hui : réessaie demain")
    try:
        return google.place_details(config.server_key, place_id, session_token=session,
                                    language=_language(accept_language))
    except google.GoogleMapsError as exc:
        logger.warning("[MAPS] Lieu refusé par Google : %s", exc)
        raise HTTPException(status_code=503, detail="Lieu introuvable pour le moment") from None
