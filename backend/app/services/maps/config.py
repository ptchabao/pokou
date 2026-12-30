"""La configuration Google Maps : console d'abord, environnement en repli
(même règle que Mahizu, PayDunya et PayGate).

- `google_maps_server_key` / GOOGLE_MAPS_API_KEY : la clé SERVEUR (Routes
  API, Places API (New), Geocoding API, création des sessions de la Map
  Tiles API). Elle ne quitte jamais le serveur.
- `google_maps_tiles_key` / GOOGLE_MAPS_TILES_KEY : la clé des TUILES,
  facultative. La Map Tiles API exige une clé sur chaque tuile, demandée par
  le téléphone : c'est donc une clé distincte, donnée aux applis, à
  restreindre à la seule Map Tiles API (et aux applis Pokou). Sans elle, les
  cartes gardent les tuiles OpenStreetMap, avec le tracé Google.
- `google_maps_enabled` : l'interrupteur « Utiliser Google Maps » (absent :
  allumé dès qu'une clé serveur existe).
- `google_maps_two_wheeler` : tracé « deux-roues » pour les motos (facturé
  au tarif Enterprise de la Routes API ; éteint : tracé voiture, Essentials).
- Plafonds par jour : au total et par compte, pour Routes et Places.
- `google_maps_android_cert` : l'empreinte SHA-1 du certificat de signature
  Android (Play), envoyée avec les tuiles pour une clé restreinte aux
  applis Android.

Relue à chaque usage : un réglage changé dans la console vaut tout de suite,
sur toutes les instances. Les clés ne sont jamais renvoyées en clair par
l'API (4 derniers caractères), ni écrites dans un journal.
"""
import logging
from dataclasses import dataclass, field
from typing import Optional

from sqlalchemy.orm import Session

from app.core.config import get_settings

logger = logging.getLogger(__name__)

SECRET_FIELDS = ("server_key", "tiles_key")
#: Champ de la console → (clé du réglage, variable d'environnement de repli).
SECRET_KEYS = {
    "server_key": ("google_maps_server_key", "google_maps_api_key"),
    "tiles_key": ("google_maps_tiles_key", "google_maps_tiles_key"),
}

#: Réglages non secrets, avec leur valeur par défaut.
LIMIT_DEFAULTS = {
    "routes_per_day": 3000,
    "places_per_day": 2000,
    "routes_per_user": 120,
    "places_per_user": 100,
}
LIMIT_MAX = 1_000_000
OPTION_KEYS = {
    "enabled": "google_maps_enabled",
    "two_wheeler": "google_maps_two_wheeler",
    "android_cert": "google_maps_android_cert",
    **{name: f"google_maps_{name}" for name in LIMIT_DEFAULTS},
}
ALL_KEYS = [k for k, _ in SECRET_KEYS.values()] + list(OPTION_KEYS.values())

#: Les identifiants des applis Pokou (restrictions de la clé des tuiles).
ANDROID_PACKAGE = "com.pokou.pokou"
IOS_BUNDLE = "com.pokou.pokou"


@dataclass(frozen=True)
class MapsConfig:
    server_key: str = ""
    tiles_key: str = ""
    switch: Optional[bool] = None
    two_wheeler: bool = False
    android_cert: str = ""
    routes_per_day: int = LIMIT_DEFAULTS["routes_per_day"]
    places_per_day: int = LIMIT_DEFAULTS["places_per_day"]
    routes_per_user: int = LIMIT_DEFAULTS["routes_per_user"]
    places_per_user: int = LIMIT_DEFAULTS["places_per_user"]
    #: D'où vient chaque clé : "console", "env" ou None (absente).
    sources: dict = field(default_factory=dict)

    @property
    def enabled(self) -> bool:
        """L'interrupteur : absent, il suit la présence d'une clé serveur."""
        return bool(self.server_key) if self.switch is None else self.switch

    @property
    def active(self) -> bool:
        """Itinéraires et lieux Google : interrupteur allumé ET clé serveur."""
        return self.enabled and bool(self.server_key)

    @property
    def tiles_active(self) -> bool:
        """Tuiles Google : en plus, une clé des tuiles."""
        return self.active and bool(self.tiles_key)

    def __repr__(self) -> str:  # jamais les clés, même dans une trace
        return (f"MapsConfig(active={self.active}, tiles_active={self.tiles_active}, "
                f"two_wheeler={self.two_wheeler}, sources={self.sources!r})")

    __str__ = __repr__


def _console_values(db: Optional[Session]) -> dict[str, str]:
    from app.models import SystemSetting

    own = db is None
    try:
        if own:
            from app.core.database import SessionLocal

            db = SessionLocal()
        rows = db.query(SystemSetting.key, SystemSetting.value).filter(SystemSetting.key.in_(ALL_KEYS)).all()
        return {k: (v or "").strip() for k, v in rows}
    except Exception:  # noqa: BLE001 — la configuration ne doit rien faire tomber
        logger.warning("[MAPS] Réglages illisibles en base : repli sur l'environnement")
        return {}
    finally:
        if own and db is not None:
            db.close()


def _flag(value: Optional[str]) -> Optional[bool]:
    if value is None or value == "":
        return None
    return value.lower() in ("1", "true", "yes", "on")


def _limit(value: Optional[str], default: int) -> int:
    try:
        number = int(value) if value not in (None, "") else default
    except ValueError:
        return default
    return max(0, min(number, LIMIT_MAX))


def load(db: Optional[Session] = None) -> MapsConfig:
    console = _console_values(db)
    env = get_settings()
    values: dict = {}
    sources: dict[str, Optional[str]] = {}
    for name, (key, env_name) in SECRET_KEYS.items():
        stored = console.get(key) or ""
        fallback = (getattr(env, env_name, "") or "").strip()
        if stored:
            values[name], sources[name] = stored, "console"
        elif fallback:
            values[name], sources[name] = fallback, "env"
        else:
            values[name], sources[name] = "", None
    for name, default in LIMIT_DEFAULTS.items():
        values[name] = _limit(console.get(OPTION_KEYS[name]), default)
    return MapsConfig(
        **values,
        switch=_flag(console.get(OPTION_KEYS["enabled"])),
        two_wheeler=bool(_flag(console.get(OPTION_KEYS["two_wheeler"]))),
        android_cert=console.get(OPTION_KEYS["android_cert"]) or "",
        sources=sources,
    )


def masked(value: str) -> Optional[str]:
    """Les 4 derniers caractères seulement ; rien pour une valeur courte."""
    if not value:
        return None
    if len(value) <= 8:
        return "••••"
    return f"••••{value[-4:]}"
