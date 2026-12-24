"""Fusion des chantiers de la maquette du 21 déc. 2026, nés en parallèle :
dossier à reprendre (0049), discussions (0051), Pokou certifié (0053),
Kory (0054), Honam (0055), Assimé (0056), Griot et âge (0057).
Aucune opération : chacun touche ses propres tables et colonnes.

Revision ID: 0058_fusion_maquette_21dec
Revises: 0049_dossier_a_reprendre, 0051_chantier_b, 0053_chantier_d,
    0054_chantier_e, 0055_chantier_f, 0056_chantier_h, 0057_griot_age
"""

revision = "0058_fusion_maquette_21dec"
down_revision = (
    "0049_dossier_a_reprendre",
    "0051_chantier_b",
    "0053_chantier_d",
    "0054_chantier_e",
    "0055_chantier_f",
    "0056_chantier_h",
    "0057_griot_age",
)
branch_labels = None
depends_on = None


def upgrade() -> None:
    pass


def downgrade() -> None:
    pass
