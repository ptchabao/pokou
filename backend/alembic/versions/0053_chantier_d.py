"""Pokou certifié : pièce d'identité, nom vérifié ou pseudo, pause volontaire,
mémoire des rappels envoyés, transaction App Store d'origine.

Revision ID: 0053_chantier_d
Revises: 0048_fusion_gestion
"""
import sqlalchemy as sa
from alembic import op

revision = "0053_chantier_d"
down_revision = "0048_fusion_gestion"
branch_labels = None
depends_on = None


def upgrade() -> None:
    with op.batch_alter_table("certified_subscriptions") as batch:
        batch.add_column(sa.Column("reminders_sent", sa.JSON(), nullable=True))
        batch.add_column(sa.Column("held_at", sa.DateTime(), nullable=True))
        batch.add_column(sa.Column("app_store_original_transaction_id", sa.String(length=64), nullable=True))
        batch.create_index("ix_certified_subscriptions_app_store_original_transaction_id", ["app_store_original_transaction_id"])
    with op.batch_alter_table("users") as batch:
        batch.add_column(sa.Column("verified_name", sa.String(length=160), nullable=True))
        batch.add_column(sa.Column("badge_display", sa.String(length=8), nullable=False, server_default="NAME"))
    op.create_table(
        "certified_identities",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("document_type", sa.String(length=12), nullable=False),
        sa.Column("front_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("back_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("name_read", sa.String(length=160), nullable=False),
        sa.Column("consent_at", sa.DateTime(), nullable=False),
        sa.Column("status", sa.String(length=10), nullable=False),
        sa.Column("review_note", sa.String(length=500), nullable=True),
        sa.Column("submitted_at", sa.DateTime(), nullable=False),
        sa.Column("review_due_at", sa.DateTime(), nullable=False),
        sa.Column("reviewed_at", sa.DateTime(), nullable=True),
        sa.Column("reviewer_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("documents_purged_at", sa.DateTime(), nullable=True),
    )
    op.create_index("ix_certified_identities_user_id", "certified_identities", ["user_id"], unique=True)
    op.create_index("ix_certified_identities_status", "certified_identities", ["status"])


def downgrade() -> None:
    op.drop_index("ix_certified_identities_status", table_name="certified_identities")
    op.drop_index("ix_certified_identities_user_id", table_name="certified_identities")
    op.drop_table("certified_identities")
    with op.batch_alter_table("users") as batch:
        batch.drop_column("badge_display")
        batch.drop_column("verified_name")
    with op.batch_alter_table("certified_subscriptions") as batch:
        batch.drop_index("ix_certified_subscriptions_app_store_original_transaction_id")
        batch.drop_column("app_store_original_transaction_id")
        batch.drop_column("held_at")
        batch.drop_column("reminders_sent")
