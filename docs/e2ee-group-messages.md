# Chiffrement des messages de groupe

## 1. Vue d'ensemble

Les messages de groupe sont chiffrés sur le téléphone avec des **clés
d'expéditeur** : chaque membre tient, pour chaque groupe et chaque époque, une
chaîne de clés symétriques qu'il remet une fois aux autres membres par la
session à deux, puis il chiffre chaque message une seule fois pour tout le
groupe et le signe. Le serveur ne reçoit que le chiffré, son époque et les
métadonnées nécessaires au routage. Textes, citations, légendes, clés de média
et payloads sont inclus dans le chiffré. Les octets de pièces jointes et leurs
clés sont protégés par `MediaCipher`. La clé d'un appel de groupe passe par le
même chemin (`sealWithMySenderKey`).

Deux formats coexistent pendant la transition :

| Format | Premier octet | Écrit par | Lu par |
|---|---|---|---|
| **`gsk2`** (§3) | `0x02` | versions récentes, si tous les membres l'annoncent | versions récentes |
| **format 1.42** (§4) | `0x33` | 1.42, et versions récentes tant qu'un membre ne lit pas `gsk2` | toutes les versions |

Le code : `mobile/lib/core/crypto/gsk2.dart` (construction),
`legacy_sender_key.dart` (format 1.42), `group_sender_keys.dart` (stockage,
distribution, choix du format à la lecture),
`features/groups/data/group_repository.dart` (choix du format à l'émission,
distribution par les sessions à deux).

**Licence.** Jusqu'à la 1.42, les groupes utilisaient `libsignal_protocol_dart`,
sous GPL-3.0, incompatible avec une application fermée publiée sur l'App Store
et le Play Store. Elle est retirée : tout repose sur `package:cryptography`
(Apache-2.0). `test/core/crypto/no_gpl_crypto_test.dart` échoue si une
bibliothèque Signal sous GPL revient dans `pubspec.yaml`, dans `pubspec.lock`
ou dans un import de `lib/` ou de `test/`.

## 2. Époques et distribution

À chaque ajout ou retrait réel d'un membre, le serveur incrémente
`groups.crypto_epoch`. Les clés d'expéditeur sont séparées par groupe, époque et
expéditeur : un changement de membres est une **rotation**, car chacun crée
une clé neuve pour la nouvelle époque et ne la remet qu'aux membres actuels.
Les anciennes distributions ne sont jamais remises aux nouveaux membres ; un
message ou une distribution avec une époque périmée est refusé.

Avant un envoi, le client crée (ou relit) sa distribution pour l'époque, puis
la scelle séparément pour chaque membre qui ne l'a pas, au moyen des sessions
E2EE à deux. La liste vient du serveur (`/sender-key-distributions/status`),
complétée par la liste locale « à resservir » (§5.3). Le serveur vérifie que
chaque destinataire est un membre actuel.

La distribution est une charge JSON, scellée par la session à deux :

```json
{
  "format": "pokou-group-sender-key-v1",
  "group_id": 41, "epoch": 3, "sender_id": 8,
  "distribution": "<base64 : distribution au format 1.42, §4.2>",
  "gsk2": "<base64 : distribution gsk2, §3.4>"
}
```

Une 1.42 contrôle `format`, `group_id`, `epoch`, `sender_id` et `distribution`,
et ignore les autres champs : elle installe la clé 1.42. Une version récente
installe les deux. Une clé déjà connue (même identifiant) n'est pas
réinstallée, car elle repartirait de zéro. Jusqu'à 8 clés par expéditeur et par
époque cohabitent (réinstallations, et demain appareils).

## 3. `gsk2` : spécification

`gsk2` est une construction maison, conçue d'après le **principe** publié des
Sender Keys de Signal (une chaîne de clés symétriques par expéditeur et par
groupe, une signature de l'expéditeur sur chaque message). Elle n'est la
reprise d'aucune implémentation existante. Notations : `||` concaténation,
entiers en gros-boutiste, `HMAC` = HMAC-SHA256, `HKDF` = HKDF-SHA256
(RFC 5869).

### 3.1 État d'une chaîne

| Champ | Taille | Rôle |
|---|---|---|
| `device` | u16 | index d'appareil de l'expéditeur (0 = principal, voir §7) |
| `key_id` | u32 | identifiant aléatoire de la chaîne |
| `i` | u32 | index du prochain message |
| `CK(i)` | 32 octets | clé de chaîne courante |
| `SPK` | 32 octets | clé publique Ed25519 de signature, propre à cette chaîne |
| `SSK` | 32 octets | graine Ed25519 privée (chez l'expéditeur seulement) |
| `skipped` | ≤ 2000 × (u32, 32 octets) | graines de messages sautés (chez le destinataire) |

À la création : `CK(0)`, `SSK` et `key_id` sont tirés de `Random.secure()`,
`i = 0`.

### 3.2 Dérivation

```
MS(i)    = HMAC(key = CK(i), data = 0x01)             graine du message i
CK(i+1)  = HMAC(key = CK(i), data = 0x02)             chaîne suivante
AD(i)    = "pokou-gsk2" || 0x02 || group_id u64 || epoch u64 || sender_id u64
           || device u16 || key_id u32 || i u32       (51 octets)
MK(i)    = HKDF(IKM = MS(i), salt = vide, info = "pokou-gsk2/message-key" || AD(i), L = 32)
```

Les deux constantes 0x01 et 0x02 rendent la clé de message et la chaîne
suivante indépendantes. HMAC n'étant pas inversible, effacer `CK(i)` après
usage rend les messages passés illisibles (confidentialité persistante). Lier
`AD` à la dérivation de `MK` garantit qu'une même chaîne réutilisée par erreur
dans un autre contexte donnerait des clés différentes.

### 3.3 Message

```
offset  taille   champ
0       1        version = 0x02
1       2        device
3       4        key_id
7       4        i
11      12       nonce (aléatoire)
23      n + 16   AES-256-GCM(MK(i), nonce, clair, aad = AD(i)) : chiffré || tag
23+n+16 64       Ed25519(SSK, "pokou-gsk2/signature" || AD(i) || octets[0 .. 23+n+16))
```

Le clair est le corps UTF-8 du message (le JSON `{content, payload, reply_to,
media_key}`). Le message voyage en base64 dans `ciphertext`, avec
`encryption: "sender-key-v1"` (le serveur ne voit pas la différence, §6).

Pourquoi un nonce **aléatoire** alors que `MK(i)` ne sert qu'une fois : si le
coffre du téléphone est restauré à un état antérieur (sauvegarde), un même
index peut resservir. Avec un nonce dérivé, ce serait une réutilisation de
nonce GCM, qui casse la confidentialité et l'authenticité. Avec un nonce
aléatoire, le seul effet est un message refusé comme rejeu chez les autres.
L'expéditeur enregistre de toute façon la chaîne avancée **avant** de laisser
sortir le chiffré.

### 3.4 Distribution

```
version 0x02 (1) || device u16 || key_id u32 || i u32 || CK(i) (32) || SPK (32)   = 75 octets
```

Elle ne contient jamais `SSK` ni les clés sautées. Elle n'est pas signée : elle
voyage dans la session à deux, qui authentifie l'expéditeur, et son contexte
(groupe, époque, expéditeur) est contrôlé dans la charge JSON du §2.

### 3.5 Réception

1. Lire l'en-tête ; trouver la chaîne `(device, key_id)` de cet expéditeur pour
   ce groupe et cette époque. Aucune : `MissingGroupSenderKey` (le message
   passera par la re-livraison).
2. Vérifier la signature avec `SPK`, sur `AD` reconstruit localement. Échec :
   refus. Un message forgé ne fait donc avancer aucune chaîne.
3. Index `t` du message, `n` index attendu :
   - `t < n` : la graine doit être dans `skipped` ; elle en est retirée. Sinon :
     **rejeu**, refusé ;
   - `t - n > 2000` : refusé (une borne évite de faire calculer des millions de
     clés) ;
   - sinon : les graines `n .. t-1` sont gardées dans `skipped`, plafonné à
     2000 (les plus petits index partent en premier), et la chaîne repart à
     `CK(t+1)`.
4. Déchiffrer en AES-GCM avec `AD`. Échec : refus.
5. L'état avancé n'est enregistré qu'après le succès de 4.

### 3.6 Vecteurs de test

Calculés par une implémentation de référence indépendante (Python, `hmac`,
`hashlib` et `cryptography` de PyCA, écrite d'après cette seule page) et
retrouvés à l'identique par `gsk2.dart` (`test/core/crypto/gsk2_test.dart`).

```
CK(0)     = 000102…1f
SSK       = 202122…3f
SPK       = 29acbae141bccaf0b22e1a94d34d0bc7361e526d0bfe12c89794bc9322966dd7
contexte  = groupe 23, époque 4, expéditeur 8, device 0, key_id 0x01020304
distribution = 0200000102030400000000 000102…1f 29acbae1…966dd7
AD(0)     = 706f6b6f752d67736b32 02 0000000000000017 0000000000000004
            0000000000000008 0000 01020304 00000000
MK(0)     = fd5018204d3e5fb9d5efa673af612c802e559097d71d77a5e68afe07d81c01d8
message 0 : nonce a0a1…ab, clair "Bonjour le groupe"
          = 0200000102030400000000a0a1a2a3a4a5a6a7a8a9aaab19e0aaf2d46b01c5…f12103
message 1 : nonce b0b1…bb, clair "Deuxième message"
CK(2)     = 26fc86b9b1303ea2e66f53ed0f1de753407e5428caf5e440e6b51c48d4bd4949
```

Les valeurs complètes sont dans le test.

### 3.7 Stockage local

Dans le coffre système (Keychain, Keystore), en JSON versionné (`"v": 2`) :

- `e2ee_group_own_v2_<g>_<e>_<s>` : ma chaîne `gsk2` et ma chaîne 1.42 ;
- `e2ee_group_distribution_v2_<g>_<e>_<s>` : ma distribution, créée en même
  temps que la chaîne ; une chaîne sans distribution est remplacée ;
- `e2ee_group_keys_v2_<g>_<e>_<s>` : les chaînes reçues de `s` ;
- `e2ee_group_refresh_v2_<g>_<e>_<s>` : les membres déjà servis avec ma clé
  actuelle (§5.3) ;
- `signal_group_distribution_opened_v2_…` : enveloppes déjà ouvertes (nom
  conservé depuis la 1.42).

Tous ces préfixes sont effacés à la déconnexion
(`E2EEStore.accountKeyPrefixes`). Le cache de messages déchiffrés est la base
SQLCipher de l'application : une clé de message ne sert qu'une fois, et le
cache permet de relire sans réutiliser la clé.

### 3.8 Modèle de menace

Ce que `gsk2` garantit :

- **le serveur ne lit pas** : il ne voit ni les clés de chaîne (scellées par
  les sessions à deux) ni les clairs ;
- **authenticité de l'expéditeur au sein du groupe** : seul le détenteur de
  `SSK` produit des messages acceptés sous sa clé. Un autre membre, qui connaît
  pourtant `CK`, ne peut pas se faire passer pour lui ; c'est le rôle de la
  signature, que l'AEAD seul ne donnerait pas ;
- **intégrité et contexte** : un message modifié, déplacé vers un autre
  groupe, une autre époque, un autre expéditeur ou un autre index est refusé
  (signature et `AD`) ;
- **pas de rejeu** : un index déjà consommé est refusé ;
- **confidentialité persistante** au fil de la chaîne : voler l'état d'un
  téléphone ne donne pas les messages déjà ouverts (leurs graines sont
  effacées), sauf ceux encore dans `skipped` ;
- **rotation à chaque changement de membres** : un membre retiré n'a pas la
  clé de l'époque suivante, un nouveau membre n'a pas celle des époques
  précédentes.

Ce qu'elle ne garantit pas :

- **pas de sécurité post-compromission** : qui vole `CK(i)` lit tous les
  messages suivants de cette chaîne jusqu'au prochain changement d'époque.
  C'est aussi le cas des Sender Keys de Signal ;
- **pas de déniabilité** : la signature engage l'expéditeur ;
- **un membre malveillant** peut transmettre les clés ou les clairs : aucune
  cryptographie n'y peut rien ;
- **métadonnées** : le serveur voit qui écrit à quel groupe, quand, la taille
  et l'époque ;
- **pas d'audit externe** : la construction est simple et s'appuie sur des
  primitives standard, mais elle n'a pas été relue par un tiers.

## 4. Le format 1.42, sans la bibliothèque

### 4.1 Le choix : réimplémentation en salle blanche (option a)

Deux options étaient sur la table pour continuer à lire (et écrire) le format
des applis 1.42 :

- **(a)** une lecture ré-implémentée en salle blanche d'après la description
  publique du format Sender Key ;
- **(b)** garder la bibliothèque GPL pour la seule lecture pendant une période
  courte, puis la retirer à la version minimale suivante.

**Choix : (a).** Raisons :

1. La transition n'exige pas seulement de **lire** le format 1.42 : tant qu'un
   membre n'a pas mis à jour, une version récente doit aussi **l'écrire**
   (sinon ce membre ne lit plus rien). Avec (b), l'appli publiée resterait
   liée à la GPL pour l'écriture aussi, pendant toute la transition, ce qui est
   précisément ce qu'il faut éviter.
2. (b) ne règle pas le problème de licence : une seule version publiée qui
   contient du code GPL suffit. (a) retire la dépendance **dès cette version**.
3. Le format est petit et entièrement décrit publiquement (§4.2) : deux messages
   protobuf, HMAC, HKDF, AES-CBC et une signature XEdDSA. La vérification se
   ramène à Ed25519 après une conversion de clé.
4. La conformité a été vérifiée **en boîte noire** contre les octets d'une
   vraie 1.42 (§4.5), dans les deux sens.

Méthode de salle blanche : le code a été écrit d'après la description publique
du protocole. Le code source de `libsignal_protocol_dart` n'a été ni lu ni
recopié. Pendant le développement, la bibliothèque n'a été utilisée que par
son API publique, dans un test jetable, pour produire des octets de référence
et vérifier que nos octets s'ouvraient chez elle. Ce test a été supprimé avec
la dépendance, et ses sorties sont figées comme vecteurs.

### 4.2 Le format

```
distribution = 0x33 || protobuf { 1: id (varint), 2: iteration (varint),
                                  3: chainKey (32 octets), 4: 0x05 || clé publique Curve25519 (33 octets) }
message      = 0x33 || protobuf { 1: id, 2: iteration, 3: chiffré } || signature (64 octets)
graine       = HMAC(CK, 0x01) ; chaîne suivante = HMAC(CK, 0x02)
iv || clé    = HKDF(graine, salt = vide, info = "WhisperGroup", L = 48) : 16 + 32 octets
chiffré      = AES-256-CBC + PKCS#7 de
               {"format":"pokou-group-message-v1","group_id":…,"epoch":…,"sender_id":…,"body":…}
signature    = XEdDSA de la clé de signature sur 0x33 || protobuf
```

L'enveloppe JSON intérieure (le contexte répété) est propre à Pokou : ce format
n'a pas de données associées. Le saut en avant est borné à 2000, comme `gsk2`.

### 4.3 Signatures sans arithmétique de courbe maison

- **Vérifier une signature 1.42** : la clé publique Montgomery `u` est
  convertie en point d'Edwards, `y = (u − 1) / (u + 1) mod p` (calcul sur
  `BigInt`). Le bit de poids fort du dernier octet de la signature porte le
  signe du point (les deux valeurs se rencontrent dans les vecteurs) ; il est
  reporté sur la clé et effacé dans la signature, puis la signature est
  vérifiée en **Ed25519 standard** (`package:cryptography`).
- **Écrire au format 1.42** : la nouvelle appli tire une clé **Ed25519
  ordinaire** dont le point public a son bit de signe à 0 (une chance sur deux,
  on retire sinon), et publie sa forme Montgomery, `u = (1 + y) / (1 − y)`. Une
  1.42 reconvertit `u` en ce même point et vérifie donc nos signatures Ed25519
  standard. Aucune multiplication scalaire n'est écrite à la main.

### 4.4 Reprise de l'état laissé par la 1.42

Au premier accès à un expéditeur, les clés qu'une 1.42 avait reçues
(`signal_sender_key_v1_<base64url("pokou-group-<g>-epoch-<e>::<s>::1")>`,
`SenderKeyRecordStructure` sérialisé : `{1: state*}`, state = `{1: id,
2: {1: iteration, 2: seed}, 3: {1: public, 2: private}, 4: {1: iteration,
2: seed}*}`) sont relues, converties, **puis effacées** : garder deux copies
d'une chaîne, c'est garder de quoi relire des messages déjà ouverts. Seules les
parties publiques sont reprises.

Ma propre chaîne 1.42 (sa clé privée Curve25519) n'est **pas** reprise : signer
avec elle exigerait XEdDSA complet. À la mise à jour, une nouvelle clé est
créée pour l'époque en cours (format 1.42 et `gsk2` ensemble) et resservie à
tous les membres (§5.3) ; l'ancien état est effacé.

### 4.5 Vérification contre la 1.42

`test/core/crypto/legacy_sender_key_test.dart` et
`test/core/crypto/group_sender_keys_test.dart` contiennent des octets produits
par `libsignal_protocol_dart` 0.8.2 (distribution, messages, enregistrements du
coffre, les deux conventions du bit de signe) et des octets produits par notre
écriture avec un aléa figé, que la 0.8.2 a ouverts au moment du développement.
Tant que ces tests passent, la lecture et l'écriture restent compatibles avec
les 1.42.

## 5. Transition

### 5.1 La capacité `group-sender-key-v2`

Les versions récentes l'ajoutent à `capabilities`, publié avec le trousseau
(`PUT /e2ee/bundle`, comme `media-v1`, `call-v1` ou `status-key-v1`). Elle se
lit par `GET /e2ee/capabilities/{user}` (`E2EEService.peerCrypto`).

### 5.2 Règle d'émission

`GroupRepository.formatFor` : un expéditeur écrit en `gsk2` si **chaque autre
membre** qui annonce `group-sender-key-v1` annonce aussi `group-sender-key-v2`.
Sinon, il écrit au format 1.42.

- Un membre sans aucune capacité de groupe (version antérieure aux groupes
  chiffrés, pas de trousseau) ne lit aucun des deux formats ; il ne retient pas
  le groupe dans l'ancien format.
- Une capacité **inconnue** (réseau, erreur 5xx) vaut « 1.42 » : dans le doute,
  on écrit ce que tout le monde lit.
- Une fois tous les membres d'une époque vus en `v2`, le résultat est gardé en
  mémoire pour cette époque : une époque ne change pas de membres.
- Le passage peut se faire au milieu d'une époque : toute distribution émise
  par une version récente contient déjà les deux clés (§2).

La lecture ne dépend d'aucune règle : le format se lit au premier octet.

### 5.3 Resservir sa clé après la mise à jour

Le serveur compte comme « servi » un membre qui a reçu une distribution de
moi pour l'époque, sans savoir de quelle clé il s'agit. Or, après la mise à
jour, ma clé change (§4.4). À la création d'une clé, la liste locale des
membres servis avec **cette** clé repart vide ; chaque envoi scelle la
distribution pour les membres « manquants » selon le serveur **et** pour ceux
qui ne sont pas encore dans cette liste. La même règle couvre une
réinstallation. Dans une époque neuve, les deux listes coïncident : aucun envoi
de plus.

### 5.4 Calendrier de retrait

- **Cette version** : `libsignal_protocol_dart` est retirée de `pubspec.yaml`
  et de `pubspec.lock`. Elle lit et écrit les deux formats et annonce
  `group-sender-key-v2`.
- **Version minimale excluant la 1.42** (même mécanisme que
  `GROUP_CRYPTO_MIN`, voir `docs/multi-appareil.md` §10.3) : plus aucun
  membre ne lit le seul format 1.42. On retire alors l'écriture 1.42
  (`GroupKeyFormat.legacy`, le champ `distribution` de la charge, la clé 1.42
  de `_OwnState`) et la règle du §5.2.
- **Une époque plus tard dans chaque groupe**, ou 30 jours après : plus aucun
  message 1.42 ne peut arriver. On retire la lecture
  (`legacy_sender_key.dart`) et la reprise du coffre (§4.4). Ce retrait est du
  ménage, pas une obligation de licence : ce code est original.

## 6. Serveur

Rien ne change. Le serveur ne contrôle que l'étiquette `encryption ==
"sender-key-v1"`, la présence et la taille du chiffré (1 Mo au plus), l'époque
courante et l'appartenance (`backend/app/api/v1/messaging/groups.py`, routes
`POST /messages`, `PATCH /messages/{id}`, `POST /sender-key-distributions`).
Les clés d'appel de groupe ne contrôlent que l'étiquette et l'identifiant du
groupe (`backend/app/api/v1/calls/calls.py`). Il ne décode jamais le chiffré :
les tests serveur envoient d'ailleurs des chaînes arbitraires. `gsk2` garde la
même étiquette, pour ne pas lier le déploiement de l'appli à celui du serveur.

## 7. Multi-appareil

`gsk2` porte l'index d'appareil (`device`) dans l'en-tête, les données
associées et la distribution : « une clé d'expéditeur par appareil »
(`docs/multi-appareil.md` §5) ne demande aucun changement de format. Le
récepteur choisit la chaîne par `(expéditeur, device, key_id)`.
`GroupSenderKeys(deviceIndex: …)` fixe l'index de l'appareil local (0 =
principal aujourd'hui). Le relais par le principal des distributions reçues
d'une 1.42 (§5 du même document) disparaît si la version minimale exclut la
1.42 avant l'étape 3.

## 8. Ce qui reste refusé

Un message illisible reste opaque et aucun chemin de repli en clair n'existe :
il passe par la re-livraison (`e2ee_retry_service.dart`), qui renvoie le corps
en clair par la session à deux, quel que soit le format d'origine.
L'historique de groupe enregistré avant la migration E2EE a été expurgé, car il
ne pouvait pas être converti en chiffrement de bout en bout.

Les sondages, positions partagées et cartes de contact de groupe sont refusés
pour l'instant : leur modèle actuel stocke des données lisibles par le serveur.
Ils ne sont pas envoyés en clair ; ils seront activés lorsqu'ils disposeront
d'un format E2EE.
