"""Tinda (lot 2) : envoi de colis vers le pays, transporteurs et voyageurs.

- Tables `tinda_*` : transporteurs Tinda Pro, badges Voyageur (billet),
  offres (départs et kilos), colis et leurs étapes, versements à exécuter
  depuis la console (séquestre), incidents, dossiers des voyageurs
  (avertissement, suspension), alertes de trajet.
- Modules `tinda` et `tinda_pro` (catégorie SERVICE) créés ÉTEINTS : rien
  n'apparaît dans l'appli tant que l'équipe ne les ouvre pas (console ›
  Modules ou console › Tinda).
- Donne `tinda.view` et `tinda.manage` au rôle ADMIN, `tinda.view` aux rôles
  SUPPORT et VIEWER, s'ils ont une ligne en base (sinon, les valeurs par
  défaut de core/permissions.py s'appliquent déjà).

Revision ID: 0067_tinda
Revises: 0062_mahizu_pilotage
"""
from datetime import datetime

import sqlalchemy as sa
from alembic import op

revision = "0067_tinda"
down_revision = "0062_mahizu_pilotage"
branch_labels = None
depends_on = None

GRANTS = {"ADMIN": ["tinda.view", "tinda.manage"], "SUPPORT": ["tinda.view"], "VIEWER": ["tinda.view"]}
MODULES = [
    {
        "slug": "tinda", "name": "Tinda", "tagline": "Envoyer un colis au pays, avec un transporteur ou un voyageur",
        "description": "Transporteurs Tinda Pro et voyageurs avec le badge Pokou certifié Voyageur. Colis ouvert, "
                       "pesé et photographié à la remise ; paiement gardé jusqu'à la remise.",
        "icon": "flight", "accent_color": "#13636E", "position": 900,
    },
    {
        "slug": "tinda_pro", "name": "Tinda Pro", "tagline": "L'espace des transporteurs ouverts par un commercial",
        "description": "Départs, réservations, pesée au dépôt et statut en un geste, pour les sociétés de transport "
                       "ouvertes par un commercial Pokou.",
        "icon": "local_shipping", "accent_color": "#13636E", "position": 901,
    },
]


def upgrade() -> None:
    _create_tables()
    _seed_modules()
    _grant(add=True)


def downgrade() -> None:
    _grant(add=False)
    bind = op.get_bind()
    modules = sa.table("app_modules", sa.column("slug", sa.String))
    bind.execute(modules.delete().where(modules.c.slug.in_([m["slug"] for m in MODULES])))
    _drop_tables()


def _seed_modules() -> None:
    bind = op.get_bind()
    modules = sa.table(
        "app_modules",
        sa.column("slug", sa.String), sa.column("name", sa.String), sa.column("tagline", sa.String),
        sa.column("description", sa.Text), sa.column("icon", sa.String), sa.column("accent_color", sa.String),
        sa.column("category", sa.String), sa.column("is_enabled", sa.Boolean), sa.column("is_recommended", sa.Boolean),
        sa.column("position", sa.Integer), sa.column("created_at", sa.DateTime), sa.column("updated_at", sa.DateTime),
    )
    now = datetime.utcnow()
    for module in MODULES:
        exists = bind.execute(sa.select(modules.c.slug).where(modules.c.slug == module["slug"])).first()
        if exists:
            continue
        bind.execute(modules.insert().values(
            **module, category="SERVICE", is_enabled=False, is_recommended=False, created_at=now, updated_at=now,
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


def _create_tables() -> None:
    op.create_table(
        "tinda_carriers",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("company_name", sa.String(160), nullable=False),
        sa.Column("documents_note", sa.String(300), nullable=True),
        sa.Column("sales_rep_name", sa.String(80), nullable=True),
        sa.Column("lines", sa.JSON(), nullable=True),
        sa.Column("deposit_point", sa.String(200), nullable=True),
        sa.Column("arrival_agency", sa.String(200), nullable=True),
        sa.Column("status", sa.String(20), nullable=False, server_default="PENDING_OPENING"),
        sa.Column("country", sa.String(2), nullable=True),
        sa.Column("trial_until", sa.DateTime(), nullable=True),
        sa.Column("paid_until", sa.DateTime(), nullable=True),
        sa.Column("activated_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("activated_at", sa.DateTime(), nullable=True),
        sa.Column("opened_at", sa.DateTime(), nullable=True),
        sa.Column("suspended_reason", sa.String(300), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_tinda_carriers_id", "tinda_carriers", ["id"])
    op.create_index("ix_tinda_carriers_user_id", "tinda_carriers", ["user_id"], unique=True)
    op.create_index("ix_tinda_carriers_status", "tinda_carriers", ["status"])
    op.create_table(
        "tinda_traveler_badges",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("ticket_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("passenger_name", sa.String(160), nullable=False),
        sa.Column("flight_number", sa.String(20), nullable=True),
        sa.Column("origin", sa.String(80), nullable=False),
        sa.Column("destination", sa.String(80), nullable=False),
        sa.Column("flight_date", sa.Date(), nullable=False),
        sa.Column("month", sa.String(7), nullable=False),
        sa.Column("status", sa.String(12), nullable=False, server_default="PENDING"),
        sa.Column("review_note", sa.String(500), nullable=True),
        sa.Column("submitted_at", sa.DateTime(), nullable=False),
        sa.Column("reviewed_at", sa.DateTime(), nullable=True),
        sa.Column("reviewer_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("paid_via", sa.String(12), nullable=True),
        sa.Column("paid_at", sa.DateTime(), nullable=True),
        sa.Column("payment_id", sa.Integer(), sa.ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True),
        sa.Column("app_store_transaction_id", sa.String(64), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_tinda_traveler_badges_id", "tinda_traveler_badges", ["id"])
    op.create_index("ix_tinda_traveler_badges_user_id", "tinda_traveler_badges", ["user_id"])
    op.create_index("ix_tinda_traveler_badges_month", "tinda_traveler_badges", ["month"])
    op.create_index("ix_tinda_traveler_badges_status", "tinda_traveler_badges", ["status"])
    op.create_index("ix_tinda_traveler_badges_app_store_transaction_id", "tinda_traveler_badges", ["app_store_transaction_id"])
    op.create_table(
        "tinda_offers",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("kind", sa.String(10), nullable=False),
        sa.Column("owner_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("carrier_id", sa.Integer(), sa.ForeignKey("tinda_carriers.id", ondelete="CASCADE"), nullable=True),
        sa.Column("badge_id", sa.Integer(), sa.ForeignKey("tinda_traveler_badges.id", ondelete="SET NULL"), nullable=True),
        sa.Column("mode", sa.String(5), nullable=False, server_default="PLANE"),
        sa.Column("origin", sa.String(80), nullable=False),
        sa.Column("destination", sa.String(80), nullable=False),
        sa.Column("deposit_deadline", sa.DateTime(), nullable=True),
        sa.Column("departure_date", sa.Date(), nullable=False),
        sa.Column("arrival_date", sa.Date(), nullable=True),
        sa.Column("capacity", sa.Integer(), nullable=False),
        sa.Column("price_unit", sa.String(3), nullable=False, server_default="KG"),
        sa.Column("unit_price", sa.Integer(), nullable=False),
        sa.Column("currency", sa.String(3), nullable=False, server_default="EUR"),
        sa.Column("deposit_point", sa.String(200), nullable=True),
        sa.Column("arrival_point", sa.String(200), nullable=True),
        sa.Column("flight_label", sa.String(80), nullable=True),
        sa.Column("customs_provision", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("commitments_accepted_at", sa.DateTime(), nullable=True),
        sa.Column("commitments", sa.JSON(), nullable=True),
        sa.Column("status", sa.String(10), nullable=False, server_default="OPEN"),
        sa.Column("last_message", sa.String(300), nullable=True),
        sa.Column("cancelled_at", sa.DateTime(), nullable=True),
        sa.Column("hidden_by_team", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_tinda_offers_id", "tinda_offers", ["id"])
    op.create_index("ix_tinda_offers_kind", "tinda_offers", ["kind"])
    op.create_index("ix_tinda_offers_owner_id", "tinda_offers", ["owner_id"])
    op.create_index("ix_tinda_offers_carrier_id", "tinda_offers", ["carrier_id"])
    op.create_index("ix_tinda_offers_origin", "tinda_offers", ["origin"])
    op.create_index("ix_tinda_offers_destination", "tinda_offers", ["destination"])
    op.create_index("ix_tinda_offers_departure_date", "tinda_offers", ["departure_date"])
    op.create_index("ix_tinda_offers_status", "tinda_offers", ["status"])
    op.create_index("ix_tinda_offers_created_at", "tinda_offers", ["created_at"])
    op.create_table(
        "tinda_bookings",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("code", sa.String(12), nullable=False),
        sa.Column("offer_id", sa.Integer(), sa.ForeignKey("tinda_offers.id", ondelete="CASCADE"), nullable=False),
        sa.Column("sender_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("recipient_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("recipient_name", sa.String(120), nullable=False),
        sa.Column("recipient_phone", sa.String(32), nullable=True),
        sa.Column("estimated_weight", sa.Integer(), nullable=False),
        sa.Column("content", sa.String(200), nullable=False),
        sa.Column("declared_value", sa.Integer(), nullable=False),
        sa.Column("goods_for_sale", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("goods_category", sa.String(20), nullable=True),
        sa.Column("customs_provision", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("arrival_option", sa.String(6), nullable=False, server_default="AGENCY"),
        sa.Column("sender_commitments_at", sa.DateTime(), nullable=True),
        sa.Column("status", sa.String(10), nullable=False, server_default="RESERVED"),
        sa.Column("weight", sa.Integer(), nullable=True),
        sa.Column("volumetric_weight", sa.Integer(), nullable=True),
        sa.Column("volume", sa.Integer(), nullable=True),
        sa.Column("photo_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("weighed_at", sa.DateTime(), nullable=True),
        sa.Column("weighed_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("checks", sa.JSON(), nullable=True),
        sa.Column("amount", sa.Integer(), nullable=True),
        sa.Column("currency", sa.String(3), nullable=False, server_default="EUR"),
        sa.Column("refusal_reason", sa.String(300), nullable=True),
        sa.Column("contest_reason", sa.String(300), nullable=True),
        sa.Column("payment_id", sa.Integer(), sa.ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True),
        sa.Column("payment_method", sa.String(16), nullable=True),
        sa.Column("paid_at", sa.DateTime(), nullable=True),
        sa.Column("escrow_status", sa.String(10), nullable=False, server_default="NONE"),
        sa.Column("released_at", sa.DateTime(), nullable=True),
        sa.Column("commission", sa.Integer(), nullable=True),
        sa.Column("commission_vat", sa.Integer(), nullable=True),
        sa.Column("payment_fee", sa.Integer(), nullable=True),
        sa.Column("net_amount", sa.Integer(), nullable=True),
        sa.Column("recipient_code", sa.String(6), nullable=True),
        sa.Column("recipient_code_attempts", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("delivered_at", sa.DateTime(), nullable=True),
        sa.Column("customs_receipt_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("customs_receipt_amount", sa.Integer(), nullable=True),
        sa.Column("customs_status", sa.String(8), nullable=False, server_default="NONE"),
        sa.Column("rating", sa.Integer(), nullable=True),
        sa.Column("owner_rating", sa.Integer(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_tinda_bookings_id", "tinda_bookings", ["id"])
    op.create_index("ix_tinda_bookings_code", "tinda_bookings", ["code"], unique=True)
    op.create_index("ix_tinda_bookings_offer_id", "tinda_bookings", ["offer_id"])
    op.create_index("ix_tinda_bookings_sender_id", "tinda_bookings", ["sender_id"])
    op.create_index("ix_tinda_bookings_recipient_id", "tinda_bookings", ["recipient_id"])
    op.create_index("ix_tinda_bookings_status", "tinda_bookings", ["status"])
    op.create_index("ix_tinda_bookings_escrow_status", "tinda_bookings", ["escrow_status"])
    op.create_index("ix_tinda_bookings_created_at", "tinda_bookings", ["created_at"])
    op.create_table(
        "tinda_booking_events",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("booking_id", sa.Integer(), sa.ForeignKey("tinda_bookings.id", ondelete="CASCADE"), nullable=False),
        sa.Column("status", sa.String(10), nullable=False),
        sa.Column("note", sa.String(300), nullable=True),
        sa.Column("actor_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_tinda_booking_events_id", "tinda_booking_events", ["id"])
    op.create_index("ix_tinda_booking_events_booking_id", "tinda_booking_events", ["booking_id"])
    op.create_table(
        "tinda_payouts",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("booking_id", sa.Integer(), sa.ForeignKey("tinda_bookings.id", ondelete="CASCADE"), nullable=True),
        sa.Column("offer_id", sa.Integer(), sa.ForeignKey("tinda_offers.id", ondelete="SET NULL"), nullable=True),
        sa.Column("kind", sa.String(14), nullable=False),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("amount", sa.Integer(), nullable=False),
        sa.Column("currency", sa.String(3), nullable=False),
        sa.Column("status", sa.String(9), nullable=False, server_default="DUE"),
        sa.Column("reference", sa.String(120), nullable=True),
        sa.Column("note", sa.String(300), nullable=True),
        sa.Column("done_at", sa.DateTime(), nullable=True),
        sa.Column("done_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_tinda_payouts_id", "tinda_payouts", ["id"])
    op.create_index("ix_tinda_payouts_booking_id", "tinda_payouts", ["booking_id"])
    op.create_index("ix_tinda_payouts_offer_id", "tinda_payouts", ["offer_id"])
    op.create_index("ix_tinda_payouts_kind", "tinda_payouts", ["kind"])
    op.create_index("ix_tinda_payouts_user_id", "tinda_payouts", ["user_id"])
    op.create_index("ix_tinda_payouts_status", "tinda_payouts", ["status"])
    op.create_index("ix_tinda_payouts_created_at", "tinda_payouts", ["created_at"])
    op.create_table(
        "tinda_incidents",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("kind", sa.String(16), nullable=False),
        sa.Column("booking_id", sa.Integer(), sa.ForeignKey("tinda_bookings.id", ondelete="CASCADE"), nullable=True),
        sa.Column("offer_id", sa.Integer(), sa.ForeignKey("tinda_offers.id", ondelete="SET NULL"), nullable=True),
        sa.Column("reporter_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("against_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("note", sa.String(None), nullable=True),
        sa.Column("status", sa.String(8), nullable=False, server_default="OPEN"),
        sa.Column("resolution", sa.String(500), nullable=True),
        sa.Column("resolved_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("resolved_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_tinda_incidents_id", "tinda_incidents", ["id"])
    op.create_index("ix_tinda_incidents_kind", "tinda_incidents", ["kind"])
    op.create_index("ix_tinda_incidents_booking_id", "tinda_incidents", ["booking_id"])
    op.create_index("ix_tinda_incidents_offer_id", "tinda_incidents", ["offer_id"])
    op.create_index("ix_tinda_incidents_against_id", "tinda_incidents", ["against_id"])
    op.create_index("ix_tinda_incidents_status", "tinda_incidents", ["status"])
    op.create_index("ix_tinda_incidents_created_at", "tinda_incidents", ["created_at"])
    op.create_table(
        "tinda_traveler_records",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("cancelled_trips", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("warned_at", sa.DateTime(), nullable=True),
        sa.Column("suspended_at", sa.DateTime(), nullable=True),
        sa.Column("suspended_reason", sa.String(300), nullable=True),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_tinda_traveler_records_id", "tinda_traveler_records", ["id"])
    op.create_index("ix_tinda_traveler_records_user_id", "tinda_traveler_records", ["user_id"], unique=True)
    op.create_table(
        "tinda_alerts",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("origin", sa.String(80), nullable=False),
        sa.Column("destination", sa.String(80), nullable=False),
        sa.Column("arrive_before", sa.Date(), nullable=True),
        sa.Column("weight", sa.Integer(), nullable=True),
        sa.Column("active", sa.Boolean(), nullable=False, server_default=sa.true()),
        sa.Column("last_notified_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_tinda_alerts_id", "tinda_alerts", ["id"])
    op.create_index("ix_tinda_alerts_user_id", "tinda_alerts", ["user_id"])


def _drop_tables() -> None:
    op.drop_index("ix_tinda_alerts_id", table_name="tinda_alerts")
    op.drop_index("ix_tinda_alerts_user_id", table_name="tinda_alerts")
    op.drop_table("tinda_alerts")
    op.drop_index("ix_tinda_traveler_records_id", table_name="tinda_traveler_records")
    op.drop_index("ix_tinda_traveler_records_user_id", table_name="tinda_traveler_records")
    op.drop_table("tinda_traveler_records")
    op.drop_index("ix_tinda_incidents_id", table_name="tinda_incidents")
    op.drop_index("ix_tinda_incidents_kind", table_name="tinda_incidents")
    op.drop_index("ix_tinda_incidents_booking_id", table_name="tinda_incidents")
    op.drop_index("ix_tinda_incidents_offer_id", table_name="tinda_incidents")
    op.drop_index("ix_tinda_incidents_against_id", table_name="tinda_incidents")
    op.drop_index("ix_tinda_incidents_status", table_name="tinda_incidents")
    op.drop_index("ix_tinda_incidents_created_at", table_name="tinda_incidents")
    op.drop_table("tinda_incidents")
    op.drop_index("ix_tinda_payouts_id", table_name="tinda_payouts")
    op.drop_index("ix_tinda_payouts_booking_id", table_name="tinda_payouts")
    op.drop_index("ix_tinda_payouts_offer_id", table_name="tinda_payouts")
    op.drop_index("ix_tinda_payouts_kind", table_name="tinda_payouts")
    op.drop_index("ix_tinda_payouts_user_id", table_name="tinda_payouts")
    op.drop_index("ix_tinda_payouts_status", table_name="tinda_payouts")
    op.drop_index("ix_tinda_payouts_created_at", table_name="tinda_payouts")
    op.drop_table("tinda_payouts")
    op.drop_index("ix_tinda_booking_events_id", table_name="tinda_booking_events")
    op.drop_index("ix_tinda_booking_events_booking_id", table_name="tinda_booking_events")
    op.drop_table("tinda_booking_events")
    op.drop_index("ix_tinda_bookings_id", table_name="tinda_bookings")
    op.drop_index("ix_tinda_bookings_code", table_name="tinda_bookings")
    op.drop_index("ix_tinda_bookings_offer_id", table_name="tinda_bookings")
    op.drop_index("ix_tinda_bookings_sender_id", table_name="tinda_bookings")
    op.drop_index("ix_tinda_bookings_recipient_id", table_name="tinda_bookings")
    op.drop_index("ix_tinda_bookings_status", table_name="tinda_bookings")
    op.drop_index("ix_tinda_bookings_escrow_status", table_name="tinda_bookings")
    op.drop_index("ix_tinda_bookings_created_at", table_name="tinda_bookings")
    op.drop_table("tinda_bookings")
    op.drop_index("ix_tinda_offers_id", table_name="tinda_offers")
    op.drop_index("ix_tinda_offers_kind", table_name="tinda_offers")
    op.drop_index("ix_tinda_offers_owner_id", table_name="tinda_offers")
    op.drop_index("ix_tinda_offers_carrier_id", table_name="tinda_offers")
    op.drop_index("ix_tinda_offers_origin", table_name="tinda_offers")
    op.drop_index("ix_tinda_offers_destination", table_name="tinda_offers")
    op.drop_index("ix_tinda_offers_departure_date", table_name="tinda_offers")
    op.drop_index("ix_tinda_offers_status", table_name="tinda_offers")
    op.drop_index("ix_tinda_offers_created_at", table_name="tinda_offers")
    op.drop_table("tinda_offers")
    op.drop_index("ix_tinda_traveler_badges_id", table_name="tinda_traveler_badges")
    op.drop_index("ix_tinda_traveler_badges_user_id", table_name="tinda_traveler_badges")
    op.drop_index("ix_tinda_traveler_badges_month", table_name="tinda_traveler_badges")
    op.drop_index("ix_tinda_traveler_badges_status", table_name="tinda_traveler_badges")
    op.drop_index("ix_tinda_traveler_badges_app_store_transaction_id", table_name="tinda_traveler_badges")
    op.drop_table("tinda_traveler_badges")
    op.drop_index("ix_tinda_carriers_id", table_name="tinda_carriers")
    op.drop_index("ix_tinda_carriers_user_id", table_name="tinda_carriers")
    op.drop_index("ix_tinda_carriers_status", table_name="tinda_carriers")
    op.drop_table("tinda_carriers")
