"""Ce que la couche des fournisseurs de paiement retient (voir
services/payments/ et docs/paiements.md).

Le paiement lui-même reste `MarketplacePayment` : un seul modèle, quel que
soit le fournisseur, pour que les effets (badge, abonnement, frais Kory+…)
partent du même endroit qu'avant.
"""
from datetime import datetime

from sqlalchemy import Boolean, Column, DateTime, ForeignKey, Integer, JSON, String, UniqueConstraint

from app.core.database import Base


class PaymentCheckoutToken(Base):
    """Le jeton de la page pokou.app/paiement/{jeton}.

    Usage unique, lié à UN utilisateur et à UN achat, 30 minutes. Stocké en
    empreinte : un export de base ne livre pas de quoi payer — ni regarder —
    l'achat de quelqu'un d'autre.
    """
    __tablename__ = "payment_checkout_tokens"

    id = Column(Integer, primary_key=True)
    token_hash = Column(String(64), nullable=False, unique=True, index=True)
    payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="CASCADE"), nullable=False, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    expires_at = Column(DateTime, nullable=False)
    used_at = Column(DateTime, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class PaymentWebhookEvent(Base):
    """Un évènement de fournisseur déjà traité : l'idempotence des webhooks.

    Stripe renvoie un même évènement tant qu'il doute de sa réception ; sans
    ce registre, un renouvellement serait appliqué deux fois.
    """
    __tablename__ = "payment_webhook_events"
    __table_args__ = (UniqueConstraint("provider", "event_id", name="uq_payment_webhook_event"),)

    id = Column(Integer, primary_key=True)
    provider = Column(String(16), nullable=False)
    event_id = Column(String(255), nullable=False)
    event_type = Column(String(64), nullable=True)
    received_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class PaymentSubscription(Base):
    """Un abonnement récurrent chez un fournisseur (Stripe Billing).

    Retient de quoi rejouer l'effet du premier paiement à chaque échéance :
    le `kind` et les métadonnées de l'achat d'origine.
    """
    __tablename__ = "payment_subscriptions"

    id = Column(Integer, primary_key=True)
    provider = Column(String(16), nullable=False)
    external_id = Column(String(255), nullable=False, unique=True, index=True)
    customer_id = Column(String(255), nullable=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    initial_payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True)
    kind = Column(String(32), nullable=False)
    #: active | past_due | canceled | incomplete… tel que le fournisseur le dit.
    status = Column(String(24), nullable=False, default="active")
    cancel_at_period_end = Column(Boolean, default=False, nullable=False)
    current_period_end = Column(DateTime, nullable=True)
    metadata_json = Column(JSON, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class StripeConnectAccount(Base):
    """Le compte Stripe Connect (Express) d'une officine — préparé, fermé
    tant que STRIPE_CONNECT_ENABLED n'est pas posé."""
    __tablename__ = "stripe_connect_accounts"

    id = Column(Integer, primary_key=True)
    pharmacy_id = Column(Integer, ForeignKey("honam_pharmacies.id", ondelete="CASCADE"), nullable=False, unique=True)
    account_id = Column(String(64), nullable=False, unique=True, index=True)
    charges_enabled = Column(Boolean, default=False, nullable=False)
    payouts_enabled = Column(Boolean, default=False, nullable=False)
    details_submitted = Column(Boolean, default=False, nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, nullable=False)
