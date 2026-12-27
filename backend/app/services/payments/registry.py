"""Le choix du fournisseur et de la devise.

- Carte → Stripe.
- Mobile money → PayDunya ou PayGate Global (Togo : Flooz, T-Money), selon
  le réglage « Fournisseur mobile money » de la console (`auto` par défaut :
  un payeur du Togo passe par PayGate s'il est configuré, sinon par
  PayDunya ; les autres pays par PayDunya). Semoa est retiré le 26 déc.
  2026. Sans fournisseur adapté configuré, le mobile money est indisponible
  — une erreur claire et journalisée, jamais un repli silencieux.
- Devise : les montants de Pokou sont en francs CFA. PayDunya facture en
  XOF/XAF ; Stripe facture en XOF/XAF (devises sans décimales) pour un
  acheteur de la zone franc, en EUR (centimes) pour les autres — la
  diaspora — au taux fixe de la parité.
"""
import logging
from typing import Optional

from app.services.payments import paydunya_client, paygate_client, paygate_settings, stripe_client
from app.services.payments.base import (
    METHOD_CARD, METHOD_MOBILE_MONEY, STATUS_PAID, PaymentProviderError, ProviderEvent,
)

logger = logging.getLogger(__name__)

#: Le message montré quand le mobile money ne peut pas partir.
MOBILE_MONEY_UNAVAILABLE = "Paiement mobile money momentanément indisponible"

#: Parité fixe du franc CFA : 1 EUR = 655,957 XOF (= 655,957 XAF).
XOF_PER_EUR = 655.957
CFA_CURRENCIES = frozenset({"XOF", "XAF"})


PROVIDERS = {
    "stripe": stripe_client.provider,
    "paydunya": paydunya_client.provider,
    "paygate": paygate_client.provider,
}
#: « semoa » n'y est plus : aucun paiement ne part chez Semoa. Les lignes
#: historiques (provider = "semoa") restent lisibles en base et dans la
#: console ; leur webhook vit encore jusqu'au 25 janv. 2027 (webhooks.py).


def get_provider(name: str):
    try:
        return PROVIDERS[name]
    except KeyError:
        raise PaymentProviderError(f"Fournisseur inconnu : {name}") from None


def is_togo_payer(phone: Optional[str]) -> bool:
    """Un payeur du Togo : numéro en +228 (pays TG)."""
    from app.core.countries import country_of_phone

    value = (phone or "").replace(" ", "")
    return value.startswith("+228") or value.startswith("00228") or country_of_phone(value) == "TG"


def mobile_money_provider(db=None, phone: Optional[str] = None):
    """Le fournisseur mobile money de ce payeur, ou None — JAMAIS un
    fournisseur non configuré, jamais un repli silencieux vers l'autre quand
    le choix est forcé.

    - `auto` : Togo → PayGate s'il est configuré, sinon PayDunya ; autres
      pays → PayDunya ;
    - `paydunya` / `paygate` : celui-là seul, pour tous.
    """
    config = paygate_settings.load(db)
    choice, paygate_ok = config.provider_choice, config.is_configured()
    if choice == "paygate":
        return paygate_client.provider if paygate_ok else None
    paydunya_ok = paydunya_client.provider.is_configured(db)
    if choice == "auto" and paygate_ok and is_togo_payer(phone):
        return paygate_client.provider
    return paydunya_client.provider if paydunya_ok else None


def provider_for(method: str, db=None, phone: Optional[str] = None):
    """Le fournisseur d'un moyen de paiement, ou None s'il n'est pas offert.
    `db` : la session courante, pour lire la configuration de la console ;
    `phone` : le numéro du payeur (choix du fournisseur mobile money)."""
    if method == METHOD_CARD:
        return stripe_client.provider if stripe_client.provider.is_configured() else None
    if method == METHOD_MOBILE_MONEY:
        return mobile_money_provider(db, phone)
    raise PaymentProviderError(f"Moyen de paiement inconnu : {method}")


def require_provider(method: str, db=None, phone: Optional[str] = None):
    """Comme `provider_for`, mais lève une erreur claire — et journalisée —
    quand le moyen n'est pas offert."""
    provider = provider_for(method, db, phone)
    if provider is None:
        if method == METHOD_MOBILE_MONEY:
            choice = paygate_settings.load(db).provider_choice
            missing = [f"{name} n'est pas configuré" for name, p in
                       (("PayDunya", paydunya_client.provider), ("PayGate", paygate_client.provider))
                       if not p.is_configured(db)]
            logger.error("Mobile money demandé mais aucun fournisseur adapté n'est configuré "
                         "(choix « %s » : %s)", choice, " ; ".join(missing) or "fournisseur indisponible")
            raise PaymentProviderError(MOBILE_MONEY_UNAVAILABLE)
        logger.warning("Moyen de paiement %s demandé mais non configuré", method)
        raise PaymentProviderError("Ce moyen de paiement n'est pas disponible")
    return provider


def available_methods(db=None, phone: Optional[str] = None) -> dict[str, Optional[str]]:
    """{moyen: fournisseur} pour la page de paiement (None : indisponible)."""
    return {m: (p.name if (p := provider_for(m, db, phone)) else None) for m in (METHOD_MOBILE_MONEY, METHOD_CARD)}


def charge_currency(provider_name: str, buyer_currency: Optional[str]) -> str:
    """La devise facturée. Un acheteur de la zone franc paie dans la sienne ;
    les autres paient par carte en euros."""
    currency = (buyer_currency or "XOF").upper()
    if provider_name == "stripe":
        return currency if currency in CFA_CURRENCIES else "EUR"
    # PayDunya et PayGate : francs CFA seulement.
    return currency if currency in CFA_CURRENCIES else "XOF"


def charge_amount(amount_fcfa: int, currency: str) -> int:
    """Le montant dans l'unité du fournisseur : FCFA entiers, ou centimes
    d'euro (arrondi au centime supérieur — Pokou ne vend pas à perte d'un
    centime sur la conversion)."""
    if currency in CFA_CURRENCIES:
        return int(amount_fcfa)
    if currency == "EUR":
        cents = amount_fcfa * 100 / XOF_PER_EUR
        return int(-(-cents // 1))
    raise PaymentProviderError(f"Devise non prise en charge : {currency}")


def is_paid(event: ProviderEvent) -> bool:
    return event.status == STATUS_PAID
