"""Le lien entre les fournisseurs et le paiement unique de Pokou.

- `issue_token` / `consume_token` : le jeton de la page pokou.app/paiement.
- `start_checkout` : ouvre la session chez le fournisseur choisi et l'inscrit
  sur le `MarketplacePayment`.
- `apply_event` : un webhook vérifié devient une confirmation — par
  `confirm_payment`, le même chemin qu'avant, donc les mêmes effets (badge,
  abonnement, frais Kory+…). Idempotent par identifiant d'évènement.

Rappel de l'engagement : Pokou n'émet pas de monnaie électronique, ne tient
pas de comptes de paiement et ne conserve aucun fonds ENTRE utilisateurs.
Ce module n'encaisse que les ventes de Pokou elle-même (abonnements, frais,
mises en avant) ; l'argent des patients vers les officines passerait par
Stripe Connect (voir connect.py), fermé par défaut.
"""
import hashlib
import hmac
import logging
import secrets
from datetime import datetime, timedelta
from typing import Any, Optional

from sqlalchemy import update
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session

from app.core.config import get_settings
from app.models import MarketplacePayment, PaymentCheckoutToken, PaymentSubscription, PaymentWebhookEvent, User
from app.services.payments import paydunya_settings, registry
from app.services.payments.base import (
    STATUS_FAILED, STATUS_PAID, STATUS_PENDING, CheckoutRequest, CheckoutSession, PaymentProviderError, ProviderEvent,
    Recurrence,
)

logger = logging.getLogger(__name__)

TOKEN_TTL = timedelta(minutes=30)

#: Les achats qui se renouvellent d'eux-mêmes par carte (Stripe Billing) :
#: (kind, formule) → récurrence. Le reste se paie une fois.
RECURRING_PLANS: dict[tuple[str, str], Recurrence] = {
    ("CERTIFIED_SUBSCRIPTION", "PARTICULIER_MONTHLY"): Recurrence("month"),
    ("CERTIFIED_SUBSCRIPTION", "PARTICULIER_YEARLY"): Recurrence("year"),
    ("CERTIFIED_SUBSCRIPTION", "PRO_MONTHLY"): Recurrence("month"),
    ("HONAM_PHARMACY_SUB", "WETRI"): Recurrence("month"),
    ("HONAM_PHARMACY_SUB", "EPE"): Recurrence("year"),
}

#: Les clés de métadonnées propres au paiement, à ne pas recopier sur une
#: échéance de renouvellement.
_PER_PAYMENT_KEYS = {"test_mode", "charged_amount", "charged_currency", "method", "renewal_of", "stripe_invoice",
                     "payer_name", "payer_operator"}


# ── Jeton de la page de paiement ────────────────────────────────────────


def _digest(token: str) -> str:
    return hashlib.sha256(token.encode()).hexdigest()


def issue_token(db: Session, payment: MarketplacePayment) -> str:
    """Un jeton neuf pour un achat EN ATTENTE. Le clair n'existe que dans
    l'adresse rendue à l'acheteur."""
    token = secrets.token_urlsafe(32)
    db.add(PaymentCheckoutToken(
        token_hash=_digest(token), payment_id=payment.id, user_id=payment.user_id,
        expires_at=datetime.utcnow() + TOKEN_TTL,
    ))
    db.flush()
    return token


def page_url(token: str) -> str:
    return f"https://{get_settings().site_host}/paiement/{token}"


def find_token(db: Session, token: str) -> Optional[PaymentCheckoutToken]:
    """Le jeton s'il est encore valable (ni utilisé, ni expiré)."""
    row = db.query(PaymentCheckoutToken).filter(PaymentCheckoutToken.token_hash == _digest(token)).first()
    if row is None or row.used_at is not None or row.expires_at <= datetime.utcnow():
        return None
    return row


def consume_token(db: Session, token: str) -> Optional[PaymentCheckoutToken]:
    """Consomme le jeton par une écriture ATOMIQUE : deux appuis simultanés
    sur « Payer » n'ouvrent pas deux sessions."""
    now = datetime.utcnow()
    result = db.execute(
        update(PaymentCheckoutToken)
        .where(PaymentCheckoutToken.token_hash == _digest(token),
               PaymentCheckoutToken.used_at.is_(None),
               PaymentCheckoutToken.expires_at > now)
        .values(used_at=now)
    )
    if result.rowcount != 1:
        return None
    return db.query(PaymentCheckoutToken).filter(PaymentCheckoutToken.token_hash == _digest(token)).first()


def release_token(db: Session, row: PaymentCheckoutToken) -> None:
    """Le fournisseur a échoué avant toute redirection : le jeton resservira
    (jusqu'à son expiration) pour réessayer ou changer de moyen."""
    row.used_at = None
    db.flush()


def return_signature(payment_id: int) -> str:
    """Signe l'adresse de retour : la page de retour ne dit l'état d'un
    paiement qu'à qui en tient l'adresse."""
    key = get_settings().secret_key.encode()
    return hmac.new(key, f"payment-return:{payment_id}".encode(), hashlib.sha256).hexdigest()[:32]


def return_urls(payment_id: int) -> tuple[str, str]:
    base = f"https://{get_settings().site_host}/paiement/retour/{payment_id}/{return_signature(payment_id)}"
    return f"{base}?issue=succes", f"{base}?issue=annule"


# ── Ouverture chez le fournisseur ──────────────────────────────────────


def recurrence_for(payment: MarketplacePayment) -> Optional[Recurrence]:
    plan = (payment.metadata_json or {}).get("plan")
    return RECURRING_PLANS.get((payment.kind, plan)) if plan else None


def start_checkout(db: Session, payment: MarketplacePayment, method: str, user: User) -> CheckoutSession:
    """Ouvre la session chez le fournisseur du moyen choisi. Lève
    PaymentProviderError si le moyen n'est pas offert ou si le fournisseur
    refuse ; le paiement reste alors EN ATTENTE."""
    from app.core.countries import country_config, country_of_phone

    if payment.status != "PENDING":
        raise PaymentProviderError("Ce paiement n'est plus en attente")
    provider = registry.require_provider(method, db)
    metadata = dict(payment.metadata_json or {})
    buyer_currency = country_config(db, country_of_phone(user.phone)).get("currency")
    currency = registry.charge_currency(provider.name, buyer_currency)
    amount = registry.charge_amount(payment.amount, currency)
    success_url, cancel_url = return_urls(payment.id)
    recurrence = recurrence_for(payment) if provider.name == "stripe" else None
    request = CheckoutRequest(
        payment_id=payment.id, kind=payment.kind, amount=amount, currency=currency,
        description=metadata.get("checkout_label") or payment.kind,
        success_url=success_url, cancel_url=cancel_url,
        callback_url=paydunya_settings.ipn_url() if provider.name == "paydunya" else None,
        customer_phone=metadata.get("checkout_phone") or user.phone,
        customer_name=user.full_name,
        customer_email=user.email,
        recurrence=recurrence,
        catalog_key=f"{payment.kind}-{metadata.get('plan')}" if recurrence else None,
    )
    session = provider.create_checkout(db, request)
    payment.provider = provider.name
    payment.provider_reference = session.reference
    payment.payment_url = session.redirect_url
    payment.metadata_json = {**metadata, "method": method, "charged_currency": currency, "charged_amount": amount}
    db.flush()
    return session


# ── Webhooks ────────────────────────────────────────────────────────────


def _already_processed(db: Session, event: ProviderEvent) -> bool:
    """Inscrit l'évènement ; True s'il l'était déjà. La contrainte d'unicité
    tranche, y compris entre deux livraisons simultanées."""
    if not event.event_id:
        return False
    try:
        with db.begin_nested():
            db.add(PaymentWebhookEvent(provider=event.provider, event_id=event.event_id[:255], event_type=event.type[:64]))
            db.flush()
    except IntegrityError:
        return True
    return False


def _payment_for(db: Session, event: ProviderEvent) -> Optional[MarketplacePayment]:
    payment = db.get(MarketplacePayment, event.payment_id) if event.payment_id else None
    if payment is None and event.reference:
        payment = db.query(MarketplacePayment).filter(MarketplacePayment.provider_reference == event.reference).first()
    return payment


def _confirm(db: Session, payment: MarketplacePayment, event: ProviderEvent) -> dict[str, Any]:
    from app.services.marketplace import marketplace_monetization_service as monetization

    if not payment.provider_reference:
        payment.provider_reference = event.reference or f"{event.provider}-payment-{payment.id}"
        db.flush()
    # Le nom du payeur ne vaut vérification d'identité (Pokou certifié) que
    # s'il vient du mobile money. Le nom saisi sur une carte ne prouve rien :
    # il n'est pas retenu.
    if event.provider != "stripe" and event.payer_name:
        monetization.attach_payer_name(
            db, payment.provider_reference, str(event.payer_name)[:160],
            str(event.payer_operator)[:60] if event.payer_operator else None,
        )
    return monetization.confirm_payment(db, payment.provider_reference)


def _fail(db: Session, payment: Optional[MarketplacePayment]) -> dict[str, Any]:
    if payment is not None and payment.status == "PENDING":
        payment.status = "FAILED"
    db.commit()
    return {"status": "failed", "payment_id": payment.id if payment else None}


def _upsert_subscription(db: Session, payment: MarketplacePayment, subscription_id: str,
                         customer_id: Optional[str]) -> PaymentSubscription:
    row = db.query(PaymentSubscription).filter(PaymentSubscription.external_id == subscription_id).first()
    if row is None:
        row = PaymentSubscription(
            provider="stripe", external_id=subscription_id, customer_id=customer_id, user_id=payment.user_id,
            initial_payment_id=payment.id, kind=payment.kind, status="active",
            metadata_json={k: v for k, v in (payment.metadata_json or {}).items() if k not in _PER_PAYMENT_KEYS},
        )
        db.add(row)
        db.flush()
    return row


def _stripe_renewal(db: Session, event: ProviderEvent) -> dict[str, Any]:
    """Une échéance payée : un NOUVEAU paiement, confirmé par le chemin
    habituel — l'effet (prolonger l'abonnement) est celui d'un achat."""
    from app.services.payments.stripe_client import invoice_subscription_id

    invoice = event.data
    existing = db.query(MarketplacePayment).filter(MarketplacePayment.provider_reference == invoice.get("id")).first()
    if existing is not None:
        db.commit()
        return {"status": "duplicate", "payment_id": existing.id}
    subscription_id = invoice_subscription_id(invoice)
    sub = db.query(PaymentSubscription).filter(PaymentSubscription.external_id == subscription_id).first() \
        if subscription_id else None
    initial = db.get(MarketplacePayment, sub.initial_payment_id) if sub and sub.initial_payment_id else None
    if initial is None and event.payment_id:
        initial = db.get(MarketplacePayment, event.payment_id)
    if initial is None:
        logger.warning("Échéance Stripe %s sans paiement d'origine connu", invoice.get("id"))
        db.commit()
        return {"status": "ignored", "reason": "unknown subscription"}
    if sub is None and subscription_id:
        sub = _upsert_subscription(db, initial, subscription_id, invoice.get("customer"))
    base_metadata = (sub.metadata_json if sub else None) or {
        k: v for k, v in (initial.metadata_json or {}).items() if k not in _PER_PAYMENT_KEYS}
    renewal = MarketplacePayment(
        user_id=initial.user_id, kind=initial.kind, amount=initial.amount, currency=initial.currency,
        provider="stripe", provider_reference=invoice.get("id"), status="PENDING",
        metadata_json={**base_metadata, "renewal_of": initial.id, "stripe_invoice": invoice.get("id"),
                       "charged_amount": invoice.get("amount_paid"),
                       "charged_currency": str(invoice.get("currency") or "").upper()},
    )
    db.add(renewal)
    db.flush()
    if sub is not None:
        sub.status = "active"
        sub.updated_at = datetime.utcnow()
    return _confirm(db, renewal, event)


def _stripe_subscription_changed(db: Session, event: ProviderEvent) -> dict[str, Any]:
    data = event.data
    row = db.query(PaymentSubscription).filter(PaymentSubscription.external_id == data.get("id")).first()
    if row is None:
        db.commit()
        return {"status": "ignored", "reason": "unknown subscription"}
    row.status = "canceled" if event.type == "customer.subscription.deleted" else str(data.get("status") or row.status)
    row.cancel_at_period_end = bool(data.get("cancel_at_period_end"))
    period_end = data.get("current_period_end") or ((data.get("items") or {}).get("data") or [{}])[0].get(
        "current_period_end")
    if period_end:
        row.current_period_end = datetime.utcfromtimestamp(int(period_end))
    row.updated_at = datetime.utcnow()
    db.commit()
    # Rien d'autre : un abonnement résilié n'est simplement plus prolongé —
    # la période payée court jusqu'à son terme, comme pour le mobile money.
    return {"status": row.status, "subscription": row.external_id}


def _handle_stripe(db: Session, event: ProviderEvent) -> dict[str, Any]:
    if event.type.startswith("checkout.session."):
        payment = _payment_for(db, event)
        if payment is None:
            db.commit()
            return {"status": "ignored", "reason": "unknown payment"}
        if event.status == STATUS_FAILED:
            return _fail(db, payment)
        if event.status != STATUS_PAID:
            db.commit()
            return {"status": "pending", "payment_id": payment.id}
        if event.data.get("mode") == "subscription" and event.data.get("subscription"):
            _upsert_subscription(db, payment, event.data["subscription"], event.data.get("customer"))
        return _confirm(db, payment, event)
    if event.type == "invoice.paid":
        if event.data.get("billing_reason") == "subscription_create":
            # La première facture : c'est le paiement d'origine, que
            # checkout.session.completed confirme aussi (l'ordre d'arrivée
            # n'est pas garanti — le premier des deux l'emporte).
            payment = _payment_for(db, ProviderEvent(provider="stripe", event_id="", type="", payment_id=event.payment_id))
            if payment is None:
                db.commit()
                return {"status": "ignored", "reason": "unknown payment"}
            return _confirm(db, payment, event)
        return _stripe_renewal(db, event)
    if event.type == "invoice.payment_failed":
        from app.services.payments.stripe_client import invoice_subscription_id

        sub_id = invoice_subscription_id(event.data)
        row = db.query(PaymentSubscription).filter(PaymentSubscription.external_id == sub_id).first() if sub_id else None
        if row is not None:
            row.status = "past_due"
            row.updated_at = datetime.utcnow()
        db.commit()
        # Pas de coupure ici : la période déjà payée reste due. Stripe
        # relance la carte ; à défaut, l'abonnement expire à son terme.
        return {"status": "past_due", "subscription": sub_id}
    if event.type.startswith("customer.subscription."):
        return _stripe_subscription_changed(db, event)
    if event.type == "account.updated":
        from app.services.payments import connect

        connect.sync_account(db, event.data)
        db.commit()
        return {"status": "account_synced"}
    db.commit()
    return {"status": "ignored", "reason": event.type}


def _handle_paydunya(db: Session, event: ProviderEvent) -> dict[str, Any]:
    payment = _payment_for(db, event)
    if payment is None:
        db.commit()
        return {"status": "ignored", "reason": "unknown payment"}
    if event.status not in (STATUS_PAID, STATUS_FAILED):
        db.commit()
        return {"status": "pending", "payment_id": payment.id}
    if payment.provider != "paydunya" or payment.provider_reference != event.reference:
        logger.warning("IPN PayDunya %s ne correspond pas au paiement %s", event.reference, payment.id)
        db.commit()
        return {"status": "ignored", "reason": "reference mismatch"}
    # L'IPN n'est signée que par un hash constant : l'état est relu chez
    # PayDunya avant de rien accorder (ni de rien refuser).
    confirmed = registry.get_provider("paydunya").fetch_status(event.reference, db)
    return _confirm_paydunya(db, payment, confirmed, event)


def _paydunya_mismatch(payment: MarketplacePayment, confirmed: ProviderEvent) -> Optional[str]:
    """Ce qui empêche d'accorder un paiement que PayDunya dit réglé : une
    facture d'un autre paiement, d'un autre montant, ou de l'autre mode."""
    if confirmed.payment_id is not None and confirmed.payment_id != payment.id:
        return "payment mismatch"
    expected = (payment.metadata_json or {}).get("charged_amount")
    paid = confirmed.data.get("total_amount")
    if expected is not None and (paid is None or int(paid) != int(expected)):
        return "amount mismatch"
    mode = str(confirmed.data.get("mode") or "").lower()
    if mode and confirmed.data.get("expected_mode") and mode != confirmed.data["expected_mode"]:
        return "mode mismatch"
    return None


def _confirm_paydunya(db: Session, payment: MarketplacePayment, confirmed: ProviderEvent,
                      ipn: Optional[ProviderEvent] = None) -> dict[str, Any]:
    """Applique l'état RELU chez PayDunya (jamais celui de l'IPN seule)."""
    if confirmed.status == STATUS_FAILED:
        return _fail(db, payment)
    if confirmed.status != STATUS_PAID:
        if ipn is not None and ipn.status != STATUS_PENDING:
            # L'IPN annonce un état final que PayDunya ne confirme pas encore :
            # l'évènement n'est pas retenu (503, PayDunya rappellera ; la page
            # de retour relit aussi).
            raise PaymentProviderError("PayDunya ne confirme pas encore cet état")
        db.commit()
        return {"status": "pending", "payment_id": payment.id}
    reason = _paydunya_mismatch(payment, confirmed)
    if reason:
        logger.error("Facture PayDunya %s refusée pour le paiement %s : %s (%s FCFA attendus, %s lus, mode %s)",
                     confirmed.reference, payment.id, reason, (payment.metadata_json or {}).get("charged_amount"),
                     confirmed.data.get("total_amount"), confirmed.data.get("mode"))
        db.commit()
        return {"status": "ignored", "reason": reason}
    # Le nom du payeur vient de la facture RELUE, jamais de l'IPN seule.
    return _confirm(db, payment, confirmed)


def apply_event(db: Session, event: ProviderEvent) -> dict[str, Any]:
    """Applique un webhook VÉRIFIÉ. Un évènement déjà vu ne fait rien."""
    if _already_processed(db, event):
        db.commit()
        return {"status": "duplicate", "event_id": event.event_id}
    if event.provider == "stripe":
        return _handle_stripe(db, event)
    if event.provider == "paydunya":
        return _handle_paydunya(db, event)
    db.commit()
    return {"status": "ignored", "reason": event.provider}


def refresh_from_provider(db: Session, payment: MarketplacePayment) -> MarketplacePayment:
    """Au retour de l'acheteur : relit l'état chez le fournisseur, au cas où
    le webhook tarde. Même chemin de confirmation, même idempotence."""
    if payment.status != "PENDING" or payment.provider not in ("stripe", "paydunya") or not payment.provider_reference:
        return payment
    try:
        if payment.provider == "paydunya":
            event = registry.get_provider("paydunya").fetch_status(payment.provider_reference, db)
        else:
            event = registry.get_provider(payment.provider).fetch_status(payment.provider_reference)
    except PaymentProviderError:
        return payment
    if payment.provider == "paydunya":
        # Mêmes contrôles que l'IPN (paiement, montant, mode). Un refus ou une
        # annulation n'est pas appliqué ici : le webhook s'en charge.
        if event.status == STATUS_PAID and _paydunya_mismatch(payment, event) is None:
            _confirm(db, payment, event)
            db.refresh(payment)
        return payment
    if event.status == STATUS_PAID and event.payment_id in (None, payment.id):
        if payment.provider == "stripe" and event.data.get("mode") == "subscription" and event.data.get("subscription"):
            _upsert_subscription(db, payment, event.data["subscription"], event.data.get("customer"))
        _confirm(db, payment, event)
        db.refresh(payment)
    return payment
