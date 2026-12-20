"""Accusés de remise et de lecture en groupe : un filigrane par membre.

Revision ID: 0043_accuses_groupe
Revises: 0041_communautes_maquette
"""
import sqlalchemy as sa
from alembic import op

revision = "0043_accuses_groupe"
down_revision = "0041_communautes_maquette"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "group_receipt_states",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("group_id", sa.Integer(), sa.ForeignKey("groups.id", ondelete="CASCADE"), nullable=False),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("delivered_through", sa.DateTime(), nullable=True),
        sa.Column("delivered_at", sa.DateTime(), nullable=True),
        sa.Column("read_through", sa.DateTime(), nullable=True),
        sa.Column("read_at", sa.DateTime(), nullable=True),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("group_id", "user_id", name="uq_group_receipt_state"),
    )
    op.create_index("ix_group_receipt_states_id", "group_receipt_states", ["id"])
    op.create_index("ix_group_receipt_states_group_id", "group_receipt_states", ["group_id"])
    op.create_index("ix_group_receipt_states_user_id", "group_receipt_states", ["user_id"])


def downgrade() -> None:
    op.drop_index("ix_group_receipt_states_user_id", table_name="group_receipt_states")
    op.drop_index("ix_group_receipt_states_group_id", table_name="group_receipt_states")
    op.drop_index("ix_group_receipt_states_id", table_name="group_receipt_states")
    op.drop_table("group_receipt_states")
