"""Journal durable des demandes de code de connexion.

- `otp_request_log` : une ligne par demande de code (acceptée ou refusée),
  avec le canal demandé et le canal réellement emprunté, l'identifiant
  Twilio, l'issue et la date de vérification. Jamais le code. Conservé
  90 jours (purge planifiée).
- Reprise de l'historique : les lignes `phone_otps` des 90 derniers jours
  (cette table n'a jamais été purgée) deviennent des lignes `backfilled` —
  date, numéro, consommé ou non, Verify ou code Pokou. Le canal exact et
  les refus d'avant le journal sont inconnus.
- Donne `otp.view` et `otp.manage` aux rôles ADMIN et SUPPORT s'ils ont une
  ligne en base (sinon, les valeurs par défaut de core/permissions.py
  s'appliquent déjà).

Revision ID: 0061_otp_journal
Revises: 0059_statuts_reenveloppe
"""
from datetime import datetime, timedelta

import sqlalchemy as sa
from alembic import op

revision = "0061_otp_journal"
down_revision = "0059_statuts_reenveloppe"
branch_labels = None
depends_on = None

PERMS = ["otp.view", "otp.manage"]
ROLES = ["ADMIN", "SUPPORT"]
RETENTION_DAYS = 90
#: Les marques de otp_service / otp_journal (pas des empreintes).
VERIFY_MARKER = "twilio-verify"


def upgrade() -> None:
    op.create_table(
        "otp_request_log",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("phone", sa.String(32), nullable=False),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("country", sa.String(2), nullable=True),
        sa.Column("purpose", sa.String(20), nullable=False, server_default="login"),
        sa.Column("requested_channel", sa.String(16), nullable=True),
        sa.Column("channel_used", sa.String(24), nullable=False),
        sa.Column("refusal_reason", sa.String(24), nullable=True),
        sa.Column("provider_sid", sa.String(64), nullable=True),
        sa.Column("send_ok", sa.Boolean(), nullable=True),
        sa.Column("error", sa.String(255), nullable=True),
        sa.Column("ip", sa.String(64), nullable=True),
        sa.Column("user_agent", sa.String(200), nullable=True),
        sa.Column("client_kind", sa.String(8), nullable=True),
        sa.Column("outcome", sa.String(16), nullable=False, server_default="pending"),
        sa.Column("wrong_attempts", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("last_attempt_at", sa.DateTime(), nullable=True),
        sa.Column("verified_at", sa.DateTime(), nullable=True),
        sa.Column("expires_at", sa.DateTime(), nullable=True),
        sa.Column("phone_otp_id", sa.Integer(), nullable=True),
        sa.Column("backfilled", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_otp_request_log_id", "otp_request_log", ["id"])
    op.create_index("ix_otp_request_log_phone", "otp_request_log", ["phone"])
    op.create_index("ix_otp_request_log_user_id", "otp_request_log", ["user_id"])
    op.create_index("ix_otp_request_log_country", "otp_request_log", ["country"])
    op.create_index("ix_otp_request_log_phone_otp_id", "otp_request_log", ["phone_otp_id"])
    op.create_index("ix_otp_request_log_created_at", "otp_request_log", ["created_at"])

    _backfill()
    _grant(add=True)


def _country(phone):
    try:
        import phonenumbers

        code = phonenumbers.region_code_for_number(phonenumbers.parse(phone, None))
        return code if code and code != "ZZ" else None
    except Exception:  # noqa: BLE001
        return None


def _backfill() -> None:
    """Reprend les codes des 90 derniers jours depuis `phone_otps` : date,
    numéro, consommé ou non. Seule la marque Verify est lue dans
    `code_hash` — jamais l'empreinte elle-même, qui n'est pas recopiée."""
    bind = op.get_bind()
    now = datetime.utcnow()
    cutoff = now - timedelta(days=RETENTION_DAYS)
    otps = sa.table(
        "phone_otps",
        sa.column("id", sa.Integer), sa.column("phone", sa.String), sa.column("code_hash", sa.String),
        sa.column("attempts", sa.Integer), sa.column("expires_at", sa.DateTime),
        sa.column("consumed_at", sa.DateTime), sa.column("created_at", sa.DateTime),
    )
    users = sa.table("users", sa.column("id", sa.Integer), sa.column("phone", sa.String))
    log = sa.table(
        "otp_request_log",
        sa.column("phone", sa.String), sa.column("user_id", sa.Integer), sa.column("country", sa.String),
        sa.column("purpose", sa.String), sa.column("channel_used", sa.String), sa.column("outcome", sa.String),
        sa.column("wrong_attempts", sa.Integer), sa.column("verified_at", sa.DateTime),
        sa.column("expires_at", sa.DateTime), sa.column("phone_otp_id", sa.Integer),
        sa.column("backfilled", sa.Boolean), sa.column("created_at", sa.DateTime),
    )
    rows = bind.execute(
        sa.select(
            otps.c.id, otps.c.phone, (otps.c.code_hash == VERIFY_MARKER).label("verify"),
            otps.c.attempts, otps.c.expires_at, otps.c.consumed_at, otps.c.created_at,
        ).where(otps.c.created_at >= cutoff).order_by(otps.c.id)
    ).fetchall()
    if not rows:
        return
    phones = sorted({r.phone for r in rows})
    owners = {}
    for i in range(0, len(phones), 500):
        for uid, phone in bind.execute(
            sa.select(users.c.id, users.c.phone).where(users.c.phone.in_(phones[i:i + 500]))
        ).fetchall():
            owners[phone] = uid
    countries = {p: _country(p) for p in phones}
    batch = []
    for r in rows:
        batch.append({
            "phone": r.phone,
            "user_id": owners.get(r.phone),
            "country": countries.get(r.phone),
            # D'où venait la demande (connexion, changement de numéro…) :
            # inconnu avant le journal.
            "purpose": "unknown",
            "channel_used": "verify" if r.verify else "pokou",
            # Consommé : un code a été accepté (on ne sait plus lequel, quand
            # plusieurs étaient en attente). Sinon, l'expiration se lit.
            "outcome": "verified" if r.consumed_at else ("wrong_code" if (r.attempts or 0) > 0 else "pending"),
            "wrong_attempts": r.attempts or 0,
            "verified_at": r.consumed_at,
            "expires_at": r.expires_at,
            "phone_otp_id": r.id,
            "backfilled": True,
            "created_at": r.created_at,
        })
        if len(batch) >= 1000:
            op.bulk_insert(log, batch)
            batch = []
    if batch:
        op.bulk_insert(log, batch)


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
    op.drop_index("ix_otp_request_log_created_at", table_name="otp_request_log")
    op.drop_index("ix_otp_request_log_phone_otp_id", table_name="otp_request_log")
    op.drop_index("ix_otp_request_log_country", table_name="otp_request_log")
    op.drop_index("ix_otp_request_log_user_id", table_name="otp_request_log")
    op.drop_index("ix_otp_request_log_phone", table_name="otp_request_log")
    op.drop_index("ix_otp_request_log_id", table_name="otp_request_log")
    op.drop_table("otp_request_log")
