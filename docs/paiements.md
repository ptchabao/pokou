# Paiements — PayDunya et PayGate (mobile money), Stripe (carte)

> **27 déc. 2026** : **PayGate Global** (Togo : Flooz, T-Money) rejoint
> PayDunya comme fournisseur mobile money, choisi par le réglage
> « Fournisseur mobile money » de la console (voir « Choix du fournisseur »).
> Aucune mise à jour des applis : tout passe par la page `pokou.app/paiement`
> et l'état est relu par le serveur, comme avant.
>
> **26 déc. 2026** : PayDunya remplace Semoa (CashPay) ; Stripe reste pour
> la carte. Les clés se règlent dans la console (page **Paiements**). Les
> paiements Semoa historiques restent lisibles ; leur webhook vit jusqu'au
> **25 janv. 2027** (voir « Semoa : sursis » plus bas).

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
                     mobile money ──► PayDunya, ou PayGate (Togo) — sans fournisseur adapté : « indisponible »
                                      PayGate direct : Flooz / T-Money + numéro → validation sur le téléphone
                     carte        ──► Stripe Checkout (Billing si abonnement)
fournisseur ── webhook ──► /api/v1/webhooks/{stripe|paydunya|paygate}
                     (PayGate : non signé → état RELU chez PayGate, montant contrôlé)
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
| PayGate Global (pay, page, statut v2, solde, IPN) | `backend/app/services/payments/paygate_client.py` |
| Configuration PayGate et choix du fournisseur mobile money | `backend/app/services/payments/paygate_settings.py` |
| Relecture périodique des paiements PayGate en attente | `checkout.reconcile_paygate`, lancée par `backend/app/core/scheduler.py` (2 min) |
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
- **Mobile money → PayDunya ou PayGate Global**, selon le réglage
  « Fournisseur mobile money » de la console (`mobile_money_provider`,
  repli `MOBILE_MONEY_PROVIDER`, `auto` par défaut) —
  `registry.mobile_money_provider` :

  | Réglage | Payeur du Togo (`+228`, pays TG) | Autres pays |
  |---|---|---|
  | `auto` | PayGate s'il est configuré, sinon PayDunya | PayDunya |
  | `paydunya` | PayDunya | PayDunya |
  | `paygate` | PayGate | PayGate (Flooz / T-Money du Togo seulement) |

  Le « payeur », c'est le numéro qui paie (`checkout_phone`, « Payer
  avec »), sinon celui du compte. Un fournisseur n'est retenu que s'il est
  **configuré** (PayDunya : les trois clés ; PayGate : la clé API). Sans
  fournisseur adapté, la page affiche « Paiement mobile money momentanément
  indisponible », l'erreur est journalisée (niveau ERROR, avec ce qui
  manque) et, en parcours direct, le paiement passe en échec avec ce message
  (`error` dans la réponse) — **jamais de repli silencieux**, ni vers un
  fournisseur non configuré, ni vers l'autre quand le choix est forcé.
- Les montants de Pokou sont en francs CFA (`MarketplacePayment.amount`).
  - PayDunya et PayGate facturent en FCFA entiers (XOF ; XAF à parité).
  - Stripe facture en **XOF/XAF** (devises sans décimales : le montant part
    tel quel) pour un acheteur de la zone franc, et en **EUR** (centimes,
    parité fixe 655,957, arrondi au centime supérieur) pour les autres pays
    (diaspora). La devise et le montant réellement facturés sont notés dans
    les métadonnées du paiement (`charged_currency`, `charged_amount`).
- **Prix fixés en euros** (décision du 28 déc.) : Pokou certifié coûte
  2,99 € HT par mois ou 29,99 € HT par an hors de la zone franc (et le Pro
  6,99 € ou 69,90 €). Le paiement garde son montant en francs CFA
  (l'équivalent, pour le registre et le mobile money), et porte le montant
  exact en euros dans `amount_eur_cents` : Stripe débite ce montant, pas la
  conversion (`checkout.start_checkout`). La page l'annonce en euros.
- **TVA** (BM-10, décision du 28 déc.) : ajoutée là où la loi l'exige, au
  taux `vat_rate` de la configuration du pays. Togo : aucune (« TVA non
  applicable » sur la page et la facture) ; Côte d'Ivoire : 18 % (à
  confirmer) ; Union européenne : taux normal de l'État membre pour un
  particulier (`countries.EU_VAT_RATES`, surchargeable dans la console). Le
  taux retenu à l'achat est noté dans les métadonnées (`vat_rate`).
- **Prix affiché** : celui de la configuration du pays. La page n'écrit
  « TTC » (et « TVA de x % comprise ») que si le taux est positif ; au Togo,
  elle écrit « TVA non applicable » (CGV, article A3).
- **App Store** (iPhone) : 750 FCFA ou 3,99 € par mois, 7 500 FCFA ou
  39,99 € par an, TVA comprise — réglés dans App Store Connect pour les
  produits `com.pokou.certified.monthly` et `com.pokou.certified.yearly`.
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

## PayGate Global (Togo : Flooz, T-Money)

API de PayGate (documentation fournie par la cliente ; la documentation
complète est dans l'espace marchand) :

| Appel | Adresse | Corps (JSON) |
|---|---|---|
| Paiement direct | `POST https://paygateglobal.com/api/v1/pay` | `auth_token`, `phone_number`, `amount`, `description`, `identifier`, `network` (`FLOOZ` / `TMONEY`) |
| Statut (v2, par notre identifiant) | `POST https://paygateglobal.com/api/v2/status` | `auth_token`, `identifier` |
| Solde | `POST https://paygateglobal.com/api/v1/check-balance` | `auth_token` → `{flooz, tmoney}` |
| Page de paiement (redirection) | `GET https://paygateglobal.com/v1/page?token=<identifiant de lien>&amount=…&description=…&identifier=…` (+ `url` de retour) | — |

### Configuration depuis la console

Console → **Paiements**, section **PayGate Global**, permission
`settings.manage` (comme PayDunya). API : `GET|PUT
/api/v1/admin/payments/paygate`, `POST /api/v1/admin/payments/paygate/test`.

| Champ | Réglage système | Repli (environnement) |
|---|---|---|
| Clé API (secret) | `paygate_auth_token` | `PAYGATE_AUTH_TOKEN` |
| Identifiant de lien de paiement (public, facultatif) | `paygate_payment_link_id` | `PAYGATE_PAYMENT_LINK_ID` |
| Méthode (`direct` / `redirect`) | `paygate_method` | `PAYGATE_METHOD` (défaut `direct`) |
| Fournisseur mobile money (`auto` / `paydunya` / `paygate`) | `mobile_money_provider` | `MOBILE_MONEY_PROVIDER` (défaut `auto`) |

- Mêmes règles que PayDunya : la console passe avant l'environnement ;
  relu **à chaque paiement** (sans redéploiement ni cache) ; la clé n'est
  **jamais** renvoyée en clair (4 derniers caractères) ; un champ vide la
  **conserve** ; chaque enregistrement est inscrit au journal d'audit
  (`paygate_settings_update` : clé remplacée ou effacée, identifiant de lien,
  méthode et fournisseur avant/après) **sans la valeur de la clé**.
  L'identifiant de lien, public, y figure en clair.
- **La clé API ne quitte le serveur que dans le corps JSON** des appels à
  PayGate : jamais dans une URL (la page PayGate reçoit l'identifiant de
  lien, pas la clé), jamais dans un journal ; un message d'erreur de PayGate
  qui la contiendrait est masqué (`paygate_client._safe`).
- Garde-fous (422) : *redirection* sans identifiant de lien ; *PayGate pour
  tous* sans clé API (le mobile money serait indisponible).
- **Tester la connexion** appelle `check-balance` et affiche les soldes
  Flooz et T-Money — **aucun paiement n'est créé**. En cas d'échec : clé
  refusée, ou **IP non autorisée** (la console affiche alors l'IP du serveur
  à ajouter, avec un bouton « Copier »). Journalisé
  (`paygate_connection_test` : succès, motif).
- **URL de rappel** affichée avec un bouton « Copier » :
  `https://api.pokou.app/api/v1/webhooks/paygate`.
- **Liste blanche d'IP** : obligatoire chez PayGate (au moins pour le
  solde). IP sortante du serveur : **`169.58.195.18`** (réglage
  `PAYGATE_WHITELIST_IP` si elle change ; affichée dans la console).

Aucune migration : réglages dans `system_settings` ; l'`identifier` est la
`provider_reference` du paiement (colonne existante, unique) et la
référence de transaction PayGate (`tx_reference`) est notée dans ses
métadonnées (`paygate_tx_reference`).

### Parcours du client

Commun : l'appli ouvre `pokou.app/paiement/{jeton}` (jeton 30 min, usage
unique, connexion par code possible, compte) ; « Mobile money » y affiche
« Flooz ou T-Money, avec PayGate Global » quand le payeur passe par PayGate.

**Direct** (méthode `direct`, par défaut) :
1. « Mobile money » → une étape de plus sur pokou.app : **Flooz** ou
   **T-Money** (pré-choisi d'après le préfixe : 70–73, 90–93 → T-Money ;
   78–79, 94–99 → Flooz) et le **numéro qui paie**, pré-rempli avec celui du
   compte (`+228 90 00 00 00`), modifiable. Le jeton n'est pas encore
   consommé. Si l'identifiant de lien est configuré, un lien « Payer plutôt
   sur la page PayGate » est proposé.
2. « Payer » → le jeton est consommé, Pokou appelle `pay` avec
   `identifier = pk-<n° du paiement>-<12 hex aléatoires>` (unique, lié au
   paiement et vérifiable), le numéro en **8 chiffres** (format de la
   documentation, « 90000000 »), le montant en FCFA entiers. Tout `status`
   autre que 0 (2 jeton invalide, 4 paramètres invalides, 6 doublon) est un
   échec, journalisé sans la clé ; le jeton est rendu et la page le dit.
3. La page « **Valide le paiement sur ton téléphone** (code Flooz /
   T-Money) » s'affiche, avec un indicateur ; elle se recharge toutes les
   5 s (sans script : CSP `script-src 'none'`). À chaque chargement, le
   serveur relit l'état chez PayGate (`/api/v2/status`), **au plus toutes
   les 5 s** par paiement (`paygate_checked_at`).
4. Statut relu 0 et montant correct → l'écran « Paiement confirmé » habituel,
   qui renvoie vers l'appli ; 4 (expiré) ou 6 (annulé) → « Paiement non
   abouti ».

**Redirection** (méthode `redirect`, ou le lien de l'étape 1) : Pokou
envoie le client sur `https://paygateglobal.com/v1/page?token=<identifiant
de lien>&amount=…&description=…&identifier=…&url=<retour pokou.app>`.
Au retour (si PayGate suit `url`) ou par l'IPN, l'état est relu de la même
façon. **Attention** : l'adresse de la page est modifiable par le client
(montant compris). Si le statut relu ne donne pas le montant, rien n'est
accordé en redirection (`amount unverifiable`, journalisé) : à vérifier
dans le tableau de bord PayGate. **La méthode directe est recommandée.**

La relecture périodique (`reconcile_paygate`, toutes les 2 minutes, sur
l'instance qui ordonnance) relit aussi les paiements PayGate encore en
attente depuis moins de 24 h, au cas où l'IPN se perd et où le client a
fermé la page.

### IPN : aucune signature, relecture obligatoire

PayGate POSTe (JSON) à l'URL de rappel du profil : `tx_reference`,
`identifier`, `amount`, `payment_method`, `payment_reference`,
`phone_number`, `datetime`. **Rien n'est signé** : n'importe qui peut
appeler cette adresse. Son contenu ne sert donc qu'à retrouver le paiement :

1. `identifier` → le paiement (`provider_reference`, fournisseur
   `paygate`). Inconnu → **200** `{"status": "ignored"}`, journalisé, rien
   d'autre (PayGate ne rappelle pas sans fin). Déjà confirmé ou échoué →
   200 `duplicate`, sans relecture.
2. **Relecture** `POST /api/v2/status` (`auth_token`, `identifier`). Échec
   de la relecture → **503** (PayGate rappellera), rien n'est retenu.
3. Statut relu : **0** réussi → accordé seulement si le **montant
   correspond** ; **2** en cours → rien ; **4** expiré, **6** annulé → échec
   du paiement. Un autre code est traité comme « en cours » (journalisé).
4. Contrôle du montant (`checkout._paygate_mismatch`) : le montant annoncé
   par l'IPN, s'il est présent, doit valoir le montant facturé
   (`charged_amount`) ; le montant **relu**, s'il est présent, aussi. S'il
   est absent de la relecture, le paiement n'est accordé que si la
   transaction a été créée par **notre** appel `pay` (direct) avec ce
   montant ; sinon (redirection) rien n'est accordé. Également refusés : un
   `identifier` relu différent, une `tx_reference` différente de celle de
   notre `pay`, un identifiant qui ne désigne pas ce paiement. Un refus est
   journalisé (niveau ERROR) et **n'est pas retenu** comme traité : une
   vraie notification sera encore appliquée.
5. Relance : si le client relance le même achat depuis son compte, une
   nouvelle tentative (nouvel `identifier`) remplace l'ancienne, qui reste
   connue (`paygate_attempts` : identifiant, parcours, transaction, montant
   demandé ; 5 au plus). Une IPN de l'ancienne est relue et, si elle est
   **payée** avec le bon montant, le paiement est accordé (l'argent a été
   débité) ; si elle est expirée ou annulée, elle est ignorée (`stale
   attempt`) : la tentative en cours peut encore aboutir.
6. Idempotence : le couple `identifier:statut relu` est inscrit dans
   `payment_webhook_events` avant d'appliquer (la contrainte d'unicité
   tranche entre une IPN et la relecture de la page simultanées) ;
   `confirm_payment` n'a d'effet qu'une fois. Réponse 2xx dès que c'est
   traité.

### Nom du payeur (Pokou certifié)

PayGate **ne fournit pas le nom** du titulaire du compte Flooz / T-Money
(seulement `payment_method` et le numéro). Pour Pokou certifié, rien n'est
donc retenu comme « nom du titulaire » : comme par carte, le premier
paiement aboutit à « noms différents » (résolution dans l'appli), sauf pièce
d'identité déjà vérifiée ; la page le signale. **Ne jamais** se fier à
PayGate pour le nom. L'opérateur relu (`FLOOZ`, `T-Money`) n'est pas non
plus une preuve d'identité.

### À vérifier en test avec PayGate

- le format du numéro attendu par `pay` (8 chiffres, d'après l'exemple de
  la documentation) — centralisé dans `paygate_client.normalize_phone` ;
- la présence du montant dans la réponse de `/api/v2/status` (sinon la
  redirection n'accorde rien, voir plus haut) ;
- la prise en compte du paramètre `url` de retour par `/v1/page` ;
- la forme exacte de l'erreur « IP non autorisée » de `check-balance` (la
  console la reconnaît à un HTTP 403 ou à « IP » / « whitelist » dans le
  message).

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
**PayGate** ne renvoie aucun nom : un paiement Pokou certifié par PayGate
se comporte comme par carte (voir « PayGate Global › Nom du payeur »).

## Page de paiement du site

| Chemin | Rôle |
|---|---|
| `GET/POST /paiement/{jeton}` | l'achat (libellé, prix), choix du moyen, redirection ; avec PayGate direct, l'étape Flooz / T-Money + numéro (champs `voie`, `reseau`, `numero`) |
| `GET /paiement/retour/{id}/{signature}` | retour du fournisseur (relit l'état chez Stripe/PayDunya/PayGate si le webhook tarde ; PayDunya y ajoute `?token=…`, toléré) ; pour PayGate direct, l'attente « Valide le paiement sur ton téléphone », rechargée toutes les 5 s |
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

### PayGate Global (profil marchand)

- **URL de rappel** (affichée dans la console avec un bouton « Copier ») :
  `https://api.pokou.app/api/v1/webhooks/paygate`. PayGate n'en reçoit pas
  par paiement : elle se déclare dans le profil.
- **Liste blanche d'IP** : y ajouter l'IP du serveur, `169.58.195.18`.
- **Aucune signature** : chaque IPN est relue chez PayGate (`/api/v2/status`)
  et le montant contrôlé avant toute décision ; idempotente ; identifiant
  inconnu → 200 sans effet (journalisé). Détails dans « PayGate Global ›
  IPN » plus haut.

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
| `PAYGATE_AUTH_TOKEN` | vide | clé API PayGate — **repli** du réglage de la console |
| `PAYGATE_PAYMENT_LINK_ID` | vide | identifiant de lien de paiement (public) — repli |
| `PAYGATE_METHOD` | `direct` | `direct` ou `redirect` — repli |
| `MOBILE_MONEY_PROVIDER` | `auto` | `auto`, `paydunya` ou `paygate` — repli |
| `PAYGATE_WHITELIST_IP` | `169.58.195.18` | IP sortante du serveur, affichée dans la console (liste blanche PayGate) |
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
- PayGate : saisir la clé, **Tester la connexion** (soldes), puis un
  paiement réel de petit montant depuis un numéro +228 (il n'y a pas de bac
  à sable documenté) ; vérifier dans le profil PayGate que l'IPN est bien
  arrivée (la page confirme de toute façon par la relecture).
- Tests automatiques (sans réseau) : `tests/test_paygate.py`, `tests/test_paydunya_console.py`,
  `tests/test_payments_providers.py`, `tests/test_payment_site.py`,
  `tests/test_stripe_connect.py` ; les suites des modules simulent PayDunya
  avec `tests/paydunya_stub.py`.
