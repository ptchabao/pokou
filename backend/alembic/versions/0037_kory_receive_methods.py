"""Kory : moyen de réception d'un membre — identifiant Wero (diaspora en
France), en plus du mobile money de son numéro. Voir
models/kory.py::KoryReceiveMethod.

Revision ID: 0037_kory_receive_methods
Revises: 0036_user_test_account
"""
import sqlalchemy as sa
from alembic import op

revision = "0037_kory_receive_methods"
down_revision = "0036_user_test_account"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "kory_receive_methods",
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), primary_key=True),
        sa.Column("wero_id", sa.String(length=254), nullable=True),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )


def downgrade() -> None:
    op.drop_table("kory_receive_methods")
