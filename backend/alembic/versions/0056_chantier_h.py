"""Assimé : un rappel d'expiration par échéance (ASM-10) et au plus une
notification par jour pour une alerte (ASM-13).

Revision ID: 0056_chantier_h
Revises: 0048_fusion_gestion
"""
import sqlalchemy as sa
from alembic import op

revision = "0056_chantier_h"
down_revision = "0048_fusion_gestion"
branch_labels = None
depends_on = None


def upgrade() -> None:
    with op.batch_alter_table("marketplace_products") as batch:
        batch.add_column(sa.Column("expiry_reminded_for", sa.DateTime(), nullable=True))
    with op.batch_alter_table("marketplace_alerts") as batch:
        batch.add_column(sa.Column("last_notified_at", sa.DateTime(), nullable=True))


def downgrade() -> None:
    with op.batch_alter_table("marketplace_alerts") as batch:
        batch.drop_column("last_notified_at")
    with op.batch_alter_table("marketplace_products") as batch:
        batch.drop_column("expiry_reminded_for")
