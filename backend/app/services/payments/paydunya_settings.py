"""La configuration de PayDunya : console d'abord, environnement en repli.

Les clés (clé principale, clé privée, jeton), le mode (test ou live) et le
nom de la boutique affiché sur la page PayDunya se règlent dans la console
(page « Paiements », réglages système `paydunya_*`). Un réglage vide laisse
la place à la variable d'environnement du même nom (`PAYDUNYA_MASTER_KEY`…),
ce qui garde les déploiements existants en état de marche.

Les valeurs sont relues À CHAQUE usage (une seule requête sur
`system_settings`) : changer une clé dans la console s'applique au paiement
suivant, sur toutes les instances, sans redéployer ni attendre un cache.

Secrets : stockés tels quels dans `system_settings` (le projet n'a pas de
mécanisme de chiffrement des secrets en base ; `report_crypto` a une clé
réservée aux signalements). Ils ne sortent JAMAIS en clair par l'API de la
console : seuls les 4 derniers caractères y sont montrés (`masked`).
"""
import logging
from dataclasses import dataclass, field
from typing import Optional

from sqlalchemy.orm import Session

from app.core.config import get_settings

logger = logging.getLogger(__name__)

#: Champ → clé du réglage système (et attribut de `Settings` pour le repli).
SECRET_FIELDS = ("master_key", "private_key", "token")
FIELDS = SECRET_FIELDS + ("mode", "store_name")
SETTING_KEYS = {f: f"paydunya_{f}" for f in FIELDS}
MODES = ("test", "live")
DEFAULT_STORE_NAME = "Pokou"

BASE_URLS = {
    "test": "https://app.paydunya.com/sandbox-api/v1",
    "live": "https://app.paydunya.com/api/v1",
}

#: Le chemin de l'IPN, à déclarer aussi dans l'application PayDunya.
IPN_PATH = "/api/v1/webhooks/paydunya"


@dataclass(frozen=True)
class PayDunyaConfig:
    master_key: str = ""
    private_key: str = ""
    token: str = ""
    mode: str = "test"
    store_name: str = DEFAULT_STORE_NAME
    #: D'où vient chaque valeur : "console", "env" ou None (absente).
    sources: dict = field(default_factory=dict)

    def is_configured(self) -> bool:
        return bool(self.master_key and self.private_key and self.token)

    @property
    def base_url(self) -> str:
        return BASE_URLS["live" if self.mode == "live" else "test"]

    def headers(self) -> dict[str, str]:
        return {
            "PAYDUNYA-MASTER-KEY": self.master_key,
            "PAYDUNYA-PRIVATE-KEY": self.private_key,
            "PAYDUNYA-TOKEN": self.token,
            "Content-Type": "application/json",
        }


def ipn_url() -> str:
    return f"{get_settings().public_api_url.rstrip('/')}{IPN_PATH}"


def _console_values(db: Optional[Session]) -> dict[str, str]:
    """Les réglages `paydunya_*` de la base. Sans session fournie, une session
    courte est ouverte ; une base injoignable vaut « rien dans la console »
    (repli sur l'environnement), journalisé."""
    from app.models import SystemSetting

    own = db is None
    try:
        if own:
            from app.core.database import SessionLocal

            db = SessionLocal()
        rows = db.query(SystemSetting.key, SystemSetting.value).filter(
            SystemSetting.key.in_(list(SETTING_KEYS.values()))).all()
        return {k: (v or "").strip() for k, v in rows}
    except Exception:  # noqa: BLE001 — la configuration ne doit pas faire tomber l'appelant
        logger.exception("Réglages PayDunya illisibles en base : repli sur l'environnement")
        return {}
    finally:
        if own and db is not None:
            db.close()


def load(db: Optional[Session] = None) -> PayDunyaConfig:
    """La configuration effective, relue à chaque appel."""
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
    mode = values["mode"].lower()
    values["mode"] = mode if mode in MODES else "test"
    values["store_name"] = values["store_name"] or DEFAULT_STORE_NAME
    return PayDunyaConfig(**values, sources=sources)


def masked(value: str) -> Optional[str]:
    """Les 4 derniers caractères seulement ; rien pour une valeur courte."""
    if not value:
        return None
    if len(value) <= 8:
        return "••••"
    return f"••••{value[-4:]}"
