"""Pilotage Mahizu : alertes reçues et registre des lignes envoyées.

- `mahizu_signals` : une ligne par alerte Mahizu (webhook signé ou
  relecture), `mahizu_id` unique (idempotence), traitée le / par.
- `mahizu_pilotage_rows` : les lignes d'indicateurs déjà remises à chaque
  source Mahizu (rattrapage sans doublon, nombre de lignes par source,
  historique des valeurs qui ne se recalculent pas).
- Donne `pilotage.view` et `pilotage.manage` au rôle ADMIN s'il a une ligne
  en base (sinon, les valeurs par défaut de core/permissions.py
  s'appliquent déjà).

Revision ID: 0062_mahizu_pilotage
Revises: 0061_otp_journal
"""
import sqlalchemy as sa
from alembic import op

revision = "0062_mahizu_pilotage"
down_revision = "0061_otp_journal"
branch_labels = None
depends_on = None

PERMS = ["pilotage.view", "pilotage.manage"]
ROLES = ["ADMIN"]


def upgrade() -> None:
    op.create_table(
        "mahizu_signals",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("mahizu_id", sa.String(64), nullable=False),
        sa.Column("severity", sa.String(16), nullable=False, server_default="LOW"),
        sa.Column("signal_type", sa.String(64), nullable=True),
        sa.Column("title", sa.String(255), nullable=False, server_default=""),
        sa.Column("description", sa.Text(), nullable=True),
        sa.Column("datasource_id", sa.String(64), nullable=True),
        sa.Column("monitor_id", sa.String(64), nullable=True),
        sa.Column("mahizu_status", sa.String(16), nullable=True),
        sa.Column("confidence", sa.Float(), nullable=True),
        sa.Column("mahizu_created_at", sa.DateTime(), nullable=True),
        sa.Column("received_via", sa.String(16), nullable=False, server_default="webhook"),
        sa.Column("received_at", sa.DateTime(), nullable=False),
        sa.Column("notified_at", sa.DateTime(), nullable=True),
        sa.Column("handled_at", sa.DateTime(), nullable=True),
        sa.Column("handled_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("handled_note", sa.String(500), nullable=True),
        sa.Column("payload", sa.JSON(), nullable=True),
    )
    op.create_index("ix_mahizu_signals_id", "mahizu_signals", ["id"])
    op.create_index("ix_mahizu_signals_mahizu_id", "mahizu_signals", ["mahizu_id"], unique=True)
    op.create_index("ix_mahizu_signals_severity", "mahizu_signals", ["severity"])
    op.create_index("ix_mahizu_signals_datasource_id", "mahizu_signals", ["datasource_id"])
    op.create_index("ix_mahizu_signals_monitor_id", "mahizu_signals", ["monitor_id"])
    op.create_index("ix_mahizu_signals_received_at", "mahizu_signals", ["received_at"])
    op.create_index("ix_mahizu_signals_handled_at", "mahizu_signals", ["handled_at"])

    op.create_table(
        "mahizu_pilotage_rows",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("source_key", sa.String(32), nullable=False),
        sa.Column("datasource_id", sa.String(64), nullable=False),
        sa.Column("row_id", sa.String(80), nullable=False),
        sa.Column("period_start", sa.DateTime(), nullable=False),
        sa.Column("outcome", sa.String(12), nullable=False, server_default="sent"),
        sa.Column("row_values", sa.JSON(), nullable=True),
        sa.Column("sent_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("datasource_id", "row_id", name="uq_mahizu_pilotage_row"),
    )
    op.create_index("ix_mahizu_pilotage_rows_id", "mahizu_pilotage_rows", ["id"])
    op.create_index("ix_mahizu_pilotage_rows_source_key", "mahizu_pilotage_rows", ["source_key"])
    op.create_index("ix_mahizu_pilotage_rows_datasource_id", "mahizu_pilotage_rows", ["datasource_id"])
    op.create_index("ix_mahizu_pilotage_rows_period_start", "mahizu_pilotage_rows", ["period_start"])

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
    op.drop_index("ix_mahizu_pilotage_rows_period_start", table_name="mahizu_pilotage_rows")
    op.drop_index("ix_mahizu_pilotage_rows_datasource_id", table_name="mahizu_pilotage_rows")
    op.drop_index("ix_mahizu_pilotage_rows_source_key", table_name="mahizu_pilotage_rows")
    op.drop_index("ix_mahizu_pilotage_rows_id", table_name="mahizu_pilotage_rows")
    op.drop_table("mahizu_pilotage_rows")
    op.drop_index("ix_mahizu_signals_handled_at", table_name="mahizu_signals")
    op.drop_index("ix_mahizu_signals_received_at", table_name="mahizu_signals")
    op.drop_index("ix_mahizu_signals_monitor_id", table_name="mahizu_signals")
    op.drop_index("ix_mahizu_signals_datasource_id", table_name="mahizu_signals")
    op.drop_index("ix_mahizu_signals_severity", table_name="mahizu_signals")
    op.drop_index("ix_mahizu_signals_mahizu_id", table_name="mahizu_signals")
    op.drop_index("ix_mahizu_signals_id", table_name="mahizu_signals")
    op.drop_table("mahizu_signals")
