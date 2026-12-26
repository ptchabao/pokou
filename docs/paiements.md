# Paiements — PayDunya (mobile money) et Stripe (carte)

> **26 déc. 2026** : PayDunya remplace Semoa (CashPay). PayDunya est le SEUL
> fournisseur mobile money ; Stripe reste pour la carte. Les clés PayDunya se
> règlent dans la console (page **Paiements**). Les paiements Semoa
> historiques restent lisibles ; leur webhook vit jusqu'au **25 janv. 2027**
> (voir « Semoa : sursis » plus bas).

Les ventes de Pokou elle-même (Pokou certifié, Pro, Kory+, abonnements
officine Wétri/ÉPÉ, packs coursier, mise en avant Assimé, certification de
chaîne, modules payants…) se règlent **sur le site pokou.app**, pas dans
l'application. L'appli Android ouvre la page de paiement dans le navigateur
puis relit l'état au retour ; l'iPhone continue de masquer les achats
numériques (`mobile/lib/core/platform/store_policy.dart`), mais un
utilisateur peut acheter directement sur le site.

> Engagement : *« Pokou n'émet pas de monnaie électronique, ne tient pas de
> comptes de paiement et ne conserve aucun fonds »* — il concerne l'argent
> **entre utilisateurs** (Kory, médicaments). Les ventes de Pokou sont
> encaissées normalement. Stripe Connect (paiement patient → officine) est
> préparé mais **fermé** : voir plus bas.

## Vue d'ensemble

```
appli ── POST /certified/subscribe, /honam/…, /kory/… ──► create_payment()
                                                         │ MarketplacePayment PENDING
                                                         │ payment_url = https://pokou.app/paiement/{jeton}
navigateur ── GET /paiement/{jeton} ── choix ──► POST /paiement/{jeton}
                     mobile money ──► PayDunya (seul fournisseur ; sans clés : « indisponible »)
                     carte        ──► Stripe Checkout (Billing si abonnement)
fournisseur ── webhook signé ──► /api/v1/webhooks/{stripe|paydunya}
                     └─► confirm_payment() : mêmes effets qu'avant (badge, abonnement, frais Kory+…)
navigateur ◄── /paiement/retour/{id}/{signature}?issue=succes|annule
appli (retour au premier plan) ── GET /marketplace/payments/{id} ──► état
```

Code :

| Rôle | Fichier |
|---|---|
| Interface commune (session, webhook, état) | `backend/app/services/payments/base.py` |
| PayDunya (checkout-invoice, IPN, test de connexion) | `backend/app/services/payments/paydunya_client.py` |
| Configuration PayDunya (console puis environnement) | `backend/app/services/payments/paydunya_settings.py` |
| Page « Paiements » de la console (API) | `backend/app/api/v1/admin/admin_payments.py` ; écran `admin/src/app/paiements/page.tsx` |
| Stripe (Checkout, Billing, webhooks) | `backend/app/services/payments/stripe_client.py` |
| Choix du fournisseur, devises | `backend/app/services/payments/registry.py` |
| Jetons, ouverture, application des webhooks | `backend/app/services/payments/checkout.py` |
| Stripe Connect (fermé) | `backend/app/services/payments/connect.py`, `backend/app/api/v1/payments/connect.py` |
| Webhooks | `backend/app/api/v1/payments/webhooks.py` |
| Pages du site | `backend/app/api/public/site_payment.py` (style : `backend/app/site/site.css`, section « Paiement ») |
| Point d'entrée des modules | `marketplace_monetization_service.create_payment` (signature inchangée ; `method=` facultatif) |

## Choix du fournisseur et devises

- **Carte → Stripe.** Proposée seulement si `STRIPE_SECRET_KEY` est posée.
- **Mobile money → PayDunya**, et lui seul (les trois clés sont
  nécessaires). Sans PayDunya configuré, la page affiche « Paiement mobile
  money momentanément indisponible », l'erreur est journalisée (niveau
  ERROR) et, en parcours direct, le paiement passe en échec avec ce message
  (`error` dans la réponse) — **jamais de repli silencieux**.
- Les montants de Pokou sont en francs CFA (`MarketplacePayment.amount`).
  - PayDunya facture en FCFA entiers (XOF ; XAF à parité).
  - Stripe facture en **XOF/XAF** (devises sans décimales : le montant part
    tel quel) pour un acheteur de la zone franc, et en **EUR** (centimes,
    parité fixe 655,957, arrondi au centime supérieur) pour les autres pays
    (diaspora). La devise et le montant réellement facturés sont notés dans
    les métadonnées du paiement (`charged_currency`, `charged_amount`).
- **Prix affiché** : celui de la configuration du pays, tel quel. La page
  n'écrit « TTC » (et « TVA de x % comprise ») que si la configuration du
  pays de l'acheteur a une TVA (`vat_rate > 0`) — sinon aucune mention, en
  accord avec les CGV (« facturation sans TVA »).
- `create_payment(..., method="card"|"mobile_money")` ouvre directement la
  session chez le fournisseur, sans passer par la page (utile au site, ou à
  un module qui le voudrait).
- **Mode test** : les pays de test (`TEST_MODE_KINDS`, réglage pays
  « Paiements simulés ») simulent toujours le paiement, avant tout routage —
  inchangé.

## PayDunya : configuration depuis la console

Console → **Administration › Paiements** (`/console/paiements/`), permission
`settings.manage` (administrateur, super-administrateur ; comme les autres
réglages sensibles).

| Champ | Réglage système | Repli (environnement) |
|---|---|---|
| Clé principale (secret) | `paydunya_master_key` | `PAYDUNYA_MASTER_KEY` |
| Clé privée (secret) | `paydunya_private_key` | `PAYDUNYA_PRIVATE_KEY` |
| Jeton (secret) | `paydunya_token` | `PAYDUNYA_TOKEN` |
| Mode (`test` / `live`) | `paydunya_mode` | `PAYDUNYA_MODE` |
| Nom de la boutique | `paydunya_store_name` | `PAYDUNYA_STORE_NAME` (défaut « Pokou ») |

- **Priorité** : la valeur de la console, sinon la variable d'environnement.
  La page dit, pour chaque champ, d'où vient la valeur en vigueur ; « Revenir
  à l'environnement » efface la valeur de la console.
- **Lecture à chaque usage** (une requête sur `system_settings`) : une clé
  changée s'applique au paiement suivant, sur toutes les instances, sans
  redéployer ni attendre de cache.
- **Secrets** : jamais renvoyés en clair par l'API — seuls les 4 derniers
  caractères (`••••abcd`). Un champ laissé vide à l'enregistrement
  **conserve** la valeur existante. Chaque enregistrement est inscrit au
  journal d'audit (`paydunya_settings_update` : champs remplacés ou effacés,
  ancien et nouveau mode, nom de boutique) **sans aucune valeur secrète**.
  Stockage : en clair dans `system_settings`, comme les autres réglages
  système — le projet n'a pas de mécanisme de chiffrement des secrets en
  base (`report_crypto` a une clé réservée aux signalements).
- **Garde-fou** : une clé privée `test_…` en mode live (ou `live_…` en mode
  test) est refusée (422).
- **Tester la connexion** : crée, dans le mode enregistré, une facture
  d'essai de 200 FCFA **sans adresse de rappel**, puis la relit (`confirm`).
  Elle n'est jamais payée (PayDunya l'annule d'elle-même au bout de 24 h),
  aucun débit, aucun paiement Pokou créé. Le résultat (mode, succès) est
  journalisé (`paydunya_connection_test`).
- **URL de l'IPN** affichée avec un bouton « Copier ».
- **Paiements récents** : tous fournisseurs, y compris Semoa (historique),
  filtrables ; `GET /api/v1/admin/payments/recent`.

API : `GET|PUT /api/v1/admin/payments/paydunya`,
`POST /api/v1/admin/payments/paydunya/test`. Aucune migration : les
réglages vivent dans `system_settings`.

## PayDunya : conformité à la documentation

Vérifié contre https://developers.paydunya.com/doc/FR/http_json (26 déc.
2026) :

- bases `https://app.paydunya.com/sandbox-api/v1` (test) et
  `https://app.paydunya.com/api/v1` (live) ; en-têtes
  `PAYDUNYA-MASTER-KEY`, `PAYDUNYA-PRIVATE-KEY`, `PAYDUNYA-TOKEN` ;
- `POST checkout-invoice/create` : `invoice.total_amount` (FCFA entiers),
  `invoice.description`, `store.name` (+ `website_url`), `actions`
  (`cancel_url`, `return_url`, `callback_url`), `custom_data`
  (`payment_id`, `kind`) ; succès = `response_code` « 00 », l'adresse de la
  page dans `response_text`, le jeton dans `token` ;
- pré-remplissage du client sous **`invoice.customer`** (`name`, `email`,
  `phone`) — et non à la racine, où il était ignoré (corrigé) ; pas de nom
  pré-rempli pour Pokou certifié (voir plus haut) ;
- `GET checkout-invoice/confirm/{jeton}` : `status` ∈ `pending`,
  `completed`, `cancelled`, `failed` ; `mode` vaut `test`/`live` (ce
  n'est **pas** l'opérateur — l'ancien code le prenait pour l'opérateur,
  corrigé) ;
- `return_url` reçoit `?token=…` ajouté par PayDunya.

### Évolution possible : SOFTPAY (paiement direct)

PayDunya propose aussi le paiement **sans redirection** (SOFTPAY,
https://developers.paydunya.com/doc/FR/softpay) : après la création de la
facture, un appel par opérateur avec le numéro et le jeton —
`/softpay/t-money-togo`, `/softpay/moov-togo` (Flooz), `/softpay/orange-money-ci`,
`/softpay/wave-ci`, `/softpay/mtn-benin`, Sénégal, Mali, Burkina,
Cameroun… — déclenche la demande de validation sur le téléphone (USSD/SMS).
Bac à sable : `/sandbox-api/v1/softpay/checkout/make-payment` avec un client
fictif. **Non implémenté** : chaque opérateur a ses propres champs, le choix
de l'opérateur et la saisie du numéro devraient passer sur la page
pokou.app, et le nom envoyé est encore celui que le marchand fournit. La
redirection reste la voie principale ; la confirmation (IPN + relecture)
serait la même.

## Abonnements récurrents (Stripe Billing)

Par carte, ces achats deviennent des abonnements Stripe (`checkout.RECURRING_PLANS`) :

| kind | formule | période |
|---|---|---|
| `CERTIFIED_SUBSCRIPTION` | `PARTICULIER_MONTHLY`, `PRO_MONTHLY` | mois |
| `CERTIFIED_SUBSCRIPTION` | `PARTICULIER_YEARLY` | an |
| `HONAM_PHARMACY_SUB` | `WETRI` | mois |
| `HONAM_PHARMACY_SUB` | `EPE` | an |

- Un Product par formule (`pokou-{kind}-{formule}`) et un Price récurrent
  retrouvé par `lookup_key` (`pokou:{clé}:{devise}:{montant}:{période}:1`).
  Le montant est dans la clé : **un changement de tarif crée un nouveau
  Price ; les abonnés en cours gardent l'ancien** (Stripe ne modifie jamais
  un Price). Pour migrer des abonnés vers un nouveau tarif, le faire depuis
  le tableau de bord Stripe.
- Chaque échéance payée (`invoice.paid`, hors première facture) crée un
  **nouveau** `MarketplacePayment` (référence = facture Stripe), confirmé par
  `confirm_payment` : l'effet est celui d'un achat (prolongation).
- `invoice.payment_failed` passe l'abonnement en `past_due`, sans coupure :
  la période payée court jusqu'à son terme.
- Résiliation : sur `pokou.app/paiement/compte` (« Résilier » =
  `cancel_at_period_end`), ou depuis Stripe.
- En mobile money, on paie une période à la fois (comme avant).

### Pokou certifié et la carte

La vérification d'identité de Pokou certifié compare le nom déclaré au nom
du **titulaire du wallet** mobile money. Le nom saisi sur une carte ne
prouve rien : il n'est **pas** retenu. Un premier abonnement payé par carte
aboutit donc à « noms différents » (résolution dans l'appli) ; la page le
signale. Le nom du payeur renvoyé par PayDunya (`customer.name`, relu par
`confirm`) est retenu. D'après la documentation, c'est le **nom saisi sur la
page de paiement** (pré-remplissable par le marchand), pas un titulaire
vérifié par l'opérateur : pour Pokou certifié, la facture n'est donc **pas
pré-remplie** avec le nom du compte (sinon PayDunya nous renverrait notre
propre saisie). **À confirmer avec PayDunya** : sans nom de titulaire
vérifié, la vérification automatique du badge par le paiement est à revoir.

## Page de paiement du site

| Chemin | Rôle |
|---|---|
| `GET/POST /paiement/{jeton}` | l'achat (libellé, prix), choix du moyen, redirection |
| `GET /paiement/retour/{id}/{signature}` | retour du fournisseur (relit l'état chez Stripe/PayDunya si le webhook tarde ; PayDunya y ajoute `?token=…`, toléré) |
| `/paiement/connexion` | connexion par le code SMS habituel (+ code PIN si la vérification en deux étapes est active) ; ne crée pas de compte |
| `/paiement/compte` | achats en attente (24 h), Pokou certifié, abonnements par carte (résiliation), déconnexion |
| `/paiement/connect/retour|relance/{officine}` | retours d'inscription Stripe Connect (404 tant que fermé) |

Le jeton : 32 octets aléatoires, stocké en empreinte SHA-256, **usage
unique** (consommé atomiquement au choix du moyen ; rendu si le fournisseur
échoue avant redirection), lié à l'utilisateur et à l'achat, **30 minutes**.
Si un utilisateur est connecté sur le site avec un autre compte, le lien est
refusé. Pages sans script (CSP `script-src 'none'`), `noindex`,
`Referrer-Policy: no-referrer`, `Cache-Control: no-store`. Session du site :
cookie `pokou_paiement` (JWT signé, 2 h, `HttpOnly`, `Secure` en
production, `SameSite=Lax`, chemin `/paiement`).

## Webhooks à déclarer

### Stripe (tableau de bord → Développeurs → Webhooks)

- URL : `https://api.pokou.app/api/v1/webhooks/stripe`
- Évènements : `checkout.session.completed`,
  `checkout.session.async_payment_succeeded`,
  `checkout.session.async_payment_failed`, `checkout.session.expired`,
  `invoice.paid`, `invoice.payment_failed`,
  `customer.subscription.updated`, `customer.subscription.deleted`.
- Copier le secret de signature (`whsec_…`) dans `STRIPE_WEBHOOK_SECRET`.
  Sans secret, tout webhook est refusé (400).
- Idempotence : chaque `event.id` est inscrit dans `payment_webhook_events` ;
  un évènement rejoué ne fait rien. Une échéance déjà enregistrée (même
  facture) n'est pas rejouée non plus.

### PayDunya (tableau de bord → Intégrez notre API → application)

- URL de l'IPN (affichée dans la console, page **Paiements**, avec un bouton
  « Copier ») : `https://api.pokou.app/api/v1/webhooks/paydunya`. Elle est
  envoyée **avec chaque facture** (`actions.callback_url`) ; la déclarer
  aussi dans l'application PayDunya.
- Format : PayDunya POSTe en `application/x-www-form-urlencoded`, sous
  l'index `data` (`data[hash]`, `data[status]`, `data[invoice][token]`,
  `data[custom_data][…]`, `data[customer][name]`…).
- Vérification, dans cet ordre :
  1. `data[hash]` = SHA-512 (hex) de la clé principale **en vigueur**
     (console, sinon environnement), comparé en temps constant ; faux ou
     absent → 401, rien n'est relu ni accordé ;
  2. le jeton doit être celui du paiement Pokou (`provider_reference`,
     fournisseur `paydunya`) ;
  3. **relecture** `GET checkout-invoice/confirm/{jeton}` : c'est l'état
     RELU qui compte (un hash fuité ne suffit ni à accorder ni à annuler) ;
  4. contrôles de la facture relue : `custom_data.payment_id` = le paiement,
     `invoice.total_amount` = le montant facturé (`charged_amount`, FCFA
     entiers), `mode` = le mode configuré. Un écart → ignoré et journalisé.
- Statuts : `completed` → confirmé ; `cancelled`, `failed` → échec ;
  `pending` → rien. Une IPN « completed » que la relecture ne confirme pas
  encore répond 503 et n'est pas retenue (PayDunya rappelle ; la page de
  retour relit aussi, avec les mêmes contrôles).
- Idempotence : couple jeton/état inscrit dans `payment_webhook_events` ; une
  IPN rejouée ne relit ni n'accorde rien ; `confirm_payment` n'a d'effet
  qu'une fois.
- Mode **test** → bac à sable (`https://app.paydunya.com/sandbox-api/v1`) ;
  **live** → production (`https://app.paydunya.com/api/v1`).

### Semoa : sursis jusqu'au 25 janv. 2027

Aucun paiement ne part plus chez Semoa : client (`semoa_client.py`) et
`SemoaProvider` supprimés, réglages `semoa_*` retirés de la console. La
route `/api/v1/webhooks/marketplace-payment/semoa?secret=…` reste **30
jours**, pour confirmer une commande Semoa ouverte AVANT la bascule et réglée
ensuite (Semoa rappelle en cas de doute ; la supprimer tout de suite
perdrait la confirmation d'un argent déjà débité). Elle ne confirme qu'un
paiement **existant, fournisseur `semoa`, encore en attente** — jamais un
paiement PayDunya ou Stripe (404). Le secret reste celui déjà en base
(`semoa_webhook_secret`). La page **Paiements** de la console affiche le
nombre de paiements Semoa encore en attente.

**À retirer après le 25 janv. 2027** : la route et `_verify_webhook_secret`
(`backend/app/api/v1/payments/webhooks.py`, `SEMOA_WEBHOOK_SUNSET`), puis
les lignes `semoa_*` de `system_settings`, et ce paragraphe. Les paiements
Semoa historiques restent lisibles (colonne `provider` = `semoa`, libellé
« Semoa (historique) » dans la console).

## Variables d'environnement

| Variable | Défaut | Rôle |
|---|---|---|
| `PAYMENT_CHECKOUT_MODE` | `web` | `web` : page pokou.app/paiement ; `direct` : mobile money ouvert tout de suite (ancien parcours) |
| `STRIPE_SECRET_KEY` | vide | clé secrète (`sk_live_…`) ; vide = carte non proposée |
| `STRIPE_PUBLISHABLE_KEY` | vide | non utilisée côté serveur aujourd'hui (Checkout hébergé) ; à garder pour un futur Payment Element |
| `STRIPE_WEBHOOK_SECRET` | vide | secret du point de terminaison `/webhooks/stripe` |
| `STRIPE_CONNECT_ENABLED` | `false` | ouvre Stripe Connect |
| `STRIPE_CONNECT_WEBHOOK_SECRET` | vide | secret du point de terminaison Connect |
| `STRIPE_CONNECT_FEE_PERCENT` | `0` | frais Pokou sur une commande Connect (%) |
| `PAYDUNYA_MASTER_KEY` | vide | clé principale — **repli** du réglage de la console |
| `PAYDUNYA_PRIVATE_KEY` | vide | clé privée (`live_private_…` / `test_private_…`) — repli |
| `PAYDUNYA_TOKEN` | vide | jeton — repli |
| `PAYDUNYA_MODE` | `test` | `test` ou `live` — repli |
| `PAYDUNYA_STORE_NAME` | vide (« Pokou ») | nom affiché par PayDunya — repli |
| `PUBLIC_API_URL` | `https://api.pokou.app` | base des URL de rappel |
| `SITE_HOST` | `pokou.app` | hôte de la page de paiement et des retours |

Migration : `alembic upgrade head` (`0038_payment_providers` : tables
`payment_checkout_tokens`, `payment_webhook_events`, `payment_subscriptions`,
`stripe_connect_accounts`).

## Stripe Connect — préparé, fermé

**Cas visé** : un patient de la diaspora paie par carte une commande HONAM
directement à l'officine ; Pokou ne prélève que des frais éventuels.

**Modèle** : *destination charge* — la Checkout Session est créée sur le
compte de la plateforme avec `payment_intent_data.transfer_data.destination
= compte de l'officine` et, si `STRIPE_CONNECT_FEE_PERCENT > 0`,
`application_fee_amount`. Les fonds sont transférés au compte de l'officine
au moment de la charge (`connect.destination_checkout`).

**Comptes** : Express, créés en compte de **bénéficiaire**
(`tos_acceptance.service_agreement = "recipient"`, capacité `transfers`) —
Stripe n'ouvre pas de compte complet au Togo ni en Côte d'Ivoire ; les
virements internationaux vers ces pays sont à **vérifier pays par pays**
dans la liste d'éligibilité Stripe avant toute ouverture.

**Pourquoi c'est fermé** : même transférés aussitôt, les fonds passent par
le compte Stripe de la plateforme, et Pokou devient la partie qui encaisse
la charge (litiges, remboursements à sa charge). C'est à mettre en regard de
l'engagement « Pokou ne conserve aucun fonds » : **décision de la cliente**,
idéalement après avis juridique.

**Ce qui existe** :
- `POST /api/v1/payments/connect/pharmacy/onboarding` (titulaire) → lien
  d'inscription Stripe ;
- `GET /api/v1/payments/connect/pharmacy/status` → `none | onboarding |
  pending | ready` ;
- pages de retour `/paiement/connect/retour/{officine}` et
  `/paiement/connect/relance/{officine}` ;
- webhook `POST /api/v1/webhooks/stripe-connect` (`account.updated`) ;
- `connect.destination_checkout(...)` pour créer le paiement d'une commande.

Tout répond **404** tant que `STRIPE_CONNECT_ENABLED` vaut `false`, et rien
dans l'appli ni dans HONAM ne l'appelle.

**Pour l'activer** :
1. Décision écrite de la cliente (engagement, CGV et politique de
   confidentialité à mettre à jour : Pokou encaisserait alors pour le compte
   des officines).
2. Activer Connect dans le tableau de bord Stripe (profil de plateforme,
   pays des officines, virements internationaux).
3. Déclarer un point de terminaison **Connect** :
   `https://api.pokou.app/api/v1/webhooks/stripe-connect`, évènement
   `account.updated` ; poser son secret dans `STRIPE_CONNECT_WEBHOOK_SECRET`.
4. Poser `STRIPE_CONNECT_ENABLED=true` (et `STRIPE_CONNECT_FEE_PERCENT`).
5. Brancher, côté HONAM : un bouton « Recevoir les paiements par carte »
   dans l'espace officine (appel de `/pharmacy/onboarding`), et, pour une
   commande, un appel à `connect.destination_checkout` puis le traitement de
   `checkout.session.completed` portant `metadata.honam_order` (aujourd'hui
   ignoré : ce n'est pas un `MarketplacePayment`).

## Vérifier en mode test

- Stripe : clés `sk_test_…`, puis `stripe listen --forward-to
  localhost:8000/api/v1/webhooks/stripe` (le CLI donne un `whsec_…` à mettre
  dans `STRIPE_WEBHOOK_SECRET`). Carte `4242 4242 4242 4242`.
- PayDunya : dans la console, mode **Test** et les clés de test
  (`test_private_…`), puis **Tester la connexion** ; créer des clients
  fictifs dans le tableau de bord PayDunya (Intégrez notre API → Clients
  fictifs) et payer une facture avec l'un d'eux ; « Données internes
  fictives » montre ce que PayDunya a reçu.
- Tests automatiques (sans réseau) : `tests/test_paydunya_console.py`,
  `tests/test_payments_providers.py`, `tests/test_payment_site.py`,
  `tests/test_stripe_connect.py` ; les suites des modules simulent PayDunya
  avec `tests/paydunya_stub.py`.
