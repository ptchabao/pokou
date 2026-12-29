"""Honam Médecin : agenda du médecin et rendez-vous du patient (lot 2).

- `medecin_doctors` : les médecins dont un commercial a ouvert l'agenda
  (carte de l'Ordre vue sur place), horaires, abonnement (3 mois offerts).
- `medecin_doctor_pieces` : pièces versées au dossier par l'équipe.
- `medecin_appointments` : rendez-vous (réservés sur Pokou ou pris par
  téléphone), sans aucune donnée médicale ; `slot_key` unique empêche deux
  réservations du même créneau.
- `medecin_blocks` : moments bloqués et absences.
- `medecin_consents` : l'accord exprès et horodaté du patient.
- Le module `honam_medecin` (catégorie SERVICE), FERMÉ : il s'ouvre depuis
  la console (Modules).
- Donne `medecin.view` et `medecin.manage` au rôle ADMIN, et `medecin.view`
  au rôle SUPPORT, s'ils ont une ligne en base.

Revision ID: 0065_honam_medecin
Revises: 0062_mahizu_pilotage
"""
from datetime import datetime

import sqlalchemy as sa
from alembic import op

revision = "0065_honam_medecin"
down_revision = "0062_mahizu_pilotage"
branch_labels = None
depends_on = None

GRANTS = {"ADMIN": ["medecin.view", "medecin.manage"], "SUPPORT": ["medecin.view"]}
SLUG = "honam_medecin"


def upgrade() -> None:
    op.create_table(
        "medecin_doctors",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("country", sa.String(2), nullable=False),
        sa.Column("utc_offset_minutes", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("display_name", sa.String(120), nullable=False),
        sa.Column("specialty", sa.String(24), nullable=False),
        sa.Column("ordre_number", sa.String(40), nullable=False),
        sa.Column("ordre_verified_at", sa.DateTime(), nullable=False),
        sa.Column("ordre_verified_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("commercial_name", sa.String(80), nullable=False),
        sa.Column("cabinet_name", sa.String(120), nullable=True),
        sa.Column("address", sa.String(255), nullable=False),
        sa.Column("quarter", sa.String(80), nullable=True),
        sa.Column("city", sa.String(80), nullable=False),
        sa.Column("latitude", sa.Float(), nullable=True),
        sa.Column("longitude", sa.Float(), nullable=True),
        sa.Column("consultation_price", sa.Integer(), nullable=True),
        sa.Column("currency", sa.String(3), nullable=False, server_default="XOF"),
        sa.Column("status", sa.String(10), nullable=False, server_default="ACTIVE"),
        sa.Column("status_reason", sa.String(280), nullable=True),
        sa.Column("status_changed_at", sa.DateTime(), nullable=True),
        sa.Column("weekly_hours", sa.JSON(), nullable=False),
        sa.Column("slot_minutes", sa.Integer(), nullable=False, server_default="30"),
        sa.Column("booking_cutoff_minutes", sa.Integer(), nullable=False, server_default="120"),
        sa.Column("online_booking_open", sa.Boolean(), nullable=False, server_default=sa.true()),
        sa.Column("onboarded_at", sa.DateTime(), nullable=True),
        sa.Column("trial_until", sa.DateTime(), nullable=False),
        sa.Column("subscription_plan", sa.String(8), nullable=True),
        sa.Column("paid_until", sa.DateTime(), nullable=True),
        sa.Column("reminder_7d_for", sa.DateTime(), nullable=True),
        sa.Column("reminder_1d_for", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_medecin_doctors_id", "medecin_doctors", ["id"])
    op.create_index("ix_medecin_doctors_user_id", "medecin_doctors", ["user_id"], unique=True)
    op.create_index("ix_medecin_doctors_country", "medecin_doctors", ["country"])
    op.create_index("ix_medecin_doctors_specialty", "medecin_doctors", ["specialty"])
    op.create_index("ix_medecin_doctors_city", "medecin_doctors", ["city"])
    op.create_index("ix_medecin_doctors_status", "medecin_doctors", ["status"])

    op.create_table(
        "medecin_doctor_pieces",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("doctor_id", sa.Integer(), sa.ForeignKey("medecin_doctors.id", ondelete="CASCADE"), nullable=False),
        sa.Column("media_asset_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="CASCADE"), nullable=False),
        sa.Column("kind", sa.String(16), nullable=False, server_default="ORDRE_CARD"),
        sa.Column("note", sa.String(200), nullable=True),
        sa.Column("uploaded_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_medecin_doctor_pieces_id", "medecin_doctor_pieces", ["id"])
    op.create_index("ix_medecin_doctor_pieces_doctor_id", "medecin_doctor_pieces", ["doctor_id"])

    op.create_table(
        "medecin_appointments",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("doctor_id", sa.Integer(), sa.ForeignKey("medecin_doctors.id", ondelete="CASCADE"), nullable=False),
        sa.Column("source", sa.String(8), nullable=False, server_default="ONLINE"),
        sa.Column("patient_user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=True),
        sa.Column("for_relative", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("relative_name", sa.String(80), nullable=True),
        sa.Column("contact_name", sa.String(80), nullable=True),
        sa.Column("contact_phone", sa.String(32), nullable=True),
        sa.Column("starts_at", sa.DateTime(), nullable=False),
        sa.Column("ends_at", sa.DateTime(), nullable=False),
        sa.Column("status", sa.String(18), nullable=False, server_default="BOOKED"),
        sa.Column("slot_key", sa.String(48), nullable=True),
        sa.Column("first_visit", sa.Boolean(), nullable=False, server_default=sa.true()),
        sa.Column("seen_by_doctor_at", sa.DateTime(), nullable=True),
        sa.Column("moved_count", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("reminder_eve_sent_at", sa.DateTime(), nullable=True),
        sa.Column("reminder_2h_sent_at", sa.DateTime(), nullable=True),
        sa.Column("cancelled_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("slot_key", name="uq_medecin_appointment_slot"),
    )
    op.create_index("ix_medecin_appointments_id", "medecin_appointments", ["id"])
    op.create_index("ix_medecin_appointments_doctor_id", "medecin_appointments", ["doctor_id"])
    op.create_index("ix_medecin_appointments_patient_user_id", "medecin_appointments", ["patient_user_id"])
    op.create_index("ix_medecin_appointments_starts_at", "medecin_appointments", ["starts_at"])
    op.create_index("ix_medecin_appointments_status", "medecin_appointments", ["status"])

    op.create_table(
        "medecin_blocks",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("doctor_id", sa.Integer(), sa.ForeignKey("medecin_doctors.id", ondelete="CASCADE"), nullable=False),
        sa.Column("kind", sa.String(8), nullable=False, server_default="BLOCK"),
        sa.Column("starts_at", sa.DateTime(), nullable=False),
        sa.Column("ends_at", sa.DateTime(), nullable=False),
        sa.Column("label", sa.String(80), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_medecin_blocks_id", "medecin_blocks", ["id"])
    op.create_index("ix_medecin_blocks_doctor_id", "medecin_blocks", ["doctor_id"])
    op.create_index("ix_medecin_blocks_starts_at", "medecin_blocks", ["starts_at"])

    op.create_table(
        "medecin_consents",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("version", sa.String(16), nullable=False),
        sa.Column("consented_at", sa.DateTime(), nullable=False),
        sa.Column("withdrawn_at", sa.DateTime(), nullable=True),
    )
    op.create_index("ix_medecin_consents_id", "medecin_consents", ["id"])
    op.create_index("ix_medecin_consents_user_id", "medecin_consents", ["user_id"], unique=True)

    _seed_module()
    _grant(add=True)


def _seed_module() -> None:
    """La ligne du module, FERMÉE : rien n'apparaît avant que l'équipe
    l'ouvre depuis la console."""
    bind = op.get_bind()
    modules = sa.table(
        "app_modules",
        sa.column("slug", sa.String), sa.column("name", sa.String), sa.column("tagline", sa.String),
        sa.column("description", sa.Text), sa.column("icon", sa.String), sa.column("accent_color", sa.String),
        sa.column("category", sa.String), sa.column("is_enabled", sa.Boolean),
        sa.column("is_recommended", sa.Boolean), sa.column("position", sa.Integer),
        sa.column("created_at", sa.DateTime), sa.column("updated_at", sa.DateTime),
    )
    if bind.execute(sa.select(modules.c.slug).where(modules.c.slug == SLUG)).first():
        return
    now = datetime.utcnow()
    bind.execute(modules.insert().values(
        slug=SLUG, name="Honam Médecin", tagline="Rendez-vous chez le médecin, agenda du médecin",
        description="Service du lot 2 : recherche des médecins, réservation d'un créneau libre, agenda du "
                    "médecin ouvert par un commercial. Afrique seulement (pas d'Europe : HDS).",
        icon="medical_services", accent_color="#1B7F6E", category="SERVICE", is_enabled=False,
        is_recommended=False, position=900, created_at=now, updated_at=now,
    ))


def _grant(add: bool) -> None:
    import json

    bind = op.get_bind()
    if not sa.inspect(bind).has_table("admin_roles"):
        return
    roles = sa.table("admin_roles", sa.column("key", sa.String), sa.column("permissions", sa.JSON))
    for key, perms in GRANTS.items():
        row = bind.execute(sa.select(roles.c.permissions).where(roles.c.key == key)).first()
        if row is None:
            continue
        current = row[0] if isinstance(row[0], list) else json.loads(row[0] or "[]")
        new = sorted(set(current) | set(perms)) if add else [p for p in current if p not in perms]
        bind.execute(roles.update().where(roles.c.key == key).values(permissions=new))


def downgrade() -> None:
    _grant(add=False)
    op.execute(sa.text("DELETE FROM app_modules WHERE slug = 'honam_medecin'"))
    op.drop_index("ix_medecin_consents_user_id", table_name="medecin_consents")
    op.drop_index("ix_medecin_consents_id", table_name="medecin_consents")
    op.drop_table("medecin_consents")
    op.drop_index("ix_medecin_blocks_starts_at", table_name="medecin_blocks")
    op.drop_index("ix_medecin_blocks_doctor_id", table_name="medecin_blocks")
    op.drop_index("ix_medecin_blocks_id", table_name="medecin_blocks")
    op.drop_table("medecin_blocks")
    op.drop_index("ix_medecin_appointments_status", table_name="medecin_appointments")
    op.drop_index("ix_medecin_appointments_starts_at", table_name="medecin_appointments")
    op.drop_index("ix_medecin_appointments_patient_user_id", table_name="medecin_appointments")
    op.drop_index("ix_medecin_appointments_doctor_id", table_name="medecin_appointments")
    op.drop_index("ix_medecin_appointments_id", table_name="medecin_appointments")
    op.drop_table("medecin_appointments")
    op.drop_index("ix_medecin_doctor_pieces_doctor_id", table_name="medecin_doctor_pieces")
    op.drop_index("ix_medecin_doctor_pieces_id", table_name="medecin_doctor_pieces")
    op.drop_table("medecin_doctor_pieces")
    op.drop_index("ix_medecin_doctors_status", table_name="medecin_doctors")
    op.drop_index("ix_medecin_doctors_city", table_name="medecin_doctors")
    op.drop_index("ix_medecin_doctors_specialty", table_name="medecin_doctors")
    op.drop_index("ix_medecin_doctors_country", table_name="medecin_doctors")
    op.drop_index("ix_medecin_doctors_user_id", table_name="medecin_doctors")
    op.drop_index("ix_medecin_doctors_id", table_name="medecin_doctors")
    op.drop_table("medecin_doctors")
