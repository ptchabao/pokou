"""Pokou certifié : l'abonnement qui porte le badge et ouvre le mode preuve.

L'identité est vérifiée par le NOM DU TITULAIRE DU WALLET qui a payé : un
wallet mobile money est ouvert sur pièce d'identité chez l'opérateur, ce
nom-là est donc déjà vérifié par quelqu'un d'autre. Pokou ne demande pas de
pièce, il compare.
"""
from datetime import datetime

from sqlalchemy import JSON, Boolean, Column, DateTime, ForeignKey, Integer, String

from app.core.database import Base


class CertifiedSubscription(Base):
    __tablename__ = "certified_subscriptions"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    plan = Column(String(24), nullable=False, default="PARTICULIER_MONTHLY")
    #: TRIAL : mode preuve ouvert, pas de badge (CERT-11).
    #: ACTIVE : payé, noms concordants, badge affiché.
    #: NAME_MISMATCH : payé, mais le nom du wallet diffère du nom affiché.
    #: EXPIRED : période échue, plus de badge ni de mode preuve.
    status = Column(String(16), nullable=False, default="TRIAL", index=True)
    trial_ends_at = Column(DateTime, nullable=True)
    current_period_end = Column(DateTime, nullable=True)
    #: Le nom du titulaire, tel que la passerelle le renvoie. Jamais modifié
    #: par la personne : c'est la référence.
    wallet_holder_name = Column(String(160), nullable=True)
    #: L'opérateur du wallet qui a payé (« Mixx by Yas », « Flooz »), tel
    #: que la passerelle le renvoie : c'est lui qui a vérifié le nom
    #: (maquette « 3. Badge actif » : « Nom vérifié par … »).
    wallet_operator = Column(String(60), nullable=True)
    first_paid_at = Column(DateTime, nullable=True)
    #: Vrai si c'est CET abonnement qui a allumé `User.is_verified`. Une
    #: expiration ne retire que ce qu'elle a posé : une certification
    #: accordée par l'équipe survit à la fin de l'abonnement.
    badge_granted = Column(Boolean, default=False, nullable=False)
    #: Les rappels déjà envoyés : {étape: échéance}, pour ne les envoyer
    #: qu'une fois par échéance (voir services/certified/reminders.py).
    reminders_sent = Column(JSON, nullable=True)
    #: Pause volontaire (maquette « Mettre en pause ») : le badge et le mode
    #: preuve des nouveaux messages s'arrêtent, l'abonnement continue de
    #: courir ; réactivable jusqu'à `current_period_end`. Statut ON_HOLD.
    held_at = Column(DateTime, nullable=True)
    #: Achat intégré iPhone : l'identifiant d'origine de la transaction
    #: Apple (`originalTransactionId`). Un même achat ne certifie qu'un seul
    #: compte Pokou (pas de rejeu d'un reçu sur un autre compte).
    app_store_original_transaction_id = Column(String(64), nullable=True, index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class CertifiedProApplication(Base):
    """Pokou certifié Pro (maquettes Pro 1 à 5).

    Le justificatif d'abord, le paiement ensuite : le support vérifie sous
    48 h, et la formule Pro ne se paie qu'une fois le dossier validé. Le
    profil Pro montre le NOM COMMERCIAL en premier, puis « Géré par » suivi
    du nom vérifié de la personne (celui du badge Pokou certifié).
    """
    __tablename__ = "certified_pro_applications"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    business_name = Column(String(160), nullable=False)
    activity = Column(String(120), nullable=False)
    city = Column(String(80), nullable=True)
    #: « Adresse ou repère » (maquette Pro 2), affichée sur le profil Pro
    #: comme « Adresse déclarée ».
    address = Column(String(200), nullable=True)
    #: Registre de commerce, carte professionnelle, patente… Visible du seul
    #: support, jamais affiché sur le profil.
    document_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    #: RCCM | NIF | RECEPISSE : le profil dit « RCCM vérifié par le support ».
    document_type = Column(String(12), nullable=True)
    #: Le nom tel qu'il figure sur le justificatif, relevé par le support
    #: quand il diffère du nom commercial (maquette Pro 4 : « Utiliser
    #: « Ets Mensah et Fils » »). Jamais rempli par la personne.
    document_name = Column(String(160), nullable=True)
    #: Les horaires d'ouverture du profil Pro (maquette Pro 5), en JSON :
    #: {"days": [1..7], "open": "07:00", "close": "18:00"} (1 = lundi).
    hours = Column(JSON, nullable=True)
    #: Le premier paiement de la formule Pro : « Pokou certifié Pro depuis… ».
    pro_since = Column(DateTime, nullable=True)
    #: PENDING (en vérification) | CORRECTION (justificatif à corriger)
    #: | APPROVED (payable) | REJECTED
    status = Column(String(12), nullable=False, default="PENDING", index=True)
    review_note = Column(String(500), nullable=True)
    submitted_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    #: L'engagement affiché à la personne : réponse sous 48 h.
    review_due_at = Column(DateTime, nullable=False)
    reviewed_at = Column(DateTime, nullable=True)
    reviewer_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)


class CertifiedIdentity(Base):
    """La pièce d'identité qui vérifie le nom (maquette « Pokou certifié 8 »).

    Sans selfie : la pièce suffit. Le support compare le nom lu sur la pièce
    au nom saisi ; la pièce est chiffrée et supprimée 30 jours après la
    décision (voir services/certified/reminders.py::purge_identity_documents).
    Pokou ne garde que le nom vérifié et la date.
    """
    __tablename__ = "certified_identities"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, unique=True, index=True)
    #: CNI | PASSPORT | VOTER_CARD
    document_type = Column(String(12), nullable=False)
    front_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    back_media_id = Column(Integer, ForeignKey("media_assets.id", ondelete="SET NULL"), nullable=True)
    #: « Nom lu sur ta pièce », corrigeable par la personne.
    name_read = Column(String(160), nullable=False)
    consent_at = Column(DateTime, nullable=False)
    #: PENDING | APPROVED | REJECTED
    status = Column(String(10), nullable=False, default="PENDING", index=True)
    review_note = Column(String(500), nullable=True)
    submitted_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    review_due_at = Column(DateTime, nullable=False)
    reviewed_at = Column(DateTime, nullable=True)
    reviewer_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True)
    documents_purged_at = Column(DateTime, nullable=True)
