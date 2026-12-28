"""La configuration du branchement Mahizu : console d'abord, environnement en
repli (même règle que PayDunya et PayGate, voir payments/paydunya_settings).

- `mahizu_pilotage_api_key` / MAHIZU_PILOTAGE_API_KEY : la clé de l'API
  Mahizu (en-tête `X-API-Key`). Sans clé, l'envoi est désactivé.
- `mahizu_pilotage_webhook_secret` / MAHIZU_PILOTAGE_WEBHOOK_SECRET : le
  secret de signature du webhook, affiché une seule fois par Mahizu à sa
  création. Sans secret, le webhook refuse tout (401).

Relues à chaque usage : une clé changée dans la console vaut au tour suivant,
sur toutes les instances. Jamais renvoyées en clair par l'API de la console
(4 derniers caractères), jamais écrites dans un journal.
"""
import logging
from dataclasses import dataclass, field
from typing import Optional

from sqlalchemy.orm import Session

from app.core.config import get_settings

logger = logging.getLogger(__name__)

SECRET_FIELDS = ("api_key", "webhook_secret")
SETTING_KEYS = {f: f"mahizu_pilotage_{f}" for f in SECRET_FIELDS}

#: Le chemin du webhook, à déclarer dans Mahizu (Paramètres › Clés API ›
#: Webhooks, évènement signal.created).
WEBHOOK_PATH = "/api/v1/webhooks/mahizu"


@dataclass(frozen=True)
class PilotageConfig:
    api_key: str = ""
    webhook_secret: str = ""
    base_url: str = "https://mahizu.com/api/v1"
    #: D'où vient chaque valeur : "console", "env" ou None (absente).
    sources: dict = field(default_factory=dict)

    @property
    def enabled(self) -> bool:
        return bool(self.api_key)

    def __repr__(self) -> str:  # jamais les secrets, même dans une trace
        return f"PilotageConfig(enabled={self.enabled}, base_url={self.base_url!r}, sources={self.sources!r})"

    __str__ = __repr__


def webhook_url() -> str:
    return f"{get_settings().public_api_url.rstrip('/')}{WEBHOOK_PATH}"


def _console_values(db: Optional[Session]) -> dict[str, str]:
    from app.models import SystemSetting

    own = db is None
    try:
        if own:
            from app.core.database import SessionLocal

            db = SessionLocal()
        rows = db.query(SystemSetting.key, SystemSetting.value).filter(
            SystemSetting.key.in_(list(SETTING_KEYS.values()))).all()
        return {k: (v or "").strip() for k, v in rows}
    except Exception:  # noqa: BLE001 — la configuration ne doit rien faire tomber
        logger.warning("[MAHIZU] Réglages illisibles en base : repli sur l'environnement")
        return {}
    finally:
        if own and db is not None:
            db.close()


def load(db: Optional[Session] = None) -> PilotageConfig:
    console = _console_values(db)
    env = get_settings()
    values: dict[str, str] = {}
    sources: dict[str, Optional[str]] = {}
    for name, key in SETTING_KEYS.items():
        stored = console.get(key) or ""
        fallback = (getattr(env, key, "") or "").strip()
        if stored:
            values[name], sources[name] = stored, "console"
        elif fallback:
            values[name], sources[name] = fallback, "env"
        else:
            values[name], sources[name] = "", None
    base = (env.mahizu_pilotage_base_url or "https://mahizu.com/api/v1").rstrip("/")
    return PilotageConfig(**values, base_url=base, sources=sources)


def masked(value: str) -> Optional[str]:
    """Les 4 derniers caractères seulement ; rien pour une valeur courte."""
    if not value:
        return None
    if len(value) <= 8:
        return "••••"
    return f"••••{value[-4:]}"
