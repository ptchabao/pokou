"""Les appels à Google Maps Platform, faits par NOTRE serveur.

- Map Tiles API : `createSession` (roadmap 2D). La session sert à tous les
  téléphones (Google le permet) ; elle est gardée en mémoire jusqu'à un jour
  avant son expiration (deux semaines).
- Routes API : `directions/v2:computeRoutes`, polyligne encodée, distance et
  durée. Tracé sans trafic (`TRAFFIC_UNAWARE`) : SKU Essentials. Deux-roues
  (`TWO_WHEELER`) seulement si la console l'allume (SKU Enterprise).
- Places API (New) : `places:autocomplete` puis `places/{id}` (champs
  Essentials : adresse, position, composants), groupés par un jeton de
  session (facturés comme un seul « Place Details »).

La clé passe dans l'en-tête `X-Goog-Api-Key`, jamais dans l'URL : rien ne la
fait apparaître dans les journaux (httpx journalise l'URL des requêtes).
Ce qui part chez Google : des coordonnées, un texte d'adresse tapé, la
langue et le pays. Jamais un nom, un numéro ni un identifiant de compte.
"""
import logging
import threading
import time
from collections import OrderedDict
from typing import Optional

import httpx

logger = logging.getLogger(__name__)

TILES_SESSION_URL = "https://tile.googleapis.com/v1/createSession"
TILE_URL_TEMPLATE = "https://tile.googleapis.com/v1/2dtiles/{z}/{x}/{y}"
VIEWPORT_URL = "https://tile.googleapis.com/tile/v1/viewport"
ROUTES_URL = "https://routes.googleapis.com/directions/v2:computeRoutes"
AUTOCOMPLETE_URL = "https://places.googleapis.com/v1/places:autocomplete"
PLACE_URL = "https://places.googleapis.com/v1/places/{place_id}"

TIMEOUT = 6.0
#: Remplacé par un transport simulé dans les tests (jamais de réseau).
_TRANSPORT: Optional[httpx.BaseTransport] = None


class GoogleMapsError(Exception):
    """Google a refusé ou n'a pas répondu. Le message ne contient jamais la clé."""

    def __init__(self, message: str, status: Optional[int] = None):
        super().__init__(message)
        self.status = status


def _client() -> httpx.Client:
    return httpx.Client(timeout=TIMEOUT, transport=_TRANSPORT)


def _error_message(response: httpx.Response) -> str:
    try:
        body = response.json()
        error = body.get("error") if isinstance(body, dict) else None
        if isinstance(error, dict):
            return f"{error.get('status') or response.status_code} : {error.get('message') or ''}".strip()
    except ValueError:
        pass
    return f"HTTP {response.status_code}"


def _call(method: str, url: str, key: str, *, field_mask: Optional[str] = None,
          json: Optional[dict] = None, params: Optional[dict] = None) -> dict:
    headers = {"X-Goog-Api-Key": key, "Content-Type": "application/json"}
    if field_mask:
        headers["X-Goog-FieldMask"] = field_mask
    try:
        with _client() as client:
            response = client.request(method, url, headers=headers, json=json, params=params)
    except httpx.HTTPError as exc:
        raise GoogleMapsError(f"Google Maps injoignable ({type(exc).__name__})") from None
    if response.status_code >= 400:
        raise GoogleMapsError(_error_message(response), response.status_code)
    try:
        return response.json()
    except ValueError:
        raise GoogleMapsError("Réponse illisible de Google Maps") from None


# ── Map Tiles API ────────────────────────────────────────────────────────

_sessions: dict = {}
_sessions_lock = threading.Lock()
#: Une session est renouvelée un jour avant son expiration.
SESSION_MARGIN_SECONDS = 24 * 3600


def create_tile_session(key: str, language: str, region: str) -> dict:
    body = {"mapType": "roadmap", "language": language, "region": region, "imageFormat": "png",
            "scale": "scaleFactor2x", "highDpi": True}
    data = _call("POST", TILES_SESSION_URL, key, json=body)
    if not data.get("session"):
        raise GoogleMapsError("Session de tuiles absente de la réponse")
    return data


def tile_session(key: str, language: str, region: str) -> dict:
    """La session de tuiles en cours pour cette langue et ce pays (créée au
    besoin). `{session, expiry, tile_size}`."""
    cache_key = (hash(key), language, region)
    now = time.time()
    with _sessions_lock:
        cached = _sessions.get(cache_key)
        if cached and cached["expiry"] - SESSION_MARGIN_SECONDS > now:
            return cached
    data = create_tile_session(key, language, region)
    try:
        expiry = int(data.get("expiry") or 0)
    except ValueError:
        expiry = 0
    session = {
        "session": data["session"],
        "expiry": expiry or int(now) + 13 * 24 * 3600,
        # Tuiles 2x (haute densité) : 512 px affichées sur 256.
        "tile_size": int(data.get("tileWidth") or 256),
    }
    with _sessions_lock:
        _sessions[cache_key] = session
    return session


def reset_sessions() -> None:
    """Après un changement de clé : la prochaine demande recrée la session."""
    with _sessions_lock:
        _sessions.clear()
    with _routes_lock:
        _routes.clear()


def viewport_copyright(key: str, session: str) -> str:
    """Pour le bouton « Tester » : l'attribution d'une vue de Lomé."""
    with _client() as client:
        try:
            response = client.get(VIEWPORT_URL, headers={"X-Goog-Api-Key": key}, params={
                "session": session, "zoom": 13, "north": 6.20, "south": 6.10, "east": 1.30, "west": 1.15,
            })
        except httpx.HTTPError as exc:
            raise GoogleMapsError(f"Google Maps injoignable ({type(exc).__name__})") from None
    if response.status_code >= 400:
        raise GoogleMapsError(_error_message(response), response.status_code)
    return (response.json() or {}).get("copyright") or ""


# ── Routes API ───────────────────────────────────────────────────────────

ROUTE_FIELD_MASK = "routes.distanceMeters,routes.duration,routes.polyline.encodedPolyline"
ROUTE_CACHE_SECONDS = 120
_ROUTE_CACHE_MAX = 2000
_routes: "OrderedDict[tuple, tuple[float, dict]]" = OrderedDict()
_routes_lock = threading.Lock()


def travel_mode(transport: Optional[str], two_wheeler: bool) -> str:
    """Le moyen de transport du coursier → mode de la Routes API."""
    match (transport or "").upper():
        case "VELO" | "BIKE" | "BICYCLE":
            return "BICYCLE"
        case "PIED" | "WALK":
            return "WALK"
        case "MOTO" | "MOTO_BOX" | "SCOOTER":
            return "TWO_WHEELER" if two_wheeler else "DRIVE"
        case _:
            return "DRIVE"


def _latlng(point: tuple[float, float]) -> dict:
    return {"location": {"latLng": {"latitude": point[0], "longitude": point[1]}}}


def _seconds(value) -> Optional[int]:
    if isinstance(value, str) and value.endswith("s"):
        try:
            return int(round(float(value[:-1])))
        except ValueError:
            return None
    return None


def _route_key(points: list[tuple[float, float]], mode: str) -> tuple:
    origin, *rest = points
    return (mode, round(origin[0], 3), round(origin[1], 3), tuple((round(a, 5), round(b, 5)) for a, b in rest))


def cached_route(points: list[tuple[float, float]], mode: str) -> Optional[dict]:
    """Le tracé déjà reçu il y a moins de 2 min (aucun appel, rien compté)."""
    if len(points) < 2:
        return None
    key = _route_key(points, mode)
    with _routes_lock:
        hit = _routes.get(key)
        if hit and hit[0] > time.time():
            _routes.move_to_end(key)
            return {**hit[1], "cached": True}
    return None


def compute_route(key: str, points: list[tuple[float, float]], mode: str, language: str = "fr") -> dict:
    """Le trajet par la route qui passe par `points` (le premier : départ,
    le dernier : arrivée). Mis en cache 2 min, départ arrondi à ~100 m (le
    coursier qui avance de quelques mètres ne coûte pas un nouvel appel).
    `{distance_m, duration_s, polyline, cached}`."""
    if len(points) < 2:
        raise GoogleMapsError("Il faut un départ et une arrivée")
    hit = cached_route(points, mode)
    if hit is not None:
        return hit
    origin, *middle, destination = points
    cache_key = _route_key(points, mode)
    now = time.time()
    body: dict = {
        "origin": _latlng(origin),
        "destination": _latlng(destination),
        "travelMode": mode,
        "languageCode": language,
        "units": "METRIC",
        "computeAlternativeRoutes": False,
    }
    if middle:
        body["intermediates"] = [_latlng(p) for p in middle]
    if mode in ("DRIVE", "TWO_WHEELER"):
        body["routingPreference"] = "TRAFFIC_UNAWARE"
    data = _call("POST", ROUTES_URL, key, field_mask=ROUTE_FIELD_MASK, json=body)
    routes = data.get("routes") or []
    if not routes:
        raise GoogleMapsError("Aucun itinéraire trouvé")
    route = routes[0]
    result = {
        "distance_m": route.get("distanceMeters"),
        "duration_s": _seconds(route.get("duration")),
        "polyline": ((route.get("polyline") or {}).get("encodedPolyline")) or None,
    }
    with _routes_lock:
        _routes[cache_key] = (now + ROUTE_CACHE_SECONDS, result)
        if len(_routes) > _ROUTE_CACHE_MAX:
            _routes.popitem(last=False)
    return {**result, "cached": False}


# ── Places API (New) ─────────────────────────────────────────────────────

AUTOCOMPLETE_FIELD_MASK = (
    "suggestions.placePrediction.placeId,suggestions.placePrediction.text.text,"
    "suggestions.placePrediction.structuredFormat.mainText.text,"
    "suggestions.placePrediction.structuredFormat.secondaryText.text"
)
#: Champs « Essentials » de Place Details (pas de nom affiché : SKU Pro).
PLACE_FIELD_MASK = "id,formattedAddress,shortFormattedAddress,location,addressComponents"


def autocomplete(key: str, text: str, *, session_token: Optional[str], language: str,
                 regions: list[str], near: Optional[tuple[float, float]] = None) -> list[dict]:
    body: dict = {"input": text, "languageCode": language}
    if regions:
        body["includedRegionCodes"] = [r.lower() for r in regions[:15]]
    if session_token:
        body["sessionToken"] = session_token
    if near is not None:
        body["locationBias"] = {"circle": {
            "center": {"latitude": near[0], "longitude": near[1]}, "radius": 30000.0}}
    data = _call("POST", AUTOCOMPLETE_URL, key, field_mask=AUTOCOMPLETE_FIELD_MASK, json=body)
    items = []
    for suggestion in data.get("suggestions") or []:
        prediction = suggestion.get("placePrediction") or {}
        place_id = prediction.get("placeId")
        if not place_id:
            continue
        structured = prediction.get("structuredFormat") or {}
        items.append({
            "place_id": place_id,
            "label": ((structured.get("mainText") or {}).get("text")
                      or (prediction.get("text") or {}).get("text") or ""),
            "secondary": (structured.get("secondaryText") or {}).get("text"),
            "text": (prediction.get("text") or {}).get("text"),
        })
    return items


def place_details(key: str, place_id: str, *, session_token: Optional[str], language: str) -> dict:
    params = {"languageCode": language}
    if session_token:
        params["sessionToken"] = session_token
    data = _call("GET", PLACE_URL.format(place_id=place_id), key, field_mask=PLACE_FIELD_MASK, params=params)
    location = data.get("location") or {}
    if location.get("latitude") is None or location.get("longitude") is None:
        raise GoogleMapsError("Lieu sans position")
    country = next(
        (c.get("shortText") for c in data.get("addressComponents") or [] if "country" in (c.get("types") or [])),
        None,
    )
    return {
        "place_id": data.get("id") or place_id,
        "label": data.get("shortFormattedAddress") or data.get("formattedAddress") or "",
        "address": data.get("formattedAddress") or data.get("shortFormattedAddress") or "",
        "lat": float(location["latitude"]),
        "lng": float(location["longitude"]),
        "country_code": (country or "").upper() or None,
    }
