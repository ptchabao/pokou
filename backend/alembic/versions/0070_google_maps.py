"""Google Maps : cartes, itinéraires et lieux des courses.

- `maps_usage` : le nombre d'appels Routes et Places du jour, par compte et
  au total (plafonds réglés dans la console). Aucune coordonnée gardée.
- Donne `maps.manage` (page « Google Maps » de la console) au rôle ADMIN
  s'il a une ligne en base.
Les clés et réglages vivent dans `system_settings` (aucune colonne).

Revision ID: 0070_google_maps
Revises: 0069_fusion_maquette_28dec
"""
import sqlalchemy as sa
from alembic import op

revision = "0070_google_maps"
down_revision = "0069_fusion_maquette_28dec"
branch_labels = None
depends_on = None

PERMS = ["maps.manage"]
ROLES = ["ADMIN"]


def upgrade() -> None:
    op.create_table(
        "maps_usage",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("day", sa.Date(), nullable=False),
        sa.Column("user_id", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("kind", sa.String(length=16), nullable=False),
        sa.Column("count", sa.Integer(), nullable=False, server_default="0"),
        sa.UniqueConstraint("day", "user_id", "kind", name="uq_maps_usage_day_user_kind"),
    )
    op.create_index("ix_maps_usage_id", "maps_usage", ["id"])
    op.create_index("ix_maps_usage_day", "maps_usage", ["day"])
    _grant(add=True)


def _grant(add: bool) -> None:
    import json

    bind = op.get_bind()
    if not sa.inspect(bind).has_table("admin_roles"):
        return
    roles = sa.table("admin_roles", sa.column("key", sa.String), sa.column("permissions", sa.JSON))
    for key in ROLES:
        row = bind.execute(sa.select(roles.c.permissions).where(roles.c.key == key)).first()
        if row is None:
            continue
        current = row[0] if isinstance(row[0], list) else json.loads(row[0] or "[]")
        new = sorted(set(current) | set(PERMS)) if add else [p for p in current if p not in PERMS]
        bind.execute(roles.update().where(roles.c.key == key).values(permissions=new))


def downgrade() -> None:
    _grant(add=False)
    bind = op.get_bind()
    settings = sa.table("system_settings", sa.column("key", sa.String))
    bind.execute(settings.delete().where(settings.c.key.like("google_maps_%")))
    op.drop_index("ix_maps_usage_day", table_name="maps_usage")
    op.drop_index("ix_maps_usage_id", table_name="maps_usage")
    op.drop_table("maps_usage")
