"""Paiements et activation des fonctionnalités payantes de la Marketplace."""
import logging
from datetime import datetime, timedelta
from typing import Any

from sqlalchemy.orm import Session

from app.models import ChannelCertificationApplication, MarketplaceAd, MarketplaceBoost, MarketplacePayment, MarketplaceProduct, SellerVerificationApplication, User

logger = logging.getLogger(__name__)

#: Mise en avant d'une annonce Assimé (maquettes Assimé 10 et 14 à 17) :
#: montants ronds TTC, sans renouvellement automatique. 3 jours = en tête
#: des résultats ; 7 jours = résultats et une place dans la bande des statuts.
PRODUCT_BOOST_OPTIONS = {3: 600, 7: 1300}
#: Au plus deux annonces sponsorisées par écran de résultats.
SPONSORED_PER_PAGE = 2
#: Les médicaments ne se vendent pas sur Assimé : ils renvoient vers Honam.
MEDICINE_CATEGORIES = {"MEDICAMENTS", "MEDICAMENT", "PHARMACIE"}
#: Hypothèse (ASM-05, partie du cahier non reçue) : catégories qui ne se
#: mettent jamais en avant.
BOOST_FORBIDDEN_CATEGORIES = MEDICINE_CATEGORIES | {"ARMES", "TABAC", "ALCOOL"}
STATUS_BOOST_AMOUNT = 1000
VERIFICATION_AMOUNT = 5000

#: Certification d'une chaîne — un ABONNEMENT, pas un achat définitif.
#:
#: L'annuel vaut dix mois : deux offerts, assez pour qu'il soit le choix
#: évident sans que le mensuel devienne une punition. Un badge est un
#: engagement continu de l'équipe qui le délivre — il se renouvelle, donc il
#: se paie de même.
CHANNEL_CERTIFICATION_MONTHLY_AMOUNT = 3000
CHANNEL_CERTIFICATION_ANNUAL_AMOUNT = 30000

#: Ce que chaque formule accorde, en jours.
CHANNEL_CERTIFICATION_PLANS = {
    "MONTHLY": (CHANNEL_CERTIFICATION_MONTHLY_AMOUNT, 30),
    "ANNUAL": (CHANNEL_CERTIFICATION_ANNUAL_AMOUNT, 365),
}


def channel_certification_terms(plan: str) -> tuple[int, int]:
    """Le montant et la durée d'une formule, décidés ICI.

    Jamais reçus du client : c'est la leçon d'`ad_amount_for`, où le montant
    arrivait de la requête et où n'importe qui pouvait donc s'offrir une
    campagne au dixième du tarif sans que rien ne le signale.
    """
    try:
        return CHANNEL_CERTIFICATION_PLANS[plan]
    except KeyError:
        raise ValueError(f"Formule inconnue : {plan}") from None

#: Publicité : 10 000 FCFA la semaine. Le tarif est calculé à partir de cette
#: base, jamais reçu du client — voir AD_WEEKLY_AMOUNT dans marketplace.py.
AD_WEEKLY_AMOUNT = 10000


def ad_amount_for(duration_days: int) -> int:
    """Le prix d'une campagne, décidé ICI et par personne d'autre.

    Le montant arrivait du CLIENT (`AdCreate.amount`, borné à 1 000 FCFA au
    minimum). N'importe qui pouvait donc publier une campagne à un dixième du
    tarif en changeant un champ de la requête — et rien ne l'aurait signalé :
    le paiement aboutit, la campagne s'affiche, seul le montant encaissé est
    faux. Un tarif ne se demande pas au payeur.

    Proportionnel à la durée, arrondi à la semaine entamée : une campagne de
    huit jours coûte deux semaines. Découper en tranches plus fines
    inviterait à optimiser la durée plutôt qu'à réfléchir à la campagne.
    """
    weeks = max(1, -(-duration_days // 7))  # division entière par excès
    return AD_WEEKLY_AMOUNT * weeks


def create_payment(
    db: Session,
    user: User,
    *,
    kind: str,
    amount: int,
    description: str,
    metadata: dict[str, Any],
    client_phone: str | None = None,
    method: str | None = None,
) -> MarketplacePayment:
    """Crée une intention de paiement et l'ouvre chez le bon fournisseur.

    Rien n'est activé ici: seule la confirmation signée du webhook le peut.
    `client_phone` : le wallet choisi pour payer (« Payer avec »), s'il
    n'est pas le numéro du compte.

    Routage (voir services/payments/ et docs/paiements.md) :
    - mode « web » (PAYMENT_CHECKOUT_MODE, par défaut) et `method` absent :
      `payment_url` est la page pokou.app/paiement/{jeton}, où l'acheteur
      choisit mobile money (PayDunya, ou PayGate pour le Togo) ou carte
      (Stripe). Les achats numériques se règlent sur le site, pas dans
      l'appli.
    - `method` donné (« mobile_money » | « card »), ou mode « direct » : la
      session est ouverte tout de suite chez le fournisseur — carte →
      Stripe ; mobile money → le fournisseur choisi par
      `registry.mobile_money_provider` (PayDunya ou PayGate). Sans
      fournisseur adapté configuré, le paiement échoue avec un message clair
      (`error`), journalisé — jamais de repli silencieux.
    """
    from app.core.config import get_settings
    from app.services.payments import checkout
    from app.services.payments.base import METHOD_MOBILE_MONEY, PaymentProviderError

    if not user.phone:
        raise ValueError("Un numéro de téléphone est nécessaire pour Mobile Money")
    test_mode = is_test_payment(db, user, kind)
    if test_mode:
        metadata = {**metadata, **_test_payer(user, metadata, kind)}
    payment = MarketplacePayment(
        user_id=user.id,
        kind=kind,
        amount=amount,
        currency="XOF",
        metadata_json=metadata,
        status="PENDING",
    )
    db.add(payment)
    db.flush()
    if test_mode:
        # COMPTE OU PAYS DE TEST : aucun appel au fournisseur, aucun débit. Le paiement est
        # confirmé ici, par le même chemin que le webhook signé — l'effet
        # (abonnement, crédit, badge) est donc exactement celui d'un vrai
        # paiement. `test_mode` le signale à l'app, qui l'affiche.
        payment.provider = "test"
        payment.provider_reference = f"test-payment-{payment.id}"
        db.flush()
        logger.warning("Paiement SIMULÉ (compte ou pays de test) %s : %s, %s FCFA", payment.id, kind, amount)
        confirm_payment(db, payment.provider_reference)
        db.refresh(payment)
        return payment
    payment.metadata_json = {**metadata, "checkout_label": description[:200],
                             **({"checkout_phone": client_phone} if client_phone else {})}
    if method is None and get_settings().payment_checkout_mode == "web":
        payment.provider = "web"
        payment.provider_reference = f"web-payment-{payment.id}"
        payment.payment_url = checkout.page_url(checkout.issue_token(db, payment))
        db.commit()
        db.refresh(payment)
        return payment
    method = method or METHOD_MOBILE_MONEY
    # Le fournisseur du moyen choisi, et lui seul : PayDunya ou PayGate pour
    # le mobile money (Semoa est retiré), Stripe pour la carte.
    # `start_checkout` inscrit le fournisseur réellement retenu.
    from app.services.payments import registry

    chosen = registry.provider_for(method, db, checkout.payer_phone(payment, user)) \
        if method in (METHOD_MOBILE_MONEY, "card") else None
    payment.provider = chosen.name if chosen else ("paydunya" if method == METHOD_MOBILE_MONEY else "stripe")
    try:
        checkout.start_checkout(db, payment, method, user)
    except PaymentProviderError as exc:
        logger.error("Paiement %s (%s) non ouvert : %s", payment.id, method, exc)
        payment.status = "FAILED"
        payment.metadata_json = {**(payment.metadata_json or {}), "error": str(exc)[:200]}
    except Exception:
        logger.exception("Échec de l'initiation du paiement %s (%s)", payment.id, method)
        payment.status = "FAILED"
    db.commit()
    db.refresh(payment)
    return payment


#: Les paiements qu'un pays de test peut SIMULER : ceux des parcours que les
#: testeurs doivent pouvoir mener jusqu'au bout (abonnement et crédit d'une
#: officine, adhésion et packs coursier, Pokou certifié). Les autres passent
#: par le fournisseur comme partout.
TEST_MODE_KINDS = frozenset({
    "HONAM_PHARMACY_SUB",
    "HONAM_CREDIT",
    "HONAM_COURIER_MEMBERSHIP",
    "HONAM_COURIER_PACK",
    "CERTIFIED_SUBSCRIPTION",
    # Kory Plus : les frais d'ouverture d'une tontine.
    "KORY_PLUS_FEE",
    # Tinda (lot 2, fermé par défaut) : le transport d'un colis.
    "TINDA_SHIPMENT",
    # Honam Livraison : course, frais et article, retenus jusqu'au code.
    "HONAM_LIVRAISON",
    # Djembé et Grocery (lot 3) : billets et courses, pour les testeurs.
    "DJEMBE_TICKETS",
    "GROCERY_ORDER",
})


def is_test_payment(db: Session, user: User, kind: str) -> bool:
    """Deux cas, et deux seulement :

    - un COMPTE DE TEST (réglage par utilisateur, posé depuis la console et
      journalisé) : tous ses paiements sont simulés, quel que soit son pays —
      c'est un choix nominatif de l'équipe, pas une règle géographique ;
    - un pays de test aux paiements simulés, pour les parcours de
      `TEST_MODE_KINDS` — jamais au Togo ni en Côte d'Ivoire (voir
      `simulated_payments_enabled`).
    """
    from app.core.countries import country_of_phone, simulated_payments_enabled

    if getattr(user, "is_test_account", False):
        return True
    return kind in TEST_MODE_KINDS and simulated_payments_enabled(db, country_of_phone(user.phone))


def _test_payer(user: User, metadata: dict[str, Any], kind: str) -> dict[str, Any]:
    """Ce que la confirmation du fournisseur aurait apporté. Pour Pokou certifié, le
    titulaire du wallet est le nom déclaré : sans lui, le badge resterait
    bloqué sur « noms différents », sans moyen d'en sortir."""
    extra: dict[str, Any] = {"test_mode": True}
    if kind == "CERTIFIED_SUBSCRIPTION":
        extra["payer_name"] = metadata.get("declared_name") or user.full_name or user.phone
        extra["payer_operator"] = "Mode test"
    return extra


#: Un paiement de module et le fichier qui sait quoi en faire.
#:
#: Les imports sont LOCAUX à l'appel : chacun de ces modules importe
#: `create_payment` depuis ce service, et un import en tête de fichier
#: créerait un cycle.
_MODULE_PAYMENT_KINDS = {
    "LEAGUE_PROTECTION": "app.api.v1.modules.heart_league",
    "LEAGUE_PASS": "app.api.v1.modules.heart_league",
    "STREAK_RESTORE": "app.api.v1.modules.streak_lock",
    "TRUTH_QUESTION": "app.api.v1.modules.truth_market",
    "CEREMONY_CONTRIBUTION": "app.api.v1.modules.social_tax",
    "VIP_SUBSCRIPTION": "app.api.v1.modules.vip_room",
    "HYPE_CONTRIBUTION": "app.api.v1.modules.hype_train",
    "SPARK_LIKES": "app.api.v1.spark.spark",
    "CERTIFIED_SUBSCRIPTION": "app.api.v1.certified.certified",
    "HONAM_PHARMACY_SUB": "app.api.v1.honam.honam",
    "HONAM_CREDIT": "app.api.v1.honam.honam",
    "HONAM_COURIER_MEMBERSHIP": "app.api.v1.honam.honam",
    "HONAM_COURIER_PACK": "app.api.v1.honam.honam",
    # Honam Médecin : l'abonnement à l'agenda, payé par le lien que le
    # commercial envoie (CGV C10) — jamais dans l'appli.
    "MEDECIN_AGENDA_SUB": "app.api.v1.medecin.medecin",
    "SPARK_PLUS": "app.api.v1.spark.spark",
    "SPARK_LIKERS": "app.api.v1.spark.spark",
    "SPARK_BOOST": "app.api.v1.spark.spark",
    "SPARK_SUPER": "app.api.v1.spark.spark",
    "SPARK_EXTEND": "app.api.v1.spark.spark",
    #: Le seul paiement Spark qui ouvre une séquestre, et donc le seul traité
    #: dans `spark_dates` : l'argent d'un rendez-vous ne devient pas un droit,
    #: il devient une somme bloquée.
    "SPARK_DATE": "app.api.v1.spark.spark_dates",
    # Pokou Business : la recharge du solde prépayé d'une entreprise, et le
    # règlement d'une facture postpayée.
    "BOT_CREDIT": "app.api.v1.business.business",
    "BOT_INVOICE": "app.api.v1.business.business",
    # Kory Plus : les frais d'ouverture d'une tontine. Le seul argent que
    # Pokou encaisse dans Kory — les mises, elles, vont de wallet à wallet.
    "KORY_PLUS_FEE": "app.api.v1.kory.kory",
    # Tinda : le transport d'un colis (la séquestre commence à la
    # confirmation) et le badge Voyageur réglé sur pokou.app.
    "TINDA_SHIPMENT": "app.api.v1.tinda.tinda",
    "TINDA_TRAVELER_BADGE": "app.api.v1.tinda.tinda",
    # Honam Livraison : un paiement de bien ou de service réel, retenu en
    # séquestre jusqu'au code du destinataire (jamais un droit numérique).
    "HONAM_LIVRAISON": "app.api.v1.honam.livraison",
    # Lot 3 (chantier 28E) : des biens et services réels, payés dans
    # l'application ; l'argent part au SÉQUESTRE (registre), jamais à Pokou.
    "DJEMBE_TICKETS": "app.api.v1.djembe.djembe",
    "GROCERY_ORDER": "app.api.v1.grocery.grocery",
}


def _apply_module_payment(db: Session, payment: MarketplacePayment) -> dict[str, Any] | None:
    import importlib

    module = importlib.import_module(_MODULE_PAYMENT_KINDS[payment.kind])
    return module.apply_confirmed_payment(db, payment)


def attach_payer_name(
    db: Session, provider_reference: str, payer_name: str, operator: str | None = None
) -> None:
    """Retient le nom du titulaire du wallet AVANT la confirmation, pour que
    l'effet du paiement (Pokou certifié) puisse le comparer — et l'opérateur
    qui l'a vérifié, que l'écran « Badge actif » nomme."""
    payment = (
        db.query(MarketplacePayment)
        .filter(MarketplacePayment.provider_reference == provider_reference)
        .first()
    )
    if payment is None or payment.status != "PENDING":
        return
    payment.metadata_json = {
        **(payment.metadata_json or {}),
        "payer_name": payer_name,
        **({"payer_operator": operator} if operator else {}),
    }
    db.flush()


def confirm_payment(db: Session, provider_reference: str) -> dict[str, Any]:
    payment = (
        db.query(MarketplacePayment)
        .filter(MarketplacePayment.provider_reference == provider_reference)
        .first()
    )
    if not payment:
        raise ValueError("Paiement Marketplace introuvable")
    # Un paiement n'a d'effet qu'UNE fois. Sans ce verrou, une passerelle
    # Mobile Money qui rappelle son webhook — ce qu'elles font toutes en cas
    # de doute — accorderait deux semaines de protection pour une payée.
    if payment.status != "PENDING":
        return {"status": payment.status.lower(), "payment_id": payment.id, "already_processed": True}

    now = datetime.utcnow()
    payment.status = "CONFIRMED"
    payment.confirmed_at = now
    metadata = payment.metadata_json or {}
    result: dict[str, Any] = {"status": "confirmed", "payment_id": payment.id, "kind": payment.kind}

    if payment.kind in {"PRODUCT_BOOST", "STATUS_BOOST"}:
        days = metadata.get("days")
        product = (
            db.query(MarketplaceProduct).filter(MarketplaceProduct.id == metadata.get("product_id")).first()
            if metadata.get("product_id") else None
        )
        boost = MarketplaceBoost(
            seller_id=payment.user_id,
            product_id=metadata.get("product_id"),
            status_id=metadata.get("status_id"),
            payment_id=payment.id,
            starts_at=now,
            expires_at=now + timedelta(hours=int(metadata.get("duration_hours") or 48)),
            days=days,
            # 7 jours = une place dans la bande des statuts, relue par la
            # modération avant d'apparaître. Les résultats n'attendent pas.
            status_moderation="PENDING" if days == 7 else None,
            city=product.location if product else None,
            # Le bilan compare les discussions pendant la mise en avant à
            # celles d'avant (Assimé 17).
            contacts_before=(product.contacts_count or 0) if product else 0,
        )
        db.add(boost)
        db.flush()
        result["boost_id"] = boost.id
        result["expires_at"] = boost.expires_at.isoformat()
    elif payment.kind == "AD":
        ad = db.query(MarketplaceAd).filter(MarketplaceAd.id == metadata.get("ad_id")).first()
        if ad:
            # « PAID » et non « ACTIVE » : payée, en attente de RELECTURE.
            #
            # Une campagne s'activait toute seule à la confirmation du
            # paiement. Concrètement, quiconque payait diffusait son message
            # à tous les utilisateurs de l'application sans qu'un humain
            # l'ait jamais lu — escroquerie, contenu illégal ou attaque d'un
            # concurrent, sous notre marque. Le modèle annonçait pourtant
            # « activée après paiement ET validation » : c'est la validation
            # qui manquait, pas l'intention.
            #
            # Les dates de diffusion ne sont PAS posées ici : elles partent
            # de l'approbation (voir marketplace_admin.decide_ad), pour
            # qu'une campagne retenue trois jours en relecture ne perde pas
            # trois jours de diffusion payés.
            ad.status = "PAID"
            result["ad_id"] = ad.id
            result["awaiting_review"] = True
    elif payment.kind in _MODULE_PAYMENT_KINDS:
        # Chaque module pose son effet dans son propre fichier ; c'est ici que
        # le paiement lui est remis, et nulle part ailleurs.
        applied = _apply_module_payment(db, payment)
        if applied:
            result.update(applied)
    elif payment.kind == "VERIFICATION":
        # Le paiement confirme le dossier; le badge reste réservé à l'équipe.
        application = db.query(SellerVerificationApplication).filter(
            SellerVerificationApplication.id == metadata.get("application_id")
        ).first()
        if application:
            result["application_id"] = application.id
    elif payment.kind == "CHANNEL_CERTIFICATION":
        # Même règle que la vérification vendeur : payer ouvre le dossier,
        # l'équipe accorde. Un badge qui s'allumerait sur simple paiement ne
        # dirait plus « fiable » mais « a payé », ce qui est exactement ce
        # qu'il ne doit pas dire.
        application = db.query(ChannelCertificationApplication).filter(
            ChannelCertificationApplication.id
            == metadata.get("certification_application_id")
        ).first()
        if application:
            result["certification_application_id"] = application.id

    db.commit()
    return result
