# Mise en service de Pokou

Ce que le code ne peut pas faire seul. À cocher avant la première publication.

## Domaines

- [ ] `api.pok.app` → l'API (`PUBLIC_API_URL=https://api.pok.app`).
- [ ] `pok.app` → un reverse-proxy qui sert, **sans authentification ni
      préfixe `/api/v1`**, les chemins `/.well-known/*`, `/invite/*`, `/c/*`,
      `/channel/*` et `/bot/*` de l'API.
- [ ] Image de partage `https://pok.app/static/pokou-banner.png` (aperçu des
      liens d'invitation, voir `backend/app/api/public/deeplinks.py`).

## Android (`com.pokou.pokou`)

- [x] Application Firebase `com.pokou.pokou` et `google-services.json`.
- [x] Clé de téléversement Play : `mobile/android/upload-keystore.jks` et
      `key.properties`, hors dépôt (voir [publication-mobile.md](publication-mobile.md)).
- [ ] Créer la fiche Play, puis publier l'empreinte SHA-256 de la clé de
      signature Google : `ANDROID_PLAY_SIGNING_SHA256` côté API. Sans elle,
      les liens s'ouvrent dans le navigateur.

## iOS

- [ ] Bundle `com.pokou.pokou` dans le compte développeur, capacité
      *Associated Domains* (`applinks:pok.app`).
- [x] Ajouter `GoogleService-Info.plist` de l'app iOS Firebase.
- [ ] Compte Apple Developer dans Xcode pour signer l'archive, clé APNs
      dans Firebase (notifications iPhone).
- [ ] `APPLE_TEAM_ID` côté API (fichier `apple-app-site-association`).

## API

- [ ] `SECRET_KEY`, `WEBHOOK_HMAC_SECRET` (l'API refuse de démarrer sans).
- [ ] PostgreSQL (`DATABASE_URL`), Redis (`REDIS_URL`), bucket S3 (`S3_*`).
- [ ] SMS par Twilio : `TWILIO_ACCOUNT_SID`, `TWILIO_AUTH_TOKEN`, et
      `TWILIO_SMS_FROM` (numéro Twilio ou identifiant alphanumérique POKOU,
      à faire enregistrer chez Twilio pour le Togo et la Côte d'Ivoire) ou
      `TWILIO_MESSAGING_SERVICE_SID`. En local dans `backend/.env`, en
      production dans le Secret. Le code est valable 10 minutes (nouveau code
      possible au bout de 50 secondes). Aucune autre passerelle SMS.
- [ ] Expéditeur `POKOU` enregistré auprès de Twilio pour chaque pays
      (sans quoi certains opérateurs, au Togo notamment, ne livrent pas).
- [ ] WhatsApp : passerelle ou Twilio.
- [ ] Firebase : compte de service (`FIREBASE_CREDENTIALS_JSON`), `FCM_ENABLED=true`.
- [x] LiveKit auto-hébergé sur Kubero, avec relais TURN (voir
      [deploiement-kubero.md](deploiement-kubero.md) § 9).
- [ ] Mobile money par **PayDunya** (Semoa est retiré) :
      console → **Paiements** (`/console/paiements/`) : clé principale, clé
      privée, jeton, mode (**Test** d'abord, **Live** ensuite), nom de la
      boutique ; puis **Tester la connexion**. Les variables
      `PAYDUNYA_MASTER_KEY`, `PAYDUNYA_PRIVATE_KEY`, `PAYDUNYA_TOKEN`,
      `PAYDUNYA_MODE` restent un repli si un champ de la console est vide.
      Déclarer dans l'application PayDunya l'URL de l'IPN affichée par la
      console : `https://api.pokou.app/api/v1/webhooks/paydunya`. Sans clés,
      le mobile money est indisponible (message clair). Détails :
      [paiements.md](paiements.md).
- [ ] Mobile money du Togo par **PayGate Global** (Flooz, T-Money) :
      console → **Paiements**, section PayGate Global :
  - [ ] **Clé API** (profil PayGate ; secrète, repli `PAYGATE_AUTH_TOKEN`) ;
  - [ ] **Identifiant de lien de paiement** (facultatif, public : il sert à
        la redirection vers la page PayGate ; ce n'est pas la clé) ;
  - [ ] **Méthode** : *directe* (recommandée) ou *redirection* ;
  - [ ] **Fournisseur mobile money** : *Automatique* (Togo → PayGate, autres
        pays → PayDunya), ou PayDunya / PayGate pour tous ;
  - [ ] dans le profil PayGate : l'**URL de rappel**
        `https://api.pokou.app/api/v1/webhooks/paygate` (bouton « Copier »
        dans la console) et l'**IP du serveur** `169.58.195.18` en liste
        blanche (obligatoire pour le solde ; réglable par
        `PAYGATE_WHITELIST_IP` si l'IP sortante change) ;
  - [ ] **Tester la connexion** : affiche les soldes Flooz et T-Money (aucun
        paiement créé), ou l'erreur (clé refusée, IP non autorisée) ;
  - [ ] un premier paiement réel de petit montant depuis un numéro +228,
        jusqu'à l'écran « Paiement confirmé ».
      Aucune mise à jour des applis : tout passe par `pokou.app/paiement`.
      Détails : [paiements.md](paiements.md#paygate-global-togo--flooz-t-money).
- [ ] Carte par **Stripe** : `STRIPE_SECRET_KEY`, `STRIPE_WEBHOOK_SECRET`
      (voir [paiements.md](paiements.md)).
- [ ] Après le 25 janv. 2027 : retirer le webhook Semoa en sursis
      (`/api/v1/webhooks/marketplace-payment/semoa`) et les réglages
      `semoa_*` restés en base (voir [paiements.md](paiements.md)).
- [x] Premier administrateur : créé au déploiement par le seed
      (`admin@pokou.app`, mot de passe dans les journaux du premier
      déploiement, à changer). Voir [administration.md](administration.md).

## Assistant Mahizu

Les écrans de l'assistant appellent `https://api.mahizu.com/api/v1`
(`MAHIZU_API_BASE_URL`). L'API Mahizu doit accepter ces appels depuis l'app :
rien à configurer côté Pokou.

## Kubernetes et Kafka

- [ ] Suivre [deploiement-kubernetes.md](deploiement-kubernetes.md), et
      cocher sa section « Points ouverts avant la production ».
