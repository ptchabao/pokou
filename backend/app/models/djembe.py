"""Djembé — billetterie de spectacles (lot 3, cahier section 14, maquette
section 41, CGU article 11, CGV F1 et F2).

L'argent des billets est gardé par le prestataire de paiement jusqu'au
spectacle, puis versé à l'organisateur 48 h après (BM-16). Dans Pokou, ce
séquestre est un REGISTRE : chaque commande porte l'état de son argent
(retenu → libéré au versement, ou remboursé), et le versement est déclenché
et tracé depuis la console, jamais viré automatiquement.

Le billet porte un secret connu du serveur, du seul détenteur actuel et du
contrôle des entrées de l'organisateur : le code affiché est un HMAC de la
fenêtre de 30 secondes en cours (comme un TOTP). Une capture d'écran ne
passe plus 30 secondes plus tard ; donner le billet change le secret.
"""
from datetime import datetime

from sqlalchemy import Boolean, Column, DateTime, ForeignKey, Integer, String, Text, UniqueConstraint

from app.core.database import Base


class DjembeOrganizer(Base):
    """L'espace organisateur, ouvert par un commercial depuis la console
    (DJB-04), sur un compte Pokou certifié Pro validé."""
    __tablename__ = "djembe_organizers"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    #: Le nom commercial du dossier Pro (« Lomé Live Démo »).
    name = Column(String(160), nullable=False)
    country = Column(String(2), nullable=False, index=True)
    city = Column(String(80), nullable=True)
    #: ACTIVE | SUSPENDED (par l'équipe). Une dette d'annulation impayée ne
    #: suspend pas l'espace : elle empêche d'ouvrir une billetterie (F2).
    status = Column(String(10), nullable=False, default="ACTIVE", index=True)
    #: Où l'organisateur reçoit ses versements (« Banque Démo •• 2207 » ou
    #: un compte Mobile Money), tel que le commercial l'a relevé.
    payout_account = Column(String(120), nullable=True)
    #: Le commercial (compte de la console) qui a ouvert l'espace.
    opened_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    opened_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    note = Column(String(500), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class DjembeShow(Base):
    """Un spectacle et sa billetterie.

    ON_SALE → (POSTPONED, toujours en vente) → ENDED au versement ;
    CANCELLED (par l'organisateur) ; CANCELLED_AUTHORITIES (requalifié par
    l'équipe : l'organisateur ne doit que les frais de paiement).
    """
    __tablename__ = "djembe_shows"

    id = Column(Integer, primary_key=True, index=True)
    organizer_id = Column(Integer, ForeignKey("djembe_organizers.id", ondelete="CASCADE"), nullable=False, index=True)
    title = Column(String(160), nullable=False)
    artist = Column(String(160), nullable=True)
    #: CONCERT | HUMOUR | THEATRE | FESTIVAL | AUTRE
    category = Column(String(10), nullable=False, default="CONCERT", index=True)
    country = Column(String(2), nullable=False, index=True)
    city = Column(String(80), nullable=False, index=True)
    venue = Column(String(200), nullable=False)
    description = Column(Text, nullable=True)
    starts_at = Column(DateTime, nullable=False, index=True)
    ends_at = Column(DateTime, nullable=True)
    doors_at = Column(DateTime, nullable=True)
    #: Les ventes ferment au début du spectacle, sauf date plus tôt.
    sales_close_at = Column(DateTime, nullable=True)
    #: XOF pour l'Afrique de l'Ouest ; le prix affiché est le prix payé (DJB-01).
    currency = Column(String(3), nullable=False, default="XOF")
    status = Column(String(24), nullable=False, default="ON_SALE", index=True)
    #: Report : la date d'origine. Remboursement à la demande jusqu'à
    #: 7 jours avant la nouvelle date (F2).
    postponed_from = Column(DateTime, nullable=True)
    cancelled_at = Column(DateTime, nullable=True)
    cancel_reason = Column(String(255), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class DjembeTicketCategory(Base):
    """Standard, VIP… Un prix à 0 : gratuit, sur réservation, sans commission."""
    __tablename__ = "djembe_ticket_categories"

    id = Column(Integer, primary_key=True, index=True)
    show_id = Column(Integer, ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False, index=True)
    name = Column(String(60), nullable=False)
    description = Column(String(160), nullable=True)
    price = Column(Integer, nullable=False, default=0)
    capacity = Column(Integer, nullable=False)
    position = Column(Integer, nullable=False, default=0)


class DjembeOrder(Base):
    """Un achat de billets : la commande ET l'état de son argent.

    `status` : PENDING (paiement ouvert) | PAID | CANCELLED (paiement
    abandonné) | REFUNDED (billets annulés, argent rendu ou à rendre).
    `escrow` : NONE (gratuit) | HELD (retenu par le prestataire) | RELEASED
    (versé à l'organisateur) | REFUND_PENDING (remboursement à faire depuis
    la console) | REFUNDED.
    """
    __tablename__ = "djembe_orders"

    id = Column(Integer, primary_key=True, index=True)
    buyer_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    show_id = Column(Integer, ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False, index=True)
    category_id = Column(Integer, ForeignKey("djembe_ticket_categories.id", ondelete="CASCADE"), nullable=False)
    quantity = Column(Integer, nullable=False)
    unit_price = Column(Integer, nullable=False)
    amount = Column(Integer, nullable=False)
    currency = Column(String(3), nullable=False, default="XOF")
    #: « Offrir à un proche » : les billets sont à son nom (DJB-02).
    beneficiary_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True, index=True)
    #: mobile_money | card | free
    method = Column(String(16), nullable=False, default="mobile_money")
    status = Column(String(10), nullable=False, default="PENDING", index=True)
    escrow = Column(String(16), nullable=False, default="NONE", index=True)
    #: 8 % hors frais de paiement, et les frais du prestataire, retenus au
    #: versement (F1). Calculés au paiement.
    commission = Column(Integer, nullable=False, default=0)
    payment_fee = Column(Integer, nullable=False, default=0)
    paid_at = Column(DateTime, nullable=True)
    refund_requested_at = Column(DateTime, nullable=True)
    refund_reason = Column(String(255), nullable=True)
    refunded_at = Column(DateTime, nullable=True)
    refunded_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    refund_reference = Column(String(80), nullable=True)
    payout_id = Column(Integer, ForeignKey("djembe_payouts.id", ondelete="SET NULL"), nullable=True, index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)


class DjembeTicket(Base):
    """Un billet nominatif. VALID | USED | CANCELLED (spectacle annulé ou
    commande remboursée)."""
    __tablename__ = "djembe_tickets"

    id = Column(Integer, primary_key=True, index=True)
    order_id = Column(Integer, ForeignKey("djembe_orders.id", ondelete="CASCADE"), nullable=False, index=True)
    show_id = Column(Integer, ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False, index=True)
    category_id = Column(Integer, ForeignKey("djembe_ticket_categories.id", ondelete="CASCADE"), nullable=False)
    holder_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    #: « Billet 1 sur 2 ».
    seq = Column(Integer, nullable=False, default=1)
    #: Le secret du code tournant (hex, 32 octets). Jamais journalisé ;
    #: remplacé à chaque don du billet.
    secret = Column(String(64), nullable=False)
    status = Column(String(10), nullable=False, default="VALID", index=True)
    used_at = Column(DateTime, nullable=True)
    used_gate = Column(String(40), nullable=True)
    #: Le don à un contact : qui l'avait avant, et quand (la revente hors
    #: Pokou est interdite ; un don est gratuit).
    given_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    given_at = Column(DateTime, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class DjembeEntry(Base):
    """Le journal du contrôle des entrées (DJE-6) : chaque billet visé, en
    ligne ou rejoué depuis la liste hors ligne."""
    __tablename__ = "djembe_entries"

    id = Column(Integer, primary_key=True, index=True)
    show_id = Column(Integer, ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False, index=True)
    ticket_id = Column(Integer, ForeignKey("djembe_tickets.id", ondelete="SET NULL"), nullable=True, index=True)
    #: VALID | ALREADY_USED | INVALID | CANCELLED
    result = Column(String(14), nullable=False)
    gate = Column(String(40), nullable=True)
    offline = Column(Boolean, nullable=False, default=False)
    scanned_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    scanned_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class DjembePayout(Base):
    """Le versement d'un spectacle à l'organisateur, 48 h après la fin
    (F1), déclenché et tracé depuis la console."""
    __tablename__ = "djembe_payouts"

    id = Column(Integer, primary_key=True, index=True)
    organizer_id = Column(Integer, ForeignKey("djembe_organizers.id", ondelete="CASCADE"), nullable=False, index=True)
    show_id = Column(Integer, ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    gross = Column(Integer, nullable=False)
    commission = Column(Integer, nullable=False)
    payment_fees = Column(Integer, nullable=False)
    #: Les sommes dues après une annulation, retirées de ce versement (F2).
    deductions = Column(Integer, nullable=False, default=0)
    net = Column(Integer, nullable=False)
    reference = Column(String(80), nullable=True)
    paid_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    paid_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class DjembeCharge(Base):
    """Ce que l'organisateur doit après une annulation (F2) : les 8 % sur
    les billets vendus et les frais de paiement des remboursements.

    OPEN (dû : pas de nouvelle billetterie) | DEDUCTED (retiré d'un
    versement) | SETTLED (facturé et réglé, noté par la console) | WAIVED
    (annulation imposée par les autorités : la commission tombe).
    """
    __tablename__ = "djembe_charges"

    id = Column(Integer, primary_key=True, index=True)
    organizer_id = Column(Integer, ForeignKey("djembe_organizers.id", ondelete="CASCADE"), nullable=False, index=True)
    show_id = Column(Integer, ForeignKey("djembe_shows.id", ondelete="CASCADE"), nullable=False, index=True)
    #: COMMISSION | REFUND_FEES
    kind = Column(String(12), nullable=False)
    amount = Column(Integer, nullable=False)
    status = Column(String(10), nullable=False, default="OPEN", index=True)
    payout_id = Column(Integer, ForeignKey("djembe_payouts.id", ondelete="SET NULL"), nullable=True)
    settled_at = Column(DateTime, nullable=True)
    settled_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    note = Column(String(255), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    __table_args__ = (UniqueConstraint("show_id", "kind", name="uq_djembe_charge_show_kind"),)


__all__ = [
    "DjembeOrganizer", "DjembeShow", "DjembeTicketCategory", "DjembeOrder", "DjembeTicket",
    "DjembeEntry", "DjembePayout", "DjembeCharge",
]
