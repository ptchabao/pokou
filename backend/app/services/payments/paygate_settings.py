"""La configuration de PayGate Global et le choix du fournisseur mobile money :
console d'abord, environnement en repli.

Réglages système (page « Paiements » de la console) :

- `paygate_auth_token` : la clé API (SECRÈTE) — repli `PAYGATE_AUTH_TOKEN` ;
- `paygate_payment_link_id` : l'« identifiant de lien de paiement » du profil
  PayGate (PUBLIC : il figure dans l'adresse de la page PayGate) — repli
  `PAYGATE_PAYMENT_LINK_ID` ;
- `paygate_method` : `direct` (demande de validation sur le téléphone) ou
  `redirect` (page PayGate) — repli `PAYGATE_METHOD` ;
- `mobile_money_provider` : `auto`, `paydunya` ou `paygate` — repli
  `MOBILE_MONEY_PROVIDER`.

Relus À CHAQUE usage (une requête sur `system_settings`), comme PayDunya :
une clé changée s'applique au paiement suivant, sans redéployer.

La clé API ne sort JAMAIS en clair par l'API de la console (4 derniers
caractères seulement), n'apparaît dans aucune URL et dans aucun journal.
"""
import logging
from dataclasses import dataclass, field
from typing import Optional

from sqlalchemy.orm import Session

from app.core.config import get_settings
from app.services.payments.paydunya_settings import masked  # noqa: F401 — même masque que PayDunya

logger = logging.getLogger(__name__)

SECRET_FIELDS = ("auth_token",)
FIELDS = SECRET_FIELDS + ("payment_link_id", "method")
SETTING_KEYS = {f: f"paygate_{f}" for f in FIELDS}
#: Le choix du fournisseur mobile money (réglage système du même nom).
PROVIDER_CHOICE_KEY = "mobile_money_provider"
ALL_KEYS = list(SETTING_KEYS.values()) + [PROVIDER_CHOICE_KEY]

METHOD_DIRECT = "direct"
METHOD_REDIRECT = "redirect"
METHODS = (METHOD_DIRECT, METHOD_REDIRECT)
PROVIDER_CHOICES = ("auto", "paydunya", "paygate")

BASE_URL = "https://paygateglobal.com"
PAY_URL = f"{BASE_URL}/api/v1/pay"
STATUS_V1_URL = f"{BASE_URL}/api/v1/status"
STATUS_V2_URL = f"{BASE_URL}/api/v2/status"
BALANCE_URL = f"{BASE_URL}/api/v1/check-balance"
PAGE_URL = f"{BASE_URL}/v1/page"

#: Le chemin de l'URL de rappel, à déclarer dans le profil PayGate.
IPN_PATH = "/api/v1/webhooks/paygate"


@dataclass(frozen=True)
class PaygateConfig:
    auth_token: str = ""
    payment_link_id: str = ""
    method: str = METHOD_DIRECT
    #: Choix du fournisseur mobile money (auto | paydunya | paygate).
    provider_choice: str = "auto"
    #: D'où vient chaque valeur : "console", "env" ou None (absente).
    sources: dict = field(default_factory=dict)

    def is_configured(self) -> bool:
        """PayGate peut encaisser : il faut la clé API (statut, IPN, paiement
        direct). La redirection demande en plus l'identifiant de lien."""
        return bool(self.auth_token)

    @property
    def redirect_available(self) -> bool:
        return bool(self.auth_token and self.payment_link_id)

    @property
    def uses_redirect(self) -> bool:
        """La redirection REMPLACE le paiement direct (réglage « redirection »
        et identifiant de lien présent)."""
        return self.method == METHOD_REDIRECT and self.redirect_available


def ipn_url() -> str:
    return f"{get_settings().public_api_url.rstrip('/')}{IPN_PATH}"


def whitelist_ip() -> str:
    return (get_settings().paygate_whitelist_ip or "").strip()


def _console_values(db: Optional[Session]) -> dict[str, str]:
    """Les réglages de la base. Sans session fournie, une session courte est
    ouverte ; une base injoignable vaut « rien dans la console » (repli sur
    l'environnement), journalisé."""
    from app.models import SystemSetting

    own = db is None
    try:
        if own:
            from app.core.database import SessionLocal

            db = SessionLocal()
        rows = db.query(SystemSetting.key, SystemSetting.value).filter(SystemSetting.key.in_(ALL_KEYS)).all()
        return {k: (v or "").strip() for k, v in rows}
    except Exception:  # noqa: BLE001 — la configuration ne doit pas faire tomber l'appelant
        logger.exception("Réglages PayGate illisibles en base : repli sur l'environnement")
        return {}
    finally:
        if own and db is not None:
            db.close()


def load(db: Optional[Session] = None) -> PaygateConfig:
    """La configuration effective, relue à chaque appel."""
    console = _console_values(db)
    env = get_settings()
    values: dict[str, str] = {}
    sources: dict[str, Optional[str]] = {}
    for name, key in [*SETTING_KEYS.items(), ("provider_choice", PROVIDER_CHOICE_KEY)]:
        stored = console.get(key) or ""
        fallback = (getattr(env, key, "") or "").strip()
        if stored:
            values[name], sources[name] = stored, "console"
        elif fallback:
            values[name], sources[name] = fallback, "env"
        else:
            values[name], sources[name] = "", None
    method = values["method"].lower()
    values["method"] = method if method in METHODS else METHOD_DIRECT
    choice = values["provider_choice"].lower()
    values["provider_choice"] = choice if choice in PROVIDER_CHOICES else "auto"
    return PaygateConfig(**values, sources=sources)
