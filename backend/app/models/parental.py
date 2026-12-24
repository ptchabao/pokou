"""Contrôle parental (13 à 17 ans) et compte géré par le parent (moins de 13).

Le parent est un compte Pokou majeur. Il lie l'enfant en scannant un code
affiché sur le téléphone de l'enfant, crée son code PIN parental, règle le
compte et reçoit des alertes. Il ne lit JAMAIS les messages : ils sont
chiffrés de bout en bout, et aucune route ne les lui expose.
"""
from datetime import datetime

from sqlalchemy import Boolean, Column, DateTime, ForeignKey, Integer, String
from sqlalchemy.types import JSON

from app.core.database import Base


class ParentalLink(Base):
    __tablename__ = "parental_links"

    id = Column(Integer, primary_key=True, index=True)
    child_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    #: Vide tant que le parent n'a pas confirmé.
    parent_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=True, index=True)
    #: PENDING (code affiché, parent pas encore là), ACTIVE, ENDED.
    status = Column(String(10), nullable=False, default="PENDING", index=True)
    pairing_code = Column(String(16), nullable=True, unique=True, index=True)
    code_expires_at = Column(DateTime, nullable=True)
    pin_hash = Column(String(255), nullable=True)
    pin_failures = Column(Integer, nullable=False, default=0, server_default="0")
    pin_locked_until = Column(DateTime, nullable=True)
    #: CONTACTS : ses contacts ; APPROVED : seulement ceux que le parent approuve.
    who_can_contact = Column(String(10), nullable=False, default="CONTACTS", server_default="CONTACTS")
    allow_groups = Column(Boolean, nullable=False, default=True, server_default="true")
    show_profile = Column(Boolean, nullable=False, default=True, server_default="true")
    allow_statuses = Column(Boolean, nullable=False, default=True, server_default="true")
    allow_griot = Column(Boolean, nullable=False, default=True, server_default="true")
    allow_baba = Column(Boolean, nullable=False, default=True, server_default="true")
    confirmed_at = Column(DateTime, nullable=True)
    ended_at = Column(DateTime, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class ParentalApprovedContact(Base):
    """Une personne que le parent a approuvée pour cet enfant."""

    __tablename__ = "parental_approved_contacts"

    id = Column(Integer, primary_key=True, index=True)
    link_id = Column(Integer, ForeignKey("parental_links.id", ondelete="CASCADE"), nullable=False, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class ParentalRequest(Base):
    """Une personne inconnue a voulu écrire à l'enfant ; l'enfant peut
    demander l'accord de son parent."""

    __tablename__ = "parental_requests"

    id = Column(Integer, primary_key=True, index=True)
    link_id = Column(Integer, ForeignKey("parental_links.id", ondelete="CASCADE"), nullable=False, index=True)
    other_user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False)
    #: WAITING (l'enfant n'a pas encore demandé), ASKED (le parent doit
    #: trancher), APPROVED, REFUSED, DISMISSED (bloqué par l'enfant).
    status = Column(String(10), nullable=False, default="WAITING", index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    decided_at = Column(DateTime, nullable=True)


class ParentalAlert(Base):
    __tablename__ = "parental_alerts"

    id = Column(Integer, primary_key=True, index=True)
    link_id = Column(Integer, ForeignKey("parental_links.id", ondelete="CASCADE"), nullable=False, index=True)
    #: new_contact, new_group, photo_changed, name_changed
    kind = Column(String(20), nullable=False)
    detail = Column(String(120), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)
