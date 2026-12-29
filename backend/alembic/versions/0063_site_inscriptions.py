"""Inscriptions du site pokou.app (« Me prévenir de la sortie », pharmacies, coursiers).

- `site_inscriptions` : adresse e-mail (minuscules), source du formulaire
  (accueil, bandeau, pharmacie, coursier) et date ; une seule ligne par
  adresse et par source. Aucune adresse IP ni autre donnée.

Revision ID: 0063_site_inscriptions
Revises: 0062_mahizu_pilotage
"""
import sqlalchemy as sa
from alembic import op

revision = "0063_site_inscriptions"
down_revision = "0062_mahizu_pilotage"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "site_inscriptions",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("email", sa.String(254), nullable=False),
        sa.Column("source", sa.String(32), nullable=False),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("email", "source", name="uq_site_inscription_email_source"),
    )
    op.create_index("ix_site_inscriptions_id", "site_inscriptions", ["id"])
    op.create_index("ix_site_inscriptions_email", "site_inscriptions", ["email"])
    op.create_index("ix_site_inscriptions_source", "site_inscriptions", ["source"])
    op.create_index("ix_site_inscriptions_created_at", "site_inscriptions", ["created_at"])


def downgrade() -> None:
    op.drop_index("ix_site_inscriptions_created_at", table_name="site_inscriptions")
    op.drop_index("ix_site_inscriptions_source", table_name="site_inscriptions")
    op.drop_index("ix_site_inscriptions_email", table_name="site_inscriptions")
    op.drop_index("ix_site_inscriptions_id", table_name="site_inscriptions")
    op.drop_table("site_inscriptions")
