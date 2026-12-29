"""Tinda — envoi de colis vers le pays (section 13 du cahier, maquette 39).

Deux sortes d'offres : les transporteurs Tinda Pro (sociétés ouvertes par un
commercial Pokou) et les voyageurs particuliers qui vendent les kilos libres
de leurs bagages, avec le badge Pokou certifié Voyageur.

Pokou met en relation et n'est pas transporteur. L'argent du transport est
gardé par le prestataire de paiement ([à préciser]) : ici, une SÉQUESTRE
inscrite au registre (payé → retenu → libéré / remboursé), et chaque
versement est une ligne `TindaPayout` que l'équipe exécute et trace depuis
la console. Aucun virement automatique vers un tiers.

Montants en unités mineures de la devise de l'offre (centimes d'euro, ou
francs CFA entiers) ; poids en grammes, volumes en cm³ : des entiers, pour
qu'aucun arrondi ne s'accumule.
"""
from datetime import datetime

from sqlalchemy import JSON, Boolean, Column, Date, DateTime, ForeignKey, Integer, String, Text

from app.core.database import Base


class TindaCarrier(Base):
    """Une société de transport Tinda Pro, ouverte par un commercial Pokou.

    Jamais en libre inscription : la ligne naît dans la console, après que le
    commercial a vu l'immatriculation (RCCM ou Kbis), l'attestation
    d'assurance et le contrat signé. L'espace n'apparaît que sur ce compte.
    """

    __tablename__ = "tinda_carriers"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    company_name = Column(String(160), nullable=False)
    #: « Kbis et attestation d'assurance vus par Yao » (TIN-P1).
    documents_note = Column(String(300), nullable=True)
    #: Le prénom du commercial Pokou qui a ouvert le compte.
    sales_rep_name = Column(String(80), nullable=True)
    #: Lignes desservies : ["Paris → Lomé", "Lomé → Paris"].
    lines = Column(JSON, nullable=True)
    deposit_point = Column(String(200), nullable=True)
    arrival_agency = Column(String(200), nullable=True)
    #: PENDING_OPENING (créé par la console, à valider avec le commercial dans
    #: l'appli, TIN-P1) → ACTIVE → SUSPENDED.
    status = Column(String(20), nullable=False, default="PENDING_OPENING", index=True)
    #: Pays d'établissement (devise, TVA autoliquidée dans l'UE).
    country = Column(String(2), nullable=True)
    #: Abonnement Tinda Pro : 3 mois offerts, puis facturé par le commercial
    #: (jamais payé dans l'appli). Date de fin de la période réglée.
    trial_until = Column(DateTime, nullable=True)
    paid_until = Column(DateTime, nullable=True)
    activated_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    activated_at = Column(DateTime, nullable=True)
    opened_at = Column(DateTime, nullable=True)
    suspended_reason = Column(String(300), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class TindaTravelerBadge(Base):
    """Le badge Pokou certifié Voyageur d'un voyage : billet vérifié, actif
    le mois du vol (TIN-K3b, K3c).

    Une ligne par voyage. La pièce d'identité est celle de Pokou certifié
    (`CertifiedIdentity`) : déjà vérifiée, seul le billet l'est ici.
    """

    __tablename__ = "tinda_traveler_badges"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    ticket_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    #: Nom lu sur le billet, vol, trajet et date : affichés sur l'offre.
    passenger_name = Column(String(160), nullable=False)
    flight_number = Column(String(20), nullable=True)
    origin = Column(String(80), nullable=False)
    destination = Column(String(80), nullable=False)
    flight_date = Column(Date, nullable=False)
    #: Le mois du voyage, « 2026-12 » : le badge n'est actif que ce mois-là.
    month = Column(String(7), nullable=False, index=True)
    #: PENDING (billet en vérification) → APPROVED | REJECTED ; SUSPENDED
    #: après un second voyage annulé (CGV E3).
    status = Column(String(12), nullable=False, default="PENDING", index=True)
    review_note = Column(String(500), nullable=True)
    submitted_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    reviewed_at = Column(DateTime, nullable=True)
    reviewer_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    #: Comment le mois est réglé : LAUNCH_OFFER (premier mois offert),
    #: POKOU_APP (pokou.app), APP_STORE (iPhone), CONSOLE (réglé auprès de
    #: l'équipe). Vide : en attente du règlement, rien n'est dû avant la
    #: validation.
    paid_via = Column(String(12), nullable=True)
    paid_at = Column(DateTime, nullable=True)
    payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True)
    app_store_transaction_id = Column(String(64), nullable=True, index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class TindaOffer(Base):
    """Un départ de transporteur (TIN-P2) ou des kilos de voyageur (TIN-K4)."""

    __tablename__ = "tinda_offers"

    id = Column(Integer, primary_key=True, index=True)
    #: CARRIER ou TRAVELER.
    kind = Column(String(10), nullable=False, index=True)
    owner_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    carrier_id = Column(Integer, ForeignKey("tinda_carriers.id", ondelete="CASCADE"), nullable=True, index=True)
    badge_id = Column(Integer, ForeignKey("tinda_traveler_badges.id", ondelete="SET NULL"), nullable=True)
    #: PLANE ou BOAT.
    mode = Column(String(5), nullable=False, default="PLANE")
    origin = Column(String(80), nullable=False, index=True)
    destination = Column(String(80), nullable=False, index=True)
    #: Fin des dépôts (transporteur) ou « remise des colis jusqu'au »
    #: (voyageur).
    deposit_deadline = Column(DateTime, nullable=True)
    departure_date = Column(Date, nullable=False, index=True)
    arrival_date = Column(Date, nullable=True)
    #: Capacité en grammes (avion, voyageur) ; en cm³ pour un bateau au m³.
    capacity = Column(Integer, nullable=False)
    #: KG ou M3 (bateau, prix au m³, TIN-P2).
    price_unit = Column(String(3), nullable=False, default="KG")
    #: Prix par kg ou par m³, en unités mineures de `currency`.
    unit_price = Column(Integer, nullable=False)
    currency = Column(String(3), nullable=False, default="EUR")
    #: Point de dépôt (transporteur) ou lieu de remise (voyageur).
    deposit_point = Column(String(200), nullable=True)
    #: Agence à l'arrivée (transporteur) ou remise à l'arrivée (voyageur).
    arrival_point = Column(String(200), nullable=True)
    flight_label = Column(String(80), nullable=True)
    #: Voyageur : provision de douane activée sur l'offre (décision du 20
    #: déc., écran K4).
    customs_provision = Column(Boolean, nullable=False, default=False)
    #: Engagements du voyageur acceptés avant la publication (TDA-06, K4b) :
    #: la date, et la liste des engagements cochés.
    commitments_accepted_at = Column(DateTime, nullable=True)
    commitments = Column(JSON, nullable=True)
    #: OPEN → (transporteur) DEPARTED → ARRIVED → CLEARED → READY → CLOSED ;
    #: CANCELLED (voyage annulé). Un voyageur passe d'OPEN à CLOSED colis par
    #: colis.
    status = Column(String(10), nullable=False, default="OPEN", index=True)
    last_message = Column(String(300), nullable=True)
    cancelled_at = Column(DateTime, nullable=True)
    #: Masquée par l'équipe (console) : n'apparaît plus dans la recherche.
    hidden_by_team = Column(Boolean, nullable=False, default=False)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class TindaBooking(Base):
    """Un colis réservé : chez un transporteur (code TND) ou chez un voyageur
    (code TNK)."""

    __tablename__ = "tinda_bookings"

    id = Column(Integer, primary_key=True, index=True)
    code = Column(String(12), nullable=False, unique=True, index=True)
    offer_id = Column(Integer, ForeignKey("tinda_offers.id", ondelete="CASCADE"), nullable=False, index=True)
    sender_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    #: Le destinataire suit le colis dans Pokou s'il y a un compte.
    recipient_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    recipient_name = Column(String(120), nullable=False)
    recipient_phone = Column(String(32), nullable=True)
    estimated_weight = Column(Integer, nullable=False)
    content = Column(String(200), nullable=False)
    declared_value = Column(Integer, nullable=False)
    #: Marchandise destinée à la vente : déclarée à la douane (TDA-05).
    goods_for_sale = Column(Boolean, nullable=False, default=False)
    goods_category = Column(String(20), nullable=True)
    #: Provision de douane versée avec le transport (voyageur l'ayant
    #: activée, marchandise à vendre), estimée par catégorie.
    customs_provision = Column(Integer, nullable=False, default=0)
    #: AGENCY (retrait à l'agence) ou HONAM (livraison Honam payée à
    #: l'arrivée) ; HAND (remise en main propre, voyageur).
    arrival_option = Column(String(6), nullable=False, default="AGENCY")
    sender_commitments_at = Column(DateTime, nullable=True)

    #: RESERVED → WEIGHED (montant envoyé) → PAID → DEPARTED → ARRIVED →
    #: CLEARED → READY → DELIVERED ; REFUSED (refusé au dépôt ou à la
    #: remise), CANCELLED (annulé avant paiement), REFUNDED (voyage annulé ou
    #: colis non parti), CONTESTED (pesée contestée, en attente du support).
    status = Column(String(10), nullable=False, default="RESERVED", index=True)
    #: Pesée (TIN-P4, K5) : poids réel, volumétrique, volume (bateau).
    weight = Column(Integer, nullable=True)
    volumetric_weight = Column(Integer, nullable=True)
    volume = Column(Integer, nullable=True)
    photo_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    weighed_at = Column(DateTime, nullable=True)
    weighed_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    #: Cases cochées à la pesée : ouvert et vérifié, aucun objet interdit,
    #: marchandise déclarée.
    checks = Column(JSON, nullable=True)
    #: Prix du transport, en unités mineures de `currency`.
    amount = Column(Integer, nullable=True)
    currency = Column(String(3), nullable=False, default="EUR")
    refusal_reason = Column(String(300), nullable=True)
    contest_reason = Column(String(300), nullable=True)

    #: Paiement et séquestre.
    payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="SET NULL"), nullable=True)
    payment_method = Column(String(16), nullable=True)
    paid_at = Column(DateTime, nullable=True)
    #: NONE → HELD (payé, gardé) → RELEASED (libéré : départ du
    #: transporteur, code du destinataire pour un voyageur) → PAID_OUT
    #: (versement exécuté depuis la console) ; REFUNDED.
    escrow_status = Column(String(10), nullable=False, default="NONE", index=True)
    released_at = Column(DateTime, nullable=True)
    #: Décompte au versement (CGV E2) : commission HT, TVA sur la commission
    #: (voyageur particulier de l'UE), frais de paiement, net versé.
    commission = Column(Integer, nullable=True)
    commission_vat = Column(Integer, nullable=True)
    payment_fee = Column(Integer, nullable=True)
    net_amount = Column(Integer, nullable=True)

    #: Code du destinataire : clôt l'envoi (et paie le voyageur).
    recipient_code = Column(String(6), nullable=True)
    recipient_code_attempts = Column(Integer, nullable=False, default=0)
    delivered_at = Column(DateTime, nullable=True)

    #: Douane : quittance présentée par le voyageur, puis régularisée.
    customs_receipt_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    customs_receipt_amount = Column(Integer, nullable=True)
    #: NONE, HELD, RECEIPT (quittance envoyée), SETTLED.
    customs_status = Column(String(8), nullable=False, default="NONE")
    #: Note donnée par l'expéditeur au transporteur ou au voyageur (1 à 5), et
    #: par le voyageur à l'expéditeur (« Noter Sika », K6).
    rating = Column(Integer, nullable=True)
    owner_rating = Column(Integer, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class TindaBookingEvent(Base):
    """Une étape du colis (TIN-5) : affichée au client et au destinataire."""

    __tablename__ = "tinda_booking_events"

    id = Column(Integer, primary_key=True, index=True)
    booking_id = Column(Integer, ForeignKey("tinda_bookings.id", ondelete="CASCADE"), nullable=False, index=True)
    status = Column(String(10), nullable=False)
    note = Column(String(300), nullable=True)
    actor_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    at = Column(DateTime, default=datetime.utcnow, nullable=False)


class TindaPayout(Base):
    """Un mouvement à exécuter hors de Pokou, déclenché et tracé depuis la
    console : versement au transporteur ou au voyageur, remboursement de
    l'expéditeur, provision de douane, frais dus par un voyageur.

    `DUE` à la naissance ; `DONE` quand l'équipe a exécuté le mouvement chez
    le prestataire et en a noté la référence. Rien n'est viré
    automatiquement.
    """

    __tablename__ = "tinda_payouts"

    id = Column(Integer, primary_key=True, index=True)
    booking_id = Column(Integer, ForeignKey("tinda_bookings.id", ondelete="CASCADE"), nullable=True, index=True)
    offer_id = Column(Integer, ForeignKey("tinda_offers.id", ondelete="SET NULL"), nullable=True, index=True)
    #: CARRIER, TRAVELER, REFUND (expéditeur), CUSTOMS (provision au
    #: voyageur), CUSTOMS_REFUND (différence rendue à l'expéditeur),
    #: CUSTOMS_DUE (complément demandé à l'expéditeur), FEES_DUE (frais de
    #: paiement des remboursements, dus par le voyageur — CGV E3).
    kind = Column(String(14), nullable=False, index=True)
    #: À qui va l'argent (ou qui le doit, pour les lignes *_DUE).
    user_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    amount = Column(Integer, nullable=False)
    currency = Column(String(3), nullable=False)
    status = Column(String(9), nullable=False, default="DUE", index=True)
    reference = Column(String(120), nullable=True)
    note = Column(String(300), nullable=True)
    done_at = Column(DateTime, nullable=True)
    done_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)


class TindaIncident(Base):
    """Un incident à traiter par le support : pesée contestée, voyage annulé,
    colis abîmé ou perdu, autre."""

    __tablename__ = "tinda_incidents"

    id = Column(Integer, primary_key=True, index=True)
    kind = Column(String(16), nullable=False, index=True)
    booking_id = Column(Integer, ForeignKey("tinda_bookings.id", ondelete="CASCADE"), nullable=True, index=True)
    offer_id = Column(Integer, ForeignKey("tinda_offers.id", ondelete="SET NULL"), nullable=True, index=True)
    reporter_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    #: La personne mise en cause (voyageur, transporteur).
    against_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    note = Column(Text, nullable=True)
    #: OPEN → RESOLVED.
    status = Column(String(8), nullable=False, default="OPEN", index=True)
    resolution = Column(String(500), nullable=True)
    resolved_by_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    resolved_at = Column(DateTime, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)


class TindaTravelerRecord(Base):
    """Le dossier d'un voyageur : avertissement, suspension (CGV E3)."""

    __tablename__ = "tinda_traveler_records"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    cancelled_trips = Column(Integer, nullable=False, default=0)
    warned_at = Column(DateTime, nullable=True)
    suspended_at = Column(DateTime, nullable=True)
    suspended_reason = Column(String(300), nullable=True)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class TindaAlert(Base):
    """« Pas de vol à ta date ? Crée une alerte » (TIN-1c) : prévenu dès
    qu'un voyageur publie ce trajet."""

    __tablename__ = "tinda_alerts"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    origin = Column(String(80), nullable=False)
    destination = Column(String(80), nullable=False)
    arrive_before = Column(Date, nullable=True)
    weight = Column(Integer, nullable=True)
    active = Column(Boolean, nullable=False, default=True)
    last_notified_at = Column(DateTime, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
