"""Fan-out de la messagerie hors requête : table d'idempotence du consommateur.

Revision ID: 0044_fanout_messagerie
Revises: 0041_communautes_maquette
"""
import sqlalchemy as sa
from alembic import op

revision = "0044_fanout_messagerie"
down_revision = "0041_communautes_maquette"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "processed_events",
        sa.Column("event_id", sa.String(length=64), primary_key=True),
        sa.Column("consumer", sa.String(length=80), primary_key=True),
        sa.Column("processed_at", sa.DateTime(), nullable=False),
    )


def downgrade() -> None:
    op.drop_table("processed_events")
