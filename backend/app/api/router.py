"""Assemblage des routes de l'API.

`api_router` porte tout ce qui vit sous `/api/v1`. `public_router` porte les
adresses fixes que des tiers vont chercher sans préfixe : les fichiers
`/.well-known/` (vérification des App Links / Universal Links) et les pages
d'atterrissage des liens d'invitation, destinées à un navigateur.
"""
from fastapi import APIRouter

from app.api.public import console, deeplinks, inscription, legal, officine, pokoumoji, site, site_payment, suppression, wellknown
from app.api.v1.account import account_privacy, contacts, phone_change, profile
from app.api.v1.baba import baba
from app.api.v1.e2ee_retry import e2ee_retry
from app.api.v1.notifications import notifications as service_notifications
from app.api.v1.backup import backup as user_backup
from app.api.v1.admin import admin as admin_space
from app.api.v1.admin import admin_config, admin_otp, admin_payments, admin_pilotage, admin_site_inscriptions
from app.api.v1.admin import accounting as accounting_admin, accounting_ops as accounting_ops_admin
from app.api.v1.admin import admin_services
from app.api.v1.admin import admin_livraison
from app.api.v1.admin import admin_maps
from app.api.v1.admin import projects as admin_projects
from app.api.v1.auth import auth, devices, e2ee
from app.api.v1.business import bot_api, business
from app.api.v1.calls import calls
from app.api.v1.certified import certified
from app.api.v1.config import banners, country, geo, instance
from app.api.v1.griot import griot
from app.api.v1.parental import parental as parental_api
from app.services.parental.service import require_adult, require_service
from fastapi import Depends
from app.api.v1.communities import channels, communities
from app.api.v1.marketplace import assime, handover as assime_handover, marketplace, marketplace_admin
from app.api.v1.marketplace import threads as assime_threads
from app.api.v1.media import media, stickers, status, status_rewrap
from app.api.v1.honam import honam
from app.api.v1.medecin import admin_medecin, medecin
from app.api.v1.honam import livraison as honam_livraison
from app.api.v1.djembe import djembe
from app.api.v1.grocery import grocery
from app.api.v1.maps import maps
from app.api.v1.kory import kory
from app.api.v1.messaging import broadcasts, conversations, events, groups, link_preview, messages, polls, presence, receipts, sync, ws
from app.api.v1.payments import webhooks as payment_webhooks
from app.api.v1.pilotage import mahizu_webhook
from app.api.v1.payments import connect as payment_connect
from app.api.v1.modules import heart_league, hype_train, modules, social_tax, streak_lock, truth_market, vip_room
from app.api.v1.safety import shield
from app.api.v1.spark import spark, spark_admin, spark_dates
from app.api.v1.support import support
from app.api.v1.tinda import tinda, tinda_admin, tinda_pro
from app.services.tinda.service import require_tinda_open, require_tinda_pro_open
from app.core import metrics

API_V1_PREFIX = "/api/v1"

api_router = APIRouter(prefix=API_V1_PREFIX)

# Les modules réservés aux 18 ans, et les services sociaux que le parent peut
# fermer : une dépendance par routeur, posée ici plutôt que route par route
# (une route ajoutée plus tard est protégée d'office).
_ADULT = [Depends(require_adult)]
_GATES = {
    id(kory.router): _ADULT,
    id(certified.router): _ADULT,
    id(honam.router): _ADULT,
    # Honam Médecin : réservé aux 18 ans et plus, comme Honam.
    id(medecin.router): _ADULT,
    id(honam_livraison.router): _ADULT,
    # Lot 3 (chantier 28E) : Djembé et Grocery, fermés jusqu'à 18 ans.
    id(djembe.router): _ADULT,
    id(grocery.router): _ADULT,
    # Cartes et itinéraires des courses (Honam, Livraison, Grocery : 18 ans).
    id(maps.router): _ADULT,
    id(marketplace.router): _ADULT,
    id(assime_handover.router): _ADULT,
    id(assime_threads.router): _ADULT,
    id(assime.router): _ADULT,
    id(status.router): [Depends(require_service("statuses"))],
    id(status_rewrap.router): [Depends(require_service("statuses"))],
    id(baba.router): [Depends(require_service("baba"))],
    id(groups.router): [Depends(require_service("groups"))],
    # Tinda (lot 2) : fermé tant que le module l'est (404, AVANT le contrôle
    # d'âge), puis réservé aux 18 ans et plus. L'espace Pro demande aussi le
    # module `tinda_pro`.
    id(tinda.router): [Depends(require_tinda_open), Depends(require_adult)],
    id(tinda_pro.router): [Depends(require_tinda_pro_open), Depends(require_adult)],
}

for router in (
    # Même ordre que l'API d'origine : plusieurs routeurs sont sans préfixe,
    # et c'est l'ordre d'inclusion qui départage deux chemins concurrents.
    auth.router,
    ws.router,
    sync.router,
    contacts.router,
    # Accusés de groupe et lecture par lot : avant messages/groupes, ses
    # chemins sont plus précis.
    receipts.router,
    messages.router,
    groups.router,
    communities.router,
    conversations.router,
    presence.router,
    polls.router,
    # Réponses chiffrées aux évènements (discussions à deux et groupes).
    events.router,
    # Pokou Business : portail des entreprises et API des bots
    business.router,
    bot_api.router,
    account_privacy.router,
    profile.router,
    phone_change.router,
    baba.router,
    e2ee_retry.router,
    service_notifications.router,
    user_backup.router,
    admin_space.router,
    admin_config.router,
    admin_payments.router,
    admin_otp.router,
    admin_pilotage.router,
    admin_site_inscriptions.router,
    accounting_admin.router,
    accounting_ops_admin.router,
    media.router,
    link_preview.router,
    status.router,
    status_rewrap.router,
    channels.router,
    marketplace.router,
    assime_handover.router,
    assime_threads.router,
    marketplace_admin.router,
    assime.router,
    assime.admin_router,
    modules.router,
    modules.admin_router,
    heart_league.router,
    streak_lock.router,
    truth_market.router,
    social_tax.router,
    vip_room.router,
    hype_train.router,
    spark.router,
    spark_dates.router,
    spark_admin.router,
    calls.router,
    shield.router,
    devices.router,
    broadcasts.router,
    e2ee.router,
    stickers.router,
    payment_webhooks.router,
    mahizu_webhook.router,
    payment_connect.router,
    country.router,
    banners.router,
    geo.router,
    instance.router,
    banners.admin_router,
    griot.router,
    griot.admin_router,
    parental_api.router,
    kory.router,
    certified.router,
    certified.admin_router,
    honam.router,
    honam.admin_router,
    medecin.router,
    admin_medecin.router,
    honam_livraison.router,
    admin_livraison.router,
    djembe.router,
    djembe.admin_router,
    grocery.router,
    grocery.admin_router,
    maps.router,
    admin_maps.router,
    support.router,
    support.admin_router,
    # L'espace Pro d'abord : `/tinda/pro/...` est plus précis que
    # `/tinda/{...}`.
    tinda_pro.router,
    tinda.router,
    tinda_admin.router,
    # Après les routeurs d'administration des services : leurs chemins
    # fixes (« /couriers/pending », « /pro/pending ») passent avant les
    # chemins à identifiant de la console.
    admin_projects.router,
    admin_services.router,
    metrics.router,
):
    api_router.include_router(router, dependencies=_GATES.get(id(router)))

public_router = APIRouter()
public_router.include_router(wellknown.router)
public_router.include_router(deeplinks.router)
public_router.include_router(officine.router)
public_router.include_router(console.router)
public_router.include_router(suppression.router)
# La page de paiement du site (pokou.app/paiement) : servie sous chaque nom.
public_router.include_router(site_payment.router)
public_router.include_router(pokoumoji.router)
# Honam Livraison : le lien SMS du destinataire sans Pokou (HLV-01).
public_router.include_router(honam_livraison.public_router)
# Aussi sous /api/v1, pour que l'application les lise avec son client habituel.
public_router.include_router(legal.router)
public_router.include_router(site.router)
# Le formulaire « Me prévenir de la sortie » du site (POST /api/inscription).
public_router.include_router(inscription.router)
api_router.include_router(legal.router)
