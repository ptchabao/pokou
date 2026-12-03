"""Le choix du fournisseur et de la devise.

- Carte → Stripe.
- Mobile money → PayDunya ; Semoa (CashPay) en repli tant que PayDunya
  n'est pas configuré.
- Devise : les montants de Pokou sont en francs CFA. PayDunya facture en
  XOF/XAF ; Stripe facture en XOF/XAF (devises sans décimales) pour un
  acheteur de la zone franc, en EUR (centimes) pour les autres — la
  diaspora — au taux fixe de la parité.
"""
from typing import Mapping, Optional

from sqlalchemy.orm import Session

from app.services.payments import paydunya_client, semoa_client, stripe_client
from app.services.payments.base import (
    METHOD_CARD, METHOD_MOBILE_MONEY, STATUS_PAID, CheckoutRequest, CheckoutSession, PaymentProviderError,
    ProviderEvent, WebhookVerificationError,
)

#: Parité fixe du franc CFA : 1 EUR = 655,957 XOF (= 655,957 XAF).
XOF_PER_EUR = 655.957
CFA_CURRENCIES = frozenset({"XOF", "XAF"})


class SemoaProvider:
    """Semoa (CashPay), conservé comme repli du mobile money."""
    name = "semoa"

    def is_configured(self) -> bool:
        # Les identifiants Semoa vivent dans les réglages de la console : leur
        # absence ne se voit qu'à l'appel (SemoaAuthError). Repli toujours
        # proposé, comme avant.
        return True

    def create_checkout(self, db: Session, request: CheckoutRequest) -> CheckoutSession:
        if not request.customer_phone:
            raise PaymentProviderError("Un numéro de téléphone est nécessaire pour Mobile Money")
        try:
            body = semoa_client.create_order(
                db,
                amount=request.amount,
                description=request.description,
                merchant_reference=f"marketplace-payment-{request.payment_id}",
                client_phone=request.customer_phone,
                client_firstname=request.customer_name or request.customer_phone,
                client_lastname=request.customer_name or request.customer_phone,
                callback_url=semoa_client.build_callback_url(db, "marketplace-payment"),
            )
        except Exception as exc:  # noqa: BLE001 — Semoa lève des Exception nues
            raise PaymentProviderError("Échec de la création de commande Semoa") from exc
        return CheckoutSession(
            provider=self.name,
            reference=body.get("order_reference") or f"marketplace-payment-{request.payment_id}",
            redirect_url=body.get("payment_url"),
            raw=body,
        )

    def parse_webhook(self, body: bytes, headers: Mapping[str, str]) -> ProviderEvent:
        # Le webhook Semoa garde sa route historique (api/v1/payments/webhooks.py).
        raise WebhookVerificationError("Voir /api/v1/webhooks/marketplace-payment/semoa")

    def fetch_status(self, reference: str) -> ProviderEvent:
        raise PaymentProviderError("Semoa ne se relit pas : seul son webhook confirme")


semoa_provider = SemoaProvider()

PROVIDERS = {
    "stripe": stripe_client.provider,
    "paydunya": paydunya_client.provider,
    "semoa": semoa_provider,
}


def get_provider(name: str):
    try:
        return PROVIDERS[name]
    except KeyError:
        raise PaymentProviderError(f"Fournisseur inconnu : {name}") from None


def provider_for(method: str):
    """Le fournisseur d'un moyen de paiement, ou None s'il n'est pas offert."""
    if method == METHOD_CARD:
        return stripe_client.provider if stripe_client.provider.is_configured() else None
    if method == METHOD_MOBILE_MONEY:
        if paydunya_client.provider.is_configured():
            return paydunya_client.provider
        return semoa_provider
    raise PaymentProviderError(f"Moyen de paiement inconnu : {method}")


def available_methods() -> dict[str, Optional[str]]:
    """{moyen: fournisseur} pour la page de paiement (None : indisponible)."""
    return {m: (p.name if (p := provider_for(m)) else None) for m in (METHOD_MOBILE_MONEY, METHOD_CARD)}


def charge_currency(provider_name: str, buyer_currency: Optional[str]) -> str:
    """La devise facturée. Un acheteur de la zone franc paie dans la sienne ;
    les autres paient par carte en euros."""
    currency = (buyer_currency or "XOF").upper()
    if provider_name == "stripe":
        return currency if currency in CFA_CURRENCIES else "EUR"
    # PayDunya et Semoa : francs CFA seulement.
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
