# Paiements — PayDunya, Stripe, Semoa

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
                     mobile money ──► PayDunya (repli : Semoa/CashPay)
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
| PayDunya (checkout-invoice, IPN) | `backend/app/services/payments/paydunya_client.py` |
| Stripe (Checkout, Billing, webhooks) | `backend/app/services/payments/stripe_client.py` |
| Semoa (repli mobile money) | `backend/app/services/payments/semoa_client.py`, `registry.SemoaProvider` |
| Choix du fournisseur, devises | `backend/app/services/payments/registry.py` |
| Jetons, ouverture, application des webhooks | `backend/app/services/payments/checkout.py` |
| Stripe Connect (fermé) | `backend/app/services/payments/connect.py`, `backend/app/api/v1/payments/connect.py` |
| Webhooks | `backend/app/api/v1/payments/webhooks.py` |
| Pages du site | `backend/app/api/public/site_payment.py` (style : `backend/app/site/site.css`, section « Paiement ») |
| Point d'entrée des modules | `marketplace_monetization_service.create_payment` (signature inchangée ; `method=` facultatif) |

## Choix du fournisseur et devises

- **Carte → Stripe.** Proposée seulement si `STRIPE_SECRET_KEY` est posée.
- **Mobile money → PayDunya**, ou **Semoa** tant que PayDunya n'est pas
  configuré (les trois clés PayDunya sont nécessaires).
- Les montants de Pokou sont en francs CFA (`MarketplacePayment.amount`).
  - PayDunya et Semoa facturent en FCFA (XOF ; XAF à parité).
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
signale. Le nom du payeur renvoyé par PayDunya (`customer.name`) est retenu
comme l'était celui de Semoa — **à confirmer avec PayDunya** : s'il s'agit
d'un nom saisi par le payeur et non du titulaire vérifié par l'opérateur, la
vérification automatique du badge est à revoir.

## Page de paiement du site

| Chemin | Rôle |
|---|---|
| `GET/POST /paiement/{jeton}` | l'achat (libellé, prix), choix du moyen, redirection |
| `GET /paiement/retour/{id}/{signature}` | retour du fournisseur (relit l'état chez Stripe/PayDunya si le webhook tarde) |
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

### PayDunya (tableau de bord → Intégrer l'API → application)

- L'URL d'IPN est envoyée **avec chaque facture** (`actions.callback_url`) :
  `https://api.pokou.app/api/v1/webhooks/paydunya`. La renseigner aussi
  dans l'application PayDunya par précaution.
- Vérification : `data[hash]` = SHA-512 de la clé principale, puis l'état
  est **relu** chez PayDunya (`checkout-invoice/confirm/{jeton}`) avant toute
  confirmation. Idempotence par couple jeton/état.
- `PAYDUNYA_MODE=test` → bac à sable (`/sandbox-api/v1`) ; `live` →
  production (`/api/v1`).

### Semoa (inchangé)

`/api/v1/webhooks/marketplace-payment/semoa?secret=…` (réglage console
`semoa_webhook_secret`).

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
| `PAYDUNYA_MASTER_KEY` | vide | clé principale |
| `PAYDUNYA_PRIVATE_KEY` | vide | clé privée (`live_private_…` / `test_private_…`) |
| `PAYDUNYA_TOKEN` | vide | jeton (`live_…` / `test_…`) |
| `PAYDUNYA_MODE` | `test` | `test` ou `live` |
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
- PayDunya : `PAYDUNYA_MODE=test` et les clés `test_…` ; comptes clients
  fictifs créés dans le tableau de bord (bac à sable).
- Tests automatiques (sans réseau) : `tests/test_payments_providers.py`,
  `tests/test_payment_site.py`, `tests/test_stripe_connect.py`.
