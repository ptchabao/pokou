"""Stripe — carte bancaire.

- Paiement unique : Checkout Session `mode=payment`.
- Abonnement (Pokou certifié mensuel/annuel, Pro, abonnements officine) :
  Stripe Billing — un Product et un Price récurrent par formule, retrouvés
  par `lookup_key`, puis une Checkout Session `mode=subscription`. Les
  échéances suivantes arrivent en `invoice.paid`.
- Webhooks signés (`Stripe-Signature`), vérifiés par
  `stripe.Webhook.construct_event` avec STRIPE_WEBHOOK_SECRET.

Devises : XOF et XAF sont des devises « sans décimales » chez Stripe — le
montant part tel quel ; en EUR il part en centimes (voir
`registry.charge_amount`).
"""
import json
import logging
from typing import Any, Mapping, Optional

import stripe

from app.core.config import get_settings
from app.services.payments.base import (
    STATUS_FAILED, STATUS_PAID, STATUS_PENDING, CheckoutRequest, CheckoutSession, PaymentProviderError,
    ProviderEvent, WebhookVerificationError,
)

logger = logging.getLogger(__name__)

NAME = "stripe"

#: Les évènements que Pokou écoute (à déclarer dans le tableau de bord).
HANDLED_EVENTS = frozenset({
    "checkout.session.completed",
    "checkout.session.async_payment_succeeded",
    "checkout.session.async_payment_failed",
    "checkout.session.expired",
    "invoice.paid",
    "invoice.payment_failed",
    "customer.subscription.updated",
    "customer.subscription.deleted",
    # Stripe Connect (préparé) : l'état du compte d'une officine.
    "account.updated",
})


def _key() -> str:
    key = get_settings().stripe_secret_key
    if not key:
        raise PaymentProviderError("Stripe non configuré")
    return key


def _int_or_none(value: Any) -> Optional[int]:
    try:
        return int(value) if value not in (None, "") else None
    except (TypeError, ValueError):
        return None


def subscription_metadata(invoice: Mapping[str, Any]) -> dict[str, Any]:
    """Les métadonnées de l'abonnement portées par une facture. Leur place a
    changé selon les versions de l'API Stripe : on lit les deux."""
    parent = (invoice.get("parent") or {}).get("subscription_details") or {}
    legacy = invoice.get("subscription_details") or {}
    return dict(parent.get("metadata") or legacy.get("metadata") or {})


def invoice_subscription_id(invoice: Mapping[str, Any]) -> Optional[str]:
    parent = (invoice.get("parent") or {}).get("subscription_details") or {}
    value = parent.get("subscription") or invoice.get("subscription")
    if isinstance(value, Mapping):
        value = value.get("id")
    return value


class StripeProvider:
    name = NAME

    def is_configured(self) -> bool:
        s = get_settings()
        key = s.stripe_secret_key
        if not key:
            return False
        # Des clés de TEST en production laisseraient n'importe qui « payer »
        # avec la carte de test publique de Stripe (4242…) et obtenir le badge
        # sans débit : la carte reste coupée tant que les clés live ne sont
        # pas posées, sauf choix explicite (STRIPE_ALLOW_TEST_KEYS).
        if key.startswith("sk_test_") and s.environment == "production" and not s.stripe_allow_test_keys:
            logger.warning("Stripe : clés de test en production, paiement par carte coupé")
            return False
        return True

    # ── Catalogue (Stripe Billing) ──────────────────────────────────────

    def ensure_price(self, catalog_key: str, label: str, amount: int, currency: str, interval: str,
                     interval_count: int = 1) -> str:
        """Le Price récurrent d'une formule, créé une fois puis retrouvé par
        sa `lookup_key`. Le montant est DANS la clé : quand un tarif change
        (pays, révision), un nouveau Price naît, et les abonnés en cours
        gardent le leur — Stripe ne modifie jamais un Price existant."""
        key = _key()
        lookup_key = f"pokou:{catalog_key}:{currency.lower()}:{amount}:{interval}:{interval_count}"[:200]
        found = stripe.Price.list(lookup_keys=[lookup_key], active=True, limit=1, api_key=key)
        if found.data:
            return found.data[0].id
        product_id = "pokou-" + "".join(c if c.isalnum() or c in "-_" else "-" for c in catalog_key)[:60]
        try:
            stripe.Product.retrieve(product_id, api_key=key)
        except stripe.InvalidRequestError:
            stripe.Product.create(id=product_id, name=label[:250], api_key=key)
        price = stripe.Price.create(
            product=product_id, unit_amount=int(amount), currency=currency.lower(),
            recurring={"interval": interval, "interval_count": interval_count},
            lookup_key=lookup_key, api_key=key,
        )
        return price.id

    # ── Sessions ────────────────────────────────────────────────────────

    def create_checkout(self, db, request: CheckoutRequest) -> CheckoutSession:
        key = _key()
        metadata = {"payment_id": str(request.payment_id), "kind": request.kind}
        params: dict[str, Any] = {
            "success_url": request.success_url,
            "cancel_url": request.cancel_url,
            "client_reference_id": str(request.payment_id),
            "metadata": metadata,
            "locale": "fr",
            # Carte seulement : le mobile money passe par PayDunya. Depuis
            # l'API 2026-09-30, `payment_method_types` est refusé par Checkout.
            "allowed_payment_method_types": ["card"],
        }
        if request.customer_email:
            params["customer_email"] = request.customer_email
        try:
            if request.recurrence:
                price_id = self.ensure_price(
                    request.catalog_key or request.kind, request.description, request.amount,
                    request.currency, request.recurrence.interval, request.recurrence.interval_count,
                )
                params["mode"] = "subscription"
                params["line_items"] = [{"price": price_id, "quantity": 1}]
                # Rendues dans chaque facture : c'est ce qui rattache une
                # échéance au paiement d'origine.
                params["subscription_data"] = {"metadata": metadata}
            else:
                params["mode"] = "payment"
                params["line_items"] = [{
                    "quantity": 1,
                    "price_data": {
                        "currency": request.currency.lower(),
                        "unit_amount": int(request.amount),
                        "product_data": {"name": request.description[:250]},
                    },
                }]
                params["payment_intent_data"] = {"metadata": metadata, "description": request.description[:250]}
            session = stripe.checkout.Session.create(
                api_key=key, idempotency_key=f"pokou-payment-{request.payment_id}-{request.amount}-{request.currency}",
                **params,
            )
        except stripe.StripeError as exc:
            logger.warning("Stripe a refusé la session du paiement %s : %s", request.payment_id, exc)
            raise PaymentProviderError("Stripe a refusé la session") from exc
        return CheckoutSession(provider=NAME, reference=session.id, redirect_url=session.url,
                               raw={"id": session.id, "mode": params["mode"]})

    # ── Webhooks ────────────────────────────────────────────────────────

    def verify(self, body: bytes, headers: Mapping[str, str], secret: str) -> dict[str, Any]:
        """Vérifie la signature et rend l'évènement en dict. Fermé par
        défaut : sans secret configuré, tout est refusé."""
        if not secret:
            raise WebhookVerificationError("Secret de webhook Stripe non configuré")
        signature = headers.get("stripe-signature") or ""
        try:
            stripe.Webhook.construct_event(body, signature, secret)
        except (stripe.SignatureVerificationError, ValueError) as exc:
            raise WebhookVerificationError("Signature Stripe invalide") from exc
        return json.loads(body)

    def parse_webhook(self, body: bytes, headers: Mapping[str, str]) -> ProviderEvent:
        event = self.verify(body, headers, get_settings().stripe_webhook_secret)
        return self.to_event(event)

    def to_event(self, event: Mapping[str, Any]) -> ProviderEvent:
        kind = event.get("type", "")
        obj = (event.get("data") or {}).get("object") or {}
        status = STATUS_PENDING
        payment_id: Optional[int] = None
        reference: Optional[str] = None
        payer_name = None
        if kind.startswith("checkout.session."):
            payment_id = _int_or_none((obj.get("metadata") or {}).get("payment_id") or obj.get("client_reference_id"))
            reference = obj.get("id")
            if kind == "checkout.session.completed":
                status = STATUS_PAID if obj.get("payment_status") in ("paid", "no_payment_required") else STATUS_PENDING
            elif kind == "checkout.session.async_payment_succeeded":
                status = STATUS_PAID
            else:
                status = STATUS_FAILED
            payer_name = (obj.get("customer_details") or {}).get("name")
        elif kind.startswith("invoice."):
            payment_id = _int_or_none(subscription_metadata(obj).get("payment_id"))
            reference = obj.get("id")
            status = STATUS_PAID if kind == "invoice.paid" else STATUS_FAILED
        elif kind.startswith("customer.subscription."):
            payment_id = _int_or_none((obj.get("metadata") or {}).get("payment_id"))
            reference = obj.get("id")
        return ProviderEvent(provider=NAME, event_id=event.get("id", ""), type=kind, payment_id=payment_id,
                             reference=reference, status=status, payer_name=payer_name, data=dict(obj))

    def fetch_status(self, reference: str) -> ProviderEvent:
        try:
            session = stripe.checkout.Session.retrieve(reference, api_key=_key())
        except stripe.StripeError as exc:
            raise PaymentProviderError("Session Stripe introuvable") from exc
        data = session.to_dict() if hasattr(session, "to_dict") else dict(session)
        return self.to_event({"id": f"{reference}:retrieve", "type": "checkout.session.completed",
                              "data": {"object": data}})


provider = StripeProvider()
