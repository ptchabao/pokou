"""Grocery — courses commandées par message et livrées par Win Pokou (lot 3,
cahier section 15, maquette section 42, CGU article 12, CGV F3 et D5).

Pas de catalogue ni de stock dans Pokou : le client envoie sa liste (écrite,
en photo ou en message vocal), le magasin répond avec les prix, ce qui
manque et les équivalents, le client paie tout dans Pokou. Le prestataire
de paiement garde l'argent : la course est due au coursier quand le
destinataire donne son code, les courses au magasin en un versement par
soir, relevé commande par commande (GRC-04). Dans Pokou, ce séquestre est
un registre ; les versements sont déclenchés et tracés depuis la console.
"""
from datetime import datetime

from sqlalchemy import JSON, Boolean, Column, Date, DateTime, Float, ForeignKey, Integer, String, UniqueConstraint

from app.core.database import Base


class GroceryStore(Base):
    """Un magasin partenaire, ouvert par un commercial (F3) : grande
    enseigne ou petite épicerie, il n'a jamais rien à payer."""
    __tablename__ = "grocery_stores"

    id = Column(Integer, primary_key=True, index=True)
    owner_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    name = Column(String(160), nullable=False)
    #: « fruits, légumes, poisson » (maquette Grocery 1).
    description = Column(String(160), nullable=True)
    country = Column(String(2), nullable=False, index=True)
    city = Column(String(80), nullable=False, index=True)
    area = Column(String(80), nullable=True)
    address = Column(String(255), nullable=False)
    latitude = Column(Float, nullable=False)
    longitude = Column(Float, nullable=False)
    #: ACTIVE | SUSPENDED | CLOSED
    status = Column(String(10), nullable=False, default="ACTIVE", index=True)
    #: Le compte qui reçoit le versement du soir (« Banque Démo •• 2207 »).
    payout_account = Column(String(120), nullable=True)
    opened_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    opened_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    #: Fin des 2 mois offerts : ensuite, 200 FCFA par livraison (F3).
    free_until = Column(DateTime, nullable=False)
    note = Column(String(500), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class GroceryOrder(Base):
    """Une commande, de la liste à la remise contre le code.

    SENT → ANSWERED → PAID → READY → IN_DELIVERY → DELIVERED ;
    EXPIRED (réponse non payée dans l'heure), DECLINED (le client refuse la
    réponse), CANCELLED (le magasin ne peut pas servir), FAILED (livraison
    ratée : client remboursé, produits rendus au magasin).

    `escrow` : NONE | HELD | RELEASED (courses versées au magasin) |
    REFUND_PENDING | REFUNDED.
    """
    __tablename__ = "grocery_orders"

    id = Column(Integer, primary_key=True, index=True)
    client_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    store_id = Column(Integer, ForeignKey("grocery_stores.id", ondelete="CASCADE"), nullable=False, index=True)
    status = Column(String(12), nullable=False, default="SENT", index=True)
    #: La liste (GRC-01) : écrite, en photo, en message vocal.
    list_text = Column(String(2000), nullable=True)
    list_photo_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    list_voice_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    accept_equivalents = Column(Boolean, nullable=False, default=True)
    #: Livrer à : ME | ADDRESS | CONTACT (un proche).
    deliver_to = Column(String(8), nullable=False, default="ME")
    recipient_name = Column(String(120), nullable=True)
    recipient_phone = Column(String(32), nullable=True)
    recipient_user_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    delivery_address = Column(String(255), nullable=False)
    delivery_latitude = Column(Float, nullable=True)
    delivery_longitude = Column(Float, nullable=True)
    #: « Aujourd'hui, 17 h à 18 h ».
    slot_label = Column(String(80), nullable=True)
    # ── La réponse du magasin (GRC-02), valable 1 h ──
    #: [{"name", "detail", "price", "status": OK|EQUIVALENT|MISSING}]
    answer_items = Column(JSON, nullable=True)
    answer_note = Column(String(500), nullable=True)
    answered_at = Column(DateTime, nullable=True)
    answer_expires_at = Column(DateTime, nullable=True)
    groceries_total = Column(Integer, nullable=True)
    weight_kg = Column(Float, nullable=True)
    distance_km = Column(Float, nullable=True)
    #: La course (tranche de distance) et le supplément de panier lourd (D5).
    delivery_price = Column(Integer, nullable=True)
    heavy_supplement = Column(Integer, nullable=True)
    service_fee = Column(Integer, nullable=True)
    total = Column(Integer, nullable=True)
    #: Crédits de pack consommés par la course (2 au-delà de 10 km).
    ride_credits = Column(Integer, nullable=False, default=1)
    #: ANY | MOTO_BOX (plus de 10 kg : moto avec coffre ou voiture) | CAR
    #: (plus de 25 kg : voiture seulement).
    vehicle = Column(String(8), nullable=False, default="ANY")
    # ── Le paiement et son séquestre ──
    payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True, index=True)
    method = Column(String(16), nullable=True)
    paid_at = Column(DateTime, nullable=True)
    escrow = Column(String(16), nullable=False, default="NONE", index=True)
    #: Frais du prestataire sur les courses, retenus au versement du magasin.
    payment_fee = Column(Integer, nullable=False, default=0)
    #: Forfait Pokou retenu au magasin : 0 pendant les 2 mois offerts, puis
    #: 200 FCFA par livraison. Fixé à la livraison.
    store_fee = Column(Integer, nullable=False, default=0)
    store_payout_id = Column(Integer, ForeignKey("grocery_store_payouts.id", ondelete="SET NULL"), nullable=True, index=True)
    # ── La course Win Pokou ──
    ready_at = Column(DateTime, nullable=True)
    courier_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    accepted_at = Column(DateTime, nullable=True)
    picked_up_at = Column(DateTime, nullable=True)
    delivered_at = Column(DateTime, nullable=True)
    #: Code à 6 chiffres que le destinataire donne au coursier. Montré au
    #: client et au destinataire seulement.
    delivery_code = Column(String(6), nullable=True)
    code_attempts = Column(Integer, nullable=False, default=0)
    #: La course due au coursier au code (D5) : DUE à la remise, PAID quand
    #: la console a tracé le versement.
    courier_payout_status = Column(String(6), nullable=True, index=True)
    courier_paid_at = Column(DateTime, nullable=True)
    courier_payout_reference = Column(String(80), nullable=True)
    failure_reason = Column(String(255), nullable=True)
    refunded_at = Column(DateTime, nullable=True)
    refund_reference = Column(String(80), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class GroceryStorePayout(Base):
    """Le versement du soir d'un magasin (GRO-9, GRC-04) : les commandes
    livrées dans la journée, nettes du forfait Pokou et des frais de
    paiement. Aucune facture, aucun paiement à faire par le magasin."""
    __tablename__ = "grocery_store_payouts"

    id = Column(Integer, primary_key=True, index=True)
    store_id = Column(Integer, ForeignKey("grocery_stores.id", ondelete="CASCADE"), nullable=False, index=True)
    day = Column(Date, nullable=False, index=True)
    orders_count = Column(Integer, nullable=False)
    sales_total = Column(Integer, nullable=False)
    pokou_fees = Column(Integer, nullable=False)
    payment_fees = Column(Integer, nullable=False)
    net = Column(Integer, nullable=False)
    reference = Column(String(80), nullable=True)
    paid_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    paid_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    __table_args__ = (UniqueConstraint("store_id", "day", name="uq_grocery_payout_store_day"),)


__all__ = ["GroceryStore", "GroceryOrder", "GroceryStorePayout"]
