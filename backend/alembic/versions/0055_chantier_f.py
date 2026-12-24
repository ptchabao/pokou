"""Chantier F : permis du coursier (A moto, B voiture), courses laissées
passer, report du crédit Win Pokou.

Revision ID: 0055_chantier_f
Revises: 0048_fusion_gestion
"""
import sqlalchemy as sa
from alembic import op

revision = "0055_chantier_f"
down_revision = "0048_fusion_gestion"
branch_labels = None
depends_on = None


def upgrade() -> None:
    with op.batch_alter_table("honam_couriers") as batch:
        batch.add_column(sa.Column("licence_class", sa.String(1), nullable=True))
        batch.add_column(sa.Column("licence_media_id", sa.Integer(), nullable=True))
        batch.add_column(sa.Column("declined_rides", sa.Integer(), nullable=False, server_default="0"))
        batch.add_column(sa.Column("credit_carried_until", sa.DateTime(), nullable=True))


def downgrade() -> None:
    with op.batch_alter_table("honam_couriers") as batch:
        batch.drop_column("credit_carried_until")
        batch.drop_column("declined_rides")
        batch.drop_column("licence_media_id")
        batch.drop_column("licence_class")
