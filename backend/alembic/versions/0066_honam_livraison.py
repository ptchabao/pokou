"""Honam Livraison (lot 2) : colis, achats Assimé livrés, Win Pokou pour
trois services.

- `livraison_shipments` : les envois (type générique COLIS | ASSIME, et
  GROCERY plus tard), le prix fixé avant le paiement et le séquestre
  (retenu, libéré, remboursé) ;
- `livraison_events` : le fil de suivi ;
- `livraison_payouts` : les versements dus (coursier, vendeur,
  remboursement), déclenchés et tracés depuis la console ;
- `livraison_incidents` : problèmes signalés, défauts comptés ;
- `livraison_courier_prefs` : les types de courses acceptés par un coursier ;
- `livraison_product_options` : la remise d'une annonce Assimé (main
  propre seulement, ou aussi Honam Livraison) ;
- `honam_courier_ledger.shipment_id` et `honam_courier_defaults.shipment_id`
  (nullables) : les crédits et les défauts des courses Honam Livraison,
  comptés avec ceux d'Honam Pharmacie ;
- le module `honam_livraison` dans `app_modules`, ÉTEINT, catégorie SERVICE
  (hors de la galerie des extensions) ;
- les permissions `livraison.*` données aux rôles qui ont une ligne en base.

Revision ID: 0066_honam_livraison
Revises: 0062_mahizu_pilotage
"""
from datetime import datetime

import sqlalchemy as sa
from alembic import op

revision = "0066_honam_livraison"
down_revision = "0062_mahizu_pilotage"
branch_labels = None
depends_on = None

GRANTS = {
    "ADMIN": ["livraison.view", "livraison.manage", "livraison.payouts"],
    "SUPPORT": ["livraison.view", "livraison.manage"],
    "VIEWER": ["livraison.view"],
}


def upgrade() -> None:
    op.create_table(
        "livraison_shipments",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("kind", sa.String(10), nullable=False, server_default="COLIS"),
        sa.Column("country", sa.String(2), nullable=False),
        sa.Column("status", sa.String(18), nullable=False, server_default="AWAITING_RECIPIENT"),
        sa.Column("sender_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("payer", sa.String(10), nullable=False, server_default="SENDER"),
        sa.Column("payer_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("currency", sa.String(3), nullable=False, server_default="XOF"),
        sa.Column("pickup_address", sa.String(255), nullable=False),
        sa.Column("pickup_landmark", sa.String(255), nullable=True),
        sa.Column("pickup_latitude", sa.Float(), nullable=True),
        sa.Column("pickup_longitude", sa.Float(), nullable=True),
        sa.Column("recipient_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("recipient_phone", sa.String(32), nullable=True),
        sa.Column("recipient_name", sa.String(120), nullable=True),
        sa.Column("dropoff_address", sa.String(255), nullable=True),
        sa.Column("dropoff_landmark", sa.String(255), nullable=True),
        sa.Column("dropoff_latitude", sa.Float(), nullable=True),
        sa.Column("dropoff_longitude", sa.Float(), nullable=True),
        sa.Column("recipient_confirmed_at", sa.DateTime(), nullable=True),
        sa.Column("recipient_token_hash", sa.String(64), nullable=True),
        sa.Column("size", sa.String(6), nullable=False, server_default="SMALL"),
        sa.Column("content", sa.String(255), nullable=False, server_default=""),
        sa.Column("no_forbidden_ack_at", sa.DateTime(), nullable=True),
        sa.Column("product_id", sa.Integer(), sa.ForeignKey("marketplace_products.id", ondelete="SET NULL"),
                  nullable=True),
        sa.Column("thread_id", sa.Integer(), sa.ForeignKey("assime_threads.id", ondelete="SET NULL"), nullable=True),
        sa.Column("seller_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("item_price", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("distance_km", sa.Float(), nullable=True),
        sa.Column("credits", sa.Integer(), nullable=False, server_default="1"),
        sa.Column("course_price", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("large_fee", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("service_fee", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("total", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("quoted_at", sa.DateTime(), nullable=True),
        sa.Column("payment_id", sa.Integer(), sa.ForeignKey("marketplace_payments.id", ondelete="SET NULL"),
                  nullable=True),
        sa.Column("escrow_status", sa.String(10), nullable=False, server_default="NONE"),
        sa.Column("held_amount", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("paid_at", sa.DateTime(), nullable=True),
        sa.Column("commission", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("payment_fee", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("courier_due", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("seller_due", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("refund_due", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("seller_debt", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("settled_at", sa.DateTime(), nullable=True),
        sa.Column("courier_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("dispatch_started_at", sa.DateTime(), nullable=True),
        sa.Column("declined_courier_ids", sa.JSON(), nullable=True),
        sa.Column("accepted_at", sa.DateTime(), nullable=True),
        sa.Column("picked_up_at", sa.DateTime(), nullable=True),
        sa.Column("delivered_at", sa.DateTime(), nullable=True),
        sa.Column("delivery_code", sa.String(6), nullable=True),
        sa.Column("code_attempts", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("pickup_code", sa.String(6), nullable=True),
        sa.Column("pickup_code_attempts", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("item_ready_at", sa.DateTime(), nullable=True),
        sa.Column("refusal_reason", sa.String(12), nullable=True),
        sa.Column("refusal_note", sa.String(255), nullable=True),
        sa.Column("absent_started_at", sa.DateTime(), nullable=True),
        sa.Column("absent_calls", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("absent_latitude", sa.Float(), nullable=True),
        sa.Column("absent_longitude", sa.Float(), nullable=True),
        sa.Column("returned_at", sa.DateTime(), nullable=True),
        sa.Column("courier_latitude", sa.Float(), nullable=True),
        sa.Column("courier_longitude", sa.Float(), nullable=True),
        sa.Column("courier_location_at", sa.DateTime(), nullable=True),
        sa.Column("rating", sa.Integer(), nullable=True),
        sa.Column("rated_at", sa.DateTime(), nullable=True),
        sa.Column("cancelled_at", sa.DateTime(), nullable=True),
        sa.Column("cancel_reason", sa.String(255), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    for column, unique in (("id", False), ("kind", False), ("country", False), ("status", False),
                           ("sender_id", False), ("payer_id", False), ("recipient_id", False),
                           ("recipient_token_hash", True), ("product_id", False), ("thread_id", False),
                           ("seller_id", False), ("payment_id", False), ("escrow_status", False),
                           ("courier_id", False), ("created_at", False)):
        op.create_index(f"ix_livraison_shipments_{column}", "livraison_shipments", [column], unique=unique)

    op.create_table(
        "livraison_events",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("shipment_id", sa.Integer(), sa.ForeignKey("livraison_shipments.id", ondelete="CASCADE"),
                  nullable=False),
        sa.Column("actor_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("status", sa.String(18), nullable=False),
        sa.Column("note", sa.String(500), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_livraison_events_id", "livraison_events", ["id"])
    op.create_index("ix_livraison_events_shipment_id", "livraison_events", ["shipment_id"])

    op.create_table(
        "livraison_payouts",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("shipment_id", sa.Integer(), sa.ForeignKey("livraison_shipments.id", ondelete="CASCADE"),
                  nullable=False),
        sa.Column("beneficiary_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("role", sa.String(8), nullable=False),
        sa.Column("amount", sa.Integer(), nullable=False),
        sa.Column("wallet_phone", sa.String(32), nullable=True),
        sa.Column("status", sa.String(10), nullable=False, server_default="DUE"),
        sa.Column("reference", sa.String(80), nullable=True),
        sa.Column("sent_at", sa.DateTime(), nullable=True),
        sa.Column("sent_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    for column in ("id", "shipment_id", "beneficiary_id", "status", "created_at"):
        op.create_index(f"ix_livraison_payouts_{column}", "livraison_payouts", [column])

    op.create_table(
        "livraison_incidents",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("shipment_id", sa.Integer(), sa.ForeignKey("livraison_shipments.id", ondelete="CASCADE"),
                  nullable=False),
        sa.Column("reporter_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("reporter_role", sa.String(10), nullable=False),
        sa.Column("kind", sa.String(14), nullable=False),
        sa.Column("note", sa.String(500), nullable=True),
        sa.Column("status", sa.String(10), nullable=False, server_default="OPEN"),
        sa.Column("resolution", sa.String(500), nullable=True),
        sa.Column("counted_as_default", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("resolved_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("resolved_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    for column in ("id", "shipment_id", "status", "created_at"):
        op.create_index(f"ix_livraison_incidents_{column}", "livraison_incidents", [column])

    op.create_table(
        "livraison_courier_prefs",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("courier_id", sa.Integer(), sa.ForeignKey("honam_couriers.id", ondelete="CASCADE"), nullable=False),
        sa.Column("accepted_types", sa.JSON(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    op.create_index("ix_livraison_courier_prefs_id", "livraison_courier_prefs", ["id"])
    op.create_index("ix_livraison_courier_prefs_courier_id", "livraison_courier_prefs", ["courier_id"], unique=True)

    op.create_table(
        "livraison_product_options",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("product_id", sa.Integer(), sa.ForeignKey("marketplace_products.id", ondelete="CASCADE"),
                  nullable=False),
        sa.Column("seller_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("delivery_allowed", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("pickup_landmark", sa.String(255), nullable=True),
        sa.Column("pickup_latitude", sa.Float(), nullable=True),
        sa.Column("pickup_longitude", sa.Float(), nullable=True),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("product_id", name="uq_livraison_product_option"),
    )
    op.create_index("ix_livraison_product_options_id", "livraison_product_options", ["id"])
    op.create_index("ix_livraison_product_options_product_id", "livraison_product_options", ["product_id"])
    op.create_index("ix_livraison_product_options_seller_id", "livraison_product_options", ["seller_id"])

    # Colonnes nullables sur deux tables du lot 1 : aucune ligne existante
    # ne change, Honam Pharmacie continue d'écrire `order_id`.
    op.add_column("honam_courier_ledger", sa.Column("shipment_id", sa.Integer(), nullable=True))
    op.create_index("ix_honam_courier_ledger_shipment_id", "honam_courier_ledger", ["shipment_id"])
    op.add_column("honam_courier_defaults", sa.Column("shipment_id", sa.Integer(), nullable=True))
    op.create_index("ix_honam_courier_defaults_shipment_id", "honam_courier_defaults", ["shipment_id"])

    _module(add=True)
    _grant(add=True)


def _module(add: bool) -> None:
    bind = op.get_bind()
    modules = sa.table(
        "app_modules",
        sa.column("slug", sa.String), sa.column("name", sa.String), sa.column("tagline", sa.String),
        sa.column("description", sa.Text), sa.column("icon", sa.String), sa.column("accent_color", sa.String),
        sa.column("category", sa.String), sa.column("is_enabled", sa.Boolean),
        sa.column("is_recommended", sa.Boolean), sa.column("position", sa.Integer),
        sa.column("created_at", sa.DateTime), sa.column("updated_at", sa.DateTime),
    )
    if not add:
        bind.execute(modules.delete().where(modules.c.slug == "honam_livraison"))
        return
    if bind.execute(sa.select(modules.c.slug).where(modules.c.slug == "honam_livraison")).first():
        return
    now = datetime.utcnow()
    bind.execute(modules.insert().values(
        slug="honam_livraison", name="Honam Livraison",
        tagline="Colis entre deux personnes et achats Assimé livrés",
        description="Service du lot 2 : ouvert par l'équipe ET pays par pays (page Pays). "
                    "Fermé, il n'apparaît nulle part dans l'application.",
        icon="local_shipping", accent_color="#2B1A10", category="SERVICE", is_enabled=False,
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
    _module(add=False)
    op.drop_index("ix_honam_courier_defaults_shipment_id", table_name="honam_courier_defaults")
    with op.batch_alter_table("honam_courier_defaults") as batch:
        batch.drop_column("shipment_id")
    op.drop_index("ix_honam_courier_ledger_shipment_id", table_name="honam_courier_ledger")
    with op.batch_alter_table("honam_courier_ledger") as batch:
        batch.drop_column("shipment_id")
    op.drop_index("ix_livraison_product_options_seller_id", table_name="livraison_product_options")
    op.drop_index("ix_livraison_product_options_product_id", table_name="livraison_product_options")
    op.drop_index("ix_livraison_product_options_id", table_name="livraison_product_options")
    op.drop_table("livraison_product_options")
    op.drop_index("ix_livraison_courier_prefs_courier_id", table_name="livraison_courier_prefs")
    op.drop_index("ix_livraison_courier_prefs_id", table_name="livraison_courier_prefs")
    op.drop_table("livraison_courier_prefs")
    for column in ("created_at", "status", "shipment_id", "id"):
        op.drop_index(f"ix_livraison_incidents_{column}", table_name="livraison_incidents")
    op.drop_table("livraison_incidents")
    for column in ("created_at", "status", "beneficiary_id", "shipment_id", "id"):
        op.drop_index(f"ix_livraison_payouts_{column}", table_name="livraison_payouts")
    op.drop_table("livraison_payouts")
    op.drop_index("ix_livraison_events_shipment_id", table_name="livraison_events")
    op.drop_index("ix_livraison_events_id", table_name="livraison_events")
    op.drop_table("livraison_events")
    for column in ("created_at", "courier_id", "escrow_status", "payment_id", "seller_id", "thread_id",
                   "product_id", "recipient_token_hash", "recipient_id", "payer_id", "sender_id", "status",
                   "country", "kind", "id"):
        op.drop_index(f"ix_livraison_shipments_{column}", table_name="livraison_shipments")
    op.drop_table("livraison_shipments")
