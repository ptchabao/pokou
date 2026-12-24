"""Chantier E (Kory) : comptes de réception par zone, avec relais facultatif
(maquette du 21 déc. 2026, Kory 6 et 2b).

Revision ID: 0054_chantier_e
Revises: 0048_fusion_gestion
"""
import sqlalchemy as sa
from alembic import op

revision = "0054_chantier_e"
down_revision = "0048_fusion_gestion"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "kory_reception_accounts",
        sa.Column("id", sa.Integer(), nullable=False),
        sa.Column("pot_id", sa.Integer(), nullable=False),
        sa.Column("zone", sa.String(length=12), nullable=False),
        sa.Column("method", sa.String(length=6), nullable=False),
        sa.Column("identifier", sa.String(length=254), nullable=False),
        sa.Column("holder_user_id", sa.Integer(), nullable=False),
        sa.Column("is_relay", sa.Boolean(), nullable=False),
        sa.Column("status", sa.String(length=9), nullable=False),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.ForeignKeyConstraint(["holder_user_id"], ["users.id"], ondelete="CASCADE"),
        sa.ForeignKeyConstraint(["pot_id"], ["kory_pots.id"], ondelete="CASCADE"),
        sa.PrimaryKeyConstraint("id"),
    )
    with op.batch_alter_table("kory_reception_accounts", schema=None) as batch_op:
        batch_op.create_index(batch_op.f("ix_kory_reception_accounts_id"), ["id"], unique=False)
        batch_op.create_index(batch_op.f("ix_kory_reception_accounts_pot_id"), ["pot_id"], unique=False)


def downgrade() -> None:
    with op.batch_alter_table("kory_reception_accounts", schema=None) as batch_op:
        batch_op.drop_index(batch_op.f("ix_kory_reception_accounts_pot_id"))
        batch_op.drop_index(batch_op.f("ix_kory_reception_accounts_id"))
    op.drop_table("kory_reception_accounts")
