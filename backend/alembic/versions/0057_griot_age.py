"""Griot (séries et épisodes), date de naissance et contrôle parental.

- `users.birth_date` et `users.birth_date_corrections` : l'âge se calcule
  côté serveur, la date n'est jamais renvoyée.
- `griot_series`, `griot_episodes` : les séries Pokou en vidéo.
- `parental_links`, `parental_approved_contacts`, `parental_requests`,
  `parental_alerts` : contrôle parental (13-17 ans) et compte géré par le
  parent (moins de 13 ans).
- Donne `griot.view` et `griot.manage` au rôle ADMIN s'il a une ligne en base.

Revision ID: 0057_griot_age
Revises: 0048_fusion_gestion
"""
import sqlalchemy as sa
from alembic import op

revision = "0057_griot_age"
down_revision = "0048_fusion_gestion"
branch_labels = None
depends_on = None

PERMS = ["griot.view", "griot.manage"]


def upgrade() -> None:
    with op.batch_alter_table("users") as batch:
        batch.add_column(sa.Column("birth_date", sa.Date(), nullable=True))
        batch.add_column(sa.Column("birth_date_corrections", sa.Integer(), nullable=False, server_default="0"))

    op.create_table(
        "griot_series",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("title", sa.String(80), nullable=False),
        sa.Column("description", sa.String(400), nullable=True),
        sa.Column("thumbnail_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("position", sa.Integer(), nullable=False),
        sa.Column("is_published", sa.Boolean(), nullable=False),
        sa.Column("created_by", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_griot_series_id", "griot_series", ["id"])

    op.create_table(
        "griot_episodes",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("series_id", sa.Integer(), sa.ForeignKey("griot_series.id", ondelete="CASCADE"), nullable=False),
        sa.Column("title", sa.String(120), nullable=False),
        sa.Column("description", sa.Text(), nullable=True),
        sa.Column("thumbnail_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("youtube_url", sa.String(300), nullable=True),
        sa.Column("video_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("duration_seconds", sa.Integer(), nullable=True),
        sa.Column("position", sa.Integer(), nullable=False),
        sa.Column("is_published", sa.Boolean(), nullable=False),
        sa.Column("published_at", sa.DateTime(), nullable=True),
        sa.Column("created_by", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_griot_episodes_id", "griot_episodes", ["id"])
    op.create_index("ix_griot_episodes_series_id", "griot_episodes", ["series_id"])

    op.create_table(
        "parental_links",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("child_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("parent_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=True),
        sa.Column("status", sa.String(10), nullable=False),
        sa.Column("pairing_code", sa.String(16), nullable=True),
        sa.Column("code_expires_at", sa.DateTime(), nullable=True),
        sa.Column("pin_hash", sa.String(255), nullable=True),
        sa.Column("pin_failures", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("pin_locked_until", sa.DateTime(), nullable=True),
        sa.Column("who_can_contact", sa.String(10), nullable=False, server_default="CONTACTS"),
        sa.Column("allow_groups", sa.Boolean(), nullable=False, server_default=sa.true()),
        sa.Column("show_profile", sa.Boolean(), nullable=False, server_default=sa.true()),
        sa.Column("allow_statuses", sa.Boolean(), nullable=False, server_default=sa.true()),
        sa.Column("allow_griot", sa.Boolean(), nullable=False, server_default=sa.true()),
        sa.Column("allow_baba", sa.Boolean(), nullable=False, server_default=sa.true()),
        sa.Column("confirmed_at", sa.DateTime(), nullable=True),
        sa.Column("ended_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_parental_links_id", "parental_links", ["id"])
    op.create_index("ix_parental_links_child_id", "parental_links", ["child_id"])
    op.create_index("ix_parental_links_parent_id", "parental_links", ["parent_id"])
    op.create_index("ix_parental_links_status", "parental_links", ["status"])
    op.create_index("ix_parental_links_pairing_code", "parental_links", ["pairing_code"], unique=True)

    op.create_table(
        "parental_approved_contacts",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("link_id", sa.Integer(), sa.ForeignKey("parental_links.id", ondelete="CASCADE"), nullable=False),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_parental_approved_contacts_id", "parental_approved_contacts", ["id"])
    op.create_index("ix_parental_approved_contacts_link_id", "parental_approved_contacts", ["link_id"])
    op.create_index("ix_parental_approved_contacts_user_id", "parental_approved_contacts", ["user_id"])

    op.create_table(
        "parental_requests",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("link_id", sa.Integer(), sa.ForeignKey("parental_links.id", ondelete="CASCADE"), nullable=False),
        sa.Column("other_user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("status", sa.String(10), nullable=False),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("decided_at", sa.DateTime(), nullable=True),
    )
    op.create_index("ix_parental_requests_id", "parental_requests", ["id"])
    op.create_index("ix_parental_requests_link_id", "parental_requests", ["link_id"])
    op.create_index("ix_parental_requests_status", "parental_requests", ["status"])

    op.create_table(
        "parental_alerts",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("link_id", sa.Integer(), sa.ForeignKey("parental_links.id", ondelete="CASCADE"), nullable=False),
        sa.Column("kind", sa.String(20), nullable=False),
        sa.Column("detail", sa.String(120), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_parental_alerts_id", "parental_alerts", ["id"])
    op.create_index("ix_parental_alerts_link_id", "parental_alerts", ["link_id"])
    op.create_index("ix_parental_alerts_created_at", "parental_alerts", ["created_at"])

    _grant_admin(add=True)


def _grant_admin(add: bool) -> None:
    import json

    bind = op.get_bind()
    if not sa.inspect(bind).has_table("admin_roles"):
        return
    roles = sa.table("admin_roles", sa.column("key", sa.String), sa.column("permissions", sa.JSON))
    row = bind.execute(sa.select(roles.c.permissions).where(roles.c.key == "ADMIN")).first()
    if row is None:
        return
    current = row[0] if isinstance(row[0], list) else json.loads(row[0] or "[]")
    new = sorted(set(current) | set(PERMS)) if add else [p for p in current if p not in PERMS]
    bind.execute(roles.update().where(roles.c.key == "ADMIN").values(permissions=new))


def downgrade() -> None:
    _grant_admin(add=False)
    op.drop_table("parental_alerts")
    op.drop_table("parental_requests")
    op.drop_table("parental_approved_contacts")
    op.drop_table("parental_links")
    op.drop_table("griot_episodes")
    op.drop_table("griot_series")
    with op.batch_alter_table("users") as batch:
        batch.drop_column("birth_date_corrections")
        batch.drop_column("birth_date")
