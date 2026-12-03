"""Assimé : un fil de discussion par annonce et par acheteur, séparé des
discussions Pokou (tables assime_threads et assime_messages).

Revision ID: 0039_assime_threads
Revises: 0038_payment_providers
"""
import sqlalchemy as sa
from alembic import op

revision = "0039_assime_threads"
down_revision = "0038_payment_providers"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "assime_threads",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("product_id", sa.Integer(), sa.ForeignKey("marketplace_products.id", ondelete="CASCADE"), nullable=False),
        sa.Column("seller_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("buyer_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("last_message_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("product_id", "buyer_id", name="uq_assime_thread_product_buyer"),
    )
    for column in ("id", "product_id", "seller_id", "buyer_id", "last_message_at"):
        op.create_index(f"ix_assime_threads_{column}", "assime_threads", [column])
    op.create_table(
        "assime_messages",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("thread_id", sa.Integer(), sa.ForeignKey("assime_threads.id", ondelete="CASCADE"), nullable=False),
        sa.Column("sender_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("kind", sa.String(length=12), nullable=False, server_default="text"),
        sa.Column("body", sa.String(length=1000), nullable=False, server_default=""),
        sa.Column("payload", sa.JSON(), nullable=True),
        sa.Column("read_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    for column in ("id", "thread_id", "sender_id"):
        op.create_index(f"ix_assime_messages_{column}", "assime_messages", [column])


def downgrade() -> None:
    op.drop_table("assime_messages")
    op.drop_table("assime_threads")
