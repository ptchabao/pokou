# Pokou multi-appareil : desktop associé par QR code

Document de conception, à lire avant d'écrire la moindre ligne du
multi-appareil. Il décrit l'état actuel du chiffrement, le modèle cible, le
protocole d'association, l'impact sur chaque type de contenu, la migration et
un plan livrable par étapes. Ce n'est pas une spécification d'interface :
l'interface desktop (trois colonnes, écran QR, « Appareils connectés ») est
construite à part. Elle se branche sur le contrat du §13.

Les références `fichier:ligne` renvoient au commit `48e118e2` (branche
`main`). Les chemins partent de la racine du dépôt.

---

## 0. Résumé des décisions

| Sujet | Décision |
|---|---|
| Identité | Chaque appareil a SES clés : identité X25519, clé de signature Ed25519, pré-clé signée et pré-clés à usage unique. Le téléphone ne transmet jamais sa clé d'identité. |
| Racine de confiance du compte | Une nouvelle **clé de signature de compte** (ASK, Ed25519), créée sur le téléphone principal, qui ne le quitte jamais. Elle ne sert qu'à signer la liste des appareils. |
| Liste d'appareils | Elle est signée par l'ASK, porte un numéro de version croissant et une date d'émission. Elle est re-signée chaque semaine. Un contact refuse une liste plus ancienne que la dernière vue, ou émise il y a plus de 30 jours. |
| Ancrage de l'ASK chez un contact | Si le contact a déjà une session avec le téléphone, il exige une **attestation scellée dans cette session**. Sinon, il fait confiance au premier usage (TOFU), comme aujourd'hui pour la clé d'identité. |
| Numéro de sécurité | Version 2, calculée sur l'ASK des deux comptes. Il ne change pas quand un ordinateur est associé ou retiré. Il change une seule fois, à la migration. |
| Messages à deux | Chiffrement en éventail : une enveloppe par appareil du destinataire et par autre appareil de l'expéditeur. Les enveloppes vont dans une table `direct_message_envelopes`. Le serveur vérifie que l'envoi couvre exactement les appareils de la liste et répond `409` sinon. |
| Groupes | Une clé d'expéditeur par appareil. Les distributions vont à chaque appareil des membres, y compris les autres appareils de l'expéditeur. Retirer un appareil fait passer tous les groupes du compte à l'époque suivante. |
| Statuts sk1 | Une enveloppe de clé par appareil. Un appareil arrivé après la publication passe par la ré-enveloppe existante. |
| Médias | Rien à ajouter : la clé voyage dans l'enveloppe de chaque appareil, et le bloc est téléversé une seule fois. |
| Appels | La clé est scellée pour chaque appareil. La sonnerie atteint tous les appareils, et un décroché provoque « répondu ailleurs » sur les autres. |
| Association | QR code (identifiant d'association, clé éphémère du desktop, secret d'association), échange authentifié par ce secret, approbation sur le téléphone, puis jetons propres à l'appareil émis par le serveur au desktop. |
| Historique | 90 jours copiés à l'association, en paquets chiffrés sous une clé tirée de l'association. Ils sont déposés sur le serveur puis supprimés dès l'accusé de réception. |
| État de l'appli | Ce qui est déjà côté serveur (archivé, épinglé, favori, sourdine, lu, contacts, confidentialité) y reste. Ce qui est local aujourd'hui (messages importants, etc.) passe par un journal de mutations chiffrées. |
| Anciens clients (1.42) | Ils écrivent à l'appareil principal seulement. Le téléphone **relaie** ces messages vers ses compagnons, et la version minimale est imposée trois mois après. |
| Inactivité | Un compagnon inactif depuis 14 jours est déconnecté par le serveur. Recommandation : appliquer la même règle quand le téléphone principal est inactif depuis 14 jours (question ouverte n° 1). |

---

## 1. État actuel

### 1.1 Briques cryptographiques et protocole à deux

- Les primitives viennent de `package:cryptography` (X25519, Ed25519,
  AES-256-GCM, HKDF-SHA256, HMAC) : `mobile/lib/core/crypto/e2ee_primitives.dart:40-44`.
  Le fichier dit lui-même ce que l'assemblage ne donne pas : pas de sécurité
  post-compromission et pas de multi-appareil
  (`e2ee_primitives.dart:30-34`).
- Établissement de session de type X3DH : quatre échanges
  Diffie-Hellman (IK×SPK, EK×IK, EK×SPK, EK×OPK facultatif) dans
  `mobile/lib/core/crypto/e2ee_session.dart:173-219` (initiateur) et
  `e2ee_session.dart:227-261` (répondeur).
- **Pas de double ratchet** : il n'y a qu'un cliquet symétrique (HMAC 0x01/0x02,
  `e2ee_primitives.dart:122-134`), avec une chaîne par sens
  (`e2ee_session.dart:278-285`). Aucun cliquet Diffie-Hellman. La session est
  identifiée par une empreinte de la poignée de main (`e2ee_session.dart:293-300`).
- Enveloppe : `{v, sid, n, iv, [ik, ek, pk]}`. Elle est passée en données
  authentifiées canoniques (clés triées au premier niveau seulement,
  `mobile/lib/core/crypto/e2ee_envelope.dart:136-141`) et le chiffré porte
  l'étiquette GCM (`e2ee_envelope.dart:25-59`). Les messages sautés sont rattrapés
  jusqu'à 200 (`e2ee_session.dart:85`, `e2ee_envelope.dart:109-121`).
- Le préambule est répété tant que le correspondant n'a pas répondu
  (`e2ee_session.dart:72-80`, `mobile/lib/core/crypto/e2ee_service.dart:294-296`).
- Le service n'autorise **aucun repli en clair** sur une erreur. Seul un `404`
  sur le trousseau laisse partir du clair
  (`mobile/lib/core/crypto/e2ee_outcome.dart:15-21`,
  `e2ee_service.dart:332-387`).
- Les opérations sont sérialisées **par correspondant**, sans distinguer
  l'appareil (`e2ee_service.dart:200-211`).

### 1.2 Identité, annuaire et stockage des clés

- Une seule identité par installation, stockée dans
  `flutter_secure_storage` (Keychain ou Keystore) sous `e2ee_identity_v1`. Elle
  regroupe une identité X25519, une clé de signature Ed25519 et une pré-clé
  signée (`mobile/lib/core/crypto/e2ee_store.dart:26`, `e2ee_store.dart:41-61`).
  Un identifiant d'installation aléatoire s'y ajoute (`e2ee_store.dart:67-73`).
- Les sessions sont rangées **par identifiant de correspondant**, sans
  dimension appareil : clé `e2ee_sessions_<peerUserId>`
  (`e2ee_store.dart:29`, `e2ee_store.dart:125-142`).
- Côté serveur, un **seul trousseau par compte** :
  `device_key_bundles` avec la contrainte unique `uq_device_key_bundle_user`
  (`backend/app/models/auth.py:179-232`, contrainte à la ligne 201). La docstring
  annonce déjà le chantier (`auth.py:192-198`). Pré-clés à usage unique :
  `one_time_prekeys` (`auth.py:235-263`).
- `PUT /e2ee/bundle` publie ou remplace le trousseau. Un changement d'identité
  efface les pré-clés et les distributions de clés de groupe scellées pour
  l'ancienne identité, puis prévient les co-membres par `e2ee:identity_changed`
  (`backend/app/api/v1/auth/e2ee.py:91-182`, notamment 133-153 et 171-181).
- `GET /e2ee/bundle/{user_id}` consomme une pré-clé (`e2ee.py:211-271`).
  `GET /e2ee/capabilities/{user_id}` renvoie les capacités et l'identité sans
  rien consommer (`e2ee.py:274-300`).
- Capacités déclarées par l'application : `media-v1`, `call-v1`,
  `group-sender-key-v1`, `status-key-v1` (`e2ee_service.dart:61-73`).
- Le numéro de sécurité compte 60 chiffres. Il est tiré des **deux clés d'identité
  X25519** (`e2ee_service.dart:85-106`).
- Un changement d'identité est détecté en comparant la clé publiée à la clé de la
  dernière session (`e2ee_service.dart:168-185`, `e2ee_service.dart:484-515`).
  L'acceptation est un geste explicite de l'utilisateur
  (`e2ee_service.dart:527-528`).

### 1.3 Messages à deux

- `direct_messages` porte **un seul** chiffré par message, dans les colonnes
  `encryption` (« v1 »), `ciphertext` et `envelope`
  (`backend/app/models/messaging.py:85-91`). Le contenu en clair reste NULL quand
  le message est chiffré (`backend/app/api/v1/messaging/messages.py:772-781`).
- Envoi : `POST /messages` (`messages.py:675-822`), corps `MessageCreate`
  (`messages.py:56-77`). Le seul format accepté est `ENCRYPTION_VERSION = "v1"`
  (`messages.py:30`).
- **L'expéditeur ne peut pas relire son propre message chiffré** : il a été
  chiffré sur la chaîne d'envoi. Seule la copie en clair du cache local en garde
  le texte (`mobile/lib/features/messaging/data/messaging_repository.dart:204-219`
  et `messaging_repository.dart:471-479`). Un autre appareil de l'expéditeur ne
  peut donc rien lire de ce qu'il a envoyé.
- Livraison : un évènement `message:new` qui **embarque le chiffré** part par
  WebSocket et dans `sync_events` (`messages.py:475-493`, `messages.py:521-551`).
  L'expéditeur reçoit `conversation:updated`, et non `message:new`
  (`messages.py:574-600`).
- Le push « riche » embarque le chiffré tant qu'il tient dans 3000 caractères
  (`messages.py:641-672`).
- Lecture : `POST /messages/{id}/read`. Elle prévient seulement l'expéditeur
  (`messages.py:1666-1691`).
- Modification : le chiffré est remplacé en place (`messages.py:1460-1508`).
- Suppression : elle prévient seulement le destinataire (`messages.py:1754-1793`).
  Le transfert d'un message chiffré par le serveur est refusé (`messages.py:1722`).
- Éphémère : `expires_at` est figé à l'envoi. Vue unique : `view_once` et
  `viewed_at` sont uniques par message (`messaging.py:107-113`).
  Mode preuve : `proof_mode`, `deleted_at`, `original_content`
  (`messaging.py:119-129`).

### 1.4 Groupes

- Signal Sender Keys via `libsignal_protocol_dart` (déclaré **GPL-3.0** dans
  `mobile/pubspec.yaml:61-62`). L'adresse de l'expéditeur est figée à l'appareil 1 :
  `SignalProtocolAddress('$senderId', 1)` avec le commentaire « one
  cryptographic device per account » (`mobile/lib/core/crypto/group_sender_keys.dart:45-53`).
  L'installation de plusieurs clés par expéditeur est déjà tolérée
  (`group_sender_keys.dart:137-146`).
- Le serveur tient une époque par groupe, `groups.crypto_epoch`, incrémentée à
  chaque changement réel d'appartenance (`backend/app/models/groups.py:58-60`,
  incréments dans `backend/app/api/v1/messaging/groups.py:784`, `:1143`, `:1219`
  et `:1344`).
- Distributions : `group_sender_key_distributions`, unique par
  `(group_id, epoch, sender_id, recipient_id)` (`groups.py` des modèles,
  `backend/app/models/groups.py:431-447`). Les routes `GET`, `GET …/status` et
  `POST /groups/{id}/sender-key-distributions` sont dans
  `backend/app/api/v1/messaging/groups.py:1386-1512`.
- Le client scelle la distribution **par la session à deux** avec chaque membre
  absent de la liste « missing »
  (`mobile/lib/features/groups/data/group_repository.dart:166-230`) et ouvre ce
  qui lui est adressé (`group_repository.dart:58-113`).
- Message de groupe : un seul chiffré `sender-key-v1` et l'époque
  (`backend/app/models/groups.py:311-313`). Le serveur exige l'époque courante et
  au moins un membre servi (`backend/app/api/v1/messaging/groups.py:1594-1597`,
  `:1662-1671`).
- Diffusion hors requête : outbox, puis Kafka, puis `group_fanout`. Les
  `sync_events` sont écrits par lot avec une ligne d'idempotence
  `processed_events` (`backend/app/services/messaging/group_fanout.py:1-19`,
  `group_fanout.py:120-188`, `backend/app/models/events.py:17-48`,
  `docs/deploiement-kubernetes.md` §2).
- Garde de version : l'en-tête `X-Pokou-Crypto` doit valoir au moins
  `GROUP_CRYPTO_MIN = 2`, sinon le serveur répond `426`
  (`backend/app/api/v1/messaging/groups.py:445-464`). L'application envoie `2`
  (`mobile/lib/core/api/api_client.dart:108`).

### 1.5 Statuts (format sk1)

- Le contenu est chiffré une fois avec une clé par statut
  (`mobile/lib/core/crypto/status_key_box.dart:47-67`). La clé est enveloppée
  pour chaque destinataire **et pour l'auteur**, par un échange statique et
  éphémère sur les clés d'identité, qui ne s'usent pas
  (`status_key_box.dart:101-134`, `status_key_box.dart:139-185`). Le sel lie
  l'enveloppe à l'identité visée (`status_key_box.dart:190-200`).
- `status_recipients` est unique par `(status_id, recipient_id)`
  (`backend/app/models/status.py:63-84`). La création vérifie que l'audience
  est exacte et que l'auteur a sa propre enveloppe
  (`backend/app/api/v1/media/status.py:188-281`, en particulier 210-230).
- Ré-enveloppe (migration `0059`) : `status_rewrap_requests`, une ligne par
  `(status_id, requester_id)` liée à la clé d'identité publiée
  (`backend/app/models/status.py:87-121`). Le serveur vérifie l'éligibilité dans
  `backend/app/api/v1/media/status_rewrap.py:87-105`. L'auteur la traite dans
  `mobile/lib/features/status/data/status_rewrap.dart:191-254`, avec le refus
  d'une identité changée et non acceptée (`status_rewrap.dart:213-229`).

### 1.6 Médias

- Une clé AES-256-GCM est tirée pour chaque fichier. Le bloc est téléversé en
  `application/octet-stream` sous le nom `pokou.bin`. Le `MediaKey` (clé, nonce,
  empreinte, type, nom, taille, légende, `assetId`) voyage **dans le message
  chiffré** (`mobile/lib/core/crypto/media_cipher.dart:33-138` et 162-191).
- Le serveur contrôle l'accès par compte : l'auteur du téléversement, puis les
  règles par type (`backend/app/api/v1/media/media.py:88-90`). Taille maximale :
  25 Mo par bloc (`backend/app/core/config.py:79`).

### 1.7 Appels

- Une clé de 32 octets est tirée pour chaque appel. En 1:1, elle est scellée par la
  session à deux et liée à `from` et `to` (`mobile/lib/core/crypto/call_keys.dart:38-43`).
  En groupe, elle est scellée une fois avec la clé d'expéditeur
  (`call_keys.dart:49-54`, `mobile/lib/features/calls/data/call_repository.dart:353-356`).
- Côté serveur, `call_participants.sealed_key` contient UNE enveloppe par
  invité (`backend/app/models/calls.py:75-78`). Elle est indexée par l'identifiant
  de l'invité dans la requête (`backend/app/api/v1/calls/calls.py:320-326` et
  337-363) et rendue par `get_call_token` (`calls.py:536-551`).
- Sonnerie : `call:invite` par WebSocket, sinon push (`calls.py:171-280`). Un
  refus depuis la notification coupe les autres appareils du destinataire par
  un push `call_end` (`calls.py:866-872`, `calls.py:932-952`).
- Identité LiveKit : `str(user.id)`
  (`backend/app/services/calls/livekit_service.py:41`, relue en entier à la
  ligne 121).

### 1.8 Re-livraisons

- `e2ee_retries` est unique par `(kind, message_id, requester_id)`, sans
  dimension appareil (`backend/app/models/e2ee_retry.py:20-40`). Routes :
  `backend/app/api/v1/e2ee_retry/e2ee_retry.py:76-225`. Le réveil passe par le
  temps réel ou par un push silencieux `e2ee_retry` (`e2ee_retry.py:46-58`).
- L'expéditeur re-scelle **seulement si** le demandeur est le destinataire du
  message (`mobile/lib/core/crypto/e2ee_retry_service.dart:197-215`). Il le fait
  par une session neuve (`e2ee_retry_service.dart:223-231`, `e2ee_service.dart:319-330`).
  La même file sert les ré-enveloppes de statuts (`e2ee_retry.py:164-173`).

### 1.9 Authentification, sessions, appareils, temps réel

- Les jetons JWT portent un `jti` lié à une ligne `tokens` révocable
  (`backend/app/core/security.py:111-148`). `tokens.client` vaut `app`, `web` ou
  `console` (`backend/app/models/auth.py:19-23`). Le rafraîchissement dure
  **3650 jours** (`backend/app/core/config.py:65`).
- **Un seul téléphone par compte** : se connecter depuis l'application ferme les
  autres sessions `app` et supprime **tous** les jetons FCM
  (`backend/app/api/v1/auth/auth.py:111-132`, appelé aux lignes 275-277 et 406-408).
  Le type de client est deviné à la présence de l'en-tête `X-Pokou-Crypto`
  (`auth.py:103-108`). **Un desktop Flutter qui enverrait cet en-tête et se
  connecterait par SMS fermerait la session du téléphone.**
- « Appareils connectés » liste des jetons FCM (`device_tokens`) liés à
  `session_jti` (`backend/app/models/auth.py:147-176`). La révocation coupe la
  session (`backend/app/api/v1/auth/devices.py:86-125`).
- WebSocket : les sockets sont rangées par utilisateur, sans notion d'appareil
  (`backend/app/api/v1/messaging/ws.py:38-130`). Le ticket d'ouverture est lié au
  `jti` (`backend/app/models/auth.py:73-76`). Les évènements durables vont dans
  `sync_events`, par compte, et chaque appareil garde son propre curseur
  (`backend/app/services/messaging/sync_service.py:17-50`,
  `backend/app/api/v1/messaging/sync.py:15-60`). Ils sont purgés après 30 jours
  (`backend/app/services/messaging/sync_purge.py:25`).
- Push : `send_push` envoie à tous les jetons FCM du compte
  (`backend/app/services/notifications/push_service.py:150-181`).

### 1.10 Ce qui casse si l'on branche un second appareil aujourd'hui

| Mécanisme | Effet avec deux appareils sur le même compte |
|---|---|
| `device_key_bundles` unique par compte | Les deux appareils publient tour à tour, et chaque publication change « l'identité » du compte. Les contacts voient l'avertissement à chaque démarrage. |
| Sessions par `peerUserId` | Les sessions des deux appareils d'un contact se mélangent, et une enveloppe n'est lisible que par un seul. |
| Une seule colonne `ciphertext` | Un seul appareil du destinataire peut lire, et aucun autre appareil de l'expéditeur. |
| Clé d'expéditeur à l'adresse `(user, 1)` | Deux appareils du même expéditeur écrasent leurs états. |
| `sealed_key` unique par invité | Un seul appareil peut décrocher en chiffré. |
| `_close_other_phones` | Une connexion SMS sur un second appareil déconnecte le premier. |

### 1.11 Constats annexes (à trancher, voir §14)

- **Licence** : `e2ee_primitives.dart:15-19` explique qu'on a écarté les bibliothèques
  Signal en Dart parce qu'elles sont GPL. Or `libsignal_protocol_dart` (GPL-3.0)
  est une dépendance déclarée pour les groupes (`mobile/pubspec.yaml:61-62`).
  Le multi-appareil en étendrait l'usage.
- **Pas de sécurité post-compromission** : un appareil compromis lit la suite
  de ses sessions jusqu'à la prochaine poignée de main. Ajouter des appareils
  agrandit cette surface.
- La docstring de `E2EEService` dit encore que les statuts ne sont pas chiffrés
  (`e2ee_service.dart:38-39`). C'est faux depuis le format sk1.
- Les listes de diffusion partent en clair côté serveur
  (`backend/app/api/v1/messaging/broadcasts.py:53-56`). Elles sont hors du
  périmètre de ce document.

---

## 2. Modèle cible

### 2.1 Vocabulaire

- **Compte** : un `users.id`.
- **Appareil** : une installation qui détient des clés privées. Il est désigné par
  `(user_id, device_index)`, où `device_index` est un entier attribué par le
  serveur, **jamais réutilisé** pour ce compte (compteur
  `account_device_lists.next_device_index`).
- **Principal** : le téléphone inscrit par SMS. Il est seul à détenir l'ASK et seul
  à pouvoir associer, retirer ou re-signer. Le rôle est porté par le champ
  `role`, pas par l'index : un nouveau téléphone reçoit l'index suivant.
- **Compagnon** : un desktop associé par QR. Il y en a au plus 4 actifs.
- **ASK** (*account signing key*) : clé Ed25519 du compte, créée sur le principal.
  Elle ne sert **qu'à** signer la liste d'appareils (séparation des usages : la
  clé de signature d'appareil continue de signer la pré-clé de cet appareil).

### 2.2 Identité par appareil

Chaque appareil, principal compris, a sa propre `E2EEIdentity` : identité
X25519, signature Ed25519 et pré-clé signée (`e2ee_store.dart:219-265`). Il publie
aussi ses propres pré-clés à usage unique. Le trousseau public est rangé dans
`device_key_bundles`, **une ligne par appareil**. La table est étendue plutôt que
remplacée, pour garder les clés étrangères de `one_time_prekeys`.

```
device_key_bundles (migration 0060)
  id                       PK (inchangé)
  user_id                  FK users, index           (contrainte unique retirée)
  device_index             SMALLINT NOT NULL          -- 0 pour le trousseau existant
  role                     VARCHAR(10) NOT NULL       -- primary | companion
  platform                 VARCHAR(16) NOT NULL       -- android | ios | macos | windows | linux
  label                    VARCHAR(64) NULL           -- « Mac », « PC Windows »… (jamais un nom personnel, voir §14)
  device_id                VARCHAR(64)                -- identifiant d'installation (inchangé)
  identity_key, signing_key, signed_prekey, signed_prekey_signature, capabilities  (inchangés)
  session_jti              VARCHAR(64) NULL, index    -- session qui a enregistré l'appareil
  last_seen_at             TIMESTAMP NULL, index      -- activité (inactivité 14 jours)
  revoked_at               TIMESTAMP NULL, index
  revoked_reason           VARCHAR(24) NULL           -- by_primary | logout | inactive | primary_changed
  created_at, updated_at
  UNIQUE (user_id, device_index)
```

### 2.3 Liste d'appareils signée

Format canonique : JSON aux clés triées **récursivement** et sans espaces.
`E2EEEnvelope._canonical` ne trie que le premier niveau
(`e2ee_envelope.dart:136-141`) : il faut une fonction récursive dédiée.

```json
{
  "format": "pokou-device-list-v1",
  "user_id": 42,
  "version": 7,
  "issued_at": "2027-02-01T10:00:00Z",
  "account_signing_key": "<Ed25519 base64>",
  "devices": [
    {"index": 0, "role": "primary",   "identity_key": "…", "signing_key": "…",
     "platform": "android", "added_at": "2026-03-02T08:00:00Z"},
    {"index": 3, "role": "companion", "identity_key": "…", "signing_key": "…",
     "platform": "macos",   "added_at": "2027-01-30T19:12:00Z"}
  ]
}
signature = Ed25519.sign(ASK, utf8("pokou-device-list-v1\n") || canonical(liste))
```

Stockage côté serveur :

```
account_device_lists (migration 0060)
  user_id              PK, FK users ON DELETE CASCADE
  version              INTEGER NOT NULL
  payload              JSON NOT NULL          -- la liste telle que signée
  signature            VARCHAR(128) NOT NULL
  account_signing_key  VARCHAR(64) NOT NULL   -- ASK publiée par le principal
  next_device_index    SMALLINT NOT NULL      -- jamais décrémenté
  updated_at           TIMESTAMP NOT NULL
```

Règles côté serveur, dans `PUT /e2ee/device-list`, réservé au principal :
- la signature est vérifiée avec l'ASK enregistrée ;
- `version = ancienne + 1` ;
- l'ensemble d'appareils = l'ancien, plus ou moins **exactement** le changement
  attendu (association approuvée, retrait, ou ensemble inchangé pour un battement) ;
- les clés publiques de chaque entrée sont identiques à celles de
  `device_key_bundles`.

Le serveur ne fait pas confiance pour autant : il refuse seulement les
incohérences. La confiance est vérifiée chez les contacts.

**Vérification chez un contact** (pseudo-code, futur `device_directory.dart`) :

```
verifier_liste(u, L, sig):
  ask = ask_épinglée(u)
  si ask absente:
     si session existante avec le principal de u -> exiger une attestation (§2.4)
     sinon -> épingler L.account_signing_key (TOFU), marquer « non vérifiée »
  si ask != L.account_signing_key -> IDENTITÉ CHANGÉE (même parcours qu'aujourd'hui)
  Ed25519.verify(ask, "pokou-device-list-v1\n" || canonical(L), sig) sinon REFUS
  L.user_id == u, L.version >= version_connue(u), L.issued_at > maintenant - 30 j
  exactement un « primary » ; index uniques
  pour chaque appareil : l'identity_key renvoyée par l'annuaire == celle de L
```

**Fraîcheur et retour arrière** : le principal re-signe la liste tous les
7 jours (battement, version + 1), même sans changement. Un contact refuse une
version inférieure à la dernière vue (rejeu d'une ancienne liste qui contiendrait
un appareil volé) et une liste émise il y a plus de 30 jours. Le serveur peut
geler une liste (ne plus servir les nouvelles), mais au plus 30 jours. Comme un
principal inactif plus de 14 jours déconnecte ses compagnons (§3.8, question
ouverte n° 1), une liste valide est toujours fraîche.

**Propagation rapide** : chaque enveloppe porte, dans ses données authentifiées,
la version et l'empreinte de la liste de l'expéditeur (`dl`, §4.1). Un
destinataire qui voit une version supérieure à la sienne relit la liste.

### 2.4 Ancrer l'ASK chez les contacts : attestation scellée

Le risque à couvrir : le serveur substitue l'ASK d'un compte en gardant la vraie
identité X25519 du principal, puis signe une fausse liste qui ajoute son propre
« appareil ». Une clé X25519 ne sait pas signer, et `package:cryptography`
n'offre pas XEdDSA. Le lien entre l'ASK et l'identité se prouve donc **dans la
session à deux déjà authentifiée** :

- Le principal envoie à chaque contact avec qui il a une session un message de
  contrôle `account-attestation`, scellé par cette session :
  `{"format":"pokou-account-attestation-v1","user_id":…,"ask":"…","list_version":…}`.
  Le transport passe par la boîte aux lettres d'appareil (§2.8).
- Le contact accepte l'ASK comme **attestée** si l'enveloppe s'ouvre sur une
  session dont `peerIdentityKey` est l'identité du principal dans la liste.
- Envoi proactif : à la première association, le principal parcourt en arrière-plan
  les correspondants qui ont une session (`e2ee_sessions_*`), avec une limite de
  20 par minute. Envoi sur demande aussi : un contact qui tombe sur une liste avec
  compagnons et une ASK non attestée envoie `attestation-request` au principal.
- Tant que l'ASK n'est pas attestée, ce contact chiffre **pour le principal
  seulement**. Les compagnons ne reçoivent pas ses messages, et le téléphone les
  relaie (§4.8) : c'est dégradé, mais sûr.
- Un contact sans session (premier échange) fait confiance au premier usage pour
  l'ASK et l'identité ensemble, exactement comme aujourd'hui pour l'identité seule.

Côté contact, l'épinglage tient dans `e2ee_account_<userId>` (coffre système) :
`{ask, attested: bool, list_version, list_hash, first_seen}`.

### 2.5 Numéros de sécurité

- **v2** = SHA-512(`"pokou-safety-v2|" + tri(ASK_a, ASK_b)`), mis en forme comme
  aujourd'hui : 12 blocs de 5 chiffres (`e2ee_service.dart:85-106`).
- Associer ou retirer un ordinateur **ne change pas** le code : les compagnons sont
  couverts par la signature de l'ASK. C'est le choix de WhatsApp (identité de
  compte portée par le téléphone).
- Nouveau téléphone (nouvelle inscription SMS) : nouvelle ASK, donc nouveau code
  et avertissement, comme aujourd'hui pour un changement d'identité.
- Migration : le code v2 diffère du code v1. L'écran affiche une phrase neutre :
  « Le code de sécurité a été mis à jour pour les appareils connectés. Si vous
  l'aviez vérifié, comparez-le de nouveau. » Il n'y a pas d'alerte rouge. La v1
  reste calculable pour un contact qui n'a pas encore d'ASK.
- L'écran « Chiffrement » d'un contact affiche aussi le nombre d'appareils
  (« Ce contact utilise Pokou sur 2 appareils »). Recommandation : pas de
  message dans la conversation (question ouverte n° 5).

### 2.6 Ajout et retrait d'un appareil, notification aux contacts

- **Ajout** (§3) : liste v+1 signée par le principal, publiée **au moment de
  l'approbation**. Le serveur envoie ensuite l'évènement non durable
  `e2ee:devices_changed {user_id, version}` aux contacts du compte
  (`contacts.contact_user_id = moi`) et aux co-membres de ses groupes, comme
  pour `e2ee:identity_changed` (`e2ee.py:171-181`). C'est un raccourci : la
  correction est garantie par le `409` du §4.3.
- **Retrait par le principal** : `POST /devices/linked/{device_index}/revoke`
  avec la liste v+1 sans l'appareil. Le serveur révoque immédiatement l'appareil,
  ses jetons, ses tickets WebSocket et ses jetons d'action (tous liés par le
  `jti`), supprime ses jetons FCM et ferme ses sockets. Il fait passer **tous les
  groupes du compte** à l'époque suivante (§5) et émet `e2ee:devices_changed`.
- **Déconnexion par le compagnon** (`POST /devices/linked/me/logout`) ou
  **inactivité** : le serveur révoque, puis demande au principal de re-signer
  (évènement durable `devices:resign_needed`). En attendant, le serveur **jette**
  les enveloppes adressées à un appareil révoqué et ne les exige plus (§4.3).
- **Nouveau principal** (connexion SMS sur un autre téléphone) : tous les
  compagnons sont révoqués (`revoked_reason = primary_changed`), car leur
  certification venait de l'ancienne ASK. La nouvelle liste v1 est signée par la
  nouvelle ASK.

### 2.7 Sessions par appareil (règles inspirées de Sesame)

- Les sessions sont rangées sous `(peerUserId, peerDeviceIndex)` :
  `e2ee_sessions_<peer>_<index>`. L'ancienne clé `e2ee_sessions_<peer>` est lue
  comme l'appareil principal de ce contact (migration paresseuse, sans
  réécriture).
- L'enveloppe porte `did`, l'index de l'appareil expéditeur. Le destinataire
  choisit la session par `(sender_id, did)` puis par `sid`. Sans `did`, il s'agit
  d'un ancien client, donc du principal.
- Les sessions d'un appareil absent de la liste vérifiée sont oubliées. Une
  session est marquée « changée » si son `peerIdentityKey` diffère de l'identité
  listée pour cet index.
- `_exclusive` (`e2ee_service.dart:200-211`) se fait par `(peer, index)`.
- Les sessions entre appareils du même compte (téléphone et desktop) sont des
  sessions ordinaires : X3DH sur le trousseau de l'autre appareil.
- **Renouvellement périodique** (atténuation de l'absence de cliquet
  Diffie-Hellman) : une poignée de main neuve (`sealFresh`) au bout de 7 jours ou
  de 1000 messages sur une session (question ouverte n° 9).

### 2.8 Boîte aux lettres d'appareil

Il faut un canal générique pour les messages de contrôle scellés à deux, qui ne
s'affichent pas dans une conversation : attestations, relais de messages
anciens, relais de clés de groupe, clé d'état.

```
device_messages (migration 0060)
  id               BIGINT PK
  from_user_id     FK users, from_device_index SMALLINT
  to_user_id       FK users, to_device_index SMALLINT, index (to_user_id, to_device_index, id)
  kind             VARCHAR(32)   -- account-attestation | attestation-request | legacy-relay
                                 -- sender-key-relay | state-key | device-list-notice
  encryption       VARCHAR(8)    -- v1 (session à deux)
  ciphertext       TEXT, envelope JSON
  created_at       TIMESTAMP, acked_at TIMESTAMP NULL
  -- purge : 7 jours après acquittement, 30 jours sinon
```

Un compte ne peut écrire qu'à ses propres appareils ou aux appareils d'un compte
avec lequel il a une relation (contact ou co-membre). Le `kind` est en clair
(métadonnée assumée), le contenu est chiffré.

---

## 3. Association par QR code

### 3.1 États côté serveur

```
device_link_sessions (migration 0061)
  id                   VARCHAR(36) PK          -- link_id (UUID v4)
  status               VARCHAR(12)             -- PENDING | CLAIMED | HELLO | APPROVED | COMPLETED
                                               -- | REJECTED | EXPIRED | CANCELLED
  desktop_ephemeral    VARCHAR(64)             -- E_d publique (X25519)
  poll_token_hash      VARCHAR(64)             -- SHA-256 du jeton de suivi remis au desktop
  platform, app_version, user_agent, ip_country  -- affichés sur le téléphone
  user_id              FK users NULL           -- renseigné à la lecture par le téléphone
  phone_ephemeral      VARCHAR(64) NULL        -- E_p publique
  sealed_hello         TEXT NULL               -- desktop -> téléphone
  sealed_provision     TEXT NULL               -- téléphone -> desktop
  device_index         SMALLINT NULL           -- attribué à l'approbation
  device_public        JSON NULL               -- clés publiques approuvées
  created_at, expires_at, claimed_at, approved_at, completed_at
```

Une seule transition est permise par état, par une écriture conditionnelle en un
seul ordre SQL (même principe que `ws_ticket_service.consume`).

### 3.2 Contenu du QR

```
pokou://link?v=1&id=<link_id>&k=<E_d publique, base64url>&s=<secret d'association, 16 octets base64url>
```

- `id` : identifiant d'association, qui sert aussi d'adresse côté serveur.
- `k` : clé éphémère X25519 du desktop. Elle est lue **optiquement**, donc le
  serveur ne peut pas la substituer auprès du téléphone.
- `s` : secret d'association. **Il n'est jamais envoyé au serveur.** Il entre
  dans la dérivation, ce qui empêche le serveur (qui voit passer E_d et E_p) de
  se placer au milieu de l'échange.

Le QR vaut 60 secondes. À l'échéance, le desktop crée une nouvelle session
d'association, donc un nouveau `id`, une nouvelle clé et un nouveau secret. Après
5 rotations sans lecture, il s'arrête sur « Recharger le code ».

### 3.3 Déroulé

```
Desktop (sans session)            Serveur                         Téléphone (principal, déverrouillé)
1 génère E_d, s, et ses clés
  d'appareil (IK_d, SK_d, SPK_d, OPK)
  POST /devices/link/sessions ─────▶ crée PENDING (60 s)
  ◀── {link_id, poll_token, expires_at}
2 affiche le QR (id, E_d, s)
  GET …/{link_id}?wait=25 (long poll, en-tête X-Pokou-Link-Token)
                                                                  3 Réglages > Appareils connectés >
                                                                    Associer : scanner intégré seulement,
                                                                    déverrouillage biométrique ou code
                                    ◀── POST …/{link_id}/claim {phone_ephemeral: E_p}
                                        CLAIMED, user_id, contrôle « 4 compagnons au plus »
                                    ──▶ {platform, app_version, ip_country, created_at}
4 voit CLAIMED + E_p
  K = HKDF(X25519(E_d, E_p), salt = s, info = "pokou-link-v1|" + link_id)
  POST …/{link_id}/hello {sealed_hello = AES-GCM(K_d2p, clés publiques d'appareil
                                + preuve de possession signée par SK_d)}
                                                                  5 GET …/{link_id}/peer -> sealed_hello
                                                                    même K (X25519(E_p, E_d), salt = s)
                                                                    vérifie la preuve, puis affiche :
                                                                    « Associer un Mac (macOS, Côte d'Ivoire) ?
                                                                      Ne scannez jamais un code qu'on vous a envoyé. »
                                                                  6 [Associer]
                                                                    nouvelle liste v+1 signée par l'ASK
                                    ◀── POST …/{link_id}/approve {device_public, device_list,
                                                                  sealed_provision = AES-GCM(K_p2d, …)}
                                        vérifie la liste, attribue device_index, APPROVED,
                                        crée la ligne device_key_bundles (companion)
7 voit APPROVED
  POST …/{link_id}/complete {sig = Ed25519(SK_d, "pokou-link-complete|" + link_id + "|" + nonce)}
                                    ──▶ vérifie sig avec la signing_key approuvée, COMPLETED
  ◀── {access_token, refresh_token (did = index), sealed_provision}
8 ouvre la provision, publie ses
  pré-clés (PUT /e2ee/devices/me/bundle), ouvre le WebSocket,
  attend l'historique (§9)                                        9 exporte l'historique (§9), puis lance
                                                                    les attestations (§2.4)
```

Les délais d'expiration : PENDING 60 s, CLAIMED → HELLO → APPROVED 120 s,
APPROVED → COMPLETED 120 s. Au-delà, l'état passe à EXPIRED. Le desktop peut
annuler (`DELETE`) et le téléphone refuser (`reject`).

### 3.4 Dérivation des clés

```
ss          = X25519(E_d, E_p)                                  (ou X25519(E_p, E_d))
K           = HKDF-SHA256(ss, salt = s, info = "pokou-link-v1|" + link_id, 96 octets)
K_d2p       = K[0:32]    -- desktop -> téléphone (hello)
K_p2d       = K[32:64]   -- téléphone -> desktop (provision)
K_hist_base = K[64:96]   -- racine de la clé d'historique (§9)
AAD         = "pokou-link-v1|" + link_id + "|" + phase          (phase = hello | provision)
```

Les éphémères sont effacées dès la fin (ou l'échec) de l'association. `K_hist_base`
est gardée par les deux appareils le temps du transfert d'historique, au plus
7 jours.

### 3.5 Ce que le téléphone transmet, et ce qu'il ne transmet jamais

| Transmis dans `sealed_provision` | Jamais transmis |
|---|---|
| `user_id`, numéro, nom et avatar (profil déjà lisible par l'API) | Clé d'identité X25519 du téléphone |
| `device_index` attribué | Clé de signature d'appareil et **ASK** |
| Liste d'appareils signée v+1, et l'ASK **publique** | Pré-clé signée, pré-clés uniques, sessions à deux du téléphone |
| `K_state` : clé de l'état synchronisé (§9.2) | Clé SQLCipher de la base locale |
| Paramètres de l'historique (nombre de paquets attendus, période couverte) | Mot de passe et clé de la sauvegarde |
| Épinglages d'ASK et attestations déjà connues des contacts (publics, pour ne pas refaire tout le TOFU) | Jetons de session du téléphone |

Le **jeton de session du desktop** n'est pas fabriqué par le téléphone : le
serveur l'émet directement au desktop sur `complete`. Il est lié à la clé de
signature que le téléphone a approuvée, et le téléphone ne le voit jamais.

### 3.6 Jetons propres à l'appareil

- `tokens` gagne `device_index SMALLINT NULL`. `client` gagne la valeur
  `desktop`. Les JWT portent `did`. Un jeton sans `did` désigne le principal
  (anciens jetons).
- Le rafraîchissement d'un compagnon est refusé si l'appareil est révoqué ou si
  `last_seen_at` remonte à plus de 14 jours (dans `/auth/refresh`, à côté du
  contrôle de révocation).
- `last_seen_at` est mis à jour à l'ouverture du WebSocket et, au plus une fois par
  heure, sur une requête authentifiée.
- **`_close_other_phones`** (`auth.py:111-132`) ne ferme plus que les sessions
  `app` du **principal** et supprime seulement les jetons FCM de ces sessions. Il
  révoque ensuite les compagnons (nouveau principal, §2.6).
- **Le desktop ne passe jamais par le SMS** : il envoie `X-Pokou-Client: desktop`.
  `/auth/phone/request-otp`, `verify-otp` et `two-step` répondent alors `403`
  avec `{"code": "desktop_must_link"}`. `_client_kind` (`auth.py:103-108`) lit
  cet en-tête **avant** `X-Pokou-Crypto`.
- WebSocket : `ws_ticket_service.consume` rend `(user_id, jti, device_index)`.
  `ConnectionManager` garde ces métadonnées par socket. Une révocation publie sur
  Redis un ordre `close` pour ce `jti`, exécuté par l'instance qui détient la socket.

### 3.7 Approbation, expiration, rejeu, vol du QR

- **Approbation** : sur le principal uniquement (`403` depuis un compagnon), après
  déverrouillage local (verrou d'application ou biométrie du système). L'écran
  affiche ce que le serveur sait du desktop : plateforme, version, pays de l'IP.
  Elle échoue avec `409 too_many_devices` s'il y a déjà 4 compagnons actifs.
- **Rejeu** : `link_id` sert une seule fois, chaque transition une seule fois, le
  `poll_token` est stocké en empreinte, et les données authentifiées de chaque
  scellé contiennent `link_id` et la phase. Un `claim` d'un second téléphone
  reçoit `409`.
- **Vol du QR**, pris en photo ou capturé :
  - le voleur lit le code avec SON téléphone. Il associe alors le desktop de la
    victime à SON compte, ce qui se voit immédiatement (mauvais nom, mauvaises
    conversations) et ne lui donne rien de la victime ;
  - il ne peut pas obtenir de jetons sans le `poll_token`, qui n'a jamais quitté
    le desktop par un autre chemin que TLS ;
  - le QR vaut 60 s et sert une fois.
- **Hameçonnage par QR (« QRLjacking »)** : l'attaquant montre à la victime le QR
  de SON desktop (page piégée, message « scanne ça pour gagner… »), et la victime
  associe l'ordinateur de l'attaquant. C'est le vrai risque. Les parades :
  - lecture **uniquement** depuis le scanner de Réglages > Appareils connectés.
    Un lien `pokou://link` ouvert par l'appareil photo ou depuis un autre
    contexte est refusé ;
  - avertissement explicite et pays de l'IP du desktop affichés avant
    approbation ;
  - après l'association, notification sur le téléphone (« Un ordinateur a été
    associé à votre compte ») et bandeau dans la liste des discussions pendant
    24 h, avec un bouton « Ce n'est pas moi », qui révoque ;
  - au plus 5 associations par compte et par 24 h, et au plus 10 sessions
    d'association par minute et par IP côté desktop.
- **Serveur malveillant** : il ne connaît pas `s`, donc il ne peut ni lire
  `sealed_hello` ni `sealed_provision`, ni forger une provision. Il peut refuser
  ou faire échouer l'association.

### 3.8 Inactivité et retrait

- Une tâche quotidienne `device_inactivity_sweep` révoque les compagnons dont
  `last_seen_at` remonte à plus de 14 jours (`revoked_reason = inactive`) et
  émet `devices:resign_needed` au principal.
- Recommandation (question ouverte n° 1) : appliquer la même révocation à tous
  les compagnons quand le **principal** est inactif depuis 14 jours. Seul le
  principal re-signe la liste et la garde fraîche (§2.3), et c'est la règle de
  WhatsApp.
- Le compagnon révoqué reçoit `401 Session révoquée`. Il efface ses clés et sa
  base (`E2EEStore.wipeAllLocalKeys`, `e2ee_store.dart:187-197`), puis revient à
  l'écran QR avec la raison (§13).

---

## 4. Messages à deux

### 4.1 Chiffrement en éventail

Le même clair est scellé une fois par appareil cible :

```
cibles = appareils_vérifiés(destinataire) ∪ (appareils_vérifiés(moi) − {mon_index})
         (ASK non attestée chez un contact qui a déjà une session -> principal seul, §2.4)
sans_session = { (u, d) ∈ cibles | aucune session (u, d) }
bundles = POST /e2ee/bundles/claim { targets: sans_session }     -- une pré-clé consommée par appareil
pour (u, d) ∈ cibles :
   env[u, d] = E2EEEnvelope.seal(session(u, d), clair,
                 en-tête authentifié += { did: mon_index, rd: d, dl: { v: version(moi), h: empreinte(moi) } })
POST /messages { …, encryption: "md1", device_lists: { "<dest>": v_dest, "<moi>": v_moi },
                 envelopes: [ { user_id, device_index, encryption: "v1", ciphertext, envelope } … ] }
409 -> relire les listes citées, oublier les sessions des appareils « extra »,
       re-sceller TOUT (nouveaux compteurs), au plus 2 essais
410 -> oublier la session (u, d), revendiquer un nouveau trousseau, re-sceller
```

- Un essai raté consomme des numéros de chaîne. Le destinataire les tolère grâce
  aux clés sautées (`e2ee_envelope.dart:109-121`, jusqu'à 200).
- `rd` dans l'en-tête authentifié lie l'enveloppe à l'appareil visé. `did`
  sélectionne la session. `dl` propage les changements de liste (§2.3).
- Une enveloppe à 1.42 (`encryption = v1`, aucune liste) reste possible : c'est le
  cas « compte sans liste » du §10.

### 4.2 Stockage côté serveur : une table d'enveloppes

Deux formes sont possibles :

- *Une ligne `direct_messages` par appareil* : elle casse l'identité du message
  (réponses, épingles, réactions, accusés, éphémère, preuve et re-livraisons sont
  tous indexés sur `direct_messages.id`). **Écartée.**
- *Une table d'enveloppes* : le message garde un identifiant unique et ses
  métadonnées, et seuls les chiffrés sont démultipliés. **Retenue.**

```
direct_message_envelopes (migration 0060)
  id             BIGINT PK
  message_id     VARCHAR(36) FK direct_messages.id ON DELETE CASCADE, index
  user_id        INT FK users ON DELETE CASCADE      -- compte de CETTE copie (destinataire ou expéditeur)
  device_index   SMALLINT NOT NULL
  encryption     VARCHAR(8) NOT NULL                 -- « v1 » : session à deux de cet appareil
  ciphertext     TEXT NOT NULL                       -- 32 000 caractères au plus, comme aujourd'hui
  envelope       JSON NOT NULL
  created_at     TIMESTAMP NOT NULL
  delivered_at   TIMESTAMP NULL                      -- accusé de CET appareil
  UNIQUE (message_id, user_id, device_index)
  INDEX (user_id, device_index, delivered_at)
```

- `direct_messages.encryption` vaut `md1` pour ces messages. Ses colonnes
  `ciphertext` et `envelope` restent **NULL** et ne servent plus qu'aux messages
  `v1` des anciens clients.
- Purge : une enveloppe remise est effacée 7 jours après son accusé, une
  enveloppe non remise après 30 jours (même horizon que `sync_events`,
  `sync_purge.py:25`). Après ouverture, une clé de cliquet ne rouvrira de toute façon
  plus cette enveloppe : la copie serveur ne sert qu'aux re-livraisons.
- Volume : au plus 5 + 4 = 9 enveloppes par message, typiquement 2 à 4.

### 4.3 Contrôle de couverture côté serveur

```
attendus(u) = { d ∈ liste_signée(u).devices | non révoqué côté serveur }
               (compte sans liste : { principal })
requis      = attendus(destinataire) ∪ (attendus(expéditeur) − { did du jeton })
connus(u)   = tous les index de liste_signée(u)       -- un appareil révoqué mais encore listé est connu
manquants   = requis − soumis ;  extra = soumis − connus
si manquants ou extra -> 409 { code: "devices_mismatch",
     mismatches: [ { user_id, list_version, missing: [...], extra: [...] } ] }
si une enveloppe vise une identité remplacée (trousseau republié) -> 410 { code: "devices_stale", stale: [...] }
enveloppes pour un appareil révoqué -> acceptées puis jetées
```

Ce sont les réponses de Signal (`409` appareils manquants ou en trop, `410`
appareils périmés). Le serveur peut seulement *omettre* un appareil dans
`attendus`. Il ne peut pas en *ajouter* un, faute de signature de l'ASK.

### 4.4 Livraison : temps réel, rattrapage, push, historique

- **Sérialisation** : `_serialize(message, viewer_id, viewer_device)`
  (`messages.py:194-238`) remplit `ciphertext` et `envelope` avec l'enveloppe de
  **l'appareil qui lit** (`did` du jeton). Le champ `encryption` vaut alors `v1`,
  et un ancien client déchiffre sans rien changer (il teste seulement
  `encryption != null`,
  `mobile/lib/features/messaging/data/direct_message_model.dart:305`). S'il n'y a
  pas d'enveloppe pour cet appareil (message d'un ancien client), on obtient
  `ciphertext: null`, `device_copy: "missing"`, et l'appareil affiche « Ouvre ce
  message sur ton téléphone » en attendant le relais (§4.8).
- **Évènements** : un `message:new` part au compte du destinataire **et** au
  compte de l'expéditeur. Il porte `origin_device_index` et une table
  `envelopes: {"<index>": {encryption, ciphertext, envelope}}` des enveloppes de
  CE compte. Chaque appareil prend la sienne, et l'appareil d'origine ignore
  l'évènement. Ce choix évite de rendre `ConnectionManager` et Redis sensibles à
  l'appareil : un évènement par compte, comme aujourd'hui (`ws.py:100-130`).
  `conversation:updated` est gardé pour les anciens clients.
- **`sync_events`** : même charge utile, avec la table d'enveloppes. Elle est au
  plus 5 fois plus lourde, typiquement 2 fois.
- **Push riche** : `device_tokens` gagne `device_index`. `_rich_push_data`
  (`messages.py:644-672`) prend l'enveloppe de l'appareil de CE jeton FCM.
  `send_push` reçoit un `rich_data_by_device`. Le desktop n'a pas de FCM : il
  reçoit par WebSocket tant que l'application tourne, et rattrape par
  `/sync/events` (question ouverte n° 15).
- **Historique** `GET /messages/{contact}` : même sélection d'enveloppe.

### 4.5 Accusés de réception et de lecture

- **Remis** : `delivered_at` de l'enveloppe à l'accusé d'un appareil. Le
  `direct_messages.status` passe à `DELIVERED` dès le premier appareil du
  destinataire (logique inchangée, `messages.py:536-551`, `ws.py:233-275`).
- **Lu** : un seul appareil suffit. `POST /messages/{id}/read` et
  `/messages/read-batch` préviennent l'expéditeur (inchangé), **et** envoient au
  compte du lecteur un évènement durable `conversation:read {contact_user_id,
  up_to_message_id, read_at, origin_device_index}`. Les autres appareils du
  lecteur effacent alors le compteur et les notifications (« lu ailleurs »).
- Groupes : les filigranes sont déjà par membre, donc par compte
  (`backend/app/models/group_receipts.py`). Un appareil fait avancer le filigrane
  pour tous, et `group:read` part aux autres appareils du compte.

### 4.6 Modification et suppression

- **Modification** : `PATCH /messages/{id}` reçoit `envelopes` (même contrôle de
  couverture). Les lignes du message sont remplacées. `message:edited` part au
  destinataire et aux autres appareils de l'auteur, avec la table d'enveloppes.
  N'importe quel appareil de l'auteur peut modifier, puisque la modification ne
  demande pas l'ancien clair.
- **Supprimer pour tous** : le message et ses enveloppes sont supprimés (en
  cascade). `message:deleted` part au destinataire **et** aux autres appareils de
  l'auteur. Aujourd'hui, seul le destinataire est prévenu (`messages.py:1785-1792`).
- **Supprimer pour moi** : c'est local aujourd'hui. Cela passe dans l'état
  synchronisé chiffré (§9.2).

### 4.7 Éphémère, preuve, vue unique

- **Éphémère** : `expires_at` est figé côté serveur. Chaque appareil purge son
  cache à l'échéance, et l'historique (§9) n'emporte jamais un message échu et
  transporte `expires_at`.
- **Mode preuve** : le drapeau est côté serveur. Chaque appareil garde SA copie
  barrée ou l'original modifié qu'il a vus. L'historique transfère ces copies
  (`proof_mode`, `deleted_at`, l'original chiffré au repos dans la base locale).
- **Vue unique** : `viewed_at` est unique par message et par compte
  (`messaging.py:112-113`). Recommandation (question ouverte n° 4), comme
  WhatsApp :
  - l'expéditeur scelle la vraie clé du média **seulement pour les appareils
    `primary`** du destinataire, et un talon `{"pokou":"view-once-elsewhere"}`
    pour les compagnons ;
  - le desktop affiche « Photo à vue unique : ouvre-la sur ton téléphone » ;
  - ses propres envois à vue unique ne sont pas copiés en clair sur ses autres
    appareils.

### 4.8 Re-livraisons et relais par le principal

- `e2ee_retries` gagne `requester_device_index`, `requester_identity_key` et
  `fulfiller_user_id`. L'unicité devient
  `(kind, message_id, requester_id, requester_device_index)`.
- **Qui re-livre** : n'importe quel appareil de l'expéditeur qui a le clair, et
  plus seulement celui qui a envoyé, puisque les autres ont reçu une copie. Le
  re-scellement part par `sealFresh` vers `(demandeur, index)` uniquement. La
  vérification locale de `_fulfill` (`e2ee_retry_service.dart:197-215`) s'étend :
  - le destinataire est le demandeur ; ou
  - le demandeur est **moi** et l'index fait partie de MA liste vérifiée. C'est
    un de mes appareils qui n'a pas de copie.
- **Relais par le principal** : un message `v1` d'un ancien client n'a pas de
  copie pour les compagnons. Quand le principal l'ouvre et que son compte a des
  compagnons, il dépose une `legacy-relay` scellée pour chacun dans la boîte aux
  lettres (§2.8) : `{message_id, kind, body}`, vérifiée comme une re-livraison.
  Un compagnon qui tombe sur `device_copy: "missing"` peut aussi demander une
  re-livraison. Le serveur la route alors vers `fulfiller_user_id = soi` (le
  principal) quand le message est `v1`.
- Limite assumée : ce relais demande que le téléphone soit allumé. Il disparaît
  avec la version minimale (§10).

---

## 5. Groupes

- **Une clé d'expéditeur par appareil** : `SenderKeyName('pokou-group-<g>-epoch-<e>',
  SignalProtocolAddress('<user>', <device_index> + 1))`. libsignal numérote les
  appareils à partir de 1 (`group_sender_keys.dart:45-53`). La clé de
  distribution en cache est indexée par `(g, e, user, index)`
  (`group_sender_keys.dart:78-79`).
- **Migration 0062** :
  ```
  group_sender_key_distributions
    + sender_device_index    SMALLINT NOT NULL DEFAULT 0
    + recipient_device_index SMALLINT NOT NULL DEFAULT 0
    UNIQUE (group_id, epoch, sender_id, sender_device_index, recipient_id, recipient_device_index)
  group_messages
    + sender_device_index    SMALLINT NULL     -- NULL = principal (anciens messages)
  ```
  La valeur par défaut 0 suppose que le principal existant reçoit l'index 0 à la
  migration 0060.
- **Distribution** : `GET /groups/{id}/sender-key-distributions/status` répond
  `missing: [{user_id, device_index}]` pour la clé de **mon appareil** (le `did`
  du jeton). La liste comprend les appareils de tous les membres **et mes autres
  appareils** : mon desktop doit lire ce que j'écris du téléphone.
  `_ensureSenderKeyDistributed` (`group_repository.dart:166-230`) scelle par
  appareil. `POST` accepte `recipient_device_index`, et le serveur prend
  `sender_device_index` dans le jeton.
- **Réception** : `GET …/sender-key-distributions` ne rend que les lignes
  adressées à `(moi, mon index)`. Le message porte `sender_device_index`, et le
  récepteur choisit la bonne clé.
- **Ancienne version d'un membre** (sans index) : il distribue seulement au
  principal de chaque membre. Le principal **relaie** alors la distribution brute
  à ses compagnons (`sender-key-relay`, §2.8). Il doit pour cela garder les
  distributions reçues (`acceptDistribution`, `group_sender_keys.dart:116-151`),
  dans le coffre système et pour l'époque courante seulement.
- **Ajout d'un appareil** : pas de changement d'époque. Le nouvel appareil
  reçoit les clés courantes au prochain envoi de chaque membre (liste
  « missing »). Ce qui précède lui arrive par l'historique (§9). Un message reçu
  avant la clé déclenche une re-livraison, comme aujourd'hui.
- **Retrait d'un appareil** : **tous les groupes du compte** passent à
  l'époque suivante (`UPDATE groups SET crypto_epoch = crypto_epoch + 1 WHERE id IN
  (SELECT group_id FROM group_members WHERE user_id = :u)`), avec l'évènement
  `group:updated`. L'appareil retiré détenait les clés courantes de tous les
  membres. Sans rotation, quiconque intercepte le trafic plus tard (ou un serveur
  qui collabore avec le voleur) le lirait. La redistribution est déjà paresseuse :
  au prochain envoi de chaque membre, par `/status`.
- **Contrôle d'envoi** : « au moins un destinataire servi »
  (`groups.py:1662-1671`) se compte en appareils. Le `426` monte à
  `GROUP_CRYPTO_MIN = 3` à l'étape 8 (§12).
- **Communautés** : le groupe d'annonces est un groupe ordinaire
  (`backend/app/models/groups.py:37-40`), donc même mécanisme. Les grandes
  communautés multiplient le nombre de distributions par le nombre moyen
  d'appareils, environ 1,3 à 2. Le plafond `max_length=500` de
  `SenderKeyDistributionCreate` (`groups.py:120-122`) passe à 2500.
- **Diffusion** : `group_fanout` (`group_fanout.py:120-188`) envoie déjà
  l'évènement par compte, donc à toutes les sockets du compte. Rien ne change,
  puisque le chiffré de groupe est unique.

---

## 6. Statuts sk1

- **Migration 0063** :
  ```
  status_recipients
    + recipient_device_index SMALLINT NOT NULL DEFAULT 0
    UNIQUE (status_id, recipient_id, recipient_device_index)
  status_rewrap_requests
    + requester_device_index SMALLINT NOT NULL DEFAULT 0
    UNIQUE (status_id, requester_id, requester_device_index)
  ```
- **Publication** : l'auteur enveloppe la clé du statut pour chaque appareil de
  chaque membre de l'audience, **et** pour chacun de ses propres appareils.
  `GET /status/audience?with_devices=1` rend
  `[{user_id, list: {payload, signature}, devices: [{device_index, identity_key}]}]`.
  Les listes sont vérifiées et mises en cache par version côté client. Le contrôle
  de `create_status` (`status.py:210-230`) compare des ensembles de paires
  `(user, index)`. `StatusCreate.recipients` passe de `max_length=1001` à 5005.
- **Coût** : chaque enveloppe demande deux X25519, un HKDF et un AES-GCM
  (`status_key_box.dart:101-134`). Pour 1000 contacts et 1,5 appareil en
  moyenne, cela fait environ 1500 enveloppes, quelques secondes sur un téléphone
  d'entrée de gamme. Le calcul se fait dans un isolat. L'alternative « une clé de
  statut par compte » est écartée (question ouverte n° 12).
- **Articulation avec la ré-enveloppe** : un appareil associé **après** la
  publication n'a pas d'enveloppe. C'est exactement le cas que traite déjà la
  ré-enveloppe :
  - le desktop demande `POST /status/rewraps` avec SA clé d'identité ;
  - le serveur vérifie que l'identité fait partie de la liste signée du
    demandeur ;
  - l'éligibilité (`status_rewrap.py:87-105`) devient « le **compte** demandeur a
    reçu une enveloppe sk1 pour l'un de ses appareils ».
  - côté auteur, `StatusRewrapWorker.fulfill` (`status_rewrap.dart:191-254`) relit
    la liste du demandeur et enveloppe pour l'identité **de cet index**. La
    règle « identité changée non acceptée » devient « ASK changée non acceptée,
    ou ASK non attestée ».
- **Ses propres statuts** : à l'association, le principal ré-enveloppe ses
  statuts vivants pour le nouvel appareil (une ligne `status_recipients` par
  statut, par `POST /status/{id}/envelopes`, réservé à l'auteur). Le desktop voit
  ainsi « Mon statut » et « Vu par » tout de suite.
- **Vues** : `status_views` est par compte (`status.py` des modèles, 163-176).
  Une vue sur un appareil vaut pour tous.

---

## 7. Médias

La clé voyage dans l'enveloppe de chaque appareil (`MediaKey.seal()`,
`media_cipher.dart:89`). Le bloc est téléversé **une fois** et partagé par tous
les appareils. On a vérifié que rien d'autre n'est nécessaire :

- **Accès** : `_can_access` raisonne par compte (`media.py:88-90`). Tous les
  appareils d'un compte peuvent télécharger. Aucun changement.
- **Liaison clé/fichier** : `assetId` est scellé dans la clé
  (`media_cipher.dart:53-58`). C'est valable pour chaque copie.
- **Cache des clés** : `MediaKeyRing` vit en mémoire et se remplit à la lecture
  du message (`media_cipher.dart:243-257`). La clé durable est dans le cache
  chiffré, et l'historique (§9) la transporte dans la charge utile de chaque
  message.
- **Groupes** : la clé est dans le chiffré de groupe. **Statuts** : la clé est
  dans `encrypted_body` (`status.py` des modèles, ligne 46).
- **Vue unique** : seule exception, voir §4.7.
- **Transfert depuis le desktop** : il re-scelle la même `MediaKey`. Le bloc n'est
  pas re-téléversé, puisque l'accès est par compte. Si le transfert vise un
  autre compte, `_can_access` doit l'y autoriser, comme pour un transfert depuis
  le téléphone aujourd'hui.

Conséquence : **l'étape 2 n'a pas de migration**. Elle ne concerne que le
téléchargement, le déchiffrement et l'affichage côté desktop.

---

## 8. Appels

- **Migration 0064** :
  ```
  call_participants
    + sealed_keys          JSON NULL   -- {"<device_index>": {encryption, ciphertext, envelope, from_user_id, from_device_index}}
    + answered_device_index SMALLINT NULL
  ```
  `sealed_key` est gardé pour les anciens clients : c'est la copie du principal.
- **Création 1:1** : l'appelant scelle `CallKey.seal(from, to)`
  (`call_keys.dart:38-43`) pour **chaque appareil** de l'appelé, et pour ses
  propres autres appareils, ce qui permet de basculer l'appel. `sealed_keys`
  dans la requête est indexé par `"<user_id>:<device_index>"`, et l'ancien format
  `"<user_id>"` est lu comme le principal (`calls.py:337-363`).
  `_canEncryptFor` (`call_repository.dart:382-402`) passe à l'appareil. Un
  appareil sans session utilisable est **sauté** : il ne pourra pas décrocher,
  mais l'appel n'est pas refusé. Seul le principal sans clé fait échouer
  l'appel chiffré.
- **Groupe** : la clé est scellée une fois avec la clé d'expéditeur de l'appareil
  appelant (`group_repository.dart:119-134`). `sealed_key` porte
  `sender_device_index`. Aucun envoi par appareil n'est nécessaire.
- **Jeton** : `get_call_token` (`calls.py:369-544`) rend
  `sealed_keys[str(did)]`, puis `sealed_key` en repli pour le principal.
- **Sonnerie sur tous les appareils** : `call:invite` va déjà à toutes les
  sockets du compte (`calls.py:227-243`), et le push à tous les jetons FCM
  (`push_service.py:181`). Le desktop sonne tant que l'application tourne.
- **« Répondu ailleurs »** : un accord, par `/calls/signal` ou `/calls/action`,
  enregistre `answered_device_index` (le `did` du jeton, ou de la session liée au
  jeton d'action). Il envoie au compte de l'appelé
  `call:answered_elsewhere {room, device_index}`, que l'appareil qui a répondu
  ignore. Il envoie aussi un push silencieux `call_end` avec `reason:
  answered_elsewhere`, déjà intercepté par la couche native pour couper la
  sonnerie (`calls.py:932-952`). Même chose pour un refus :
  `call:declined_elsewhere`. Un 1:1 refusé reste terminé.
- **LiveKit** : on garde `identity = str(user.id)`
  (`livekit_service.py:41`). Une seconde connexion du même compte remplace la
  première, ce qui donne naturellement « continuer l'appel sur cet ordinateur ».
  La lecture `int(participant.identity)` (`livekit_service.py:121`) reste valable.
- **Couche native** : CallKit et ConnectionService n'existent pas sur desktop. La
  sonnerie y est une fenêtre de l'application.

---

## 9. Historique et état

### 9.1 Copie de l'historique à l'association

- **Périmètre** : 90 jours, au plus 50 000 messages et 100 Mo compressés. Le
  transfert couvre les messages à deux et de groupe du cache déchiffré, avec
  leurs `MediaKey`, éphémères non échus, copies de preuve et réactions. S'y
  ajoutent les messages importants et l'état de re-livraison « indisponible ».
  **Pas les octets des médias** : le desktop télécharge les blocs à la demande,
  tant que le serveur les garde.
  - Ordre de grandeur : environ 500 octets par message en JSON, donc 25 Mo bruts
    pour 50 000 messages, et 6 à 8 Mo après gzip.
- **Source** : `PokouMessageStore.exportForBackup()`
  (`mobile/lib/core/storage/pokou_message_store.dart:1357`, utilisée par
  `mobile/lib/core/backup/backup_service.dart:203`), filtrée par date.
- **Avant d'exporter**, le téléphone vide `/sync/events`. Ainsi, tout message
  accepté par le serveur avant l'approbation est dans l'export, et tout message
  accepté après a une enveloppe pour le desktop (contrôle du §4.3). Il n'y a pas
  de trou.
- **Paquets** :
  ```
  clair_i   = gzip(json({format: "pokou-history-v1", seq, total, direct: [...], group: [...], starred: [...]}))
  K_hist    = HKDF(K_hist_base, info = "pokou-history-v1|" + link_id)
  paquet_i  = AES-256-GCM(K_hist, nonce aléatoire, AAD = link_id|device_index|seq|total) ; 4 Mo de clair au plus
  ```
  Les messages vont du plus récent au plus ancien, pour que le desktop affiche
  vite les conversations du jour.
- **Dépôt** : téléversement opaque par la route de médias existante
  (`application/octet-stream`, `pokou.bin`), puis
  `POST /devices/history {link_id, target_device_index, seq, total, media_asset_id,
  size_bytes, sha256}`.
  ```
  device_history_chunks (migration 0065)
    id                  BIGINT PK
    user_id             FK users ON DELETE CASCADE
    link_id             VARCHAR(36)
    target_device_index SMALLINT
    seq, total          INTEGER
    media_asset_id      FK media_assets ON DELETE SET NULL
    size_bytes          INTEGER, sha256 VARCHAR(64)
    created_at, expires_at (créé + 7 j), acked_at NULL
    UNIQUE (user_id, link_id, seq)
  ```
- **Lecture** : `GET /devices/history` (pour le `did` du jeton), téléchargement
  `/media/{id}`, contrôle du SHA-256, déchiffrement, puis import. L'import ne
  remplace jamais une version locale plus récente : il compare l'identifiant et
  `edited_at`.
- **Acquittement** : `POST /devices/history/{chunk_id}/ack`. Le serveur supprime
  **aussitôt** l'objet de stockage et la ligne `media_assets`. La purge des paquets
  non acquittés passe après 7 jours.
- Le serveur ne peut rien lire : `K_hist_base` dépend du secret `s` du QR (§3.4).
- **Plus tard**, optionnel : « Charger des messages plus anciens » demandé par le
  desktop au principal (`device_messages`, kind `history-request`), même format.

### 9.2 Synchronisation continue de l'état de l'appli

| Donnée | Où aujourd'hui | Cible |
|---|---|---|
| Archivé, épinglé, favori, sourdine, éphémère (à deux) | Serveur, en clair : `contacts` (`backend/app/models/contacts.py:31-48`) | **Reste côté serveur.** Ajouter l'évènement durable `conversation:settings` vers ses propres appareils à chaque modification. |
| Les mêmes réglages en groupe | Serveur : `group_members` (`backend/app/models/groups.py:182-187`) | Idem, `group:settings`. |
| Lu et non lu | Serveur : `direct_messages.read_at`, filigranes de groupe | **Reste.** Ajouter `conversation:read` et `group:read` (§4.5). |
| Contacts (carnet) | Serveur : `contacts` (numéro, nom) | **Reste.** Le desktop lit l'API. Il ne téléverse pas de carnet, n'en ayant pas. |
| Blocages, confidentialité, confidentialité des statuts | Serveur | **Reste.** |
| Statuts vus | Serveur : `status_views` | **Reste.** |
| Messages importants | Local : `starred_messages` (`pokou_message_store.dart:298`) | **Chiffré** (journal de mutations). |
| Suppression « pour moi » d'un message, « marquer non lu » manuel, brouillons | Local | **Chiffré.** Brouillons en option. |
| Fond d'écran, taille du texte, verrou d'application, sons | Local | **Reste local**, par appareil. |
| Clés, sessions, base SQLCipher | Local | **Jamais** synchronisés. |

Journal de mutations chiffrées, à la manière de l'« app state sync » de
WhatsApp, simplifié :

```
account_state_mutations (migration 0066)
  id                   BIGINT PK
  user_id              FK users ON DELETE CASCADE, index (user_id, id)
  origin_device_index  SMALLINT
  key_epoch            INTEGER          -- génération de K_state
  ciphertext           TEXT             -- AES-GCM(K_state, {collection, key, value|null, ts}), AAD = user|key_epoch|id_client
  client_mutation_id   VARCHAR(36), UNIQUE (user_id, client_mutation_id)
  created_at
account_state_snapshots (migration 0066)
  user_id PK, key_epoch, media_asset_id (instantané chiffré), up_to_mutation_id, created_at
```

- `K_state` est tirée par le principal et transmise dans la provision (§3.5), puis
  aux appareils restants par `device_messages` (kind `state-key`).
- **Rotation au retrait** d'un appareil : le principal tire une nouvelle
  `K_state` (`key_epoch + 1`), dépose un instantané chiffré, et le serveur
  supprime les mutations antérieures.
- Le serveur voit le volume et la fréquence des mutations, jamais quelle collection
  ni quelle conversation.

---

## 10. Compatibilité et migration

### 10.1 Versions en présence

- **1.42 (actuelle)** : `X-Pokou-Crypto: 2`. Une identité par compte, pas
  d'éventail.
- **1.43 (étape 0)** : `X-Pokou-Crypto: 3`. Elle lit `md1`, scelle en éventail
  quand le destinataire a une liste, publie son ASK et sa liste v1 (principal
  seul), et gère les sessions par appareil, les attestations et la boîte aux
  lettres. **L'association reste invisible.**
- **Desktop** : il apparaît à l'étape 1, toujours en protocole 3 ou plus.

### 10.2 Matrice

| Expéditeur → destinataire | Comportement |
|---|---|
| 1.42 → compte sans compagnon | Inchangé (`v1`). |
| 1.42 → compte avec compagnon | 1.42 demande `/e2ee/bundle/{user}`, qui rend le trousseau du **principal**, et envoie en `v1`. Le serveur l'accepte, puisqu'un ancien client ne sait rien faire d'autre : le contrôle de couverture ne s'applique qu'à `md1`. Le principal lit, et le compagnon voit « Ouvre ce message sur ton téléphone » puis le relais (§4.8). |
| ≥ 1.43 → compte 1.42 | La « liste » est le principal seul (le serveur la synthétise depuis `device_key_bundles`, avec `list: null` et `legacy: true`). L'envoi est en `md1`, avec l'enveloppe du principal et des copies pour mes autres appareils. 1.42 lit `ciphertext` et `envelope`, remplis par la sérialisation (§4.4). |
| ≥ 1.43 ↔ ≥ 1.43 | Éventail complet. |
| Groupe avec un membre 1.42 | Il distribue au principal de chaque membre seulement. Les principaux relaient aux compagnons (§5). |
| 1.42 et la vue unique, les appels | Clé scellée pour le principal seulement. Le compagnon ne peut pas décrocher un appel lancé par un 1.42, et l'écran le dit : « Décroche sur ton téléphone ». |

### 10.3 Calendrier et version minimale

1. **T0** : 1.43 publiée (étape 0). On mesure la part des comptes actifs en
   protocole 3 par `X-Pokou-Crypto`, enregistré au plus une fois par jour et par
   compte dans `users.crypto_protocol`.
2. **Activation de l'association** (étape 1) quand au moins 90 % des comptes
   actifs des 7 derniers jours sont en protocole 3, par l'interrupteur
   `SystemSetting desktop_linking_enabled`.
3. **T0 + 3 mois** : `426` sur `POST /messages`, `/groups/*/messages`,
   `/status` et `/calls/token` pour un protocole inférieur à 3, avec un message
   qui demande la mise à jour (même mécanisme que `GROUP_CRYPTO_MIN`,
   `groups.py:445-464`). Les relais du principal restent un mois de plus, puis
   sont retirés (étape 8).

### 10.4 Migration des données

- **0060**, côté serveur :
  - `device_key_bundles` : `device_index = 0`, `role = 'primary'`,
    `platform = 'android'` ou `'ios'` (déduit du dernier jeton FCM, `android` par
    défaut), `session_jti = NULL` ;
  - la contrainte `uq_device_key_bundle_user` est remplacée par
    `uq_device_key_bundle_user_device (user_id, device_index)` ;
  - `tokens.device_index = NULL`, qui vaut principal ; `device_tokens.device_index = 0` ;
  - `account_device_lists` est vide : la v1 sera publiée par le principal en 1.43
    au premier démarrage, avec `next_device_index = 1`.
- **Mobile 1.43**, au premier démarrage :
  - le trousseau `e2ee_identity_v1` **devient l'appareil 0**, sans le
    régénérer, ce qui ne déclenche aucun avertissement chez les contacts ;
  - l'ASK est créée (`e2ee_account_signing_v1`), puis la liste v1 publiée ;
  - les sessions `e2ee_sessions_<peer>` sont lues comme `(peer, principal)` ;
  - les clés d'expéditeur existantes `(user, 1)` correspondent à l'index 0
    (`0 + 1`) : l'adresse ne change pas, et aucune redistribution n'est
    nécessaire ;
  - `accountKeyPrefixes` (`e2ee_store.dart:172-177`) gagne `e2ee_account_`.
- **Désinstallation et réinstallation du téléphone** : c'est un nouveau principal,
  avec une nouvelle ASK, la révocation des compagnons et l'avertissement chez les
  contacts. C'est le comportement actuel pour l'identité, étendu.

---

## 11. Sécurité

### 11.1 Modèle de menace

| Adversaire | Ce qu'il obtient | Parade |
|---|---|---|
| Serveur curieux | Métadonnées : qui écrit à qui et quand, tailles, **nombre et plateforme des appareils**, IP, horaires, `kind` des messages de contrôle | Assumé, comme aujourd'hui. |
| Serveur actif | Peut retenir, retarder ou rejeter des messages, cacher un appareil (omission), geler une liste au plus 30 jours, refuser une association | Rien ne se perd en silence : le `409` chez les clients, l'avertissement « message illisible » et les re-livraisons le rendent visible. |
| Serveur actif, ajout d'appareil | **Impossible** sans l'ASK. | Signature de liste, attestation, numéro de sécurité v2. |
| Serveur actif, premier contact | Peut substituer ASK et identité ensemble (TOFU). | Comparaison du numéro de sécurité, comme aujourd'hui. |
| Serveur maître du SMS | Peut inscrire un nouveau « principal » | Nouvelle ASK, donc avertissement chez tous les contacts, comme aujourd'hui. Le code en deux étapes protège contre un tiers, pas contre le serveur. |
| Voleur d'un desktop déverrouillé | Lit tout ce qui arrive jusqu'au retrait | Retrait depuis le téléphone, rotation des époques de groupe et de `K_state`, inactivité 14 jours. |
| Voleur d'un desktop éteint | Disque chiffré par SQLCipher, clé dans le coffre de l'OS | Keychain (macOS), DPAPI (Windows), Secret Service (Linux). Sans coffre disponible, le desktop refuse l'association (question ouverte n° 10). |
| Hameçonnage par QR | Association de l'ordinateur de l'attaquant | §3.7. |
| Logiciel malveillant sur le desktop | Tout | Hors de portée d'un chiffrement de bout en bout. Le dire. |

### 11.2 Ce que le serveur peut et ne peut pas faire

- **Il peut** : voir les métadonnées, refuser le service, omettre un appareil,
  servir une liste ancienne d'au plus 30 jours (pas plus ancienne que la dernière
  vue par le client), et imposer un TOFU au premier contact.
- **Il ne peut pas** : lire un message, une clé de média, une clé d'appel ou un
  paquet d'historique ; ajouter un appareil à un compte ; se placer au milieu
  d'une association ; faire accepter une liste plus ancienne que la dernière vue ;
  obtenir une clé privée d'appareil.

### 11.3 Comparaison avec Signal et WhatsApp

| | Signal | WhatsApp | Pokou (cible) |
|---|---|---|---|
| Identité des appareils liés | L'**identité du compte est copiée** sur l'appareil lié pendant l'association (message de provisionnement chiffré) | Identité propre à chaque appareil, signée par l'identité de compte du téléphone (« ADV », Account Device Verification) | Identité propre à chaque appareil, listée dans une liste signée par l'ASK |
| Liste d'appareils | Fournie par le serveur. La sûreté vient de l'identité partagée : un appareil ajouté par le serveur n'a pas la clé privée | Liste signée et horodatée, transmise avec les messages | Liste signée, versionnée, datée, avec version et empreinte authentifiées dans chaque enveloppe (`dl`) |
| Gestion des sessions | **Sesame** : une session par appareil, réponses 409 et 410 du serveur | Équivalent | Inspirée de Sesame (§2.7), 409 et 410 (§4.3) |
| Numéro de sécurité | Sur l'identité du compte, inchangé quand on lie un appareil | Lié à l'identité de compte | Sur l'ASK, inchangé quand on associe un appareil (§2.5) |
| Groupes | Sender Keys par appareil | Sender Keys par appareil, rotation au retrait | Pareil, rotation par changement d'époque (§5) |
| Historique à l'association | Transfert chiffré récent, en option | Paquet chiffré déposé sur le serveur, clé transmise par message chiffré | Paquets chiffrés, clé tirée de l'association, suppression à l'accusé (§9.1) |
| État de l'appli | Messages de synchronisation chiffrés | « App state sync » chiffré, avec contrôle d'intégrité | Journal de mutations chiffrées, instantané à la rotation (§9.2) |
| Inactivité | Les appareils liés expirent après une longue inactivité | Compagnons déconnectés si le téléphone est inactif 14 jours | Compagnon inactif 14 jours, et principal inactif 14 jours recommandé (§3.8) |
| Double ratchet | Oui | Oui | **Non** : cliquet symétrique seul. Renouvellement périodique en atténuation (§2.7). |

Pourquoi ne pas copier l'identité comme Signal ? La consigne l'interdit, et
c'est sain : copier la clé d'identité ferait de chaque desktop un clone
permanent du téléphone. Le retrait d'un desktop volé exigerait alors de changer
l'identité du compte, et d'alerter tous les contacts.

### 11.4 Limites à dire honnêtement

- L'ASK n'est attestée que chez les contacts qui ont une session. Ailleurs,
  c'est du TOFU.
- Sans double ratchet, un compagnon compromis puis nettoyé lit la suite de ses
  sessions jusqu'au prochain renouvellement.
- Le desktop n'a pas de coffre matériel : sa protection au repos est celle de
  l'OS.
- Aucun audit externe, déjà dit dans `e2ee_service.dart:42-43`. Un audit du
  protocole d'association et de la liste signée est recommandé avant
  l'ouverture au public.

---

## 12. Plan par étapes livrables

Estimation relative en points : 1 point vaut environ une journée et demie de
développement confirmé, tests compris, **hors interface desktop**. Total :
environ 57 points, soit de l'ordre de 3 à 4 mois pour une personne à plein temps.

Chaque étape passe en production seule. Tant qu'une étape n'est pas livrée, le
desktop affiche le type de contenu correspondant comme « Disponible sur ton
téléphone », et le serveur n'exige aucune enveloppe que les clients ne savent pas
encore produire.

### Étape 0 : socle (invisible), 1.43, 10 points

But : tous les clients savent faire l'éventail avant qu'un desktop existe.

- **Migration `0060_appareils_socle`** (après `0059_statuts_reenveloppe`) :
  - extension de `device_key_bundles` (§2.2) ;
  - nouvelles tables `account_device_lists` (§2.3), `direct_message_envelopes`
    (§4.2) et `device_messages` (§2.8) ;
  - `tokens.device_index` ; `device_tokens.device_index` ;
  - `e2ee_retries` gagne `requester_device_index`, `requester_identity_key` et
    `fulfiller_user_id`, avec la nouvelle contrainte d'unicité ;
  - `users.crypto_protocol SMALLINT NULL`.
- **Routes** :

  | Méthode et chemin | Corps | Réponses |
  |---|---|---|
  | `PUT /e2ee/devices/me/bundle` | `BundleUpload` (`e2ee.py:79-88`), appareil déduit du jeton | `200 {published, prekeys_added, identity_changed}` ; `403` appareil révoqué |
  | `PUT /e2ee/bundle` | inchangé | Alias pour le principal (anciens clients) |
  | `GET /e2ee/prekeys/count` | — | Compteur de l'appareil du jeton |
  | `PUT /e2ee/device-list` | `{payload, signature}` | `200 {version}` ; `400` signature ; `403` pas le principal ; `409` version ou ensemble incohérents |
  | `GET /e2ee/devices/{user_id}` | — | `200 {user_id, legacy, list: {payload, signature} \| null, devices: [{device_index, role, identity_key, signing_key, capabilities, platform}]}` ; `404` |
  | `POST /e2ee/bundles/claim` | `{targets: [{user_id, device_index}] ≤ 50}` | `200 {bundles: [...], missing: [...]}`, une pré-clé consommée par cible |
  | `GET /e2ee/bundle/{user_id}` | — | Trousseau du principal (anciens clients) |
  | `POST /messages` | Ajoute `encryption: "md1"`, `device_lists`, `envelopes` | `200` ; `409 devices_mismatch` ; `410 devices_stale` |
  | `PATCH /messages/{id}` | `envelopes` pour un message `md1` | Idem |
  | `POST /e2ee/device-messages` | `{messages: [{to_user_id, to_device_index, kind, encryption, ciphertext, envelope}] ≤ 100}` | `200 {accepted}` ; `403` aucune relation |
  | `GET /e2ee/device-messages?after=` | — | `200 {items, next}` |
  | `POST /e2ee/device-messages/ack` | `{ids}` | `200` |
  | `POST /e2ee/retries` | Ajoute l'appareil, déduit du jeton | Inchangé |

  À cela s'ajoutent l'évènement `message:new` enrichi (§4.4) et
  `e2ee:devices_changed`.
- **Dart** :
  - à créer : `lib/core/crypto/device_list.dart` (modèle, JSON canonique
    récursif, signature, vérification) ; `lib/core/crypto/device_directory.dart`
    (lecture, vérification, cache, épinglage de l'ASK, attestations) ;
    `lib/core/crypto/account_key.dart` (ASK, battement hebdomadaire) ;
    `lib/core/crypto/fanout_sealer.dart` (§4.1, reprise sur 409 et 410) ;
    `lib/core/devices/device_mailbox.dart` ;
  - à modifier : `e2ee_store.dart` (sessions par appareil, ASK, épinglages) ;
    `e2ee_session.dart` (`PeerBundle.deviceIndex`) ; `e2ee_envelope.dart`
    (en-tête `did`, `rd`, `dl`) ; `e2ee_service.dart` (`seal` et `open` par
    appareil, `_exclusive` par paire, publication par appareil, numéro de
    sécurité v2) ; `messaging_repository.dart` (envoi, modification et ouverture
    `md1`) ; `e2ee_retry_service.dart` ; `api_client.dart`
    (`X-Pokou-Crypto: 3`).
- **Tests** :
  - pytest : `tests/test_device_lists.py` (signature, versions, ensemble
    attendu) ; `tests/test_direct_envelopes.py` (couverture, 409 et 410,
    sérialisation par appareil, purge) ; `tests/test_device_messages.py`. Mise à
    jour de `tests/test_e2ee.py`, `tests/test_e2ee_retry.py` et
    `tests/test_single_phone.py`.
  - Dart : `test/core/crypto/device_list_test.dart` (canonique et retour
    arrière) ; `fanout_sealer_test.dart` ;
    `account_attestation_test.dart` ; `session_migration_test.dart` (anciennes
    clés de session lues comme le principal).
  - **Test croisé à trois appareils** (Alice téléphone, Bob téléphone, Bob
    « second appareil » simulé avec un appareil compagnon fictif déclaré sans
    association) : `test/core/crypto/multi_device/three_devices_test.dart`, sur un
    faux serveur en mémoire `test/helpers/fake_pokou_server.dart`.
- **Risques** :
  - régression du 1:1 pour tout le monde : interrupteur
    `SystemSetting md1_send_enabled`, qui fait retomber sur `v1` tant que le
    destinataire n'a qu'un appareil ;
  - erreurs de canonisation entre plateformes ;
  - charge des `sync_events`.

### Étape 1 : association QR et desktop en messages texte à deux, 13 points

- **Migration `0061_association_qr`** : `device_link_sessions` (§3.1).
- **Routes** :

  | Méthode et chemin | Authentification | Corps | Réponses |
  |---|---|---|---|
  | `POST /devices/link/sessions` | aucune (IP limitée) | `{desktop_ephemeral, platform, app_version}` | `201 {link_id, poll_token, expires_at}` ; `429` ; `503` si l'association est désactivée |
  | `GET /devices/link/sessions/{id}?wait=25` | `X-Pokou-Link-Token` | — | `200 {status, phone_ephemeral?, device_index?}` ; `404` ; `410` expirée |
  | `DELETE /devices/link/sessions/{id}` | `X-Pokou-Link-Token` | — | `204` |
  | `POST /devices/link/sessions/{id}/claim` | jeton du principal | `{phone_ephemeral}` | `200 {platform, app_version, ip_country, created_at}` ; `403` pas le principal ; `409 already_claimed` ou `too_many_devices` ; `410` |
  | `POST /devices/link/sessions/{id}/hello` | `X-Pokou-Link-Token` | `{sealed_hello}` | `204` ; `409` mauvais état |
  | `GET /devices/link/sessions/{id}/peer?wait=25` | jeton du principal | — | `200 {status, sealed_hello?}` |
  | `POST /devices/link/sessions/{id}/approve` | jeton du principal | `{device_public: {identity_key, signing_key, signed_prekey, signed_prekey_signature, capabilities, platform, label}, device_list: {payload, signature}, sealed_provision}` | `200 {device_index}` ; `400` liste invalide ; `409` |
  | `POST /devices/link/sessions/{id}/reject` | jeton du principal | — | `204` |
  | `POST /devices/link/sessions/{id}/complete` | `X-Pokou-Link-Token` | `{nonce, signature}` | `200 {access_token, refresh_token, expires_in, user, device_index, sealed_provision}` ; `401` signature ; `409` |
  | `GET /devices/linked` | tout appareil | — | `200 {items: [{device_index, role, platform, label, created_at, last_seen_at, current}]}` |
  | `POST /devices/linked/{index}/revoke` | jeton du principal | `{device_list}` | `200 {revoked, groups_rotated}` ; `404` ; `400` liste |
  | `POST /devices/linked/me/logout` | compagnon | — | `204` |
  | `/auth/phone/*` | — | — | `403 desktop_must_link` pour `X-Pokou-Client: desktop` |

  Tâche quotidienne `device_inactivity_sweep`. Modifications de
  `_close_other_phones`, `_client_kind`, `/auth/refresh` (inactivité),
  `ws_ticket_service` et `ConnectionManager` (fermeture par `jti`), et
  `devices.py` (fusion « Appareils connectés » : appareils cryptographiques et
  jetons push).
- **Dart** :
  - à créer : `lib/core/devices/linking/desktop_linking_service.dart` (contrat,
    §13) ; `link_protocol.dart` (dérivations, scellés, preuve de possession) ;
    `desktop_link_client.dart` (implémentation desktop) ;
    `phone_link_controller.dart` (scanner, lecture, approbation côté
    téléphone) ; `linked_devices_service.dart` ; `lib/core/devices/legacy_relay.dart`
    (§4.8) ;
  - à modifier : `devices_repository.dart` et `devices_screen.dart` (liste
    fusionnée, « Associer un appareil », révocation) ; `auth_controller` (desktop
    sans SMS) ; `secure_token_storage.dart` (desktop).
- **Tests** :
  - pytest : `tests/test_device_linking.py` (machine à états, expirations,
    rejeu, `poll_token`, signature de `complete`, 4 compagnons au plus, desktop
    refusé en SMS, nouveau principal qui révoque les compagnons, révocation qui
    ferme les sockets, inactivité 14 jours).
  - Dart : `link_protocol_test.dart`, avec un serveur qui substitue E_p et
    échoue faute du secret `s`.
  - Croisé à trois : Alice téléphone, Alice desktop, Bob téléphone. Bob écrit et
    les deux appareils d'Alice lisent. Le desktop répond, et le téléphone d'Alice
    voit sa propre réponse. Le téléphone d'Alice est éteint et l'échange
    continue. Bob en 1.42 (simulé) écrit, le desktop affiche l'attente puis le
    relais. Révocation : le desktop perd l'accès et Bob reçoit `409` puis
    n'envoie plus au desktop.
- **Risques** : hameçonnage par QR (§3.7) ; desktop connecté par SMS par erreur
  (couvert par `403`) ; coffre absent sous Linux.

### Étape 2 : médias, 2 points

- **Migration** : aucune (§7).
- **Routes** : aucune nouvelle. Contrôle de non-régression de `_can_access` pour
  un jeton compagnon.
- **Dart** : `media_cipher.dart` est inchangé. Le téléchargement et le
  déchiffrement desktop passent par `MediaRepository.resolveLocalFile`, à porter
  sur desktop (chemins de fichiers). La vue unique suit §4.7 dans
  `media_sender.dart` (talon pour les compagnons).
- **Tests** : photo envoyée du desktop, lue sur le téléphone de Bob et sur le
  téléphone d'Alice ; vue unique invisible sur le desktop ; bloc altéré refusé.
- **Risques** : faibles.

### Étape 3 : groupes, 8 points

- **Migration `0062_groupes_multi_appareil`** (§5).
- **Routes** : `GET …/sender-key-distributions` filtre par `did` ;
  `GET …/status` rend des paires ; `POST …/sender-key-distributions` accepte
  `recipient_device_index` ; `POST /groups/{id}/messages` enregistre
  `sender_device_index`. Rotation d'époque à la révocation (route de l'étape 1).
  Relais `sender-key-relay`.
- **Dart** : `group_sender_keys.dart` (adresse par appareil, conservation des
  distributions brutes pour le relais) ; `group_repository.dart` ; group retry.
- **Tests** :
  - pytest : `tests/test_md_group_sender_keys.py` (unicité, statut par paire,
    rotation à la révocation) ;
  - croisé à trois, dans un groupe Alice, Bob et Carole où Alice a un desktop :
    tout le monde lit tout le monde ; Alice écrit du desktop ; retrait du desktop
    puis nouvelle époque ; membre 1.42 et relais.
- **Risques** : coût de redistribution dans les grandes communautés ;
  dépendance GPL (question ouverte n° 8).

### Étape 4 : statuts, 5 points

- **Migration `0063_statuts_multi_appareil`** (§6).
- **Routes** : `GET /status/audience?with_devices=1` ; `POST /status` avec des
  paires ; `POST /status/{id}/envelopes` (auteur, nouvel appareil du compte) ;
  `POST /status/rewraps` avec l'appareil.
- **Dart** : `status_repository.dart` (éventail dans un isolat) ;
  `status_rewrap.dart` (appareil, ASK).
- **Tests** : `tests/test_md_status.py` ; ré-enveloppe pour un desktop associé
  après publication.
- **Risques** : temps de publication sur téléphone modeste.

### Étape 5 : appels, 5 points

- **Migration `0064_appels_multi_appareil`** (§8).
- **Routes** : `/calls/token` et `/calls/invite` avec `sealed_keys` par
  `"user:index"` ; `call:answered_elsewhere` et `call:declined_elsewhere` ; push
  silencieux `call_end` avec une raison.
- **Dart** : `call_repository.dart`, `call_keys.dart` (champ `td` facultatif),
  sonnerie desktop.
- **Tests** : `tests/test_md_calls.py` ; croisé à trois : l'appel sonne sur le
  téléphone et le desktop d'Alice, elle décroche sur le desktop et le téléphone
  se tait ; bascule de l'appel.
- **Risques** : course entre deux décrochés quasi simultanés. Le premier accord
  enregistré gagne, par une écriture conditionnelle.

### Étape 6 : historique, 6 points

- **Migration `0065_historique_association`** (§9.1).
- **Routes** :

  | Méthode et chemin | Corps | Réponses |
  |---|---|---|
  | `POST /devices/history` | `{link_id, target_device_index, seq, total, media_asset_id, size_bytes, sha256}` | `201` ; `403` pas le principal ; `409` doublon |
  | `GET /devices/history` | — | `200 {items: [{id, seq, total, media_asset_id, size_bytes, sha256}]}` |
  | `POST /devices/history/{id}/ack` | — | `204` (objet supprimé) |

  Purge à 7 jours.
- **Dart** : `lib/core/devices/history/history_exporter.dart` (filtre 90 jours,
  paquets, ordre) ; `history_importer.dart` (fusion idempotente) ; progression
  remontée au contrat (§13).
- **Tests** : export de 50 000 messages factices, découpage, paquet altéré
  refusé, import idempotent, message reçu pendant l'import non écrasé.
- **Risques** : mémoire sur téléphone modeste (export en flux, pas en bloc).

### Étape 7 : synchronisation d'état, 6 points

- **Migration `0066_etat_synchronise`** (§9.2).
- **Routes** :

  | Méthode et chemin | Corps | Réponses |
  |---|---|---|
  | `POST /sync/state/mutations` | `{mutations: [{client_mutation_id, key_epoch, ciphertext}] ≤ 200}` | `200 {ids}` ; `409 stale_key_epoch` |
  | `GET /sync/state/mutations?after=` | — | `200 {items, key_epoch, snapshot?}` |
  | `PUT /sync/state/snapshot` | `{key_epoch, media_asset_id, up_to_mutation_id}` | `200` ; `403` pas le principal |

  Évènements durables `conversation:settings`, `group:settings`,
  `conversation:read`, `group:read` et `state:mutations`.
- **Dart** : `lib/core/devices/state_sync/state_sync_service.dart`, branché sur
  `starred_messages` et la suppression « pour moi ».
- **Tests** : étoile posée sur le desktop et vue sur le téléphone ; rotation de
  `K_state` au retrait.
- **Risques** : conflits. Règle : la dernière écriture gagne, par horodatage du
  client, puis par `id` serveur.

### Étape 8 : version minimale et nettoyage, 2 points

- `426` pour un protocole inférieur à 3 (§10.3). `GROUP_CRYPTO_MIN = 3`.
- Retrait du relais `legacy-relay` et `sender-key-relay`, du synthétiseur de
  liste pour les comptes sans liste, et de la lecture `v1` dans les envois.
- Migration `0067_nettoyage_v1` facultative : NULL dans les colonnes
  `direct_messages.ciphertext` et `envelope` des messages `v1` remis depuis plus
  de 90 jours.

---

## 13. Contrat d'interface : `DesktopLinkingService`

Fichier : `mobile/lib/core/devices/linking/desktop_linking_service.dart`.
Fournisseur Riverpod : `desktopLinkingServiceProvider`. Une implémentation
factice scriptée (`FakeDesktopLinkingService`, dans le même dossier) permet à
l'interface d'avancer sans serveur.

### 13.1 Côté desktop

```dart
abstract interface class DesktopLinkingService {
  /// État courant, rejoué à chaque nouvel abonné (dernier état connu).
  Stream<DesktopLinkState> get states;
  DesktopLinkState get current;

  /// Évènements ponctuels (toasts, journaux), non rejoués.
  Stream<DesktopLinkEvent> get events;

  /// Au démarrage de l'application : appareil déjà associé ?
  /// -> LinkReady, sinon LinkIdle. Ne lève pas.
  Future<void> restore();

  /// LinkIdle | LinkFailed | LinkExpired | LinkUnlinked -> LinkCreatingCode -> LinkShowingCode.
  Future<void> start();

  /// Force un nouveau QR (nouvel identifiant d'association).
  Future<void> refreshCode();

  /// Abandonne l'association en cours (DELETE). -> LinkIdle.
  Future<void> cancel();

  /// Déconnecte CET ordinateur (POST /devices/linked/me/logout), efface
  /// clés et base locale. -> LinkUnlinked(UnlinkReason.byUser).
  Future<void> unlink();

  /// L'appareil associé, null sinon.
  LinkedDeviceInfo? get device;
}

sealed class DesktopLinkState {}
final class LinkIdle extends DesktopLinkState {}
final class LinkCreatingCode extends DesktopLinkState {}
final class LinkShowingCode extends DesktopLinkState {
  final String qrPayload;        // « pokou://link?v=1&id=…&k=…&s=… », à rendre tel quel
  final DateTime expiresAt;      // rotation automatique à l'échéance
  final int rotation;            // 1..maxRotations
  final int maxRotations;        // 5 : au-delà -> LinkExpired
}
final class LinkScanned extends DesktopLinkState {}          // lu par le téléphone, attente d'approbation
final class LinkProvisioning extends DesktopLinkState {}     // approuvé : clés, jetons, pré-clés
final class LinkSyncingHistory extends DesktopLinkState {
  final int receivedChunks;
  final int? totalChunks;        // null tant que le téléphone n'a pas annoncé le total
  final int importedMessages;
  final bool canUseApp;          // vrai : l'interface peut s'ouvrir pendant l'import
}
final class LinkReady extends DesktopLinkState {
  final LinkedDeviceInfo device;
  final bool historyComplete;
}
final class LinkExpired extends DesktopLinkState {}          // rotations épuisées : bouton « Recharger »
final class LinkFailed extends DesktopLinkState {
  final LinkFailure reason;
  final bool retryable;
}
final class LinkUnlinked extends DesktopLinkState {
  final UnlinkReason reason;
}

enum LinkFailure {
  network, rejectedOnPhone, tooManyDevices, phoneTooOld,
  linkingDisabled, protocolError, keystoreUnavailable, serverRefused,
}
enum UnlinkReason { byUser, revokedFromPhone, inactive, primaryChanged, sessionRevoked }

sealed class DesktopLinkEvent {}
final class LinkCodeRotated extends DesktopLinkEvent {}
final class PrimaryOfflineNotice extends DesktopLinkEvent {}   // relais indisponible (§4.8)
final class HistoryChunkFailed extends DesktopLinkEvent { final int seq; }

class LinkedDeviceInfo {
  final int userId;
  final int deviceIndex;
  final String displayName;      // nom du compte
  final String platform;         // macos | windows | linux
  final DateTime linkedAt;
}
```

Transitions autorisées :

| De | Vers | Déclencheur |
|---|---|---|
| Idle, Failed, Expired, Unlinked | CreatingCode | `start()` |
| CreatingCode | ShowingCode, Failed | réponse du serveur |
| ShowingCode | ShowingCode (rotation suivante), Scanned, Expired | échéance, `claim`, rotations épuisées |
| Scanned | Provisioning, Failed(rejectedOnPhone), Expired | approbation, refus, délai |
| Provisioning | SyncingHistory, Failed | `complete` |
| SyncingHistory | Ready | dernier paquet importé (ou aucun annoncé après 2 min : `historyComplete = false`) |
| Ready | Unlinked | `unlink()`, `401` révoqué, inactivité |
| tout état en cours | Idle | `cancel()` |

Règles pour l'interface :
- rendre `qrPayload` sans le modifier ;
- ne jamais proposer de connexion par numéro sur desktop ;
- `LinkUnlinked` ramène à l'écran QR avec un message selon `reason` ;
- `phoneTooOld` invite à mettre à jour l'application du téléphone.

### 13.2 Côté téléphone (entrée « Appareils connectés »)

```dart
abstract interface class LinkedDevicesService {
  Stream<List<LinkedDevice>> watch();                  // GET /devices/linked, rafraîchi par évènements
  Future<PhoneLinkRequest> beginLink(String qrRaw);    // analyse + claim ; lève LinkScanException
  Future<void> approve(PhoneLinkRequest request);      // déverrouillage local exigé avant l'appel
  Future<void> reject(PhoneLinkRequest request);
  Future<void> revoke(int deviceIndex);                // liste re-signée + POST …/revoke
  bool get canLink;                                    // principal, et association activée
}

class PhoneLinkRequest {
  final String linkId;
  final String platform;        // macos | windows | linux
  final String? ipCountry;
  final String appVersion;
  final DateTime expiresAt;
}

class LinkedDevice {
  final int deviceIndex;
  final String role;            // primary | companion
  final String platform;
  final String? label;
  final DateTime linkedAt;
  final DateTime? lastSeenAt;
  final bool current;
}

enum LinkScanError { invalidCode, expired, alreadyUsed, tooManyDevices, notPrimary, network }
```

---

## 14. Questions ouvertes pour le propriétaire

> **Décisions du propriétaire (25 décembre 2026).** Les 16 recommandations
> ci-dessous sont validées telles quelles. Pour la question 8, la décision est
> de **remplacer** les Sender Keys de `libsignal_protocol_dart` par une
> construction sur `package:cryptography` (Apache-2.0), en chantier séparé
> lancé tout de suite, sans attendre l'étape 3. Le lancement des étapes 0 et 1
> attend la relecture de ce document par le propriétaire.
>
> **Mise à jour (question 8).** Remplacement fait : construction `gsk2`, format
> 1.42 relu et écrit en salle blanche, dépendance retirée. Une clé par appareil
> est prévue dans le format (champ `device`). Voir `docs/e2ee-group-messages.md`.

1. **Déconnecter les compagnons si le téléphone est inactif depuis 14 jours ?**
   Recommandation : **oui**. Seul le téléphone re-signe la liste et la garde
   fraîche (30 jours), et c'est la règle de WhatsApp. Sans elle, un téléphone
   perdu et jamais remplacé laisserait des desktops actifs indéfiniment.
2. **Accepter que le numéro de sécurité change une fois à la migration (v2 sur
   l'ASK) ?** Recommandation : **oui**, avec une phrase neutre et sans alerte
   rouge. L'alternative (garder le code sur la clé X25519) laisserait l'ASK sans
   vérification possible par l'utilisateur.
3. **Historique à l'association : 90 jours, 50 000 messages, sans les octets des
   médias ?** Recommandation : **oui**. Les médias se téléchargent à la demande.
   « Charger plus ancien » viendra plus tard.
4. **Vue unique sur desktop ?** Recommandation : **non**. Téléphone seulement,
   comme WhatsApp : une capture d'écran se fait trop facilement sur un ordinateur.
5. **Prévenir les contacts quand on associe un ordinateur ?** Recommandation :
   **pas de message dans la conversation**. Le nombre d'appareils reste visible
   dans l'écran de chiffrement du contact. Un message à chaque association
   apprendrait à ignorer les messages de sécurité.
6. **Libellé d'appareil en clair côté serveur ?** Recommandation : **plateforme
   seulement** (« Mac », « PC Windows », « Linux »). Un nom choisi par
   l'utilisateur, souvent personnel, passerait par l'état chiffré (§9.2).
7. **Calendrier de la version minimale ?** Recommandation : association ouverte
   quand au moins 90 % des comptes actifs sont en 1.43, puis `426` trois mois
   après la sortie de 1.43.
8. **Licence de `libsignal_protocol_dart` (GPL-3.0)**, en contradiction avec
   `e2ee_primitives.dart:15-19` ? Le multi-appareil en étend l'usage (étape 3).
   Recommandation : **trancher avec un juriste avant l'étape 3**. Soit on
   assume les obligations de la GPL, soit on remplace les Sender Keys par une
   construction maison sur `package:cryptography`, d'environ 8 points.
9. **Sécurité post-compromission** : l'absence de cliquet Diffie-Hellman pèse
   plus lourd avec des desktops. Recommandation : **renouvellement périodique
   des sessions** (7 jours ou 1000 messages) dès l'étape 0, et un vrai double
   ratchet en chantier séparé.
10. **Linux sans coffre (Secret Service absent) ?** Recommandation : **refuser
    l'association** avec une explication, plutôt que de ranger les clés dans un
    fichier.
11. **Tablettes Android ou iOS comme compagnons ?** Recommandation : **plus
    tard**. Le protocole le permet sans changement, mais le parcours
    d'inscription mobile suppose aujourd'hui un téléphone principal.
12. **Statuts : une enveloppe par appareil, ou une « clé de statut de compte »
    partagée par les appareils ?** Recommandation : **par appareil**. C'est
    cohérent avec le reste, et on évite de distribuer une clé privée partagée,
    qu'il faudrait faire tourner à chaque retrait.
13. **Une connexion SMS sur un nouveau téléphone révoque-t-elle les desktops ?**
    Recommandation : **oui, toujours**. Leur certification venait de l'ancienne
    ASK.
14. **Client web dans un navigateur ?** Recommandation : **non pour l'instant**.
    Les clés y seraient en stockage navigateur, plus exposé que le coffre d'un OS.
15. **Notifications desktop quand l'application est fermée ?** Recommandation :
    **plus tard** (APNs pour macOS, rien de standard pour Windows et Linux).
    D'ici là, l'application reste dans la barre système et reçoit par WebSocket.
16. **Durée de conservation des enveloppes côté serveur ?** Recommandation :
    **7 jours après l'accusé de l'appareil, 30 jours au plus**. C'est aligné
    sur `sync_events` et suffisant pour les re-livraisons.
