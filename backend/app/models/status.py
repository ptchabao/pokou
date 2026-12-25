"""Statuts éphémères et leur confidentialité."""
from datetime import datetime
import enum
import uuid

from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Text, Enum as SQLEnum, UniqueConstraint
from sqlalchemy.types import JSON
from sqlalchemy.orm import relationship

from app.core.database import Base


class StatusContentType(str, enum.Enum):
    TEXT = "TEXT"
    IMAGE = "IMAGE"
    VIDEO = "VIDEO"

    def __str__(self):
        return self.value


class Status(Base):
    """Pokou — statut/story façon WhatsApp : visible 24h par mes contacts,
    purgé automatiquement ensuite (voir DataSourceScheduler._status_purge_loop).
    Le contenu est exclusivement stocké dans `StatusRecipient` sous forme de
    chiffrement de bout en bout ; les octets média associés sont opaques."""
    __tablename__ = "statuses"

    id = Column(String(36), primary_key=True, default=lambda: str(uuid.uuid4()))
    user_id = Column(Integer, ForeignKey("users.id"), nullable=False, index=True)
    content_type = Column(SQLEnum(StatusContentType, name="status_content_type"), nullable=False)
    media_asset_id = Column(Integer, ForeignKey("media_assets.id"), nullable=True)
    # Couleur de fond d'un statut TEXTE, choisie par son auteur avant
    # publication. Chaîne hexadécimale et non un index dans une palette
    # figée : la palette de l'app peut changer sans réécrire les statuts
    # déjà publiés.
    background_color = Column(String(9), nullable=True)
    # Format « clé de statut » (sk1) : le contenu est chiffré UNE fois avec
    # une clé tirée pour ce statut, et seule cette clé est enveloppée pour
    # chaque destinataire (et pour l'auteur) dans `StatusRecipient`. Le
    # format précédent scellait tout le contenu avec le cliquet des messages
    # directs, dont chaque clé ne sert qu'une fois : un cache vidé ou une
    # réinstallation laissait le statut définitivement sous cadenas. Nul
    # pour les statuts de l'ancien format, qui expirent en 24 h.
    # {"v": 1, "iv": base64, "ciphertext": base64} — opaque pour le serveur.
    encrypted_body = Column(JSON, nullable=True)
    # Extrait musical joint à un statut PHOTO : un second bloc chiffré,
    # aussi opaque que le média principal (sa clé voyage dans le contenu
    # chiffré). Une colonne plutôt qu'un nouveau type de statut : le statut
    # reste une photo, la musique l'accompagne.
    audio_asset_id = Column(Integer, ForeignKey("media_assets.id"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)
    expires_at = Column(DateTime, nullable=False, index=True)

    user = relationship("User")
    media_asset = relationship("MediaAsset", foreign_keys=[media_asset_id])
    audio_asset = relationship("MediaAsset", foreign_keys=[audio_asset_id])
    views = relationship("StatusView", cascade="all, delete-orphan", backref="status")
    recipients = relationship("StatusRecipient", cascade="all, delete-orphan", backref="status")
    rewrap_requests = relationship("StatusRewrapRequest", cascade="all, delete-orphan", backref="status")


class StatusRecipient(Base):
    """Enveloppe E2EE individuelle, scellée par l'auteur pour un spectateur.

    `encryption` vaut « v1 » (ancien format : tout le contenu scellé avec le
    cliquet, ouvrable une seule fois) ou « sk1 » (seule la clé du statut,
    scellée à la clé d'identité du destinataire — ouvrable autant de fois
    que nécessaire). Au format sk1, l'auteur a SA propre ligne : c'est ce
    qui lui permet de relire ses statuts après une réinstallation."""
    __tablename__ = "status_recipients"

    id = Column(Integer, primary_key=True)
    status_id = Column(String(36), ForeignKey("statuses.id", ondelete="CASCADE"), nullable=False, index=True)
    recipient_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    encryption = Column(String(32), nullable=False)
    ciphertext = Column(Text, nullable=False)
    envelope = Column(JSON, nullable=False)

    recipient = relationship("User")

    __table_args__ = (
        UniqueConstraint("status_id", "recipient_id", name="uq_status_recipient_status_user"),
    )


class StatusRewrapRequest(Base):
    """Demande de ré-enveloppe d'un statut sk1 (le « reçu de nouvel essai »
    des statuts, voir app/api/v1/media/status_rewrap.py).

    Un destinataire qui change de téléphone (ou réinstalle Pokou) a une
    NOUVELLE clé d'identité : l'enveloppe que l'auteur avait scellée pour
    l'ancienne ne s'ouvre plus chez lui. Il le signale ; le téléphone de
    l'auteur ouvre SA propre enveloppe, ré-enveloppe la clé du statut pour
    l'identité publiée aujourd'hui par le destinataire, et la dépose. Elle
    remplace alors l'ancienne dans `StatusRecipient`.

    Le serveur ne voit passer que des clés PUBLIQUES (`identity_key`, celle
    que le destinataire publie au moment de la demande) et des enveloppes
    scellées. Une ligne par (statut, destinataire) ; elle disparaît avec le
    statut, qu'il soit supprimé ou purgé à l'expiration.
    """
    __tablename__ = "status_rewrap_requests"
    __table_args__ = (
        UniqueConstraint("status_id", "requester_id", name="uq_status_rewrap_status_requester"),
    )

    id = Column(String(36), primary_key=True, default=lambda: str(uuid.uuid4()))
    status_id = Column(String(36), ForeignKey("statuses.id", ondelete="CASCADE"), nullable=False, index=True)
    requester_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    author_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    #: La clé d'identité (publique, base64) que le destinataire publiait au
    #: moment de sa demande : l'enveloppe déposée doit la viser.
    identity_key = Column(String(64), nullable=False)
    #: PENDING (en attente de l'auteur), DELIVERED (nouvelle enveloppe
    #: déposée), UNAVAILABLE (l'auteur n'a plus la clé du statut).
    state = Column(String(12), nullable=False, default="PENDING", index=True)
    #: Recopiée du statut : la demande ne lui survit pas.
    expires_at = Column(DateTime, nullable=False, index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)


class StatusPrivacy(Base):
    """Pokou — qui peut voir MES statuts (Profil > Statuts).

    L'audience est décidée par l'AUTEUR, pas par le spectateur : c'est la
    sémantique de WhatsApp, et la seule qui tienne — sinon il suffirait
    d'ajouter quelqu'un à son carnet d'adresses pour s'inviter dans ses
    statuts.

    `mode` :
      CONTACTS — mes contacts (défaut, en l'absence de ligne) ;
      NOBODY   — personne ;
      EXCEPT   — mes contacts SAUF ceux listés dans StatusPrivacyEntry ;
      ONLY     — uniquement ceux listés dans StatusPrivacyEntry.
    """
    __tablename__ = "status_privacy"

    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), primary_key=True)
    mode = Column(String(10), nullable=False, default="CONTACTS")
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)

    user = relationship("User")
    entries = relationship("StatusPrivacyEntry", cascade="all, delete-orphan", backref="privacy")


class StatusPrivacyEntry(Base):
    """La liste que `StatusPrivacy.mode` interprète : exclusions en mode
    EXCEPT, autorisations en mode ONLY. Une table plutôt qu'une colonne JSON —
    ce sont des références à des utilisateurs, avec l'intégrité qui va avec."""
    __tablename__ = "status_privacy_entries"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(
        Integer, ForeignKey("status_privacy.user_id", ondelete="CASCADE"), nullable=False, index=True
    )
    target_user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)

    target = relationship("User", foreign_keys=[target_user_id])


class StatusView(Base):
    """Une ligne par (statut, spectateur) — WhatsApp-style 'vu par'."""
    __tablename__ = "status_views"

    id = Column(Integer, primary_key=True, index=True)
    status_id = Column(String(36), ForeignKey("statuses.id"), nullable=False, index=True)
    viewer_id = Column(Integer, ForeignKey("users.id"), nullable=False, index=True)
    viewed_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    #: Le cœur posé sur le statut (« Vu par » : seul l'auteur le voit).
    liked_at = Column(DateTime, nullable=True)

    viewer = relationship("User")

    __table_args__ = (UniqueConstraint("status_id", "viewer_id", name="uq_status_view_status_viewer"),)
