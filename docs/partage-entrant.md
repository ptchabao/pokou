# Pokou comme cible de partage

Depuis n'importe quelle application (Galerie/Photos, navigateur, Fichiers,
YouTube, Contacts…), la feuille de partage du système propose **Pokou**. On
choisit jusqu'à cinq discussions (et « Mon statut »), on voit l'aperçu, on
ajoute une légende, on envoie — par le même chemin, chiffré de bout en bout,
qu'un envoi depuis une discussion.

## Ce qui est reçu

| Type | Android | iOS | Devient |
|---|---|---|---|
| Texte, lien | `SEND text/plain` | texte, URL web | message texte (modifiable, aperçu de lien) |
| Photos (30 max) | `SEND`/`SEND_MULTIPLE image/*` | images | aperçu Discussions · 24 (recadrage, texte, HD, vue unique) |
| Vidéos, audios, documents | `*/*` | films, fichiers | VIDEO / AUDIO / DOCUMENT, légende sur le premier |
| Fiche contact (vCard) | `text/x-vcard` | `public.vcard` | message CONTACT chiffré, jamais vers un groupe |

Limites — celles de l'envoi normal : **25 Mo par fichier** (plafond du
serveur, `media_max_size_mb`), **30 fichiers**, **4 000 caractères** de texte
(`content`), **5 discussions** (comme le transfert, `kMaxForwardTargets`).
Ce qui dépasse est écarté et nommé dans un message, jamais perdu en silence.

## Comment c'est construit

- **Paquet** : `receive_sharing_intent` 1.9.0 (Apache-2.0, juin 2026). Pas de
  GPL. `share_handler` (MIT) aurait apporté les raccourcis, mais sa partie iOS
  n'a plus bougé depuis 2024 et sa partie Android recopie, comme
  `receive_sharing_intent`, chaque fichier sur le fil principal.
- **Android** : `share/ShareTargetActivity.kt` porte les filtres `SEND` /
  `SEND_MULTIPLE` (`*/*`). Elle lit la taille avant de copier, ne copie pas
  au-delà de 25 Mo, copie hors du fil principal dans `filesDir/partages`, puis
  rouvre `MainActivity` dans **sa** tâche (un seul moteur Flutter). Le greffon
  ne reçoit plus que des `file://` de ce dossier.
  `share/ShareTargetBridge.kt` : canal `com.pokou.pokou/share_target`
  (raccourci visé, fichiers écartés, raccourcis de partage).
- **iOS** : cible `ShareExtension` (`com.pokou.pokou.ShareExtension`), App
  Group `group.com.pokou.pokou`. L'extension n'importe que UIKit (pas
  Flutter : la mémoire d'une extension est plafonnée), copie dans le
  conteneur partagé, écrit ce que le greffon relit, et ouvre Pokou par
  `ShareMedia-com.pokou.pokou:share`. `Runner/ShareTargetBridge.swift` : même
  canal qu'Android.
- **Dart** : `lib/core/sharing/incoming/` (analyse, attente derrière le
  verrou, envoi, raccourcis) et `features/messaging/presentation/share_*.dart`
  (écrans).

## Parcours

- **Appli fermée** : le partage de lancement est lu au démarrage, gardé, puis
  présenté une fois sur la liste des discussions.
- **Arrière-plan / premier plan** : reçu par le flux du greffon, présenté
  aussitôt (par-dessus l'écran ouvert).
- **Verrou (code de l'application)** : le contenu attend que le code soit
  saisi.
- **Pas connecté / inscription pas finie / mineur sans parent lié** : le
  contenu attend en mémoire ; connexion, profil, appairage parental passent
  d'abord, puis « Envoyer à… » reprend.
- **Compte mineur** : « Mon statut » et les groupes sont masqués ou grisés
  selon les réglages du parent ; le serveur applique de toute façon les mêmes
  règles qu'à un envoi normal (contacts approuvés, etc.).
- Après l'envoi : une discussion → elle s'ouvre ; plusieurs → retour à la
  liste avec « Envoyé ».

## Raccourcis de partage directs

- **Android** : les 6 discussions les plus récentes (ni archivées, ni
  inconnus, ni bots) sont publiées en *Sharing Shortcuts*
  (`ShortcutManagerCompat`, catégorie `com.pokou.pokou.category.SHARE_TARGET`
  déclarée dans `res/xml/shortcuts.xml`), avec nom et avatar (ou initiale).
  Un partage vers un raccourci ouvre directement l'aperçu pour cette
  discussion. Mise à jour quand la liste change, retrait à la déconnexion.
  Aucun contenu de message n'est publié. Les mêmes raccourcis apparaissent à
  l'appui long sur l'icône et ouvrent la discussion.
- **iOS** : donations `INSendMessageIntent` (identifiant et nom seulement) à
  chaque envoi fait depuis un partage, et pour le dernier message envoyé de
  chaque discussion récente ; l'extension déclare `IntentsSupported` et
  ouvre directement la discussion suggérée. Effacées à la déconnexion.

## À faire par le propriétaire du compte Apple Developer

La signature **Release** du projet est **manuelle** (profil « Pokou App
Store »), pas automatique : il faut donc créer les éléments ci-dessous avant
la prochaine archive, sinon `./build-ios.sh` échouera à la signature.

1. **Identifiers → App Groups** : créer `group.com.pokou.pokou`.
2. **Identifiers → App IDs** :
   - `com.pokou.pokou` : cocher *App Groups* et y associer
     `group.com.pokou.pokou` (les capacités existantes restent :
     Push Notifications, Associated Domains) ;
   - créer `com.pokou.pokou.ShareExtension` (type App ID, même équipe
     `4B989CG3Q4`), cocher *App Groups* → `group.com.pokou.pokou`.
3. **Profiles** :
   - **régénérer** « Pokou App Store » (com.pokou.pokou) pour qu'il inclue
     l'App Group, puis le télécharger ;
   - créer un profil *App Store* pour `com.pokou.pokou.ShareExtension`
     nommé exactement **« Pokou ShareExtension App Store »** (le nom attendu
     par `PROVISIONING_PROFILE_SPECIFIER`), avec le certificat Apple
     Distribution existant.
   - Profils de développement (Debug, signature automatique) : Xcode les
     régénère seul une fois l'App Group créé.
4. Installer les deux profils sur le Mac de build (double-clic), puis
   `./build-ios.sh`.
5. App Store Connect : rien à déclarer de plus (pas de nouvelle permission ;
   l'extension n'accède pas à la photothèque, elle reçoit ce qu'on lui
   confie).

## Limites connues

- Partage en attente gardé en mémoire : s'il arrive avant la connexion et que
  l'application est tuée avant la fin de l'inscription, il est perdu (les
  fichiers restent dans `partages/`, purgés après 7 jours).
- Photos mélangées à d'autres fichiers (ou accompagnées d'un texte) : aperçu
  générique (liste + légende), sans recadrage ni compression — les photos
  partent en qualité d'origine.
- Une seule légende pour plusieurs fichiers non photo (sur le premier).
- iOS : pas de vignette de vidéo dans l'aperçu (icône) ; les suggestions de
  partage n'apparaissent qu'après quelques envois (c'est iOS qui décide).
- Android : les raccourcis de partage s'affichent selon le lanceur et la
  version d'Android (classement décidé par le système).
