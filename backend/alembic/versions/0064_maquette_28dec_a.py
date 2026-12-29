"""Chantier 28A : Griot, évolutions 2 à 6 (maquette du 28 déc.).

- `griot_series.category` : la catégorie, filtre de l'accueil Griot ;
- `griot_episodes.language`, `keywords`, `views_count` : filtres, recherche
  et tri « Plus regardés » ;
- `griot_progress` : reprise de la lecture et « Vu », par personne ;
- `griot_list_items` : « Ma liste », par personne.

L'interrupteur `griot_v2` est un réglage système (allumé par défaut, sans
ligne en base) : rien à créer ici.

Revision ID: 0064_maquette_28dec_a
Revises: 0062_mahizu_pilotage
"""
import sqlalchemy as sa
from alembic import op

revision = "0064_maquette_28dec_a"
down_revision = "0062_mahizu_pilotage"
branch_labels = None
depends_on = None


def upgrade() -> None:
    with op.batch_alter_table("griot_series") as batch:
        batch.add_column(sa.Column("category", sa.String(60), nullable=True))
    with op.batch_alter_table("griot_episodes") as batch:
        batch.add_column(sa.Column("language", sa.String(40), nullable=True))
        batch.add_column(sa.Column("keywords", sa.String(300), nullable=True))
        batch.add_column(sa.Column("views_count", sa.Integer(), nullable=False, server_default="0"))

    op.create_table(
        "griot_progress",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("episode_id", sa.Integer(), sa.ForeignKey("griot_episodes.id", ondelete="CASCADE"), nullable=False),
        sa.Column("position_seconds", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("completed", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("user_id", "episode_id", name="uq_griot_progress_user_episode"),
    )
    op.create_index("ix_griot_progress_user_id", "griot_progress", ["user_id"])
    op.create_index("ix_griot_progress_episode_id", "griot_progress", ["episode_id"])

    op.create_table(
        "griot_list_items",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("episode_id", sa.Integer(), sa.ForeignKey("griot_episodes.id", ondelete="CASCADE"), nullable=False),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("user_id", "episode_id", name="uq_griot_list_user_episode"),
    )
    op.create_index("ix_griot_list_items_user_id", "griot_list_items", ["user_id"])
    op.create_index("ix_griot_list_items_episode_id", "griot_list_items", ["episode_id"])


def downgrade() -> None:
    op.drop_index("ix_griot_list_items_episode_id", table_name="griot_list_items")
    op.drop_index("ix_griot_list_items_user_id", table_name="griot_list_items")
    op.drop_table("griot_list_items")
    op.drop_index("ix_griot_progress_episode_id", table_name="griot_progress")
    op.drop_index("ix_griot_progress_user_id", table_name="griot_progress")
    op.drop_table("griot_progress")
    with op.batch_alter_table("griot_episodes") as batch:
        batch.drop_column("views_count")
        batch.drop_column("keywords")
        batch.drop_column("language")
    with op.batch_alter_table("griot_series") as batch:
        batch.drop_column("category")
