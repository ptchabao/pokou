"""Stripe Connect — PRÉPARÉ, FERMÉ PAR DÉFAUT (STRIPE_CONNECT_ENABLED=false).

Le cas visé : un patient de la diaspora paie par carte une commande HONAM
DIRECTEMENT à l'officine. Modèle « destination charge » : la charge est
créée sur la plateforme et transférée aussitôt au compte Express de
l'officine ; Pokou ne garde que ses frais éventuels
(`application_fee_amount`, STRIPE_CONNECT_FEE_PERCENT).

Pourquoi fermé : même transférés aussitôt, les fonds transitent par le
compte Stripe de la plateforme. L'ouvrir doit se faire en connaissance de
cause au regard de l'engagement « Pokou ne conserve aucun fonds » — une
décision de la cliente (voir docs/paiements.md).

Rien dans l'appli n'appelle ce module.
"""
import logging
from datetime import datetime
from typing import Any, Mapping, Optional

import stripe
from sqlalchemy.orm import Session

from app.core.config import get_settings
from app.models import Pharmacy, StripeConnectAccount
from app.services.payments.base import PaymentProviderError

logger = logging.getLogger(__name__)


class ConnectDisabledError(Exception):
    """Stripe Connect n'est pas ouvert."""


def enabled() -> bool:
    s = get_settings()
    return bool(s.stripe_connect_enabled and s.stripe_secret_key)


def _key() -> str:
    if not enabled():
        raise ConnectDisabledError("Stripe Connect est fermé")
    return get_settings().stripe_secret_key


def _site() -> str:
    return f"https://{get_settings().site_host}"


def account_for(db: Session, pharmacy_id: int) -> Optional[StripeConnectAccount]:
    return db.query(StripeConnectAccount).filter(StripeConnectAccount.pharmacy_id == pharmacy_id).first()


def ensure_account(db: Session, pharmacy: Pharmacy) -> StripeConnectAccount:
    """Le compte Express de l'officine, créé au premier besoin.

    Les officines sont au Togo, en Côte d'Ivoire… : Stripe n'y ouvre pas de
    compte « complet ». Le compte est donc un compte de BÉNÉFICIAIRE
    (`service_agreement=recipient`, capacité `transfers` seule) — c'est ce
    que permettent les virements internationaux de Stripe, sous réserve que
    le pays y soit éligible (à vérifier pays par pays).
    """
    key = _key()
    row = account_for(db, pharmacy.id)
    if row is not None:
        return row
    try:
        account = stripe.Account.create(
            api_key=key,
            type="express",
            country=(pharmacy.country or "").upper() or None,
            business_type="company",
            capabilities={"transfers": {"requested": True}},
            tos_acceptance={"service_agreement": "recipient"},
            business_profile={"name": pharmacy.name[:100]},
            metadata={"pharmacy_id": str(pharmacy.id)},
        )
    except stripe.StripeError as exc:
        raise PaymentProviderError("Stripe a refusé la création du compte") from exc
    row = StripeConnectAccount(pharmacy_id=pharmacy.id, account_id=account.id)
    db.add(row)
    db.flush()
    return row


def onboarding_link(db: Session, pharmacy: Pharmacy) -> str:
    """Le lien d'inscription hébergé par Stripe (à usage unique, court)."""
    row = ensure_account(db, pharmacy)
    try:
        link = stripe.AccountLink.create(
            api_key=_key(),
            account=row.account_id,
            refresh_url=f"{_site()}/paiement/connect/relance/{pharmacy.id}",
            return_url=f"{_site()}/paiement/connect/retour/{pharmacy.id}",
            type="account_onboarding",
        )
    except stripe.StripeError as exc:
        raise PaymentProviderError("Stripe a refusé le lien d'inscription") from exc
    return link.url


def refresh_account(db: Session, pharmacy_id: int) -> Optional[StripeConnectAccount]:
    """Relit l'état du compte chez Stripe (au retour de l'inscription)."""
    row = account_for(db, pharmacy_id)
    if row is None:
        return None
    try:
        account = stripe.Account.retrieve(row.account_id, api_key=_key())
    except stripe.StripeError:
        return row
    sync_account(db, account.to_dict() if hasattr(account, "to_dict") else dict(account))
    return row


def sync_account(db: Session, data: Mapping[str, Any]) -> Optional[StripeConnectAccount]:
    """`account.updated` (webhook Connect) ou relecture : l'état du compte."""
    row = db.query(StripeConnectAccount).filter(StripeConnectAccount.account_id == data.get("id")).first()
    if row is None:
        return None
    row.charges_enabled = bool(data.get("charges_enabled"))
    row.payouts_enabled = bool(data.get("payouts_enabled"))
    row.details_submitted = bool(data.get("details_submitted"))
    row.updated_at = datetime.utcnow()
    db.flush()
    return row


def account_status(row: Optional[StripeConnectAccount]) -> dict[str, Any]:
    if row is None:
        return {"status": "none"}
    ready = row.details_submitted and row.payouts_enabled
    return {
        "status": "ready" if ready else ("pending" if row.details_submitted else "onboarding"),
        "account_id": row.account_id,
        "charges_enabled": row.charges_enabled,
        "payouts_enabled": row.payouts_enabled,
        "details_submitted": row.details_submitted,
    }


def application_fee(amount: int) -> int:
    percent = max(0.0, float(get_settings().stripe_connect_fee_percent or 0))
    return int(amount * percent / 100)


def destination_checkout(
    db: Session, *, pharmacy_id: int, amount: int, currency: str, description: str, reference: str,
    success_url: str, cancel_url: str, customer_email: Optional[str] = None,
) -> dict[str, Any]:
    """Une Checkout Session dont les fonds vont à l'officine (destination
    charge). `amount` dans l'unité de la devise (FCFA, ou centimes d'euro).

    `reference` : l'identifiant de la commande HONAM, rendu dans les
    métadonnées pour que le webhook la retrouve.
    """
    key = _key()
    row = account_for(db, pharmacy_id)
    if row is None or not row.payouts_enabled:
        raise PaymentProviderError("La pharmacie n'a pas terminé son inscription Stripe")
    fee = application_fee(amount)
    payment_intent_data: dict[str, Any] = {
        "transfer_data": {"destination": row.account_id},
        "metadata": {"honam_order": reference, "pharmacy_id": str(pharmacy_id)},
        "description": description[:250],
    }
    if fee:
        payment_intent_data["application_fee_amount"] = fee
    try:
        session = stripe.checkout.Session.create(
            api_key=key,
            mode="payment",
            line_items=[{"quantity": 1, "price_data": {
                "currency": currency.lower(), "unit_amount": int(amount), "product_data": {"name": description[:250]}}}],
            payment_intent_data=payment_intent_data,
            success_url=success_url,
            cancel_url=cancel_url,
            client_reference_id=reference,
            metadata={"honam_order": reference, "pharmacy_id": str(pharmacy_id), "connect": "destination"},
            locale="fr",
            **({"customer_email": customer_email} if customer_email else {}),
        )
    except stripe.StripeError as exc:
        raise PaymentProviderError("Stripe a refusé la session") from exc
    return {"session_id": session.id, "url": session.url, "application_fee": fee, "destination": row.account_id}
