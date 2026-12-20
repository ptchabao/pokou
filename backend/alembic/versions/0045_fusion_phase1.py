"""Fusion des trois branches nées en parallèle pour la phase 1 de la
messagerie (20 déc. 2026) : 0042 (index, BIGINT de sync_events), 0043
(accusés de groupe) et 0044 (évènements traités par le fan-out). Aucune
opération : elles touchent des tables distinctes.

Revision ID: 0045_fusion_phase1
Revises: 0042_messagerie_echelle, 0043_accuses_groupe, 0044_fanout_messagerie
"""

revision = "0045_fusion_phase1"
down_revision = (
    "0042_messagerie_echelle",
    "0043_accuses_groupe",
    "0044_fanout_messagerie",
)
branch_labels = None
depends_on = None


def upgrade() -> None:
    pass


def downgrade() -> None:
    pass
