"""Marché : annonces, vendeurs, paiements et publicité."""
from datetime import datetime

from sqlalchemy import Column, Integer, String, DateTime, Boolean, JSON, ForeignKey, Float, Text, UniqueConstraint, Numeric
from sqlalchemy.orm import relationship

from app.core.database import Base


class MarketplaceProduct(Base):
    """Produit publié par un utilisateur dans son catalogue Pokou."""
    __tablename__ = "marketplace_products"

    id = Column(Integer, primary_key=True, index=True)
    seller_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    name = Column(String(255), nullable=False)
    description = Column(Text, nullable=True)
    category = Column(String(64), nullable=False, default="AUTRE")
    location = Column(String(255), nullable=True)
    latitude = Column(Float, nullable=True)
    longitude = Column(Float, nullable=True)
    price = Column(Numeric(12, 2), nullable=False)
    currency = Column(String(8), nullable=False, default="XOF")
    image_media_id = Column(Integer, ForeignKey("media_assets.id"), nullable=True)
    #: Retiré par la MODÉRATION. Réversible par l'équipe.
    is_active = Column(Boolean, nullable=False, default=True)
    #: Supprimé par SON VENDEUR — et c'est une colonne distincte de
    #: `is_active`, pas un raccourci.
    #:
    #: Les deux retirent l'annonce du marché, mais ne se défont pas de la
    #: même main : l'équipe peut remettre en ligne ce qu'elle a modéré, elle
    #: ne doit PAS pouvoir ressusciter ce qu'un vendeur a supprimé. Les
    #: confondre ferait réapparaître, sur un geste de modération, une annonce
    #: que son auteur avait retirée.
    #:
    #: Suppression DOUCE, jamais un `DELETE` : la ligne est citée par les
    #: bulles produit des conversations, par le suivi de commande, et par les
    #: enregistrements de boost — pour lesquels quelqu'un a payé. L'effacer
    #: détruirait la trace d'une somme encaissée et laisserait des
    #: conversations pointant dans le vide.
    deleted_at = Column(DateTime, nullable=True, index=True)
    #: ANN-18 : vendue. `buyer_id` désigne l'acheteur sur Pokou (lui seul
    #: pourra noter la vente) ; vide pour une vente hors de Pokou. Le prix
    #: final n'est visible que du vendeur et de l'acheteur.
    sold_at = Column(DateTime, nullable=True, index=True)
    buyer_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    final_price = Column(Integer, nullable=True)
    #: Assimé 6 : l'état de l'article — NEW, VERY_GOOD, GOOD ou TO_REPAIR.
    #: Vide pour les annonces publiées avant la maquette.
    condition = Column(String(16), nullable=True, index=True)
    #: Assimé 6 : « Prix à débattre ».
    negotiable = Column(Boolean, nullable=False, default=False)
    #: Assimé 7 et 9 : en ligne 30 jours, puis l'annonce expire ; le vendeur
    #: la renouvelle. Vide = annonce antérieure, traitée comme en ligne.
    expires_at = Column(DateTime, nullable=True, index=True)
    #: ASM-10 : le rappel « expire dans 3 jours » part UNE fois par échéance —
    #: la date de l'échéance qu'il a prévenue (un renouvellement la change).
    expiry_reminded_for = Column(DateTime, nullable=True)
    #: Assimé 9 : vues de la fiche et discussions ouvertes. Visibles du seul
    #: vendeur.
    views_count = Column(Integer, nullable=False, default=0)
    contacts_count = Column(Integer, nullable=False, default=0)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)

    seller = relationship("User", back_populates="marketplace_products", foreign_keys=[seller_id])
    image_media = relationship("MediaAsset")
    # Galerie ordonnée. Table à part et non une liste JSON de media_id : ce
    # sont de vraies pièces jointes, donc de vraies clés étrangères — un
    # média supprimé ne doit pas laisser un id orphelin dans un blob.
    images = relationship(
        "MarketplaceProductImage",
        cascade="all, delete-orphan",
        backref="product",
        order_by="MarketplaceProductImage.position",
    )


class MarketplaceProductImage(Base):
    """Image secondaire d'un produit — l'image PRINCIPALE reste
    `MarketplaceProduct.image_media_id` (c'est celle des vignettes de liste,
    elle doit être atteignable sans charger la galerie)."""
    __tablename__ = "marketplace_product_images"

    id = Column(Integer, primary_key=True, index=True)
    product_id = Column(
        Integer, ForeignKey("marketplace_products.id", ondelete="CASCADE"), nullable=False, index=True
    )
    media_asset_id = Column(Integer, ForeignKey("media_assets.id"), nullable=False)
    # Ordre voulu par le vendeur — sans lui, la galerie remonterait dans
    # l'ordre arbitraire de la base.
    position = Column(Integer, nullable=False, default=0)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    media = relationship("MediaAsset")


class SellerReview(Base):
    """Avis laissé sur un VENDEUR, pas sur un produit : dans une marketplace
    de mise en relation (aucun paiement encaissé, voir routes/marketplace.py),
    ce qui compte est la confiance dans la personne — elle survit au retrait
    d'un produit de son catalogue.

    Unicité sur (vendeur, auteur) : un avis par personne, modifiable, plutôt
    qu'un empilement qui laisserait gonfler une note à volonté."""
    __tablename__ = "seller_reviews"

    id = Column(Integer, primary_key=True, index=True)
    seller_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    author_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    rating = Column(Integer, nullable=False)  # 1..5, borné par la route
    comment = Column(String(1000), nullable=True)
    #: ANN-19 : la vente notée, et « ce qui s'est bien passé ».
    product_id = Column(Integer, ForeignKey("marketplace_products.id", ondelete="SET NULL"), nullable=True)
    tags = Column(JSON, nullable=True)
    #: Assimé 21 : la réponse du vendeur, une seule, modifiable.
    seller_reply = Column(String(500), nullable=True)
    seller_replied_at = Column(DateTime, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    updated_at = Column(DateTime, default=datetime.utcnow, onupdate=datetime.utcnow, nullable=False)

    seller = relationship("User", foreign_keys=[seller_id])
    author = relationship("User", foreign_keys=[author_id])

    __table_args__ = (UniqueConstraint("seller_id", "author_id", name="uq_seller_review_author"),)


class MarketplacePayment(Base):
    """Paiement Mobile Money d'une fonctionnalité Marketplace.

    Le paiement est séparé des commandes produit : Pokou ne vend pas le
    stock du vendeur, mais des services de visibilité et de confiance.
    """
    __tablename__ = "marketplace_payments"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    kind = Column(String(32), nullable=False, index=True)  # PRODUCT_BOOST | STATUS_BOOST | AD | VERIFICATION
    amount = Column(Integer, nullable=False)
    currency = Column(String(8), nullable=False, default="XOF")
    #: « paydunya » | « stripe » | « web » (page pokou.app pas encore choisie) |
    #: « test » (simulé) ; « semoa » pour les paiements HISTORIQUES (avant le
    #: 26 déc. 2026) — gardés lisibles, plus aucun nouveau.
    provider = Column(String(32), nullable=False, default="paydunya")
    provider_reference = Column(String(255), nullable=True, unique=True, index=True)
    payment_url = Column(String(500), nullable=True)
    status = Column(String(16), nullable=False, default="PENDING", index=True)
    metadata_json = Column(JSON, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    confirmed_at = Column(DateTime, nullable=True)


class MarketplaceBoost(Base):
    """Visibilité payée, active uniquement après confirmation du paiement."""
    __tablename__ = "marketplace_boosts"

    id = Column(Integer, primary_key=True, index=True)
    seller_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    product_id = Column(Integer, ForeignKey("marketplace_products.id", ondelete="CASCADE"), nullable=True, index=True)
    status_id = Column(String(36), ForeignKey("statuses.id", ondelete="CASCADE"), nullable=True, index=True)
    payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="CASCADE"), nullable=False, unique=True)
    starts_at = Column(DateTime, nullable=False)
    expires_at = Column(DateTime, nullable=False, index=True)
    #: 3 (en tête des résultats) ou 7 (résultats et une place dans la bande
    #: des statuts).
    days = Column(Integer, nullable=True)
    #: La place dans les statuts est relue par la modération : PENDING tant
    #: qu'un humain ne l'a pas vue, puis APPROVED ou REJECTED. Les résultats
    #: de recherche, eux, n'attendent pas.
    status_moderation = Column(String(10), nullable=True, index=True)
    #: Ville ciblée — celle de l'annonce. Jamais déduite des messages.
    city = Column(String(80), nullable=True, index=True)
    #: Bilan de la mise en avant (maquette Assimé 17).
    impressions = Column(Integer, default=0, nullable=False)
    status_views = Column(Integer, default=0, nullable=False)
    contacts = Column(Integer, default=0, nullable=False)
    #: « Voir l'annonce » touché depuis le statut sponsorisé.
    opens = Column(Integer, default=0, nullable=False)
    #: Discussions de l'annonce au début de la mise en avant : le bilan dit
    #: « 14 messages reçus, contre 2 avant ».
    contacts_before = Column(Integer, default=0, nullable=False)
    #: Vues par jour : {"2026-11-05": {"results": 12, "status": 4}}.
    daily = Column(JSON, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class MarketplaceFavorite(Base):
    """Une annonce mise de côté (maquette Assimé 12)."""
    __tablename__ = "marketplace_favorites"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    product_id = Column(Integer, ForeignKey("marketplace_products.id", ondelete="CASCADE"), nullable=False, index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    __table_args__ = (UniqueConstraint("user_id", "product_id", name="uq_marketplace_favorite"),)


class MarketplaceAlert(Base):
    """Une recherche enregistrée : prévenir quand une annonce correspond.

    Les critères sont ceux de la recherche, rien d'autre — jamais le
    contenu des discussions."""
    __tablename__ = "marketplace_alerts"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    query = Column(String(120), nullable=True)
    category = Column(String(64), nullable=True)
    location = Column(String(255), nullable=True)
    max_price = Column(Integer, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    last_matched_at = Column(DateTime, nullable=True)
    matches_count = Column(Integer, default=0, nullable=False)
    #: Assimé 12 : « Alerte coupée » — gardée, mais sans notification.
    paused = Column(Boolean, default=False, nullable=False)
    #: ASM-13 : au plus une notification par jour et par alerte.
    last_notified_at = Column(DateTime, nullable=True)


class MarketplaceReport(Base):
    """Signalement d'une annonce (Assimé 11) ou d'un avis (Assimé 21).

    Une personne ne signale qu'une fois la même chose. Le vendeur n'est pas
    prévenu ; une annonce signalée par plusieurs personnes est masquée en
    attendant la revue de l'équipe (voir marketplace.py)."""
    __tablename__ = "marketplace_reports"

    id = Column(Integer, primary_key=True, index=True)
    reporter_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    product_id = Column(Integer, ForeignKey("marketplace_products.id", ondelete="CASCADE"), nullable=True, index=True)
    review_id = Column(Integer, ForeignKey("seller_reviews.id", ondelete="CASCADE"), nullable=True, index=True)
    #: scam | forbidden | counterfeit | misleading | other (annonce) ;
    #: review (avis).
    reason = Column(String(24), nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    __table_args__ = (
        UniqueConstraint("reporter_id", "product_id", name="uq_marketplace_report_product"),
        UniqueConstraint("reporter_id", "review_id", name="uq_marketplace_report_review"),
    )


class MarketplaceHidden(Base):
    """« Masquer cette annonce » et « Ne plus voir les annonces de ce
    vendeur » (Assimé 16) : un choix de la personne, pour elle seule."""
    __tablename__ = "marketplace_hidden"

    id = Column(Integer, primary_key=True, index=True)
    user_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    product_id = Column(Integer, ForeignKey("marketplace_products.id", ondelete="CASCADE"), nullable=True)
    seller_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)


class MarketplaceAd(Base):
    """Campagne publicitaire in-app, activée après paiement et validation."""
    __tablename__ = "marketplace_ads"

    id = Column(Integer, primary_key=True, index=True)
    advertiser_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    title = Column(String(120), nullable=False)
    body = Column(String(500), nullable=False)
    media_asset_id = Column(Integer, ForeignKey("media_assets.id"), nullable=True)
    placement = Column(String(16), nullable=False, default="MARKET")  # MARKET | STATUS
    status = Column(String(16), nullable=False, default="PENDING", index=True)
    payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="CASCADE"), nullable=False, unique=True)
    starts_at = Column(DateTime, nullable=True)
    expires_at = Column(DateTime, nullable=True, index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)

    media = relationship("MediaAsset")


class SellerVerificationApplication(Base):
    """Dossier de vérification vendeur, examiné par l'équipe Pokou."""
    __tablename__ = "seller_verification_applications"

    id = Column(Integer, primary_key=True, index=True)
    seller_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    identity_media_id = Column(Integer, ForeignKey("media_assets.id"), nullable=False)
    payment_id = Column(Integer, ForeignKey("marketplace_payments.id", ondelete="CASCADE"), nullable=False, unique=True)
    plan = Column(String(16), nullable=False, default="ANNUAL")
    duration_days = Column(Integer, nullable=False, default=365)
    status = Column(String(16), nullable=False, default="PENDING", index=True)  # PENDING | APPROVED | REJECTED
    reviewer_id = Column(Integer, ForeignKey("users.id"), nullable=True)
    review_note = Column(String(500), nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    reviewed_at = Column(DateTime, nullable=True)

    identity_media = relationship("MediaAsset")


class MarketplaceHandover(Base):
    """Vente en main propre (Assimé) : le vendeur, en face de l'acheteur,
    touche « Commande validée et livrée » ; l'acheteur reçoit un CODE et le
    lui dit ; le vendeur le saisit pour « Clôturer la vente ».

    Le code prouve que l'acheteur était là et a reçu l'article : sans lui,
    un vendeur pourrait déclarer n'importe qui acheteur (et s'offrir une
    note). Usage unique, valable `HANDOVER_TTL_MINUTES`, et
    `HANDOVER_MAX_ATTEMPTS` essais — au-delà, il faut recommencer.
    """
    __tablename__ = "marketplace_handovers"

    id = Column(Integer, primary_key=True, index=True)
    product_id = Column(Integer, ForeignKey("marketplace_products.id", ondelete="CASCADE"), nullable=False, index=True)
    seller_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    buyer_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    #: Le code à 6 chiffres. Montré à l'acheteur seulement, effacé dès qu'il
    #: a servi ou que la remise est close.
    code = Column(String(6), nullable=True)
    final_price = Column(Integer, nullable=True)
    #: PENDING | DONE | CANCELLED | EXPIRED | LOCKED (trop d'essais)
    status = Column(String(10), default="PENDING", nullable=False, index=True)
    attempts = Column(Integer, default=0, nullable=False)
    expires_at = Column(DateTime, nullable=False)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    closed_at = Column(DateTime, nullable=True)


class AssimeThread(Base):
    """Le fil Assimé d'UNE annonce entre son vendeur et UN acheteur.

    Séparé des discussions Pokou, comme le fil d'une commande Honam : on y
    parle de l'annonce, et la vente s'y conclut (« Commande validée et
    livrée », code de remise, invitation à noter). Un acheteur n'a qu'un fil
    par annonce : recontacter le vendeur rouvre le même.

    Les messages ne sont PAS chiffrés de bout en bout (comme Honam) : le
    serveur doit pouvoir y poser les étapes de la vente, et l'équipe relire
    un litige signalé. Jamais de numéro de téléphone : chacun ne voit que le
    nom de l'autre.
    """
    __tablename__ = "assime_threads"
    __table_args__ = (UniqueConstraint("product_id", "buyer_id", name="uq_assime_thread_product_buyer"),)

    id = Column(Integer, primary_key=True, index=True)
    product_id = Column(Integer, ForeignKey("marketplace_products.id", ondelete="CASCADE"), nullable=False, index=True)
    seller_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    buyer_id = Column(Integer, ForeignKey("users.id", ondelete="CASCADE"), nullable=False, index=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
    #: Trie la boîte « Mes discussions Assimé ».
    last_message_at = Column(DateTime, default=datetime.utcnow, nullable=False, index=True)


class AssimeMessage(Base):
    """Un message d'un fil Assimé : texte de l'un des deux, ou étape de la
    vente posée par le serveur (`kind`)."""
    __tablename__ = "assime_messages"

    id = Column(Integer, primary_key=True, index=True)
    thread_id = Column(Integer, ForeignKey("assime_threads.id", ondelete="CASCADE"), nullable=False, index=True)
    #: L'auteur — pour une étape de vente, celui qui l'a déclenchée (le
    #: vendeur) : elle compte comme non lue pour l'autre.
    sender_id = Column(Integer, ForeignKey("users.id", ondelete="SET NULL"), nullable=True, index=True)
    #: text | handover (code de remise envoyé) | sold (vente clôturée)
    kind = Column(String(12), nullable=False, default="text", server_default="text")
    body = Column(String(1000), nullable=False, default="", server_default="")
    #: handover : {"handover_id"} — le code n'y est JAMAIS copié : il se
    #: relit dans marketplace_handovers, pour l'acheteur seul, tant qu'il
    #: sert. sold : {"final_price"}.
    payload = Column(JSON, nullable=True)
    read_at = Column(DateTime, nullable=True)
    created_at = Column(DateTime, default=datetime.utcnow, nullable=False)
