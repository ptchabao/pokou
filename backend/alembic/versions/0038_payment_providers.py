"""Fournisseurs de paiement (PayDunya, Stripe) : jetons de la page de
paiement du site, registre des webhooks traités, abonnements Stripe et
comptes Stripe Connect des officines (préparés, fermés).

Revision ID: 0038_payment_providers
Revises: 0037_kory_receive_methods
"""
import sqlalchemy as sa
from alembic import op

revision = "0038_payment_providers"
down_revision = "0037_kory_receive_methods"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "payment_checkout_tokens",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("token_hash", sa.String(length=64), nullable=False),
        sa.Column("payment_id", sa.Integer(), sa.ForeignKey("marketplace_payments.id", ondelete="CASCADE"), nullable=False),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("expires_at", sa.DateTime(), nullable=False),
        sa.Column("used_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_payment_checkout_tokens_token_hash", "payment_checkout_tokens", ["token_hash"], unique=True)
    op.create_index("ix_payment_checkout_tokens_payment_id", "payment_checkout_tokens", ["payment_id"])
    op.create_index("ix_payment_checkout_tokens_user_id", "payment_checkout_tokens", ["user_id"])

    op.create_table(
        "payment_webhook_events",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("provider", sa.String(length=16), nullable=False),
        sa.Column("event_id", sa.String(length=255), nullable=False),
        sa.Column("event_type", sa.String(length=64), nullable=True),
        sa.Column("received_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("provider", "event_id", name="uq_payment_webhook_event"),
    )

    op.create_table(
        "payment_subscriptions",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("provider", sa.String(length=16), nullable=False),
        sa.Column("external_id", sa.String(length=255), nullable=False),
        sa.Column("customer_id", sa.String(length=255), nullable=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("initial_payment_id", sa.Integer(), sa.ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True),
        sa.Column("kind", sa.String(length=32), nullable=False),
        sa.Column("status", sa.String(length=24), nullable=False),
        sa.Column("cancel_at_period_end", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("current_period_end", sa.DateTime(), nullable=True),
        sa.Column("metadata_json", sa.JSON(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_payment_subscriptions_external_id", "payment_subscriptions", ["external_id"], unique=True)
    op.create_index("ix_payment_subscriptions_user_id", "payment_subscriptions", ["user_id"])

    op.create_table(
        "stripe_connect_accounts",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("pharmacy_id", sa.Integer(), sa.ForeignKey("honam_pharmacies.id", ondelete="CASCADE"), nullable=False, unique=True),
        sa.Column("account_id", sa.String(length=64), nullable=False),
        sa.Column("charges_enabled", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("payouts_enabled", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("details_submitted", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_stripe_connect_accounts_account_id", "stripe_connect_accounts", ["account_id"], unique=True)


def downgrade() -> None:
    op.drop_table("stripe_connect_accounts")
    op.drop_table("payment_subscriptions")
    op.drop_table("payment_webhook_events")
    op.drop_table("payment_checkout_tokens")
