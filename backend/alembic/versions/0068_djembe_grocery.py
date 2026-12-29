"""Lot 3 (chantier 28E) : Djembé (billetterie) et Grocery (courses livrées).

- Djembé : organisateurs (ouverts par un commercial), spectacles et
  catégories de billets, commandes (séquestre), billets au code tournant,
  journal des entrées, versements 48 h après le spectacle, sommes dues après
  une annulation.
- Grocery : magasins partenaires (ouverts par un commercial), commandes par
  message (séquestre, course Win Pokou), versements du soir des magasins.
- `honam_courier_ledger.grocery_order_id` : la course Grocery décomptée du
  pack du coursier (point de jonction avec Honam Livraison, 28C).
- Les interrupteurs d'équipe `djembe`, `grocery` et `pharmacie_tablette`
  (catégorie SERVICE), FERMÉS : rien n'apparaît avant que l'équipe les ouvre
  dans la console.
- Donne `djembe.*` et `grocery.*` au rôle ADMIN s'il a une ligne en base.

Revision ID: 0068_djembe_grocery
Revises: 0062_mahizu_pilotage
"""
from datetime import datetime

import sqlalchemy as sa
from alembic import op

revision = "0068_djembe_grocery"
down_revision = "0062_mahizu_pilotage"
branch_labels = None
depends_on = None

PERMS = ["djembe.view", "djembe.manage", "grocery.view", "grocery.manage"]
ROLES = ["ADMIN"]

MODULES = [
    ("djembe", "Djembé", "Billetterie de spectacles",
     "Les billets de spectacles dans Pokou, par Mobile Money ou carte, pour soi ou pour un proche.",
     "confirmation_number", "#A4512A", 900),
    ("grocery", "Grocery", "Courses livrées par Win Pokou",
     "La liste envoyée au magasin, payée dans Pokou, livrée chez soi ou chez un proche.",
     "shopping_basket", "#1E7A46", 910),
    ("pharmacie_tablette", "Espace pharmacie sur tablette", "Commandes et devis côte à côte",
     "La mise en page large de l'espace pharmacie sur tablette, iPad et pliables.",
     "tablet_mac", "#245C9E", 920),
]


def _index(table: str, *columns: str, unique: bool = False) -> None:
    for column in columns:
        op.create_index(f"ix_{table}_{column}", table, [column], unique=unique)


def upgrade() -> None:
    op.create_table(
        "djembe_organizers",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("name", sa.String(160), nullable=False),
        sa.Column("country", sa.String(2), nullable=False),
        sa.Column("city", sa.String(80), nullable=True),
        sa.Column("status", sa.String(10), nullable=False, server_default="ACTIVE"),
        sa.Column("payout_account", sa.String(120), nullable=True),
        sa.Column("opened_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("opened_at", sa.DateTime(), nullable=False),
        sa.Column("note", sa.String(500), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    _index("djembe_organizers", "id", "country", "status")
    _index("djembe_organizers", "user_id", unique=True)

    op.create_table(
        "djembe_shows",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("organizer_id", sa.Integer(), sa.ForeignKey("djembe_organizers.id", ondelete="CASCADE"), nullable=False),
        sa.Column("title", sa.String(160), nullable=False),
        sa.Column("artist", sa.String(160), nullable=True),
        sa.Column("category", sa.String(10), nullable=False, server_default="CONCERT"),
        sa.Column("country", sa.String(2), nullable=False),
        sa.Column("city", sa.String(80), nullable=False),
        sa.Column("venue", sa.String(200), nullable=False),
        sa.Column("description", sa.Text(), nullable=True),
        sa.Column("starts_at", sa.DateTime(), nullable=False),
        sa.Column("ends_at", sa.DateTime(), nullable=True),
        sa.Column("doors_at", sa.DateTime(), nullable=True),
        sa.Column("sales_close_at", sa.DateTime(), nullable=True),
        sa.Column("currency", sa.String(3), nullable=False, server_default="XOF"),
        sa.Column("status", sa.String(24), nullable=False, server_default="ON_SALE"),
        sa.Column("postponed_from", sa.DateTime(), nullable=True),
        sa.Column("cancelled_at", sa.DateTime(), nullable=True),
        sa.Column("cancel_reason", sa.String(255), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    _index("djembe_shows", "id", "organizer_id", "category", "country", "city", "starts_at", "status")

    op.create_table(
        "djembe_ticket_categories",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("show_id", sa.Integer(), sa.ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False),
        sa.Column("name", sa.String(60), nullable=False),
        sa.Column("description", sa.String(160), nullable=True),
        sa.Column("price", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("capacity", sa.Integer(), nullable=False),
        sa.Column("position", sa.Integer(), nullable=False, server_default="0"),
    )
    _index("djembe_ticket_categories", "id", "show_id")

    op.create_table(
        "djembe_payouts",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("organizer_id", sa.Integer(), sa.ForeignKey("djembe_organizers.id", ondelete="CASCADE"), nullable=False),
        sa.Column("show_id", sa.Integer(), sa.ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False),
        sa.Column("gross", sa.Integer(), nullable=False),
        sa.Column("commission", sa.Integer(), nullable=False),
        sa.Column("payment_fees", sa.Integer(), nullable=False),
        sa.Column("deductions", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("net", sa.Integer(), nullable=False),
        sa.Column("reference", sa.String(80), nullable=True),
        sa.Column("paid_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("paid_at", sa.DateTime(), nullable=False),
    )
    _index("djembe_payouts", "id", "organizer_id")
    _index("djembe_payouts", "show_id", unique=True)

    op.create_table(
        "djembe_orders",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("buyer_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("show_id", sa.Integer(), sa.ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False),
        sa.Column("category_id", sa.Integer(), sa.ForeignKey("djembe_ticket_categories.id", ondelete="CASCADE"), nullable=False),
        sa.Column("quantity", sa.Integer(), nullable=False),
        sa.Column("unit_price", sa.Integer(), nullable=False),
        sa.Column("amount", sa.Integer(), nullable=False),
        sa.Column("currency", sa.String(3), nullable=False, server_default="XOF"),
        sa.Column("beneficiary_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("payment_id", sa.Integer(), sa.ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True),
        sa.Column("method", sa.String(16), nullable=False, server_default="mobile_money"),
        sa.Column("status", sa.String(10), nullable=False, server_default="PENDING"),
        sa.Column("escrow", sa.String(16), nullable=False, server_default="NONE"),
        sa.Column("commission", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("payment_fee", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("paid_at", sa.DateTime(), nullable=True),
        sa.Column("refund_requested_at", sa.DateTime(), nullable=True),
        sa.Column("refund_reason", sa.String(255), nullable=True),
        sa.Column("refunded_at", sa.DateTime(), nullable=True),
        sa.Column("refunded_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("refund_reference", sa.String(80), nullable=True),
        sa.Column("payout_id", sa.Integer(), sa.ForeignKey("djembe_payouts.id", ondelete="SET NULL"), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    _index("djembe_orders", "id", "buyer_id", "show_id", "payment_id", "status", "escrow", "payout_id", "created_at")

    op.create_table(
        "djembe_tickets",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("order_id", sa.Integer(), sa.ForeignKey("djembe_orders.id", ondelete="CASCADE"), nullable=False),
        sa.Column("show_id", sa.Integer(), sa.ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False),
        sa.Column("category_id", sa.Integer(), sa.ForeignKey("djembe_ticket_categories.id", ondelete="CASCADE"), nullable=False),
        sa.Column("holder_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("seq", sa.Integer(), nullable=False, server_default="1"),
        sa.Column("secret", sa.String(64), nullable=False),
        sa.Column("status", sa.String(10), nullable=False, server_default="VALID"),
        sa.Column("used_at", sa.DateTime(), nullable=True),
        sa.Column("used_gate", sa.String(40), nullable=True),
        sa.Column("given_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("given_at", sa.DateTime(), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    _index("djembe_tickets", "id", "order_id", "show_id", "holder_id", "status")

    op.create_table(
        "djembe_entries",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("show_id", sa.Integer(), sa.ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False),
        sa.Column("ticket_id", sa.Integer(), sa.ForeignKey("djembe_tickets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("result", sa.String(14), nullable=False),
        sa.Column("gate", sa.String(40), nullable=True),
        sa.Column("offline", sa.Boolean(), nullable=False, server_default=sa.false()),
        sa.Column("scanned_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("scanned_at", sa.DateTime(), nullable=False),
    )
    _index("djembe_entries", "id", "show_id", "ticket_id")

    op.create_table(
        "djembe_charges",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("organizer_id", sa.Integer(), sa.ForeignKey("djembe_organizers.id", ondelete="CASCADE"), nullable=False),
        sa.Column("show_id", sa.Integer(), sa.ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False),
        sa.Column("kind", sa.String(12), nullable=False),
        sa.Column("amount", sa.Integer(), nullable=False),
        sa.Column("status", sa.String(10), nullable=False, server_default="OPEN"),
        sa.Column("payout_id", sa.Integer(), sa.ForeignKey("djembe_payouts.id", ondelete="SET NULL"), nullable=True),
        sa.Column("settled_at", sa.DateTime(), nullable=True),
        sa.Column("settled_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("note", sa.String(255), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("show_id", "kind", name="uq_djembe_charge_show_kind"),
    )
    _index("djembe_charges", "id", "organizer_id", "show_id", "status")

    op.create_table(
        "grocery_stores",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("owner_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("name", sa.String(160), nullable=False),
        sa.Column("description", sa.String(160), nullable=True),
        sa.Column("country", sa.String(2), nullable=False),
        sa.Column("city", sa.String(80), nullable=False),
        sa.Column("area", sa.String(80), nullable=True),
        sa.Column("address", sa.String(255), nullable=False),
        sa.Column("latitude", sa.Float(), nullable=False),
        sa.Column("longitude", sa.Float(), nullable=False),
        sa.Column("status", sa.String(10), nullable=False, server_default="ACTIVE"),
        sa.Column("payout_account", sa.String(120), nullable=True),
        sa.Column("opened_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("opened_at", sa.DateTime(), nullable=False),
        sa.Column("free_until", sa.DateTime(), nullable=False),
        sa.Column("note", sa.String(500), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
    )
    _index("grocery_stores", "id", "country", "city", "status")
    _index("grocery_stores", "owner_id", unique=True)

    op.create_table(
        "grocery_store_payouts",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("store_id", sa.Integer(), sa.ForeignKey("grocery_stores.id", ondelete="CASCADE"), nullable=False),
        sa.Column("day", sa.Date(), nullable=False),
        sa.Column("orders_count", sa.Integer(), nullable=False),
        sa.Column("sales_total", sa.Integer(), nullable=False),
        sa.Column("pokou_fees", sa.Integer(), nullable=False),
        sa.Column("payment_fees", sa.Integer(), nullable=False),
        sa.Column("net", sa.Integer(), nullable=False),
        sa.Column("reference", sa.String(80), nullable=True),
        sa.Column("paid_by_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("paid_at", sa.DateTime(), nullable=False),
        sa.UniqueConstraint("store_id", "day", name="uq_grocery_payout_store_day"),
    )
    _index("grocery_store_payouts", "id", "store_id", "day")

    op.create_table(
        "grocery_orders",
        sa.Column("id", sa.Integer(), primary_key=True),
        sa.Column("client_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="CASCADE"), nullable=False),
        sa.Column("store_id", sa.Integer(), sa.ForeignKey("grocery_stores.id", ondelete="CASCADE"), nullable=False),
        sa.Column("status", sa.String(12), nullable=False, server_default="SENT"),
        sa.Column("list_text", sa.String(2000), nullable=True),
        sa.Column("list_photo_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("list_voice_media_id", sa.Integer(), sa.ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True),
        sa.Column("accept_equivalents", sa.Boolean(), nullable=False, server_default=sa.true()),
        sa.Column("deliver_to", sa.String(8), nullable=False, server_default="ME"),
        sa.Column("recipient_name", sa.String(120), nullable=True),
        sa.Column("recipient_phone", sa.String(32), nullable=True),
        sa.Column("recipient_user_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("delivery_address", sa.String(255), nullable=False),
        sa.Column("delivery_latitude", sa.Float(), nullable=True),
        sa.Column("delivery_longitude", sa.Float(), nullable=True),
        sa.Column("slot_label", sa.String(80), nullable=True),
        sa.Column("answer_items", sa.JSON(), nullable=True),
        sa.Column("answer_note", sa.String(500), nullable=True),
        sa.Column("answered_at", sa.DateTime(), nullable=True),
        sa.Column("answer_expires_at", sa.DateTime(), nullable=True),
        sa.Column("groceries_total", sa.Integer(), nullable=True),
        sa.Column("weight_kg", sa.Float(), nullable=True),
        sa.Column("distance_km", sa.Float(), nullable=True),
        sa.Column("delivery_price", sa.Integer(), nullable=True),
        sa.Column("heavy_supplement", sa.Integer(), nullable=True),
        sa.Column("service_fee", sa.Integer(), nullable=True),
        sa.Column("total", sa.Integer(), nullable=True),
        sa.Column("ride_credits", sa.Integer(), nullable=False, server_default="1"),
        sa.Column("vehicle", sa.String(8), nullable=False, server_default="ANY"),
        sa.Column("payment_id", sa.Integer(), sa.ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True),
        sa.Column("method", sa.String(16), nullable=True),
        sa.Column("paid_at", sa.DateTime(), nullable=True),
        sa.Column("escrow", sa.String(16), nullable=False, server_default="NONE"),
        sa.Column("payment_fee", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("store_fee", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("store_payout_id", sa.Integer(), sa.ForeignKey("grocery_store_payouts.id", ondelete="SET NULL"), nullable=True),
        sa.Column("ready_at", sa.DateTime(), nullable=True),
        sa.Column("courier_id", sa.Integer(), sa.ForeignKey("users.id", ondelete="SET NULL"), nullable=True),
        sa.Column("accepted_at", sa.DateTime(), nullable=True),
        sa.Column("picked_up_at", sa.DateTime(), nullable=True),
        sa.Column("delivered_at", sa.DateTime(), nullable=True),
        sa.Column("delivery_code", sa.String(6), nullable=True),
        sa.Column("code_attempts", sa.Integer(), nullable=False, server_default="0"),
        sa.Column("courier_payout_status", sa.String(6), nullable=True),
        sa.Column("courier_paid_at", sa.DateTime(), nullable=True),
        sa.Column("courier_payout_reference", sa.String(80), nullable=True),
        sa.Column("failure_reason", sa.String(255), nullable=True),
        sa.Column("refunded_at", sa.DateTime(), nullable=True),
        sa.Column("refund_reference", sa.String(80), nullable=True),
        sa.Column("created_at", sa.DateTime(), nullable=False),
        sa.Column("updated_at", sa.DateTime(), nullable=False),
    )
    _index("grocery_orders", "id", "client_id", "store_id", "status", "recipient_user_id", "payment_id", "escrow",
           "store_payout_id", "courier_id", "courier_payout_status", "created_at")

    with op.batch_alter_table("honam_courier_ledger", schema=None) as batch_op:
        batch_op.add_column(sa.Column("grocery_order_id", sa.Integer(), nullable=True))
        batch_op.create_foreign_key(
            "fk_honam_courier_ledger_grocery_order", "grocery_orders", ["grocery_order_id"], ["id"], ondelete="SET NULL",
        )

    _seed_modules()
    _grant(add=True)


def _seed_modules() -> None:
    """Les interrupteurs d'équipe, FERMÉS (`is_enabled = false`)."""
    bind = op.get_bind()
    modules = sa.table(
        "app_modules",
        sa.column("slug", sa.String), sa.column("name", sa.String), sa.column("tagline", sa.String),
        sa.column("description", sa.Text), sa.column("icon", sa.String), sa.column("accent_color", sa.String),
        sa.column("category", sa.String), sa.column("is_enabled", sa.Boolean), sa.column("is_recommended", sa.Boolean),
        sa.column("position", sa.Integer), sa.column("created_at", sa.DateTime), sa.column("updated_at", sa.DateTime),
    )
    existing = {row[0] for row in bind.execute(sa.select(modules.c.slug))}
    now = datetime.utcnow()
    rows = [
        {"slug": slug, "name": name, "tagline": tagline, "description": description, "icon": icon,
         "accent_color": color, "category": "SERVICE", "is_enabled": False, "is_recommended": False,
         "position": position, "created_at": now, "updated_at": now}
        for slug, name, tagline, description, icon, color, position in MODULES if slug not in existing
    ]
    if rows:
        op.bulk_insert(modules, rows)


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
    modules = sa.table("app_modules", sa.column("slug", sa.String))
    bind.execute(modules.delete().where(modules.c.slug.in_([m[0] for m in MODULES])))
    with op.batch_alter_table("honam_courier_ledger", schema=None) as batch_op:
        batch_op.drop_constraint("fk_honam_courier_ledger_grocery_order", type_="foreignkey")
        batch_op.drop_column("grocery_order_id")
    for table in (
        "grocery_orders", "grocery_store_payouts", "grocery_stores",
        "djembe_charges", "djembe_entries", "djembe_tickets", "djembe_orders", "djembe_payouts",
        "djembe_ticket_categories", "djembe_shows", "djembe_organizers",
    ):
        op.drop_table(table)
