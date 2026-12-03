"""Évènements chiffrés dans les discussions (type EVENT et réponses
event_rsvps) ; outils des chaînes : départs datés (statistiques),
invitations d'admin et traductions en cache.

Revision ID: 0040_evenements_outils_chaines
Revises: 0039_assime_threads
"""
import sqlalchemy as sa
from alembic import op

revision = "0040_evenements_outils_chaines"
down_revision = "0039_assime_threads"
branch_labels = None
depends_on = None


def upgrade() -> None:
    # Le type énuméré n'existe que sous PostgreSQL ; SQLite stocke une chaîne.
    # ADD VALUE hors transaction : PostgreSQL refuse d'utiliser une valeur
    # ajoutée dans la transaction même qui l'a créée.
    if op.get_bind().dialect.name == "postgresql":
        with op.get_context().autocommit_block():
            op.execute("ALTER TYPE message_type ADD VALUE IF NOT EXISTS 'EVENT'")

    op.create_table(
        "event_rsvps",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("scope", sa.String(length=8), nullable=False),
        sa.Column("message_id", sa.String(length=36), nullable=False),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("encryption", sa.String(length=24), nullable=False),
        sa.Column("ciphertext", sa.Text(), nullable=False),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("message_id", "user_id", name="uq_event_rsvp"),
    )
    op.create_index("ix_event_rsvps_id", "event_rsvps", ["id"])
    op.create_index("ix_event_rsvps_message_id", "event_rsvps", ["message_id"])
    op.create_index("ix_event_rsvps_user_id", "event_rsvps", ["user_id"])

    op.create_table(
        "channel_unfollows",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("channel_id", sa.Integer(), sa.ForeignKey("channels.id", ondelete="CASCADE"), nullable=False),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("left_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_channel_unfollows_id", "channel_unfollows", ["id"])
    op.create_index("ix_channel_unfollows_channel_id", "channel_unfollows", ["channel_id"])
    op.create_index("ix_channel_unfollows_user_id", "channel_unfollows", ["user_id"])
    op.create_index("ix_channel_unfollows_left_at", "channel_unfollows", ["left_at"])

    op.create_table(
        "channel_admin_invitations",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("channel_id", sa.Integer(), sa.ForeignKey("channels.id", ondelete="CASCADE"), nullable=False),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("invited_by", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("channel_id", "user_id", name="uq_channel_admin_invitation"),
    )
    op.create_index("ix_channel_admin_invitations_id", "channel_admin_invitations", ["id"])
    op.create_index("ix_channel_admin_invitations_channel_id", "channel_admin_invitations", ["channel_id"])
    op.create_index("ix_channel_admin_invitations_user_id", "channel_admin_invitations", ["user_id"])

    op.create_table(
        "channel_post_translations",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column(
            "post_id", sa.String(length=36), sa.ForeignKey("channel_posts.id", ondelete="CASCADE"), nullable=False
        ),
        sa.Column("language", sa.String(length=8), nullable=False),
        sa.Column("text", sa.Text(), nullable=False),
        sa.Column("provider", sa.String(length=16), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("post_id", "language", name="uq_channel_post_translation"),
    )
    op.create_index("ix_channel_post_translations_id", "channel_post_translations", ["id"])
    op.create_index("ix_channel_post_translations_post_id", "channel_post_translations", ["post_id"])


def downgrade() -> None:
    # La valeur EVENT reste dans le type énuméré : PostgreSQL ne sait pas
    # retirer une valeur, et des messages peuvent la porter.
    op.drop_table("channel_post_translations")
    op.drop_table("channel_admin_invitations")
    op.drop_table("channel_unfollows")
    op.drop_table("event_rsvps")
