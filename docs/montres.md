# Pokou sur les montres connectées (Wear OS et Apple Watch)

La montre est un **compagnon du téléphone**, comme WhatsApp sur montre. Ce
document décrit le choix d'architecture, le protocole montre-téléphone, ce que
fait chaque montre, les limites, et ce qu'il reste à faire pour publier.

---

## 1. Le choix : un compagnon sans clés

Le chiffrement de bout en bout de Pokou n'accepte aujourd'hui **qu'un appareil
par compte** (`backend/app/models/auth.py`, `DeviceKeyBundle` ; voir
`docs/multi-appareil.md`). Donner des clés à la montre supposerait le
multi-appareil complet (liste d'appareils signée, chiffrement en éventail,
etc.). La montre n'a donc :

- **aucune clé** et ne publie aucun trousseau ;
- **aucun accès à l'API** : elle ne se connecte jamais avec le compte ;
- **rien qui passe en clair par le serveur**.

Le téléphone lui envoie les données **déjà déchiffrées**, par la liaison
sécurisée montre-téléphone du système :

| | Wear OS | Apple Watch |
|---|---|---|
| Liaison | Data Layer de Google Play services (`DataClient`, `MessageClient`, `CapabilityClient`) — chiffrée et authentifiée entre appareils appairés | WatchConnectivity (`WCSession`) — chiffrée par le système entre l'iPhone et sa montre |
| Téléphone → montre | élément `/pokou/snapshot` (gardé et resynchronisé par la Data Layer) | `updateApplicationContext` (le dernier est livré au réveil) + `sendMessage` si la montre est active |
| Montre → téléphone | message `/pokou/action` vers le nœud qui annonce `pokou_phone` | `sendMessage` si l'iPhone est joignable, sinon `transferUserInfo` (file du système) |
| Purge | suppression de l'élément `/pokou/*` + message `/pokou/purge` | contexte `{purge}` + `transferUserInfo` + message |

La montre renvoie au téléphone ses **actions** (répondre, réagir, marquer
comme lu, décrocher ou refuser un appel). **C'est le téléphone qui chiffre et
envoie**, par les dépôts habituels (`MessagingRepository`, `GroupRepository`),
exactement comme si l'utilisateur agissait dans l'application.

### Pourquoi une application native sur Wear OS (et pas Flutter)

L'application Wear OS est en **Kotlin + Compose for Wear OS** (`watch/wear/`) :

- Flutter n'a pas de support officiel de Wear OS : ni défilement par la
  couronne, ni composants adaptés aux écrans ronds, ni mode ambiant ;
- il n'existe pas de greffon Data Layer maintenu ; il aurait fallu écrire le
  même code Kotlin, plus un pont ;
- une APK Flutter pèse ~10 fois plus (moteur + Dart) et démarre plus
  lentement sur une montre ; l'APK native fait ~2 Mo ;
- la montre n'a besoin d'aucun code partagé avec le téléphone : ni
  chiffrement, ni API, ni Riverpod. Le seul contrat commun est le JSON du §2.

Sur Apple Watch, la cible est **SwiftUI** (application watchOS moderne en une
seule cible), pour les mêmes raisons.

---

## 2. Le protocole

Défini dans `mobile/lib/core/watch/watch_protocol.dart` (version 1).

### Instantané (téléphone → montre)

Un document JSON complet, **remplacé** à chaque changement (jamais de patch :
un envoi perdu se répare au suivant) :

```json
{
  "v": 1, "at": 1735200000000, "preview": true,
  "replies": ["J'arrive", "Oui", "Non"],
  "chats": [{"k": "contact:12", "n": "Awa", "i": "AW", "g": false,
             "t": "À ce soir", "s": null, "me": false, "ts": 1735…, "u": 2, "m": false}],
  "threads": {"contact:12": [{"id": "…", "me": false, "s": "Awa",
                              "t": "À ce soir", "ts": 1735…}]},
  "call": {"id": "room", "n": "Awa", "video": false, "gn": null}
}
```

Bornes (vérifiées par `test/core/watch/watch_bridge_test.dart`) :

- 20 discussions au plus, groupes compris (les communautés sont exclues : on
  n'y écrit pas directement) ;
- 30 messages par discussion **ouverte sur la montre**, 3 discussions ouvertes
  au plus ;
- un message ≤ 300 caractères, un aperçu ≤ 120, un nom ≤ 48 ;
- 8 réponses rapides de 60 caractères au plus ;
- **60 000 octets** encodés au plus (Data Layer : 100 Ko par élément ;
  WatchConnectivity : ~64 Ko par message). Au-delà, on retire d'abord les plus
  vieux messages, puis des discussions ouvertes, puis des lignes de la liste.

Les médias ne sont **jamais téléchargés** : ils s'affichent en libellé
(« 📷 Photo », « 🎤 Message vocal », « 📄 Document »…, mêmes libellés que les
notifications). Un message qui n'a pas pu être déchiffré s'affiche
« 🔒 Message à ouvrir sur le téléphone » ; une vue unique, « 👁 Vue unique ».

**Aperçu coupé** (Réglages › Montre) : ni aperçu ni message ne partent ;
seulement les noms, les initiales, les heures et les non-lus. Le téléphone ne
lit même pas les messages pour la montre. Répondre reste possible.

### Actions (montre → téléphone)

```json
{"a": "hello"}                                 // appli montre ouverte : instantané frais
{"a": "open",  "k": "contact:12"}              // ses messages entrent dans l'instantané
{"a": "close", "k": "contact:12"}
{"a": "reply", "k": "group:7", "t": "J'arrive"}
{"a": "react", "k": "contact:12", "m": "<id>", "e": "👍"}
{"a": "read",  "k": "contact:12", "m": "<dernier id reçu>"}
{"a": "call_answer",  "c": "<salle>"}
{"a": "call_decline", "c": "<salle>"}
```

Une action incomplète ou inconnue est ignorée. Après chaque action, le
téléphone renvoie aussitôt un instantané (la réponse apparaît dans la
discussion, le compteur de non-lus passe à zéro).

### Côté téléphone

- `lib/core/watch/watch_bridge.dart` : le pont (debounce 1,5 s, envoi immédiat
  d'un appel, actions, purge). Il **ne travaille que si une montre est
  appairée et que Pokou y est installé** (`WatchStatus.active`).
- `lib/core/watch/watch_live.dart` : les données (liste par
  `ConversationsRepository`, messages par la page d'historique du dépôt, qui
  déchiffre et range le clair dans le cache) et les actions (dépôts E2EE).
- `lib/core/watch/watch_providers.dart` : branché dans `main.dart`, déclenché
  par les événements temps réel, la file d'envoi, les réglages et la langue ;
  **purge à la déconnexion du compte**.
- `lib/core/watch/watch_background.dart` : `watchBackgroundMain`, le moteur
  Flutter **sans écran** que le natif démarre quand une action arrive
  application fermée (même principe que l'isolat Firebase des notifications).
  Si l'application tourne, l'action lui est confiée (`handOffToMainIsolate`) :
  une conversation chiffrée n'est jamais ouverte par deux isolats à la fois.
- Natif Android : `android/app/src/main/kotlin/com/pokou/pokou/watch/`
  (`WatchBridgePlugin`, `WatchHub`, `PokouWearListenerService`).
- Natif iOS : `ios/Runner/WatchSessionBridge.swift`.
- L'appel entrant : `IncomingCallScreen` annonce l'appel
  (`lib/core/watch/watch_call.dart`) ; les boutons de la montre appellent les
  mêmes `_accept` / `_decline` que l'écran. « Décrocher sur le téléphone »
  décroche l'appel **sur le téléphone** (le son reste sur le téléphone).

---

## 3. Notifications

Les notifications du téléphone s'affichent déjà sur la montre.

**Android / Wear OS.** Pokou construit ses notifications de message (une par
conversation, `MessagingStyle`). Elles portent :

- « Répondre » avec `RemoteInput` — sur la montre : dictée, clavier, emoji, et
  désormais **les réponses rapides des Réglages › Montre** (`choices`) ;
- « Marquer comme lu ».

Les deux sont traités par `notificationResponseInBackground`, dans l'isolat
d'arrière-plan qui ouvre déjà les messages : la réponse y est **chiffrée par
le téléphone** (`MessagingRepository.send` / `GroupRepository.send`). L'appli
montre ne déclare pas `NO_BRIDGING` : le relais des notifications continue.

**iPhone / Apple Watch.** La notification de message iOS est celle du système
(push APNs « notification »). Le serveur la range désormais dans la catégorie
**`POKOU_MESSAGE`** avec un `thread-id` par conversation
(`backend/app/services/notifications/push_service.py`, sans aucun contenu en
plus). L'app déclare cette catégorie avec :

- `UNTextInputNotificationAction` « Répondre » (sur la montre : dictée,
  griffonnage, emoji, réponses suggérées) ;
- `UNNotificationAction` « Marquer comme lu ».

`ios/Runner/PokouNotificationActions.swift` se place devant le délégué du
centre de notifications (Firebase Messaging), intercepte ces deux actions et
les confie à Dart (`lib/core/push/ios_message_actions.dart`), qui les exécute
par le même `MessageNotificationHandler.onAction` qu'Android : chiffrement par
le téléphone, accusé de lecture jusqu'au message notifié. Si Dart ne tourne
pas encore, l'action est gardée en file et exécutée au démarrage suivant.

---

## 4. Ce que fait chaque montre (v1)

| Fonction | Wear OS | Apple Watch |
|---|---|---|
| Discussions récentes (20, nom, initiales colorées, extrait, heure, non-lus, groupes) | ✅ | ✅ |
| Ouvrir une discussion (30 derniers messages, médias en libellés) | ✅ | ✅ |
| Réponses rapides (traduites, modifiables dans Réglages › Montre) | ✅ | ✅ |
| Dictée du système | ✅ saisie système (`RemoteInputIntentHelper`) | ✅ `TextFieldLink` (dictée, griffonnage, emoji) |
| Emoji, réaction à un message (toucher une bulle reçue) | ✅ | ✅ |
| Marquer comme lu (bouton, et automatiquement à l'ouverture) | ✅ | ✅ |
| Notifications : Répondre (saisie) et Marquer comme lu | ✅ (existant + réponses rapides) | ✅ (nouvelle catégorie) |
| Appel entrant : nom, « Décrocher sur le téléphone », « Refuser » | ✅ (écran + notification plein écran locale) | ✅ (écran + vibration) |
| « Téléphone non joignable » | ✅ (`CapabilityClient`, vérifié toutes les 20 s) | ✅ (`WCSession.isReachable`) |
| Défilement par la couronne | ✅ `ScalingLazyColumn` | ✅ `List` SwiftUI |
| Écrans ronds et carrés, thème sombre Pokou | ✅ | ✅ |
| Six langues (fr, en, es, it, ru, ar) | ✅ `strings.xml` | ✅ `Localizable.xcstrings` |
| Voix pendant un appel | ❌ (hors v1) | ❌ (hors v1) |

Réglages du téléphone (Profil › Préférences système › **Montre**, ligne
masquée sans montre appairée) : réponses rapides (ajouter, modifier,
supprimer, rétablir), aperçu du contenu sur la montre (oui/non), **effacer les
données de la montre**.

---

## 5. Données sur la montre et purge

Les messages affichés restent **en clair dans le stockage local de la
montre**, protégés par son verrouillage :

- Wear OS : copie dans `noBackupFilesDir` (stockage chiffré par le système,
  lié au verrouillage), plus l'élément de la Data Layer ;
- Apple Watch : copie dans Application Support avec la protection
  `completeUntilFirstUserAuthentication`, plus le dernier contexte
  WatchConnectivity gardé par le système.

Purges prévues :

1. **Manuelle** : Réglages › Montre › « Effacer les données de la montre ».
2. **À la déconnexion du compte** sur le téléphone (comme le cache local).
3. **Automatique** : la montre efface sa copie si elle n'a reçu aucun
   instantané depuis **7 jours**.
4. La Data Layer supprime l'élément quand Pokou est désinstallé du téléphone.

Les sauvegardes sont désactivées sur la montre Wear OS (`allowBackup=false`).

---

## 6. Limites

- **La montre ne fonctionne pas sans le téléphone** à portée (Bluetooth) ou
  joignable (Wi-Fi/cloud selon le système). Sans lui, elle affiche la
  dernière liste connue et « Téléphone non joignable » ; une réponse n'est
  pas envoyée (Wear OS) ou part dans la file du système (Apple Watch).
- **Le téléphone doit pouvoir exécuter Dart** pour chiffrer : application en
  arrière-plan, ou moteur sans écran démarré par l'action. Sur iPhone, le
  système accorde ~30 s ; si le trousseau est inaccessible (téléphone
  verrouillé depuis le démarrage), l'action échoue et la montre ne voit pas sa
  réponse apparaître.
- **Liste rafraîchie quand l'application téléphone tourne.** Application
  complètement fermée, la liste de la montre se met à jour à l'ouverture de
  l'appli montre (`hello` → moteur sans écran) ; les nouveaux messages
  arrivent entre-temps par les notifications relayées.
- Pas d'avatar photo : des **initiales colorées** (télécharger et déchiffrer
  les photos de profil pour la montre dépasserait la taille bornée).
- Pas de lecture des médias, pas de notes vocales, pas de voix en appel.
- Les groupes n'ont pas d'accusé de lecture côté serveur : « Marquer comme
  lu » y retire seulement la notification.
- Wear OS : la notification d'appel du téléphone (relayée) et celle de la
  montre peuvent apparaître toutes les deux.
- iOS : `onMessageOpenedApp` de Firebase peut aussi être déclenché par une
  action de notification si Firebase se pose en délégué après Pokou (sans
  conséquence visible : l'app est en arrière-plan).

---

## 7. Builds

```bash
# Wear OS (APK de la montre)
cd watch/wear && ./gradlew assembleRelease
# → app/build/outputs/apk/release/app-release.apk

# Apple Watch (simulateur, sans signature)
cd mobile/ios && xcodebuild -project Runner.xcodeproj -scheme "Pokou Watch" \
  -sdk watchsimulator -destination "generic/platform=watchOS Simulator" \
  -derivedDataPath ../../watch/DerivedData CODE_SIGNING_ALLOWED=NO build

# iPhone avec la montre embarquée (Flutter détecte « Watch companion app »)
cd mobile && flutter build ios --no-codesign
```

Captures : `watch/screenshots/` (simulateur watchOS ; émulateur Wear OS).
En DEBUG, l'app Apple Watch affiche des données fictives avec
`defaults write com.pokou.pokou.watchkitapp PokouDemo list|chat|reply|call|unreachable`.

---

## 8. Ce que le propriétaire doit faire pour publier

**Google Play (Wear OS)**

- Signer l'APK/AAB de la montre avec **la même clé que le téléphone**
  (`watch/wear/key.properties`, même format que `mobile/android/key.properties`) :
  la Data Layer n'appaire que deux apps de même identifiant **et** même
  signature.
- Publier dans la **même fiche** que le téléphone (`com.pokou.pokou`), piste
  « Wear OS » (format « Wear OS » dans la Play Console) ; versionCode distinct
  (2 000 000 + celui du téléphone, à incrémenter avec lui).
- Ajouter les captures Wear OS (rond, 384×384 minimum) et cocher Wear OS dans
  les types d'appareils ; remplir le questionnaire Wear OS (app compagnon,
  `standalone=false`).

**App Store (Apple Watch)**

- Dans le portail développeur : créer l'identifiant d'app
  **`com.pokou.pokou.watchkitapp`** (aucune capacité particulière requise).
- Créer les **profils de provisionnement** (développement et App Store) pour
  cet identifiant, ou laisser la signature automatique de Xcode le faire
  (l'équipe de Runner est reprise par la cible).
- Archiver Runner normalement : la montre est embarquée
  (`Runner.app/Watch/Pokou Watch.app`) et partage la version de l'app iPhone
  (`Watch.xcconfig` lit `FLUTTER_BUILD_NAME` / `FLUTTER_BUILD_NUMBER`).
- Dans App Store Connect : ajouter les **captures Apple Watch** (une taille
  suffit, par ex. 416×496 pour les 46 mm) et l'icône (déjà dans
  `Pokou Watch/Assets.xcassets`).
- `build-ios.sh` (non modifié) passe par `flutter build ipa`, qui détecte la
  montre et omet `-sdk iphoneos` de lui-même. Un `xcodebuild` manuel doit
  faire de même (destination `generic/platform=iOS`, sans `-sdk`).

**Serveur**

- Déployer `backend/app/services/notifications/push_service.py` : sans lui,
  les notifications iPhone n'ont pas les actions Répondre / Marquer comme lu.
