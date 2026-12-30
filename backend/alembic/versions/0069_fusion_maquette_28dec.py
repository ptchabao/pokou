"""Fusion des chantiers de la maquette du 28 déc. 2026, nés en parallèle :
site (0063), prix du 28 déc. et Griot 2 à 6 (0064), Honam Médecin (0065),
Honam Livraison (0066), Tinda (0067), Djembé et Grocery (0068).
Aucune opération : chacun touche ses propres tables et colonnes (0066 et
0068 ajoutent chacun une colonne distincte au registre des coursiers).

Revision ID: 0069_fusion_maquette_28dec
Revises: 0063_site_inscriptions, 0064_maquette_28dec_a, 0065_honam_medecin,
    0066_honam_livraison, 0067_tinda, 0068_djembe_grocery
"""

revision = "0069_fusion_maquette_28dec"
down_revision = (
    "0063_site_inscriptions",
    "0064_maquette_28dec_a",
    "0065_honam_medecin",
    "0066_honam_livraison",
    "0067_tinda",
    "0068_djembe_grocery",
)
branch_labels = None
depends_on = None


def upgrade() -> None:
    pass


def downgrade() -> None:
    pass
