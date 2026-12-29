"""Pokou — marketplace et catalogue vendeur.

MISE EN RELATION UNIQUEMENT : aucun paiement n'est encaissé ici, aucune
commande n'est créée. Le prix affiché est une information, l'acheteur et le
vendeur s'arrangent ensuite dans la conversation. C'est ce qui explique que
la confiance se joue sur le VENDEUR (avis, note, certification) plutôt que
sur une transaction qui n'existe pas.
"""
import re
from datetime import datetime
from datetime import timedelta
from decimal import Decimal
from typing import List, Optional

from fastapi import APIRouter, Depends, HTTPException, Query
from pydantic import BaseModel, Field
from sqlalchemy import func, or_
from sqlalchemy.orm import Session, joinedload, selectinload

from app.core.rbac import require_admin_role
from app.core.database import get_db
from app.models import AbuseReport, Contact, DirectMessage, MarketplaceFavorite, MarketplaceHidden, MarketplaceProduct, MarketplaceProductImage, MarketplaceAd, MarketplaceBoost, MarketplacePayment, MarketplaceReport, MediaAsset, MessageStatus, MessageType, SellerReview, SellerVerificationApplication, User, UserRole
# Réutilise la livraison et la sérialisation des messages directs plutôt que
# de les redéfinir : une fiche produit partagée EST un message, elle doit
# arriver par le même WebSocket, le même push et la même forme sérialisée.
from app.api.v1.messaging.messages import _deliver as deliver_direct_message
from app.api.v1.messaging.messages import _serialize as serialize_direct_message
from app.core.security import get_current_user
from app.utils.identity import est_vendeur_verifie, nom_sans_numero
from app.services.parental.service import ADULT_AGE, CHILD, TEEN, age_group_of, forbid
from app.services.marketplace import marketplace_config_service
from app.services.marketplace.marketplace_monetization_service import (
    BOOST_FORBIDDEN_CATEGORIES,
    MEDICINE_CATEGORIES,
    PRODUCT_BOOST_OPTIONS,
    SPONSORED_PER_PAGE,
    STATUS_BOOST_AMOUNT,
    ad_amount_for,
    create_payment,
)

router = APIRouter(prefix="/marketplace", tags=["Pokou marketplace"])

# Mêmes rôles que la certification des chaînes (voir routes/channels.py) —
# certifier un vendeur est un acte d'équipe, jamais du vendeur lui-même.
_TEAM_ROLES = [UserRole.SUPER_ADMIN, UserRole.ADMIN, UserRole.AI_OPERATOR]

# Bornes de la note, appliquées ici et non par une contrainte de base : le
# message d'erreur reste en français et explicite.
_MIN_RATING = 1
_MAX_RATING = 5

_MAX_GALLERY_IMAGES = 8

#: Assimé 6 : les états d'un article, des clés stables traduites par l'app.
CONDITIONS = ("NEW", "VERY_GOOD", "GOOD", "TO_REPAIR")
#: Assimé 7 : une annonce reste en ligne 30 jours, puis expire ; le vendeur
#: la renouvelle d'un geste.
LISTING_DAYS = 30
#: Assimé 11 : une annonce signalée par autant de personnes différentes est
#: masquée en attendant la revue de l'équipe.
REPORTS_TO_HIDE = 3
#: Assimé 11 : les motifs d'un signalement d'annonce, en clés stables.
REPORT_REASONS = {
    "scam": "Arnaque ou paiement demandé d'avance",
    "forbidden": "Produit interdit",
    "counterfeit": "Contrefaçon",
    "misleading": "Annonce trompeuse ou déjà vendue",
    "other": "Autre",
}
#: Assimé 8 : un titre de médicament renvoie vers Honam, quelle que soit la
#: catégorie choisie. Des noms sans ambiguïté seulement : un « sirop » peut
#: être de la grenadine.
MEDICINE_WORDS = (
    "médicament", "medicament", "paracétamol", "paracetamol", "doliprane",
    "amoxicilline", "ibuprofène", "ibuprofene", "antibiotique", "efferalgan",
)

#: Décision du 21 déc. : Assimé refuse les annonces de kilos (bagages de
#: voyageurs). Le renvoi se fera vers Tinda ; faute de Tinda, le refus dit
#: simplement que ce n'est pas ici.
KILO_WORDS = (
    "kilos de bagage", "kilo de bagage", "kilos bagage", "kilos disponibles",
    "kilos dispo", "kilos voyage", "kg de bagage", "kg bagage", "kg disponibles",
    "excédent de bagage", "excedent de bagage", "bagage voyageur", "transport de colis",
)


class ProductPayload(BaseModel):
    name: str = Field(..., min_length=1, max_length=255)
    description: Optional[str] = Field(None, max_length=4000)
    category: Optional[str] = Field(None, min_length=1, max_length=64)
    location: Optional[str] = Field(None, max_length=255)
    latitude: Optional[float] = Field(None, ge=-90, le=90)
    longitude: Optional[float] = Field(None, ge=-180, le=180)
    price: Decimal = Field(..., ge=0, max_digits=12, decimal_places=2)
    # 32 et non 8 : les anciennes versions de l'app envoient le libellé du
    # menu (« FCFA (XOF) »), ramené au code par `code_devise`.
    currency: str = Field("XOF", min_length=3, max_length=32)
    image_media_id: Optional[int] = None
    # Galerie : ids de médias déjà téléversés, dans l'ordre d'affichage
    # voulu. `None` laisse la galerie inchangée, `[]` la vide — la
    # distinction compte, sinon un PATCH qui ne parle pas d'images
    # effacerait la galerie.
    gallery_media_ids: Optional[List[int]] = None
    #: Assimé 6 : l'état de l'article et « Prix à débattre ».
    condition: Optional[str] = Field(None, pattern="^(NEW|VERY_GOOD|GOOD|TO_REPAIR)$")
    negotiable: bool = False
    # `is_active` N'EST PAS ici, et c'est délibéré.
    #
    # Ce drapeau appartient à la modération : c'est lui que bascule
    # `PUT /admin/marketplace/products/{id}/moderation` pour retirer une
    # annonce du marché. Tant qu'il figurait dans ce schéma, il suffisait
    # à un vendeur d'envoyer `{"is_active": true}` sur son propre PATCH
    # pour remettre en ligne ce que la modération venait de retirer —
    # l'application ne le faisait pas, mais l'API l'acceptait, et une API
    # ouverte n'a pas le droit de compter sur la politesse de ses clients.
    #
    # La valeur par défaut de la colonne (`True`) suffit à la création.


def _exiger_devise_connue(db: Session, code: str) -> None:
    """La devise d'un prix doit être une de celles que l'admin a ouvertes.

    Le champ était libre côté application : cinq écritures du franc CFA
    circulaient (« XOF », « FCFA », « fcfa »…), et rien n'empêchait de
    publier un prix en « BTC ». Deux prix dans deux orthographes de la même
    monnaie ne se comparent pas, donc ne s'additionnent pas, donc aucun
    total de catalogue n'était juste.

    Le contrôle est ici, côté serveur, et pas seulement dans le menu
    déroulant : c'est l'API qui décide, pas l'écran.
    """
    if not marketplace_config_service.devise_connue(db, (code or "").upper()):
        raise HTTPException(
            status_code=422,
            detail=f"Devise « {code} » non prise en charge sur ce marché",
        )


class ReviewPayload(BaseModel):
    rating: int = Field(..., ge=_MIN_RATING, le=_MAX_RATING)
    comment: Optional[str] = Field(None, max_length=1000)
    #: ANN-19 : « Conforme à l'annonce », « Ponctuelle »…
    tags: Optional[List[str]] = Field(None, max_length=8)


#: ANN-19 : ce qui s'est bien passé — des clés stables, traduites par l'app.
REVIEW_TAGS = {"as_described", "punctual", "fair_price", "friendly", "good_communication"}


class ReportPayload(BaseModel):
    reason: str = Field(..., pattern="^(scam|forbidden|counterfeit|misleading|other)$")


class ReplyPayload(BaseModel):
    reply: str = Field(..., min_length=1, max_length=500)


class SoldPayload(BaseModel):
    #: L'acheteur sur Pokou, ou `None` pour une vente hors de Pokou.
    buyer_id: Optional[int] = None
    final_price: Optional[int] = Field(None, ge=0, le=100_000_000)


class SellerCertification(BaseModel):
    certified: bool


class AdCreate(BaseModel):
    title: str = Field(..., min_length=1, max_length=120)
    body: str = Field(..., min_length=1, max_length=500)
    media_asset_id: Optional[int] = None
    placement: str = Field("MARKET", pattern="^(MARKET|STATUS)$")
    duration_days: int = Field(7, ge=1, le=30)
    # `amount` a DISPARU de ce schéma, volontairement. Il était fourni par le
    # client : n'importe qui pouvait publier une campagne à un dixième du
    # tarif en changeant un champ de la requête, sans que rien ne le
    # signale — le paiement aboutit, la campagne s'affiche, seul le montant
    # encaissé est faux. Le prix vient maintenant de `ad_amount_for()`.


class VerificationCreate(BaseModel):
    identity_media_id: int
    # Le CODE de la formule, jamais son montant. C'est la leçon des
    # campagnes publicitaires, où le prix arrivait de la requête : on
    # pouvait s'offrir une semaine de diffusion au dixième du tarif.
    # Absent = la formule par défaut, ce que fait l'application jusqu'ici.
    plan: Optional[str] = Field(None, max_length=32)


def _media(asset: Optional[MediaAsset]) -> Optional[dict]:
    if asset is None:
        return None
    return {"id": asset.id, "mime_type": asset.mime_type, "size_bytes": asset.size_bytes, "original_filename": asset.original_filename}


def _rating_summary(db: Session, seller_ids: List[int]) -> dict:
    """Note moyenne + nombre d'avis par vendeur, en UNE requête groupée :
    une liste de 50 produits ne doit pas coûter 50 agrégations."""
    if not seller_ids:
        return {}
    rows = (
        db.query(
            SellerReview.seller_id,
            func.avg(SellerReview.rating),
            func.count(SellerReview.id),
        )
        .filter(SellerReview.seller_id.in_(set(seller_ids)))
        .group_by(SellerReview.seller_id)
        .all()
    )
    return {row[0]: {"rating": round(float(row[1]), 2), "count": row[2]} for row in rows}


def _pro_seller_ids(db: Session, seller_ids: List[int]) -> set[int]:
    """Paid Pro status, separate from the marketplace seller certification."""
    ids = set(seller_ids)
    if not ids:
        return set()
    from app.api.v1.certified.certified import public_badge

    sellers = db.query(User).filter(User.id.in_(ids)).all()
    return {seller.id for seller in sellers if public_badge(db, seller)["badge"] == "PRO"}


def _serialize(
    product: MarketplaceProduct,
    rating: Optional[dict] = None,
    boosted: bool = False,
    seller_is_pro: bool = False,
) -> dict:
    seller = product.seller
    return {
        "id": product.id,
        "seller_id": product.seller_id,
        # Jamais le numéro en repli : le contact passe par Discussions, sans
        # exposer le téléphone du vendeur (Assimé).
        "seller_name": (seller.full_name or "Vendeur") if seller else "Vendeur",
        # Le badge de certification vient du COMPTE vendeur, pas du produit :
        # un vendeur certifié l'est sur tout son catalogue.
        "seller_is_certified": est_vendeur_verifie(seller) if seller else False,
        # Le statut Pro rémunéré est distinct de la certification vendeur.
        "seller_is_pro": seller_is_pro,
        "seller_rating": (rating or {}).get("rating"),
        "seller_review_count": (rating or {}).get("count", 0),
        "name": product.name,
        "description": product.description,
        "category": product.category,
        "location": product.location,
        "latitude": product.latitude,
        "longitude": product.longitude,
        "is_boosted": boosted,
        # Une mise en avant se DIT (BM-14) : jamais une annonce payée qui se
        # ferait passer pour un résultat ordinaire.
        "boost_label": "Sponsorisé" if boosted else None,
        "price": str(product.price),
        "currency": product.currency,
        "image": _media(product.image_media),
        "gallery": [_media(image.media) for image in product.images if image.media is not None],
        "is_active": product.is_active,
        "sold_at": product.sold_at.isoformat() if product.sold_at else None,
        # Assimé 3 et 6 : l'état, « à débattre », et la date de publication
        # (« Bè · aujourd'hui »).
        "condition": product.condition,
        "negotiable": bool(product.negotiable),
        "created_at": product.created_at.isoformat() if product.created_at else None,
        "expires_at": product.expires_at.isoformat() if product.expires_at else None,
    }


def _owner_stats(db: Session, products: List[MarketplaceProduct]) -> dict:
    """Assimé 9 : vues, favoris, messages et mise en avant en cours, pour
    le SEUL vendeur (« Les vues et les favoris ne sont visibles que de
    toi »). Une requête groupée pour les favoris, une pour les boosts."""
    ids = [p.id for p in products]
    if not ids:
        return {}
    favorites = dict(
        db.query(MarketplaceFavorite.product_id, func.count(MarketplaceFavorite.id))
        .filter(MarketplaceFavorite.product_id.in_(ids))
        .group_by(MarketplaceFavorite.product_id)
        .all()
    )
    now = datetime.utcnow()
    boosts: dict[int, MarketplaceBoost] = {}
    for boost in db.query(MarketplaceBoost).filter(
        MarketplaceBoost.product_id.in_(ids),
        MarketplaceBoost.starts_at <= now,
        MarketplaceBoost.expires_at > now,
    ).all():
        current = boosts.get(boost.product_id)
        if current is None or boost.expires_at > current.expires_at:
            boosts[boost.product_id] = boost
    return {
        p.id: {
            "views": p.views_count or 0,
            "favorites": favorites.get(p.id, 0),
            "contacts": p.contacts_count or 0,
            "boost_expires_at": boosts[p.id].expires_at.isoformat() if p.id in boosts else None,
            "boost_days": boosts[p.id].days if p.id in boosts else None,
        }
        for p in products
    }


def _hidden_for(db: Session, user_id: int) -> tuple[set[int], set[int]]:
    """Ce que la personne a choisi de ne plus voir (Assimé 16)."""
    rows = db.query(MarketplaceHidden.product_id, MarketplaceHidden.seller_id).filter(
        MarketplaceHidden.user_id == user_id
    ).all()
    return ({r[0] for r in rows if r[0] is not None}, {r[1] for r in rows if r[1] is not None})


def _add_daily(boost: MarketplaceBoost, key: str, now: datetime) -> None:
    """Assimé 17 : vues par jour, « results » ou « status ». Le JSON est
    RÉAFFECTÉ, jamais modifié en place : SQLAlchemy ne verrait pas le
    changement."""
    day = now.date().isoformat()
    daily = dict(boost.daily or {})
    counts = dict(daily.get(day) or {})
    counts[key] = int(counts.get(key, 0)) + 1
    daily[day] = counts
    boost.daily = daily


def _short_name(full_name: Optional[str]) -> str:
    """ANN-19 : un avis s'affiche avec le prénom et l'initiale du nom —
    jamais le nom complet, jamais le numéro."""
    parts = (full_name or "").split()
    if not parts:
        return "Utilisateur"
    return parts[0] if len(parts) == 1 else f"{parts[0]} {parts[-1][0].upper()}."


def _serialize_review(review: SellerReview, viewer_id: int) -> dict:
    author = review.author
    return {
        "id": review.id,
        "seller_id": review.seller_id,
        "author_id": review.author_id,
        "author_name": _short_name(author.full_name if author else None),
        "rating": review.rating,
        "comment": review.comment,
        "tags": review.tags or [],
        "created_at": review.created_at.isoformat(),
        "is_mine": review.author_id == viewer_id,
        # Assimé 21 : « Réponse de Boutique Mensah : … ».
        "seller_reply": review.seller_reply,
        "seller_replied_at": review.seller_replied_at.isoformat() if review.seller_replied_at else None,
    }


def _require_own_media(db: Session, media_id: int, user_id: int) -> MediaAsset:
    """Un vendeur ne peut illustrer son produit qu'avec SES propres
    téléversements — sinon il suffirait de connaître l'id d'un média d'autrui
    (une photo privée) pour l'afficher publiquement dans son catalogue."""
    asset = db.query(MediaAsset).filter(
        MediaAsset.id == media_id, MediaAsset.uploader_id == user_id
    ).first()
    if not asset:
        raise HTTPException(status_code=404, detail="Image produit introuvable")
    return asset


def _apply_gallery(db: Session, product: MarketplaceProduct, media_ids: List[int], user_id: int) -> None:
    if len(media_ids) > _MAX_GALLERY_IMAGES:
        raise HTTPException(
            status_code=400,
            detail=f"Pas plus de {_MAX_GALLERY_IMAGES} images secondaires par produit",
        )
    for media_id in media_ids:
        _require_own_media(db, media_id, user_id)
    # Remplacement complet : la liste reçue EST la galerie voulue, ce qui
    # rend la requête idempotente (rejouer un PATCH ne duplique rien).
    product.images.clear()
    db.flush()
    for position, media_id in enumerate(media_ids):
        product.images.append(
            MarketplaceProductImage(media_asset_id=media_id, position=position)
        )


@router.get("/config")
async def get_marketplace_config(
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Les catégories et les devises du marché, telles que l'admin les a
    réglées.

    L'application les tenait en dur : ajouter une catégorie demandait une
    publication Play Store, et la devise était un champ de texte libre où
    « XOF », « FCFA » et « fcfa » cohabitaient sans jamais se comparer.

    Jamais d'erreur ici : si rien n'est configuré, le service renvoie les
    valeurs historiques. Un marché sans filtres serait pire qu'un marché aux
    filtres figés.
    """
    return marketplace_config_service.configuration_publique(db)


@router.get("")
async def list_marketplace(
    seller_id: Optional[int] = Query(None),
    q: Optional[str] = Query(None, max_length=120, description="Recherche nom/description"),
    category: Optional[str] = Query(None, max_length=64),
    location: Optional[str] = Query(None, max_length=255),
    latitude: Optional[float] = Query(None, ge=-90, le=90),
    longitude: Optional[float] = Query(None, ge=-180, le=180),
    limit: int = Query(40, ge=1, le=100),
    offset: int = Query(0, ge=0),
    certified_only: bool = Query(False, description="Filtre « Vendeurs certifiés »"),
    # Assimé 2 : la feuille « Filtres ».
    min_price: Optional[int] = Query(None, ge=0),
    max_price: Optional[int] = Query(None, ge=0),
    condition: Optional[str] = Query(None, max_length=64, description="États séparés par des virgules"),
    published_days: Optional[int] = Query(None, ge=1, le=365, description="Publiée depuis moins de N jours"),
    sort: str = Query("recent", pattern="^(recent|price_asc|price_desc)$"),
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    now = datetime.utcnow()
    query = db.query(MarketplaceProduct).options(*_load_options()).filter(
        MarketplaceProduct.is_active.is_(True),
        MarketplaceProduct.deleted_at.is_(None),
        # Une annonce vendue quitte le marché (ANN-18).
        MarketplaceProduct.sold_at.is_(None),
        # Une annonce expirée aussi, jusqu'à ce que son vendeur la renouvelle.
        or_(MarketplaceProduct.expires_at.is_(None), MarketplaceProduct.expires_at > now),
    )
    if seller_id is not None:
        query = query.filter(MarketplaceProduct.seller_id == seller_id)
    if min_price is not None:
        query = query.filter(MarketplaceProduct.price >= min_price)
    if max_price is not None:
        query = query.filter(MarketplaceProduct.price <= max_price)
    conditions = [c for c in (condition or "").upper().split(",") if c in CONDITIONS]
    if conditions:
        query = query.filter(MarketplaceProduct.condition.in_(conditions))
    if published_days is not None:
        query = query.filter(MarketplaceProduct.created_at >= now - timedelta(days=published_days))
    hidden_products, hidden_sellers = _hidden_for(db, current_user["user_id"])
    if hidden_products:
        query = query.filter(MarketplaceProduct.id.notin_(hidden_products))
    if hidden_sellers:
        query = query.filter(MarketplaceProduct.seller_id.notin_(hidden_sellers))
    if category and category.upper() != "TOUT":
        query = query.filter(MarketplaceProduct.category == category.upper())
    if location and location.strip():
        query = query.filter(MarketplaceProduct.location.ilike(f"%{location.strip()}%"))
    if q and q.strip():
        # Jokers ÉCHAPPÉS : sans ça, une recherche « 100% » ou « _ » se
        # comporterait comme un motif LIKE et ramènerait tout le catalogue.
        needle = q.strip().replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_")
        pattern = f"%{needle}%"
        query = query.filter(
            or_(
                MarketplaceProduct.name.ilike(pattern, escape="\\"),
                MarketplaceProduct.description.ilike(pattern, escape="\\"),
            )
        )
    items = query.order_by(MarketplaceProduct.created_at.desc()).all()
    if certified_only:
        # Vendeur vérifié du Marché, ou badge Pokou certifié (Pro compris).
        items = [i for i in items if i.seller and (est_vendeur_verifie(i.seller) or i.seller.is_verified)]
    distances: dict[int, float] = {item.id: float("inf") for item in items}
    if latitude is not None and longitude is not None:
        from math import asin, cos, radians, sin, sqrt

        def distance(item: MarketplaceProduct) -> float:
            if item.latitude is None or item.longitude is None:
                return float("inf")
            dlat = radians(item.latitude - latitude)
            dlon = radians(item.longitude - longitude)
            value = sin(dlat / 2) ** 2 + cos(radians(latitude)) * cos(radians(item.latitude)) * sin(dlon / 2) ** 2
            return 6371 * 2 * asin(sqrt(value))

        distances = {item.id: distance(item) for item in items}
    boosted_ids = {
        row[0]
        for row in db.query(MarketplaceBoost.product_id)
        .filter(
            MarketplaceBoost.product_id.isnot(None),
            MarketplaceBoost.starts_at <= now,
            MarketplaceBoost.expires_at > now,
        )
        .all()
    }
    # Les boosts sont un signal de tri, jamais une autorisation d'afficher un
    # produit inactif: le filtre actif reste appliqué par la requête ci-dessus.
    # Deux annonces sponsorisées AU PLUS par écran, en tête, et qui tournent
    # d'un écran à l'autre ; les autres annonces payées restent à leur place
    # ordinaire, sans mention. Un écran rempli d'annonces payées ne serait
    # plus un résultat de recherche.
    if sort == "price_asc":
        items.sort(key=lambda item: (item.price, -item.created_at.timestamp()))
    elif sort == "price_desc":
        items.sort(key=lambda item: (-item.price, -item.created_at.timestamp()))
    elif latitude is not None and longitude is not None:
        items.sort(key=lambda item: (distances[item.id], -item.created_at.timestamp()))
    else:
        # « Plus récentes » (Assimé 1) : la requête est déjà triée ainsi.
        pass
    boosted = [item for item in items if item.id in boosted_ids]
    start = (offset // max(limit, 1)) * SPONSORED_PER_PAGE
    sponsored = [boosted[(start + i) % len(boosted)] for i in range(min(SPONSORED_PER_PAGE, len(boosted)))] if boosted else []
    sponsored_ids = {item.id for item in sponsored}
    regular = [item for item in items if item.id not in sponsored_ids]
    page = sponsored + regular[offset:offset + max(limit - len(sponsored), 0)]
    boosted_ids = sponsored_ids
    if sponsored_ids:
        # Bilan de la mise en avant : une impression par affichage en tête,
        # comptée aussi jour par jour (Assimé 17).
        for boost in db.query(MarketplaceBoost).filter(
            MarketplaceBoost.product_id.in_(sponsored_ids),
            MarketplaceBoost.starts_at <= now,
            MarketplaceBoost.expires_at > now,
        ).all():
            boost.impressions = (boost.impressions or 0) + 1
            _add_daily(boost, "results", now)
        db.commit()
    ratings = _rating_summary(db, [item.seller_id for item in page])
    pro_seller_ids = _pro_seller_ids(db, [item.seller_id for item in page])
    return {
        "items": [
            _serialize(
                item,
                ratings.get(item.seller_id),
                item.id in boosted_ids,
                item.seller_id in pro_seller_ids,
            )
            for item in page
        ],
        # Assimé 1 : « 48 annonces · Mode ».
        "total": len(items),
        "has_more": offset + limit < len(items),
        "next_offset": offset + limit if offset + limit < len(items) else None,
    }


@router.get("/mine")
async def list_my_products(db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    items = (
        db.query(MarketplaceProduct)
        .options(*_load_options())
        .filter(
            MarketplaceProduct.seller_id == current_user["user_id"],
            # Le vendeur non plus ne revoit pas ce qu'il a supprimé : sinon
            # le geste semble sans effet, et il recommence.
            MarketplaceProduct.deleted_at.is_(None),
        )
        .order_by(MarketplaceProduct.updated_at.desc())
        .all()
    )
    ratings = _rating_summary(db, [item.seller_id for item in items])
    pro_seller_ids = _pro_seller_ids(db, [item.seller_id for item in items])
    now = datetime.utcnow()
    boosted_ids = {
        row[0]
        for row in db.query(MarketplaceBoost.product_id)
        .filter(
            MarketplaceBoost.product_id.isnot(None),
            MarketplaceBoost.seller_id == current_user["user_id"],
            MarketplaceBoost.starts_at <= now,
            MarketplaceBoost.expires_at > now,
        )
        .all()
    }
    stats = _owner_stats(db, items)
    return {
        "items": [
            {
                **_serialize(
                    item,
                    ratings.get(item.seller_id),
                    item.id in boosted_ids,
                    item.seller_id in pro_seller_ids,
                ),
                "stats": stats.get(item.id),
            }
            for item in items
        ]
    }


@router.get("/payments/{payment_id}")
async def marketplace_payment_status(
    payment_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    payment = db.query(MarketplacePayment).filter(
        MarketplacePayment.id == payment_id,
        MarketplacePayment.user_id == current_user["user_id"],
    ).first()
    if not payment:
        raise HTTPException(status_code=404, detail="Paiement introuvable")
    return _payment_json(payment)


def _refuse_medicines(category: Optional[str], name: Optional[str] = None) -> None:
    """Assimé 8 « Produit interdit » : un médicament se commande avec
    Honam, sur ordonnance, auprès d'une officine — que le vendeur l'ait
    rangé sous « Médicaments » ou l'ait seulement nommé dans le titre."""
    title = (name or "").lower()
    if (category or "").upper() in MEDICINE_CATEGORIES or any(word in title for word in MEDICINE_WORDS):
        raise HTTPException(
            status_code=422,
            detail={"code": "use_honam", "message": "Les médicaments ne se vendent pas sur Assimé : passez par Honam."},
        )


# AGE_GATE: Assimé (publier, contacter un vendeur).
def require_adult_for_assime(db: Session, user_id: int) -> None:
    """Assimé est réservé aux 18 ans et plus (décision du 21 déc.). Le routeur
    refuse déjà tout Assimé aux mineurs (`require_adult`) ; ce contrôle reste
    sur la publication et le contact d'un vendeur au cas où une route y
    échapperait."""
    user = db.get(User, user_id)
    if user is not None and age_group_of(user) in (TEEN, CHILD):
        raise forbid(
            "age_restricted",
            "Ce service est réservé aux personnes de 18 ans et plus.",
            min_age=ADULT_AGE,
        )


#: Quand Tinda est ouvert (écran K7) : les annonces du type « 2 × 32 kg
#: dispo Paris → Lomé » sont reconnues aussi, et renvoyées vers Tinda.
#: Fermé, le refus reste exactement celui du lot 1.
_TINDA_KILO_PATTERN = re.compile(
    r"\b\d+\s*(?:x|×)?\s*\d*\s*(?:kg|kilos?)\s+(?:dispo|disponibles?|libres?|à vendre|a vendre)\b"
    r"|place dans (?:un|ma|mon) (?:bagage|valise)",
    re.IGNORECASE,
)


def _refuse_kilos(
    category: Optional[str], name: Optional[str] = None, description: Optional[str] = None,
    db: Optional[Session] = None,
) -> None:
    """Assimé refuse les annonces de kilos : la vente de kilos entre
    voyageurs n'a pas sa place ici. Tinda ouvert, le refus y renvoie
    (TIN-K7, ASM-19)."""
    from app.services.tinda.service import MODULE_SLUG, module_enabled

    text = f"{name or ''} {description or ''}".lower()
    tinda = db is not None and module_enabled(db, MODULE_SLUG)
    matched = (category or "").upper() in {"KILOS", "KILO", "BAGAGES"} or any(word in text for word in KILO_WORDS)
    if not matched and tinda:
        matched = bool(_TINDA_KILO_PATTERN.search(text))
    if not matched:
        return
    if tinda:
        raise HTTPException(
            status_code=422,
            detail={
                "code": "kilos_refused",
                "redirect": "tinda",
                "message": "Les kilos se vendent sur Tinda : Assimé n'accepte pas les annonces de kilos "
                           "ou de place dans un bagage.",
            },
        )
    raise HTTPException(
        status_code=422,
        detail={
            "code": "kilos_refused",
            "message": "Assimé n'accepte pas les annonces de kilos de bagages. Publie plutôt un article à vendre.",
        },
    )


@router.post("")
async def create_product(payload: ProductPayload, db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    user_id = current_user["user_id"]
    require_adult_for_assime(db, user_id)
    if payload.image_media_id is not None:
        _require_own_media(db, payload.image_media_id, user_id)
    currency = marketplace_config_service.code_devise(db, payload.currency)
    _exiger_devise_connue(db, currency)
    fields = payload.model_dump(exclude={"gallery_media_ids"})
    fields["currency"] = currency
    fields["category"] = marketplace_config_service.slug_categorie(db, payload.category)
    _refuse_medicines(fields["category"], payload.name)
    _refuse_kilos(fields["category"], payload.name, payload.description, db)
    item = MarketplaceProduct(
        seller_id=user_id, expires_at=datetime.utcnow() + timedelta(days=LISTING_DAYS), **fields
    )
    db.add(item)
    db.flush()
    if payload.gallery_media_ids:
        _apply_gallery(db, item, payload.gallery_media_ids, user_id)
        # Pas de photo principale, mais une galerie : la première en tient
        # lieu.
        #
        # Le formulaire propose deux zones séparées — « Photo principale »
        # et « Autres photos » — et rien n'obligeait à remplir la première.
        # Une annonce publiée avec des photos ressortait alors SANS image
        # sur sa fiche, parce que la liste ne lit que l'image principale.
        #
        # Corrigé ici, à l'écriture, et pas seulement à l'affichage : la
        # donnée doit être juste pour tous les clients, y compris ceux qui
        # n'existent pas encore.
        if item.image_media_id is None:
            item.image_media_id = payload.gallery_media_ids[0]
    from app.api.v1.marketplace.assime import notify_alerts

    notify_alerts(db, item)
    db.commit()
    db.refresh(item)
    return _serialize(
        item,
        _rating_summary(db, [item.seller_id]).get(item.seller_id),
        seller_is_pro=item.seller_id in _pro_seller_ids(db, [item.seller_id]),
    )


@router.patch("/{product_id}")
async def update_product(product_id: int, payload: ProductPayload, db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    user_id = current_user["user_id"]
    item = db.query(MarketplaceProduct).filter(
        MarketplaceProduct.id == product_id, MarketplaceProduct.seller_id == user_id
    ).first()
    if not item:
        raise HTTPException(status_code=404, detail="Produit introuvable")
    if payload.image_media_id is not None:
        _require_own_media(db, payload.image_media_id, user_id)
    currency = marketplace_config_service.code_devise(db, payload.currency)
    if "currency" in payload.model_fields_set:
        _exiger_devise_connue(db, currency)
    # `exclude_unset` : un PATCH ne parle que des champs qu'il envoie.
    #
    # Sans cela, `image_media_id` valait None par défaut et était écrit tel
    # quel : toute modification qui ne renvoyait pas la photo principale
    # l'EFFAÇAIT. L'application y échappait seulement parce qu'elle la
    # renvoie systématiquement — un autre client, ou l'admin, aurait perdu
    # l'image en corrigeant un prix.
    #
    # C'est la même règle que la galerie, qui la documentait déjà : absent
    # = inchangé, valeur explicite = appliquée.
    updates = payload.model_dump(exclude={"gallery_media_ids"}, exclude_unset=True)
    if payload.category is not None or "name" in payload.model_fields_set:
        _refuse_medicines(payload.category, payload.name)
        _refuse_kilos(payload.category, payload.name, payload.description, db)
    if payload.category is None:
        updates.pop("category", None)
    else:
        updates["category"] = marketplace_config_service.slug_categorie(db, payload.category)
    if "currency" in updates:
        updates["currency"] = currency
    for key, value in updates.items():
        setattr(item, key, value)
    # `None` = galerie inchangée ; `[]` = galerie vidée (voir ProductPayload).
    if payload.gallery_media_ids is not None:
        _apply_gallery(db, item, payload.gallery_media_ids, user_id)
    db.commit()
    db.refresh(item)
    return _serialize(
        item,
        _rating_summary(db, [item.seller_id]).get(item.seller_id),
        seller_is_pro=item.seller_id in _pro_seller_ids(db, [item.seller_id]),
    )


@router.delete("/{product_id}")
async def delete_product(product_id: int, db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    """Le vendeur retire son annonce — sans que la ligne disparaisse.

    C'était un vrai `DELETE`, et trois choses partaient avec la ligne :

    - les images de l'annonce, en cascade ;
    - **les enregistrements de boost**, en cascade aussi — c'est-à-dire la
      trace d'une somme réellement encaissée, effacée par un geste
      d'interface. Impossible ensuite de prouver ce qui avait été payé ;
    - rien ne cassait visiblement côté conversations, mais leurs bulles
      produit citent `product_id` : elles pointaient dans le vide, et le
      suivi de commande d'un achat en cours perdait son objet.

    `deleted_at` est distinct de `is_active`, qui appartient à la modération
    (voir marketplace_admin.py). Les deux retirent l'annonce du marché, mais
    ne se défont pas de la même main : l'équipe remet en ligne ce qu'elle a
    modéré, elle ne doit pas pouvoir ressusciter ce qu'un vendeur a supprimé.

    Idempotent : resupprimer une annonce déjà retirée répond 200 plutôt que
    404. Un double appui sur un bouton ne doit pas produire une erreur pour
    une action déjà obtenue.
    """
    item = db.query(MarketplaceProduct).filter(MarketplaceProduct.id == product_id, MarketplaceProduct.seller_id == current_user["user_id"]).first()
    if not item:
        raise HTTPException(status_code=404, detail="Produit introuvable")
    if item.deleted_at is None:
        item.deleted_at = datetime.utcnow()
        db.commit()
    return {"deleted": True}


def _payment_json(payment: MarketplacePayment) -> dict:
    return {
        "payment_id": payment.id,
        "status": payment.status.lower(),
        "amount": payment.amount,
        "currency": payment.currency,
        "payment_url": payment.payment_url,
        "error": (payment.metadata_json or {}).get("error") if payment.status == "FAILED" else None,
    }


class BoostBody(BaseModel):
    days: int = 7


@router.post("/{product_id}/boost")
async def boost_product(
    product_id: int,
    body: Optional[BoostBody] = None,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    product = db.query(MarketplaceProduct).filter(
        MarketplaceProduct.id == product_id,
        MarketplaceProduct.seller_id == current_user["user_id"],
        MarketplaceProduct.is_active.is_(True),
        # Payer pour mettre en avant une annonce supprimée reviendrait à
        # payer pour du vide, sans que rien ne le dise.
        MarketplaceProduct.deleted_at.is_(None),
    ).first()
    if not product:
        raise HTTPException(status_code=404, detail="Produit introuvable")
    if (product.category or "").upper() in BOOST_FORBIDDEN_CATEGORIES:
        raise HTTPException(status_code=422, detail="Cette catégorie ne peut pas être mise en avant")
    days = (body or BoostBody()).days
    amount = PRODUCT_BOOST_OPTIONS.get(days)
    if amount is None:
        raise HTTPException(status_code=422, detail="Mise en avant de 3 ou 7 jours")
    user = db.query(User).filter(User.id == current_user["user_id"]).first()
    hours = days * 24
    try:
        payment = create_payment(
            db, user, kind="PRODUCT_BOOST", amount=amount,
            description=f"Annonce sponsorisée {days} jours — {product.name}",
            metadata={"product_id": product.id, "duration_hours": hours, "days": days},
        )
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc))
    return {"kind": "PRODUCT_BOOST", "duration_hours": hours, "days": days, **_payment_json(payment)}


@router.post("/boost/status/{status_id}")
async def boost_status(status_id: str, db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    from app.models import Status

    status_row = db.query(Status).filter(Status.id == status_id, Status.user_id == current_user["user_id"]).first()
    if not status_row:
        raise HTTPException(status_code=404, detail="Statut introuvable")
    user = db.query(User).filter(User.id == current_user["user_id"]).first()
    # Mettre un statut en avant est réservé aux comptes Pokou certifié Pro
    # (hexagone) : recette « Statuts », le bouton ne doit pas être offert aux
    # autres — et le serveur ne se fie pas au client.
    from app.utils.identity import forme_du_badge

    if forme_du_badge(user) != "PRO":
        raise HTTPException(status_code=403, detail="Réservé aux comptes Pokou certifié Pro")
    try:
        payment = create_payment(
            db, user, kind="STATUS_BOOST", amount=STATUS_BOOST_AMOUNT,
            description="Boost de statut marchand 48h",
            metadata={"status_id": status_row.id},
        )
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc))
    return {"kind": "STATUS_BOOST", "duration_hours": 48, **_payment_json(payment)}


@router.post("/ads")
async def create_ad(payload: AdCreate, db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    user = db.query(User).filter(User.id == current_user["user_id"]).first()
    if payload.media_asset_id is not None and not _require_own_media(db, payload.media_asset_id, user.id):
        raise HTTPException(status_code=404, detail="Média publicitaire introuvable")
    try:
        payment = create_payment(
            db, user, kind="AD", amount=ad_amount_for(payload.duration_days),
            description=f"Publicité Pokou — {payload.title}",
            metadata={"duration_days": payload.duration_days},
        )
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc))
    ad = MarketplaceAd(
        advertiser_id=user.id, title=payload.title.strip(), body=payload.body.strip(),
        media_asset_id=payload.media_asset_id, placement=payload.placement,
        payment_id=payment.id,
    )
    db.add(ad)
    db.flush()
    payment.metadata_json = {"ad_id": ad.id, "duration_days": payload.duration_days}
    db.commit()
    return {"ad_id": ad.id, "placement": ad.placement, **_payment_json(payment)}


@router.get("/ads/feed")
async def ad_feed(placement: str = Query("MARKET", pattern="^(MARKET|STATUS)$"), db: Session = Depends(get_db), current_user: dict = Depends(get_current_user)):
    now = datetime.utcnow()
    ads = db.query(MarketplaceAd).options(joinedload(MarketplaceAd.media)).filter(
        MarketplaceAd.placement == placement,
        MarketplaceAd.status == "ACTIVE",
        MarketplaceAd.starts_at <= now,
        MarketplaceAd.expires_at > now,
    ).order_by(MarketplaceAd.created_at.desc()).limit(10).all()
    # L'annonceur, pour que « Contacter » mène quelque part : une publicité
    # qu'on ne peut que regarder ne rapporte rien à celui qui l'a payée.
    advertisers = {
        u.id: u
        for u in db.query(User).filter(User.id.in_({ad.advertiser_id for ad in ads})).all()
    } if ads else {}
    return {"items": [{
        "id": ad.id, "title": ad.title, "body": ad.body,
        "placement": ad.placement, "media": _media(ad.media),
        "expires_at": ad.expires_at.isoformat(),
        "advertiser_id": ad.advertiser_id,
        "advertiser_name": _advertiser_name(advertisers.get(ad.advertiser_id)),
    } for ad in ads]}


def _advertiser_name(user: Optional[User]) -> str:
    if user is None:
        return "Annonceur"
    # Public : jamais le numéro de l'annonceur (identity.nom_sans_numero).
    return nom_sans_numero(user, repli="Annonceur")


@router.post("/ads/{ad_id}/contact")
async def contact_advertiser(
    ad_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Ouvre la conversation avec l'annonceur depuis sa publicité.

    Même principe que « Écrire au vendeur » : le premier message est créé
    ici, ce qui autorise ensuite l'échange sans passer par le carnet. Seule
    une publicité EN DIFFUSION ouvre ce droit — sinon l'identifiant d'une
    campagne refusée ou expirée servirait de porte d'entrée vers n'importe
    quel compte."""
    from app.api.v1.messaging.conversations import is_blocked_between

    user_id = current_user["user_id"]
    now = datetime.utcnow()
    ad = db.query(MarketplaceAd).filter(
        MarketplaceAd.id == ad_id,
        MarketplaceAd.status == "ACTIVE",
        MarketplaceAd.starts_at <= now,
        MarketplaceAd.expires_at > now,
    ).first()
    if not ad:
        raise HTTPException(status_code=404, detail="Publicité introuvable")
    if ad.advertiser_id == user_id:
        raise HTTPException(status_code=400, detail="C'est votre propre publicité")
    if is_blocked_between(db, user_id, ad.advertiser_id):
        raise HTTPException(status_code=403, detail="Conversation impossible avec cet annonceur")

    message = DirectMessage(
        sender_id=user_id,
        recipient_id=ad.advertiser_id,
        message_type=MessageType.TEXT,
        content=f"Bonjour, je vous écris au sujet de votre publicité « {ad.title} ».",
        status=MessageStatus.SENT,
    )
    db.add(message)
    db.commit()
    db.refresh(message)

    await deliver_direct_message(db, message)
    advertiser = db.query(User).filter(User.id == ad.advertiser_id).first()
    return {
        "advertiser_id": ad.advertiser_id,
        "advertiser_name": _advertiser_name(advertiser),
        "message": serialize_direct_message(message, user_id),
    }


@router.post("/verification")
async def request_seller_verification(
    payload: VerificationCreate,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    user = db.query(User).filter(User.id == current_user["user_id"]).first()
    media = db.query(MediaAsset).filter(MediaAsset.id == payload.identity_media_id, MediaAsset.uploader_id == user.id).first()
    if not media:
        raise HTTPException(status_code=404, detail="Pièce d'identité introuvable")
    if db.query(SellerVerificationApplication).filter(
        SellerVerificationApplication.seller_id == user.id,
        SellerVerificationApplication.status == "PENDING",
    ).first():
        raise HTTPException(status_code=409, detail="Une vérification est déjà en attente")
    try:
        formule = marketplace_config_service.formule_verification(db, payload.plan)
    except marketplace_config_service.ConfigurationInvalide as exc:
        raise HTTPException(status_code=422, detail=str(exc))
    try:
        payment = create_payment(
            db, user, kind="VERIFICATION", amount=int(formule["amount"]),
            description=f"Vendeur vérifié Pokou — {formule['label']}",
            metadata={"plan": formule["code"]},
        )
    except ValueError as exc:
        raise HTTPException(status_code=400, detail=str(exc))
    application = SellerVerificationApplication(
        seller_id=user.id,
        identity_media_id=media.id,
        payment_id=payment.id,
        plan=formule["code"],
        duration_days=formule["duration_days"],
    )
    db.add(application)
    db.flush()
    payment.metadata_json = {"application_id": application.id}
    db.commit()
    return {
        "application_id": application.id,
        "status": application.status,
        "plan": application.plan,
        "duration_days": application.duration_days,
        **_payment_json(payment),
    }


@router.put("/verification/{application_id}")
async def review_seller_verification(application_id: int, payload: SellerCertification, db: Session = Depends(get_db), current_user: dict = Depends(require_admin_role(_TEAM_ROLES))):
    application = db.query(SellerVerificationApplication).filter(SellerVerificationApplication.id == application_id).first()
    if not application:
        raise HTTPException(status_code=404, detail="Dossier introuvable")
    # Mêmes règles que `PUT /marketplace-admin/verifications/{id}` : un dossier
    # n'est examiné qu'une fois, et on ne certifie pas un vendeur dont le
    # paiement n'est pas confirmé. Cette route accordait auparavant un badge
    # PERMANENT (échéance vide) sans rien vérifier.
    if application.status != "PENDING":
        raise HTTPException(status_code=409, detail="Ce dossier a déjà été examiné")
    payment = db.query(MarketplacePayment).filter(MarketplacePayment.id == application.payment_id).first()
    if payload.certified and (payment is None or payment.status != "CONFIRMED"):
        raise HTTPException(status_code=409, detail="Le paiement doit être confirmé avant l'approbation")
    seller = db.query(User).filter(User.id == application.seller_id).first()
    if not seller:
        raise HTTPException(status_code=404, detail="Vendeur introuvable")
    now = datetime.utcnow()
    application.status = "APPROVED" if payload.certified else "REJECTED"
    application.reviewer_id = current_user["user_id"]
    application.reviewed_at = now
    seller.is_certified_seller = payload.certified
    if payload.certified:
        start = seller.certified_seller_until if seller.certified_seller_until and seller.certified_seller_until > now else now
        seller.certified_seller_at = seller.certified_seller_at or now
        seller.certified_seller_until = start + timedelta(days=application.duration_days)
    db.commit()
    return {"application_id": application.id, "status": application.status, "seller_id": seller.id}

def _load_options():
    """Chargements anticipés — sérialiser un produit touche son vendeur, son
    image principale et toute sa galerie. Sans ça, une page de 50 produits
    coûte une centaine de requêtes de plus."""
    return (
        joinedload(MarketplaceProduct.seller),
        joinedload(MarketplaceProduct.image_media),
        selectinload(MarketplaceProduct.images).joinedload(MarketplaceProductImage.media),
    )


# ─── Confiance : avis, note, certification ────────────────────────────────────

@router.get("/sellers/{seller_id}")
async def get_seller_profile(
    seller_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Fiche publique d'un vendeur : sa note, son nombre d'avis, s'il est
    certifié. Sert d'en-tête à son catalogue."""
    seller = db.query(User).filter(User.id == seller_id).first()
    if not seller:
        raise HTTPException(status_code=404, detail="Vendeur introuvable")
    summary = _rating_summary(db, [seller_id]).get(seller_id) or {}
    # Assimé 22 : « Amoutivé » — le quartier de sa dernière annonce, rien
    # de plus précis.
    latest = (
        db.query(MarketplaceProduct.location)
        .filter(MarketplaceProduct.seller_id == seller_id, MarketplaceProduct.deleted_at.is_(None),
                MarketplaceProduct.location.isnot(None))
        .order_by(MarketplaceProduct.created_at.desc())
        .first()
    )
    return {
        "member_since": seller.created_at.isoformat() if getattr(seller, "created_at", None) else None,
        "area": latest[0] if latest else None,
        "seller_id": seller.id,
        "seller_name": nom_sans_numero(seller, repli="Vendeur"),
        "is_certified": est_vendeur_verifie(seller),
        "is_pro": seller.id in _pro_seller_ids(db, [seller.id]),
        "certified_at": seller.certified_seller_at.isoformat() if seller.certified_seller_at else None,
        "rating": summary.get("rating"),
        "review_count": summary.get("count", 0),
        "product_count": db.query(MarketplaceProduct)
        .filter(
            MarketplaceProduct.seller_id == seller_id,
            MarketplaceProduct.is_active.is_(True),
            MarketplaceProduct.deleted_at.is_(None),
        )
        .count(),
    }


@router.get("/sellers/{seller_id}/reviews")
async def list_seller_reviews(
    seller_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    reviews = (
        db.query(SellerReview)
        .options(joinedload(SellerReview.author))
        .filter(SellerReview.seller_id == seller_id)
        .order_by(SellerReview.updated_at.desc())
        .all()
    )
    summary = _rating_summary(db, [seller_id]).get(seller_id) or {}
    # Assimé 21 : l'histogramme des notes et les points forts les plus cités.
    histogram = {str(star): 0 for star in range(_MIN_RATING, _MAX_RATING + 1)}
    tags: dict[str, int] = {}
    for review in reviews:
        histogram[str(review.rating)] = histogram.get(str(review.rating), 0) + 1
        for tag in review.tags or []:
            tags[tag] = tags.get(tag, 0) + 1
    return {
        "items": [_serialize_review(review, current_user["user_id"]) for review in reviews],
        "rating": summary.get("rating"),
        "review_count": summary.get("count", 0),
        "histogram": histogram,
        "tags": dict(sorted(tags.items(), key=lambda kv: -kv[1])),
    }


@router.put("/sellers/{seller_id}/review")
async def upsert_seller_review(
    seller_id: int,
    payload: ReviewPayload,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Pose OU met à jour MON avis sur ce vendeur — PUT et non POST : il n'y
    a qu'un avis par personne (contrainte uq_seller_review_author), le
    réécrire est la seule façon de changer d'avis."""
    author_id = current_user["user_id"]
    if seller_id == author_id:
        # Se noter soi-même est le premier réflexe de qui veut gonfler sa
        # réputation ; c'est aussi le plus facile à interdire.
        raise HTTPException(status_code=403, detail="Vous ne pouvez pas vous noter vous-même")
    if not db.query(User).filter(User.id == seller_id).first():
        raise HTTPException(status_code=404, detail="Vendeur introuvable")
    # ASM-16 : seule une vente CONFIRMÉE par le vendeur peut être notée,
    # par son acheteur. Sans cette règle, n'importe qui notait n'importe qui.
    sale = (
        db.query(MarketplaceProduct)
        .filter(
            MarketplaceProduct.seller_id == seller_id,
            MarketplaceProduct.buyer_id == author_id,
            MarketplaceProduct.sold_at.isnot(None),
        )
        .order_by(MarketplaceProduct.sold_at.desc())
        .first()
    )
    if sale is None:
        raise HTTPException(status_code=403, detail="Seule une vente confirmée par le vendeur peut être notée")

    review = db.query(SellerReview).filter(
        SellerReview.seller_id == seller_id, SellerReview.author_id == author_id
    ).first()
    if review is None:
        review = SellerReview(seller_id=seller_id, author_id=author_id)
        db.add(review)
    review.rating = payload.rating
    review.comment = payload.comment
    review.product_id = sale.id
    review.tags = sorted({t for t in (payload.tags or []) if t in REVIEW_TAGS}) or None
    db.commit()
    db.refresh(review)
    return _serialize_review(review, author_id)


@router.delete("/sellers/{seller_id}/review")
async def delete_seller_review(
    seller_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    review = db.query(SellerReview).filter(
        SellerReview.seller_id == seller_id, SellerReview.author_id == current_user["user_id"]
    ).first()
    if not review:
        raise HTTPException(status_code=404, detail="Avis introuvable")
    db.delete(review)
    db.commit()
    return {"deleted": True}


@router.put("/sellers/{seller_id}/certification")
async def certify_seller(
    seller_id: int,
    payload: SellerCertification,
    db: Session = Depends(get_db),
    current_user: dict = Depends(require_admin_role(_TEAM_ROLES)),
):
    """Certification par l'ÉQUIPE (mêmes rôles que pour les chaînes, voir
    routes/channels.py) : c'est une garantie donnée par la plateforme, elle
    n'aurait aucune valeur si le vendeur pouvait se l'attribuer."""
    seller = db.query(User).filter(User.id == seller_id).first()
    if not seller:
        raise HTTPException(status_code=404, detail="Vendeur introuvable")
    seller.is_certified_seller = payload.certified
    seller.certified_seller_at = datetime.utcnow() if payload.certified else None
    seller.certified_seller_until = None
    db.commit()
    return {
        "seller_id": seller.id,
        "is_certified": est_vendeur_verifie(seller),
        "certified_at": seller.certified_seller_at.isoformat() if seller.certified_seller_at else None,
        "certified_until": seller.certified_seller_until.isoformat()
        if seller.certified_seller_until
        else None,
    }


# ─── Mise en relation : partager un produit dans une conversation ─────────────

class ProductShare(BaseModel):
    """À qui envoyer la fiche. Par défaut au VENDEUR (« écrire au vendeur »
    depuis la fiche produit), mais on peut aussi la transmettre à un
    contact — recommander un article est le geste le plus naturel d'une
    marketplace de mise en relation."""
    recipient_id: Optional[int] = None
    message: Optional[str] = Field(None, max_length=1000)


@router.post("/{product_id}/share")
async def share_product(
    product_id: int,
    payload: ProductShare,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Épingle la fiche produit dans la conversation, puis renvoie le message
    créé — c'est ce qui permet à « Écrire au vendeur » d'ouvrir une
    discussion où l'article dont on parle est déjà sous les yeux, sans que
    l'acheteur ait à le décrire.

    La charge utile porte un INSTANTANÉ du produit (nom, prix, photo) et pas
    seulement son identifiant : la bulle doit rester lisible même si le
    vendeur retire l'article de son catalogue ensuite."""
    user_id = current_user["user_id"]
    product = (
        db.query(MarketplaceProduct)
        .options(joinedload(MarketplaceProduct.seller), joinedload(MarketplaceProduct.image_media))
        .filter(MarketplaceProduct.id == product_id)
        .first()
    )
    # Deux façons de ne plus être en vente, et il faut les deux :
    # `is_active` (la modération l'a retirée) et `deleted_at` (le vendeur
    # l'a supprimée). Seule la première était vérifiée, alors que
    # l'application n'utilise QUE la seconde — une annonce supprimée
    # continuait donc de s'épingler dans les conversations.
    if not product or not product.is_active or product.deleted_at is not None:
        raise HTTPException(status_code=404, detail="Produit introuvable")

    recipient_id = payload.recipient_id or product.seller_id
    if recipient_id == user_id:
        raise HTTPException(status_code=400, detail="Vous ne pouvez pas vous envoyer votre propre fiche")

    # Écrire au VENDEUR ne demande pas de l'avoir dans son carnet : c'est
    # tout l'objet d'une marketplace que de mettre en relation des gens qui
    # ne se connaissent pas. Envoyer la fiche à quelqu'un d'AUTRE, en
    # revanche, reste soumis à la règle habituelle du carnet d'adresses.
    if recipient_id != product.seller_id:
        _require_contact_for_share(db, user_id, recipient_id)
    elif not db.query(User).filter(User.id == recipient_id).first():
        raise HTTPException(status_code=404, detail="Vendeur introuvable")

    message = DirectMessage(
        sender_id=user_id,
        recipient_id=recipient_id,
        message_type=MessageType.PRODUCT,
        # Le contenu porte une phrase lisible : les aperçus de conversation
        # et la recherche de messages ne lisent pas `payload`.
        content=(payload.message or "").strip() or f"À propos de : {product.name}",
        payload={
            "product_id": product.id,
            "name": product.name,
            "price": str(product.price),
            "currency": product.currency,
            "seller_id": product.seller_id,
            "image_media_id": product.image_media_id,
        },
        status=MessageStatus.SENT,
    )
    db.add(message)
    if recipient_id == product.seller_id:
        # Assimé 9 : « 6 messages » sur la ligne de l'annonce.
        product.contacts_count = (product.contacts_count or 0) + 1
    db.commit()
    db.refresh(message)

    await deliver_direct_message(db, message)
    return serialize_direct_message(message, user_id)


def _require_contact_for_share(db: Session, owner_id: int, contact_user_id: int) -> None:
    if not db.query(Contact).filter(
        Contact.owner_user_id == owner_id, Contact.contact_user_id == contact_user_id
    ).first():
        raise HTTPException(status_code=403, detail="Ce contact n'est pas dans votre carnet d'adresses")


@router.get("/{product_id}/buyer-candidates")
async def buyer_candidates(
    product_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """ANN-18 : à qui l'as-tu vendue ? Les personnes avec qui le vendeur a
    échangé depuis la publication — le serveur ne lit pas les messages
    (chiffrés) : il ne propose que des noms et des dates."""
    me = current_user["user_id"]
    product = db.query(MarketplaceProduct).filter(
        MarketplaceProduct.id == product_id, MarketplaceProduct.seller_id == me,
        MarketplaceProduct.deleted_at.is_(None),
    ).first()
    if product is None:
        raise HTTPException(status_code=404, detail="Annonce introuvable")
    from sqlalchemy import case
    from app.models import DirectMessage

    other = case((DirectMessage.sender_id == me, DirectMessage.recipient_id), else_=DirectMessage.sender_id)
    rows = (
        db.query(other.label("user_id"), func.max(DirectMessage.created_at).label("last_at"))
        .filter(
            (DirectMessage.sender_id == me) | (DirectMessage.recipient_id == me),
            DirectMessage.created_at >= product.created_at,
        )
        .group_by(other)
        .order_by(func.max(DirectMessage.created_at).desc())
        .limit(10)
        .all()
    )
    from app.models import AssimeMessage, AssimeThread

    # D'abord les acheteurs qui ont écrit dans le fil Assimé de CETTE
    # annonce : ce sont eux, désormais, qui la demandent. Les discussions
    # Pokou d'avant restent proposées ensuite.
    thread_rows = (
        db.query(AssimeThread.buyer_id, AssimeThread.last_message_at, AssimeThread.id)
        .filter(
            AssimeThread.product_id == product.id,
            db.query(AssimeMessage.id).filter(AssimeMessage.thread_id == AssimeThread.id).exists(),
        )
        .order_by(AssimeThread.last_message_at.desc())
        .limit(10)
        .all()
    )
    items = []
    seen = set()
    ordered = [(row[0], row[1], row[2]) for row in thread_rows] + [(row[0], row[1], None) for row in rows]
    for user_id, last_at, thread_id in ordered:
        if user_id in seen:
            continue
        seen.add(user_id)
        user = db.query(User).filter(User.id == user_id).first()
        if user is None or user.id == me:
            continue
        # ANN-18 : « Discussion du 3 nov. · « Je passe à 11 h » » — le dernier
        # message texte de l'acheteur dans le fil Assimé de cette annonce
        # (ces fils ne sont pas chiffrés de bout en bout, voir AssimeThread).
        # Les anciennes discussions Pokou, elles, le sont : pas d'extrait.
        excerpt = None
        if thread_id is not None:
            last = (
                db.query(AssimeMessage.body)
                .filter(
                    AssimeMessage.thread_id == thread_id,
                    AssimeMessage.kind == "text",
                    AssimeMessage.sender_id == user.id,
                )
                .order_by(AssimeMessage.created_at.desc(), AssimeMessage.id.desc())
                .first()
            )
            if last and (last[0] or "").strip():
                excerpt = last[0].strip()[:80]
        items.append({
            "user_id": user.id,
            "name": user.full_name or "Pokou",
            "last_message_at": last_at.isoformat(),
            "last_message": excerpt,
        })
    return {"items": items[:10]}


@router.post("/{product_id}/sold")
async def mark_sold(
    product_id: int,
    payload: SoldPayload,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """ANN-18 : clore une vente et désigner l'acheteur, qui pourra la noter
    (ANN-24 → ANN-19). L'annonce quitte le marché."""
    me = current_user["user_id"]
    product = db.query(MarketplaceProduct).filter(
        MarketplaceProduct.id == product_id, MarketplaceProduct.seller_id == me,
        MarketplaceProduct.deleted_at.is_(None),
    ).first()
    if product is None:
        raise HTTPException(status_code=404, detail="Annonce introuvable")
    if product.sold_at is not None:
        raise HTTPException(status_code=409, detail="Cette annonce est déjà vendue")
    if payload.buyer_id is not None:
        if payload.buyer_id == me or db.query(User).filter(User.id == payload.buyer_id).first() is None:
            raise HTTPException(status_code=422, detail="Acheteur introuvable")
    product.sold_at = datetime.utcnow()
    product.buyer_id = payload.buyer_id
    product.final_price = payload.final_price
    if payload.buyer_id is not None:
        from app.services.notifications.inbox import notify

        seller = db.query(User).filter(User.id == me).first()
        price = payload.final_price if payload.final_price is not None else int(product.price or 0)
        notify(
            db, [payload.buyer_id], service="assime", title=product.name,
            body=(
                f"{(seller.full_name if seller else None) or 'Le vendeur'} a indiqué que tu as acheté "
                f"cet article pour {price:,} FCFA.".replace(",", " ")
            ),
            route=f"assime/review/{product.id}",
        )
    db.commit()
    return {"id": product.id, "sold_at": product.sold_at.isoformat(), "buyer_id": product.buyer_id,
            "final_price": product.final_price}


@router.get("/{product_id}/sale")
async def sale_for_buyer(
    product_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """ANN-19 : ce que l'acheteur doit savoir pour noter — le vendeur,
    l'article, le prix final, et s'il a déjà noté."""
    me = current_user["user_id"]
    product = db.query(MarketplaceProduct).filter(
        MarketplaceProduct.id == product_id, MarketplaceProduct.buyer_id == me,
        MarketplaceProduct.sold_at.isnot(None),
    ).first()
    if product is None:
        raise HTTPException(status_code=404, detail="Vente introuvable")
    seller = db.query(User).filter(User.id == product.seller_id).first()
    already = db.query(SellerReview).filter(
        SellerReview.seller_id == product.seller_id, SellerReview.author_id == me
    ).first()
    return {
        "product_id": product.id,
        "product_name": product.name,
        "seller_id": product.seller_id,
        "seller_name": (seller.full_name if seller else None) or "Vendeur",
        "final_price": product.final_price,
        "sold_at": product.sold_at.isoformat(),
        "reviewed": already is not None,
    }


# ─── Assimé, maquette : fiche, renouvellement, signalement, avis ──────────────

@router.get("/{product_id:int}")
async def get_product(
    product_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """La fiche d'une annonce (Assimé 3). Chaque ouverture par quelqu'un
    d'autre que le vendeur compte une vue (Assimé 9) ; le vendeur reçoit
    ses statistiques, personne d'autre."""
    me = current_user["user_id"]
    product = (
        db.query(MarketplaceProduct)
        .options(*_load_options())
        .filter(MarketplaceProduct.id == product_id, MarketplaceProduct.deleted_at.is_(None))
        .first()
    )
    if product is None or (product.seller_id != me and not product.is_active):
        raise HTTPException(status_code=404, detail="Annonce introuvable")
    if product.seller_id != me:
        product.views_count = (product.views_count or 0) + 1
        db.commit()
        db.refresh(product)
    now = datetime.utcnow()
    boosted = db.query(MarketplaceBoost.id).filter(
        MarketplaceBoost.product_id == product.id,
        MarketplaceBoost.starts_at <= now,
        MarketplaceBoost.expires_at > now,
    ).first() is not None
    body = _serialize(
        product,
        _rating_summary(db, [product.seller_id]).get(product.seller_id),
        boosted,
        product.seller_id in _pro_seller_ids(db, [product.seller_id]),
    )
    body["is_favorite"] = db.query(MarketplaceFavorite.id).filter(
        MarketplaceFavorite.user_id == me, MarketplaceFavorite.product_id == product.id
    ).first() is not None
    if product.seller_id == me:
        body["stats"] = _owner_stats(db, [product]).get(product.id)
    return body


@router.post("/{product_id:int}/renew")
async def renew_product(
    product_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """« Renouveler » (Assimé 9) : 30 jours de plus en ligne, gratuitement."""
    product = db.query(MarketplaceProduct).filter(
        MarketplaceProduct.id == product_id,
        MarketplaceProduct.seller_id == current_user["user_id"],
        MarketplaceProduct.deleted_at.is_(None),
    ).first()
    if product is None:
        raise HTTPException(status_code=404, detail="Annonce introuvable")
    if product.sold_at is not None:
        raise HTTPException(status_code=409, detail="Une annonce vendue ne se renouvelle pas")
    product.expires_at = datetime.utcnow() + timedelta(days=LISTING_DAYS)
    db.commit()
    return {"id": product.id, "expires_at": product.expires_at.isoformat()}


@router.post("/{product_id:int}/report")
async def report_product(
    product_id: int,
    payload: ReportPayload,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Signaler une annonce (Assimé 11). Le vendeur n'est pas prévenu. Le
    signalement rejoint la file de l'équipe ; à partir de
    `REPORTS_TO_HIDE` personnes différentes, l'annonce est masquée en
    attendant la revue — c'est la modération qui la remet en ligne."""
    me = current_user["user_id"]
    product = db.query(MarketplaceProduct).filter(
        MarketplaceProduct.id == product_id, MarketplaceProduct.deleted_at.is_(None)
    ).first()
    if product is None:
        raise HTTPException(status_code=404, detail="Annonce introuvable")
    if product.seller_id == me:
        raise HTTPException(status_code=400, detail="Vous ne pouvez pas signaler votre propre annonce")
    already = db.query(MarketplaceReport.id).filter(
        MarketplaceReport.reporter_id == me, MarketplaceReport.product_id == product.id
    ).first()
    if already is None:
        db.add(MarketplaceReport(reporter_id=me, product_id=product.id, reason=payload.reason))
        db.add(AbuseReport(
            reporter_id=me,
            target_user_id=product.seller_id,
            reason=f"Assimé · annonce n° {product.id} « {product.name[:120]} » : {REPORT_REASONS[payload.reason]}"[:280],
        ))
        db.flush()
        reporters = db.query(func.count(func.distinct(MarketplaceReport.reporter_id))).filter(
            MarketplaceReport.product_id == product.id
        ).scalar() or 0
        if reporters >= REPORTS_TO_HIDE:
            product.is_active = False
        db.commit()
    return {"reported": True, "hidden": not product.is_active}


@router.post("/{product_id:int}/hide")
async def hide_product(
    product_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """« Masquer cette annonce » (Assimé 16), pour moi seul."""
    me = current_user["user_id"]
    if not db.query(MarketplaceHidden.id).filter(
        MarketplaceHidden.user_id == me, MarketplaceHidden.product_id == product_id
    ).first():
        db.add(MarketplaceHidden(user_id=me, product_id=product_id))
        db.commit()
    return {"hidden": True}


@router.post("/sellers/{seller_id}/hide")
async def hide_seller(
    seller_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """« Ne plus voir les annonces de ce vendeur » (Assimé 16)."""
    me = current_user["user_id"]
    if seller_id == me:
        raise HTTPException(status_code=400, detail="Ce sont vos propres annonces")
    if not db.query(MarketplaceHidden.id).filter(
        MarketplaceHidden.user_id == me, MarketplaceHidden.seller_id == seller_id
    ).first():
        db.add(MarketplaceHidden(user_id=me, seller_id=seller_id))
        db.commit()
    return {"hidden": True}


@router.get("/sellers/{seller_id}/products")
async def seller_products(
    seller_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Les annonces d'un vendeur sur son profil (Assimé 22), vendues
    comprises : le badge « Vendu » fait partie de sa réputation."""
    now = datetime.utcnow()
    items = (
        db.query(MarketplaceProduct)
        .options(*_load_options())
        .filter(
            MarketplaceProduct.seller_id == seller_id,
            MarketplaceProduct.is_active.is_(True),
            MarketplaceProduct.deleted_at.is_(None),
            or_(
                MarketplaceProduct.sold_at.isnot(None),
                MarketplaceProduct.expires_at.is_(None),
                MarketplaceProduct.expires_at > now,
            ),
        )
        .order_by(MarketplaceProduct.created_at.desc())
        .limit(50)
        .all()
    )
    ratings = _rating_summary(db, [seller_id])
    pro = _pro_seller_ids(db, [seller_id])
    return {"items": [_serialize(i, ratings.get(seller_id), False, seller_id in pro) for i in items]}


@router.put("/reviews/{review_id}/reply")
async def reply_to_review(
    review_id: int,
    payload: ReplyPayload,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """Le vendeur répond à un avis sur lui (Assimé 21) — une réponse,
    réécrite s'il la reprend."""
    review = db.query(SellerReview).filter(
        SellerReview.id == review_id, SellerReview.seller_id == current_user["user_id"]
    ).first()
    if review is None:
        raise HTTPException(status_code=404, detail="Avis introuvable")
    review.seller_reply = payload.reply.strip()
    review.seller_replied_at = datetime.utcnow()
    db.commit()
    db.refresh(review)
    return _serialize_review(review, current_user["user_id"])


@router.post("/reviews/{review_id}/report")
async def report_review(
    review_id: int,
    db: Session = Depends(get_db),
    current_user: dict = Depends(get_current_user),
):
    """« Signaler un avis » (Assimé 21) : rejoint la file de l'équipe."""
    me = current_user["user_id"]
    review = db.query(SellerReview).filter(SellerReview.id == review_id).first()
    if review is None:
        raise HTTPException(status_code=404, detail="Avis introuvable")
    if not db.query(MarketplaceReport.id).filter(
        MarketplaceReport.reporter_id == me, MarketplaceReport.review_id == review.id
    ).first():
        db.add(MarketplaceReport(reporter_id=me, review_id=review.id, reason="review"))
        db.add(AbuseReport(
            reporter_id=me,
            target_user_id=review.author_id,
            reason=f"Assimé · avis n° {review.id} sur le vendeur n° {review.seller_id}",
        ))
        db.commit()
    return {"reported": True}
