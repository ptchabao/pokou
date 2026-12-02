"""Statuts : contenu chiffré une fois avec une clé par statut (sk1), et
extrait musical joint à un statut photo.

Revision ID: 0035_statuts_cle_symetrique
Revises: 0034_admin_roles
"""
import sqlalchemy as sa
from alembic import op

revision = "0035_statuts_cle_symetrique"
down_revision = "0034_admin_roles"
branch_labels = None
depends_on = None


def upgrade() -> None:
    # Colonnes nulles : les statuts de l'ancien format (cliquet) restent
    # lisibles par l'ancien chemin jusqu'à leur expiration (24 h).
    with op.batch_alter_table("statuses") as batch:
        batch.add_column(sa.Column("encrypted_body", sa.JSON(), nullable=True))
        batch.add_column(sa.Column("audio_asset_id", sa.Integer(), nullable=True))
        batch.create_foreign_key(
            "fk_statuses_audio_asset_id", "media_assets", ["audio_asset_id"], ["id"]
        )


def downgrade() -> None:
    with op.batch_alter_table("statuses") as batch:
        batch.drop_constraint("fk_statuses_audio_asset_id", type_="foreignkey")
        batch.drop_column("audio_asset_id")
        batch.drop_column("encrypted_body")
