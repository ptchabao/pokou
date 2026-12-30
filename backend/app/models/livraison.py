"""Honam Livraison (lot 2) : colis entre deux personnes et achats Assimé
livrés par un coursier Win Pokou (cahier v4.0, sections 11.14, 12.2, 11.15).

Pokou ne touche jamais l'argent (BM-16) : un prestataire de paiement agréé
[nom à préciser] le garde jusqu'au code du destinataire. Dans nos tables,
c'est un SÉQUESTRE tenu au registre : payé → retenu (HELD) → libéré au code
(RELEASED) ou remboursé (REFUNDED). Les versements (coursier, vendeur,
remboursement) sont DUS à la libération, puis déclenchés et tracés depuis la
console : aucun virement automatique vers un tiers.

Un seul type de course générique (`kind`) : COLIS, ASSIME — et GROCERY plus
tard, sans nouvelle table. Les courses Honam Pharmacie restent dans
`honam_orders`, inchangées.
"""
from datetime import datetime

from sqlalchemy import JSON, Boolean, Column, DateTime, Float, ForeignKey, Integer, String, UniqueConstraint

from app.core.database import Base


class LivraisonShipment(Base):
    """Un envoi : de la prise en charge au code de remise.

    États (voir services/livraison/rules.py:TRANSITIONS) :
    AWAITING_RECIPIENT (le destinataire doit confirmer sa position) →
    AWAITING_PAYMENT (prix fixé) → SEARCHING (payé, argent retenu, on
    cherche un coursier) → ASSIGNED → PICKED_UP → DELIVERED ; avec
    CANCELLED, REFUSED_PICKUP (refus motivé du coursier au retrait),
    REFUSED_DELIVERY (achat Assimé non conforme), RETURNING puis RETURNED
    (destinataire absent).
    """
    __tablename__ = "livraison_shipments"

    id = Column(Integer, primary_key=True, index=True)
    #: COLIS | ASSIME | GROCERY (réservé) — le type de course proposé au coursier.
    kind = Column(String(10), nullable=False, default="COLIS", index=True)
    #: Pays du service (tranches de prix, coursiers du pays).
    country = Column(String(2), nullable=False, index=True)
    status = Column(String(18), nullable=False, default="AWAITING_RECIPIENT", index=True)
    #: L'expéditeur (colis) ou l'acheteuse (Assimé) : celle qui commande.
    sender_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    #: SENDER | RECIPIENT (HLV-04 : le destinataire paie avant le départ du
    #: coursier) ; `payer_id` est le compte qui paie.
    payer = Column(String(10), nullable=False, default="SENDER")
    payer_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    #: Devise d'affichage du payeur (XOF, EUR…) : les montants sont tenus en
    #: FCFA, la contre-valeur en euros se calcule à l'affichage.
    currency = Column(String(3), nullable=False, default="XOF")

    # ── Retrait ──
    pickup_address = Column(String(255), nullable=False)
    pickup_landmark = Column(String(255), nullable=True)
    pickup_latitude = Column(Float, nullable=True)
    pickup_longitude = Column(Float, nullable=True)

    # ── Destinataire ──
    recipient_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    recipient_phone = Column(String(32), nullable=True)
    recipient_name = Column(String(120), nullable=True)
    dropoff_address = Column(String(255), nullable=True)
    dropoff_landmark = Column(String(255), nullable=True)
    dropoff_latitude = Column(Float, nullable=True)
    dropoff_longitude = Column(Float, nullable=True)
    recipient_confirmed_at = Column(DateTime, nullable=True)
    #: Lien envoyé par SMS au destinataire sans Pokou (HLV-01), en empreinte.
    recipient_token_hash = Column(String(64), nullable=True, unique=True, index=True)

    # ── Colis ──
    #: SMALL | MEDIUM | LARGE (+500 FCFA).
    size = Column(String(6), nullable=False, default="SMALL")
    content = Column(String(255), nullable=False, default="")
    #: « Mon colis ne contient rien d'interdit, et je l'emballe avant
    #: l'arrivée du coursier » — obligatoire.
    no_forbidden_ack_at = Column(DateTime, nullable=True)

    # ── Achat Assimé ──
    product_id = Column(Integer, ForeignKey("marketplace_products.id", ondelete="SET NULL"), nullable=True, index=True)
    thread_id = Column(Integer, ForeignKey("assime_threads.id", ondelete="SET NULL"), nullable=True, index=True)
    seller_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    item_price = Column(Integer, nullable=False, default=0)

    # ── Prix, fixé avant le paiement (HLV-02) ──
    distance_km = Column(Float, nullable=True)
    #: Crédits du pack décomptés à la remise : 1, ou 2 au-delà de 10 km (WIN-01).
    credits = Column(Integer, nullable=False, default=1)
    course_price = Column(Integer, nullable=False, default=0)
    large_fee = Column(Integer, nullable=False, default=0)
    service_fee = Column(Integer, nullable=False, default=0)
    total = Column(Integer, nullable=False, default=0)
    quoted_at = Column(DateTime, nullable=True)

    # ── Séquestre ──
    payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True, index=True)
    #: NONE | HELD | RELEASED | REFUNDED | SPLIT (partagé : retour, refus).
    escrow_status = Column(String(10), nullable=False, default="NONE", index=True)
    held_amount = Column(Integer, nullable=False, default=0)
    paid_at = Column(DateTime, nullable=True)
    #: Figés à la libération : ce qui revient à chacun (BM-16, CGV B5).
    commission = Column(Integer, nullable=False, default=0)
    payment_fee = Column(Integer, nullable=False, default=0)
    courier_due = Column(Integer, nullable=False, default=0)
    seller_due = Column(Integer, nullable=False, default=0)
    refund_due = Column(Integer, nullable=False, default=0)
    #: Article non conforme : la course est à la charge de la boutique
    #: (HLV-06), à reprendre sur un prochain versement depuis la console.
    seller_debt = Column(Integer, nullable=False, default=0)
    settled_at = Column(DateTime, nullable=True)

    # ── Course ──
    courier_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    dispatch_started_at = Column(DateTime, nullable=True)
    #: Coursiers qui ont laissé passer la course : elle va au suivant.
    declined_courier_ids = Column(JSON, nullable=True)
    accepted_at = Column(DateTime, nullable=True)
    picked_up_at = Column(DateTime, nullable=True)
    delivered_at = Column(DateTime, nullable=True)
    #: Code de livraison (4 chiffres), montré au seul destinataire.
    delivery_code = Column(String(6), nullable=True)
    code_attempts = Column(Integer, nullable=False, default=0)
    #: Code de retrait (Assimé), montré à la seule vendeuse.
    pickup_code = Column(String(6), nullable=True)
    pickup_code_attempts = Column(Integer, nullable=False, default=0)
    #: La vendeuse a préparé l'article (« Article prêt »).
    item_ready_at = Column(DateTime, nullable=True)
    #: Refus motivé au retrait : TOO_BIG | PACKAGING | FORBIDDEN | NOT_SHOWN | OTHER.
    refusal_reason = Column(String(12), nullable=True)
    refusal_note = Column(String(255), nullable=True)
    #: Destinataire absent (WIN-04) : début de l'attente, appels relayés.
    absent_started_at = Column(DateTime, nullable=True)
    absent_calls = Column(Integer, nullable=False, default=0)
    absent_latitude = Column(Float, nullable=True)
    absent_longitude = Column(Float, nullable=True)
    returned_at = Column(DateTime, nullable=True)
    #: Dernière position du coursier pendant la course, effacée à la remise.
    courier_latitude = Column(Float, nullable=True)
    courier_longitude = Column(Float, nullable=True)
    courier_location_at = Column(DateTime, nullable=True)
    #: Note anonyme de la course (LIV-9), 1 à 5.
    rating = Column(Integer, nullable=True)
    rated_at = Column(DateTime, nullable=True)
    cancelled_at = Column(DateTime, nullable=True)
    cancel_reason = Column(String(255), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class LivraisonEvent(Base):
    """Le fil de suivi d'un envoi : chaque étape, et qui l'a faite."""
    __tablename__ = "livraison_events"

    id = Column(Integer, primary_key=True, index=True)
    shipment_id = Column(Integer, ForeignKey("livraison_shipments.id", ondelete="CASCADE"), nullable=False, index=True)
    actor_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    status = Column(String(18), nullable=False)
    note = Column(String(500), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class LivraisonPayout(Base):
    """Un versement DÛ par le séquestre : au coursier, à la vendeuse, ou un
    remboursement au payeur. Créé à la libération, marqué versé depuis la
    console avec la référence du virement (jamais automatique)."""
    __tablename__ = "livraison_payouts"

    id = Column(Integer, primary_key=True, index=True)
    shipment_id = Column(Integer, ForeignKey("livraison_shipments.id", ondelete="CASCADE"), nullable=False, index=True)
    beneficiary_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    #: COURIER | SELLER | REFUND
    role = Column(String(8), nullable=False)
    amount = Column(Integer, nullable=False)
    #: Le compte Mobile Money qui reçoit (celui du coursier, du vendeur ou
    #: du payeur), relu au moment où le versement devient dû.
    wallet_phone = Column(String(32), nullable=True)
    #: DUE | SENT | CANCELLED
    status = Column(String(10), nullable=False, default="DUE", index=True)
    reference = Column(String(80), nullable=True)
    sent_at = Column(DateTime, nullable=True)
    sent_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)


class LivraisonIncident(Base):
    """Un problème signalé sur un envoi (« Un problème avec ce colis ? »,
    refus pour contenu interdit, litige). Traité depuis la console ; un
    incident peut y être compté comme défaut du coursier (WIN-05)."""
    __tablename__ = "livraison_incidents"

    id = Column(Integer, primary_key=True, index=True)
    shipment_id = Column(Integer, ForeignKey("livraison_shipments.id", ondelete="CASCADE"), nullable=False, index=True)
    reporter_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    #: SENDER | RECIPIENT | COURIER | SELLER | SYSTEM
    reporter_role = Column(String(10), nullable=False)
    #: DAMAGED | NOT_DELIVERED | WRONG_CODE | LATE | FORBIDDEN | BEHAVIOUR | OTHER
    kind = Column(String(14), nullable=False)
    note = Column(String(500), nullable=True)
    #: OPEN | RESOLVED
    status = Column(String(10), nullable=False, default="OPEN", index=True)
    resolution = Column(String(500), nullable=True)
    counted_as_default = Column(Boolean, nullable=False, default=False)
    resolved_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    resolved_at = Column(DateTime, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)


class LivraisonCourierPrefs(Base):
    """Les types de courses qu'un coursier accepte (LIV-15). Sans ligne :
    tous. Liste ouverte : GROCERY s'y ajoutera sans migration."""
    __tablename__ = "livraison_courier_prefs"

    id = Column(Integer, primary_key=True, index=True)
    courier_id = Column(Integer, ForeignKey("honam_couriers.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    #: ["PHARMACIE", "COLIS", "ASSIME"]
    accepted_types = Column(JSON, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class LivraisonProductOption(Base):
    """La remise choisie à la publication d'une annonce Assimé (LIV-10,
    ASM-20) : en main propre seulement, ou aussi par Honam Livraison, avec
    le repère de retrait (visible du coursier seulement)."""
    __tablename__ = "livraison_product_options"
    __table_args__ = (UniqueConstraint("product_id", name="uq_livraison_product_option"),)

    id = Column(Integer, primary_key=True, index=True)
    product_id = Column(Integer, ForeignKey("marketplace_products.id", ondelete="CASCADE"), nullable=False, index=True)
    seller_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    delivery_allowed = Column(Boolean, nullable=False, default=False)
    pickup_landmark = Column(String(255), nullable=True)
    pickup_latitude = Column(Float, nullable=True)
    pickup_longitude = Column(Float, nullable=True)
    updated_at = Column(DateTime, default=datetime.utcnow, nullable=False)
