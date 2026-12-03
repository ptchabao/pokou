"""Compte de test par utilisateur : ses paiements sont simulés.

Le compte de démonstration des stores en est un d'office.

Revision ID: 0036_user_test_account
Revises: 0035_statuts_cle_symetrique
"""
import sqlalchemy as sa
from alembic import op

revision = "0036_user_test_account"
down_revision = "0035_statuts_cle_symetrique"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.add_column(
        "users",
        sa.Column("is_test_account", sa.Boolean(), nullable=False, server_default=sa.false()),
    )
    # Le relecteur Apple / Google doit pouvoir aller au bout d'un parcours
    # payant sans débit réel.
    op.execute("UPDATE users SET is_test_account = TRUE WHERE is_store_review_account = TRUE")


def downgrade() -> None:
    op.drop_column("users", "is_test_account")
