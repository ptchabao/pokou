"""Console : « Google Maps » (Configuration).

La clé serveur (Routes, Places, création des sessions de tuiles), la clé des
tuiles (donnée aux applis, restreinte à la Map Tiles API), l'interrupteur
« Utiliser Google Maps », le tracé deux-roues, les plafonds du jour et le
bouton « Tester ». Tout se règle ici, sans recompiler l'appli.

Permission : `maps.manage` (administrateurs).

Règles des secrets, comme « Paiements » et « Pilotage Mahizu » :
- jamais renvoyés en clair : seuls les 4 derniers caractères ;
- un champ vide à l'enregistrement CONSERVE la valeur existante ;
- le journal d'audit dit quel champ a changé, jamais la valeur.
Aucune route ne répond 401 pour une erreur de Google (la console
déconnecte sur un 401) : une clé refusée rend `ok: false`.
"""
import re
from typing import Annotated, Any, Literal, Optional

from fastapi import APIRouter, Depends, HTTPException, Request
from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy.orm import Session

from app.api.v1.admin.admin import _audit
from app.core.database import get_db
from app.core.permissions import require_permission
from app.models import SystemSetting, User
from app.services.maps import config as maps_config
from app.services.maps import google, usage
from app.services.settings_service import set_setting

router = APIRouter(prefix="/admin/maps", tags=["Administration — Google Maps"])

MANAGE = "maps.manage"
_KEY_PATTERN = re.compile(r"^[A-Za-z0-9_\-]{20,128}$")
_CERT_PATTERN = re.compile(r"^([0-9A-Fa-f]{2}:?){19}[0-9A-Fa-f]{2}$")
_FIELD_LABELS = {"server_key": "Clé serveur", "tiles_key": "Clé des tuiles"}
#: Deux points de Lomé (Bè → Tokoin) pour « Tester ».
_TEST_POINTS = [(6.1300, 1.2200), (6.1500, 1.2150)]


def _admin_name(db: Session, user_id: Optional[int]) -> Optional[str]:
    if not user_id:
        return None
    admin = db.get(User, user_id)
    return (admin.full_name or admin.email or admin.phone) if admin else None


def _settings_json(db: Session) -> dict[str, Any]:
    config = maps_config.load(db)
    rows = db.query(SystemSetting).filter(SystemSetting.key.in_(maps_config.ALL_KEYS)).all()
    latest = max((r for r in rows if r.updated_at), key=lambda r: r.updated_at, default=None)
    return {
        "enabled": config.enabled,
        "active": config.active,
        "tiles_active": config.tiles_active,
        "two_wheeler": config.two_wheeler,
        "android_cert": config.android_cert or None,
        "android_package": maps_config.ANDROID_PACKAGE,
        "ios_bundle": maps_config.IOS_BUNDLE,
        "limits": {name: getattr(config, name) for name in maps_config.LIMIT_DEFAULTS},
        "usage_today": usage.counts(db),
        "fields": {
            name: {
                "label": _FIELD_LABELS[name],
                "configured": bool(getattr(config, name)),
                # Les 4 derniers caractères, jamais plus.
                "last4": maps_config.masked(getattr(config, name)),
                "source": config.sources.get(name),
            }
            for name in maps_config.SECRET_FIELDS
        },
        "updated_at": latest.updated_at.isoformat() if latest is not None else None,
        "updated_by": _admin_name(db, latest.updated_by_admin_id) if latest is not None else None,
    }


@router.get("/settings")
def get_settings_page(user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    return _settings_json(db)


Limit = Annotated[int, Field(ge=0, le=maps_config.LIMIT_MAX)]


class SettingsBody(BaseModel):
    model_config = ConfigDict(extra="forbid")
    #: Vide ou absent : la valeur existante est conservée.
    server_key: Optional[Annotated[str, Field(max_length=200)]] = None
    tiles_key: Optional[Annotated[str, Field(max_length=200)]] = None
    #: Clés de la console à effacer (retour à la variable d'environnement).
    clear: Annotated[list[Literal["server_key", "tiles_key"]], Field(max_length=2)] = []
    enabled: Optional[bool] = None
    two_wheeler: Optional[bool] = None
    #: Vide : retire l'empreinte.
    android_cert: Optional[Annotated[str, Field(max_length=80)]] = None
    routes_per_day: Optional[Limit] = None
    places_per_day: Optional[Limit] = None
    routes_per_user: Optional[Limit] = None
    places_per_user: Optional[Limit] = None


@router.put("/settings")
def put_settings(
    body: SettingsBody, request: Request,
    user: User = Depends(require_permission(MANAGE)),
    db: Session = Depends(get_db),
):
    new_secrets: dict[str, str] = {}
    for name in maps_config.SECRET_FIELDS:
        value = (getattr(body, name) or "").strip()
        if not value:
            continue
        if not _KEY_PATTERN.fullmatch(value):
            raise HTTPException(status_code=422, detail=f"{_FIELD_LABELS[name]} : format invalide "
                                                        "(une clé d'API Google, sans espace)")
        new_secrets[name] = value
    cert = None
    if body.android_cert is not None:
        cert = body.android_cert.strip().upper()
        if cert and not _CERT_PATTERN.fullmatch(cert):
            raise HTTPException(status_code=422, detail="Empreinte SHA-1 invalide (20 octets en hexadécimal)")

    secret_keys = {name: key for name, (key, _) in maps_config.SECRET_KEYS.items()}
    stored = {r.key: r for r in db.query(SystemSetting).filter(
        SystemSetting.key.in_(list(secret_keys.values()))).all()}
    cleared: list[str] = []
    for name in body.clear:
        row = stored.get(secret_keys[name])
        if row is not None and name not in new_secrets:
            db.delete(row)
            cleared.append(name)
    for name, value in new_secrets.items():
        set_setting(db, secret_keys[name], value, updated_by_admin_id=user.id)

    options: dict[str, Any] = {}
    for name in ("enabled", "two_wheeler"):
        value = getattr(body, name)
        if value is not None:
            set_setting(db, maps_config.OPTION_KEYS[name], "1" if value else "0", updated_by_admin_id=user.id)
            options[name] = value
    if cert is not None:
        set_setting(db, maps_config.OPTION_KEYS["android_cert"], cert, updated_by_admin_id=user.id)
        options["android_cert"] = cert or None
    for name in maps_config.LIMIT_DEFAULTS:
        value = getattr(body, name)
        if value is not None:
            set_setting(db, maps_config.OPTION_KEYS[name], str(value), updated_by_admin_id=user.id)
            options[name] = value

    changes: dict[str, Any] = {}
    if new_secrets:
        changes["replaced"] = sorted(new_secrets)
    if cleared:
        changes["cleared"] = cleared
    if options:
        # Réglages non secrets : la valeur peut figurer au journal.
        changes["options"] = options
    # Le journal dit QUOI a changé, jamais la valeur d'une clé.
    _audit(db, user, "google_maps_settings_update", "system_setting", None, changes or {"unchanged": True}, request)
    db.commit()
    if new_secrets or cleared:
        google.reset_sessions()
    return _settings_json(db)


@router.post("/test")
def test_keys(request: Request, user: User = Depends(require_permission(MANAGE)), db: Session = Depends(get_db)):
    """Un itinéraire (Routes API, clé serveur) et une session de tuiles avec
    l'attribution d'une vue (Map Tiles API, clé des tuiles)."""
    config = maps_config.load(db)
    if not config.server_key:
        routes = {"ok": False, "message": "Aucune clé serveur : cartes OpenStreetMap et lignes droites."}
    else:
        try:
            google.reset_sessions()
            route = google.compute_route(config.server_key, _TEST_POINTS, "DRIVE")
            routes = {"ok": bool(route.get("polyline")),
                      "message": f"Itinéraire reçu : {route.get('distance_m') or 0} m, "
                                 f"{round((route.get('duration_s') or 0) / 60)} min.",
                      "distance_m": route.get("distance_m")}
        except google.GoogleMapsError as exc:
            routes = {"ok": False, "message": f"Routes API : {exc}"}
    if not config.tiles_key:
        tiles = {"ok": False, "message": "Aucune clé des tuiles : les cartes gardent les tuiles OpenStreetMap."}
    else:
        try:
            session = google.create_tile_session(config.tiles_key, "fr", "TG")
            copyright_text = google.viewport_copyright(config.tiles_key, session["session"])
            tiles = {"ok": True, "message": f"Session de tuiles créée. Attribution : {copyright_text or '—'}",
                     "copyright": copyright_text}
        except google.GoogleMapsError as exc:
            tiles = {"ok": False, "message": f"Map Tiles API : {exc}"}
    result = {"ok": routes["ok"] and (tiles["ok"] or not config.tiles_key), "routes": routes, "tiles": tiles,
              "enabled": config.enabled}
    _audit(db, user, "google_maps_test", "system_setting", None,
           {"routes_ok": routes["ok"], "tiles_ok": tiles["ok"]}, request)
    db.commit()
    return result
