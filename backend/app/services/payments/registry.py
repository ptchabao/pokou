"""Le choix du fournisseur et de la devise.

- Carte → Stripe.
- Mobile money → PayDunya, SEUL fournisseur (Semoa est retiré le
  26 déc. 2026). Sans PayDunya configuré, le mobile money est indisponible
  — une erreur claire et journalisée, jamais un repli silencieux.
- Devise : les montants de Pokou sont en francs CFA. PayDunya facture en
  XOF/XAF ; Stripe facture en XOF/XAF (devises sans décimales) pour un
  acheteur de la zone franc, en EUR (centimes) pour les autres — la
  diaspora — au taux fixe de la parité.
"""
import logging
from typing import Optional

from app.services.payments import paydunya_client, stripe_client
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
}
#: « semoa » n'y est plus : aucun paiement ne part chez Semoa. Les lignes
#: historiques (provider = "semoa") restent lisibles en base et dans la
#: console ; leur webhook vit encore jusqu'au 25 janv. 2027 (webhooks.py).


def get_provider(name: str):
    try:
        return PROVIDERS[name]
    except KeyError:
        raise PaymentProviderError(f"Fournisseur inconnu : {name}") from None


def provider_for(method: str, db=None):
    """Le fournisseur d'un moyen de paiement, ou None s'il n'est pas offert.
    `db` : la session courante, pour lire la configuration PayDunya de la
    console."""
    if method == METHOD_CARD:
        return stripe_client.provider if stripe_client.provider.is_configured() else None
    if method == METHOD_MOBILE_MONEY:
        return paydunya_client.provider if paydunya_client.provider.is_configured(db) else None
    raise PaymentProviderError(f"Moyen de paiement inconnu : {method}")


def require_provider(method: str, db=None):
    """Comme `provider_for`, mais lève une erreur claire — et journalisée —
    quand le moyen n'est pas offert."""
    provider = provider_for(method, db)
    if provider is None:
        if method == METHOD_MOBILE_MONEY:
            logger.error("Mobile money demandé mais PayDunya n'est pas configuré (console ou environnement)")
            raise PaymentProviderError(MOBILE_MONEY_UNAVAILABLE)
        logger.warning("Moyen de paiement %s demandé mais non configuré", method)
        raise PaymentProviderError("Ce moyen de paiement n'est pas disponible")
    return provider


def available_methods(db=None) -> dict[str, Optional[str]]:
    """{moyen: fournisseur} pour la page de paiement (None : indisponible)."""
    return {m: (p.name if (p := provider_for(m, db)) else None) for m in (METHOD_MOBILE_MONEY, METHOD_CARD)}


def charge_currency(provider_name: str, buyer_currency: Optional[str]) -> str:
    """La devise facturée. Un acheteur de la zone franc paie dans la sienne ;
    les autres paient par carte en euros."""
    currency = (buyer_currency or "XOF").upper()
    if provider_name == "stripe":
        return currency if currency in CFA_CURRENCIES else "EUR"
    # PayDunya : francs CFA seulement.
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
