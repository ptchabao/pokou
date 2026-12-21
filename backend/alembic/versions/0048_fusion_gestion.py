"""Fusion des modules de gestion nés en parallèle : Projets (0046) et
Comptabilité (0047). Aucune opération : tables distinctes.

Revision ID: 0048_fusion_gestion
Revises: 0046_projets, 0047_comptabilite
"""

revision = "0048_fusion_gestion"
down_revision = ("0046_projets", "0047_comptabilite")
branch_labels = None
depends_on = None


def upgrade() -> None:
    pass


def downgrade() -> None:
    pass
