"""Chantier B (messagerie) : sonnerie coupée pour les appels d'inconnus.

Revision ID: 0051_chantier_b
Revises: 0048_fusion_gestion
"""
import sqlalchemy as sa
from alembic import op

revision = "0051_chantier_b"
down_revision = "0048_fusion_gestion"
branch_labels = None
depends_on = None


def upgrade() -> None:
    with op.batch_alter_table("call_participants") as batch:
        batch.add_column(
            sa.Column("silenced", sa.Boolean(), nullable=False, server_default=sa.false())
        )


def downgrade() -> None:
    with op.batch_alter_table("call_participants") as batch:
        batch.drop_column("silenced")
