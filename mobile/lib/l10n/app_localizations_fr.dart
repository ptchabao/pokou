// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class LFr extends L {
  LFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Pokou';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionConfirm => 'Confirmer';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get actionContinue => 'Continuer';

  @override
  String get actionClose => 'Fermer';

  @override
  String get actionShare => 'Partager';

  @override
  String get actionSearch => 'Rechercher';

  @override
  String get actionAdd => 'Ajouter';

  @override
  String get actionRemove => 'Retirer';

  @override
  String get actionSend => 'Envoyer';

  @override
  String get actionJoin => 'Rejoindre';

  @override
  String get actionCreate => 'Créer';

  @override
  String get navChats => 'Discussions';

  @override
  String get navStatus => 'Statuts';

  @override
  String get navCalls => 'Appels';

  @override
  String get navMarket => 'Marché';

  @override
  String get chatsEmptyTitle => 'Aucune discussion';

  @override
  String get chatsEmptyBody => 'Tes discussions apparaîtront ici.';

  @override
  String get chatsSearchHint => 'Rechercher';

  @override
  String get chatsTyping => 'écrit…';

  @override
  String chatsTypingNamed(String name) {
    return '$name écrit…';
  }

  @override
  String get chatsUnknownContact => 'pas dans tes contacts';

  @override
  String get chatsNoMessageYet => 'Aucun message pour l\'instant';

  @override
  String chatsYouPrefix(String message) {
    return 'Toi : $message';
  }

  @override
  String chatsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groupes',
      one: '1 groupe',
      zero: 'Aucun groupe',
    );
    return '$_temp0';
  }

  @override
  String get newChatTitle => 'Nouvelle discussion';

  @override
  String get newChatSearchHint => 'Rechercher un contact';

  @override
  String get newChatNewGroup => 'Nouveau groupe';

  @override
  String get newChatNewCommunity => 'Nouvelle communauté';

  @override
  String get newChatJoinByLink => 'Rejoindre par lien';

  @override
  String get newChatOnPokou => 'Sur Pokou Messenger';

  @override
  String get newChatInvite => 'Inviter sur Pokou Messenger';

  @override
  String get newChatNoMatch => 'Aucun contact ne correspond.';

  @override
  String get newChatNoRegisteredContact =>
      'Aucun de tes contacts n\'utilise encore Pokou.';

  @override
  String conversationSayHello(String name) {
    return 'Dites bonjour à $name.';
  }

  @override
  String get conversationMessageHint => 'Message';

  @override
  String get conversationEdit => 'Modifier';

  @override
  String get conversationForward => 'Transférer';

  @override
  String get conversationReply => 'Répondre';

  @override
  String get conversationEditWindowOver =>
      'Ce message ne peut plus être modifié.';

  @override
  String get mediaPhoto => 'Photo';

  @override
  String get mediaVideo => 'Vidéo';

  @override
  String get mediaVoice => 'Message vocal';

  @override
  String get mediaDocument => 'Document';

  @override
  String get mediaLocation => 'Position';

  @override
  String get offlineTitle => 'Hors ligne';

  @override
  String get offlineBody =>
      'Tu verras ce qui est déjà sur ce téléphone. Le reste arrivera au retour du réseau.';

  @override
  String get offlineNothingCached =>
      'Rien n\'est encore enregistré sur cet appareil.';

  @override
  String get offlineSending => 'En attente d\'envoi';

  @override
  String get errorNetwork => 'Connexion impossible. Vérifie ton réseau.';

  @override
  String get twoStepTitle => 'Vérification en deux étapes';

  @override
  String get twoStepBody =>
      'Ton compte est protégé par la vérification en deux étapes. Saisis ton code PIN pour te reconnecter.';

  @override
  String get twoStepHint => 'Code du compte';

  @override
  String get errorGeneric => 'Quelque chose n\'a pas fonctionné.';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileLanguage => 'Langue';

  @override
  String get profileLanguageSystem => 'Langue du téléphone';

  @override
  String get profileLanguageSubtitle => 'Choisis la langue de l\'application';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageSpanish => 'Espagnol';

  @override
  String get languageRussian => 'Russe';

  @override
  String get languageArabic => 'Arabe';

  @override
  String get languageItalian => 'Italien';

  @override
  String get sparkTitle => 'Spark';

  @override
  String get sparkSubtitle => 'Le rendez-vous d\'aujourd\'hui';

  @override
  String get sparkTabDiscover => 'Découvrir';

  @override
  String get sparkTabMatches => 'Matchs';

  @override
  String get sparkTabDates => 'Sorties';

  @override
  String get sparkTabMe => 'Moi';

  @override
  String get sparkAddPhoto => 'Ajouter une photo';

  @override
  String get sparkNoPhotoWarning =>
      'Ajoute une photo — sans elle, presque personne ne like';

  @override
  String sparkPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String get sparkLike => 'Liker';

  @override
  String get sparkPass => 'Passer';

  @override
  String get sparkAgeRestricted => 'Spark est réservé aux 18 ans et plus.';

  @override
  String get navProfile => 'Profil';

  @override
  String get authWelcome => 'Bienvenue sur Pokou';

  @override
  String get authSubtitle =>
      'Nouveau ou déjà inscrit, c’est le même chemin : tu reçois un code par SMS.';

  @override
  String get authPhoneHint => 'Ton numéro de mobile';

  @override
  String get authPrivacyNote =>
      'Connexion sécurisée. Ton numéro sert uniquement à vérifier ton identité.';

  @override
  String get authVerifyTitle => 'Vérification';

  @override
  String authCodeSentTo(String phone) {
    return 'Envoyé par SMS au $phone';
  }

  @override
  String get authChangeNumber => 'Modifier le numéro';

  @override
  String authResendIn(String time) {
    return 'Renvoyer le code dans $time';
  }

  @override
  String get authResendSms => 'Renvoyer par SMS';

  @override
  String get authResendWhatsapp => 'Renvoyer via WhatsApp';

  @override
  String get authCodeSentSms => 'Nouveau code envoyé par SMS.';

  @override
  String get authCodeSentWhatsapp => 'Nouveau code envoyé sur WhatsApp.';

  @override
  String get otpCallByPhone => 'Recevoir le code par appel';

  @override
  String otpCallByPhoneIn(String time) {
    return 'Recevoir le code par appel (dans $time)';
  }

  @override
  String get otpCallSent => 'Tu vas recevoir un appel qui te dira le code.';

  @override
  String get chatsPin => 'Épingler';

  @override
  String get chatsUnpin => 'Désépingler';

  @override
  String get chatsArchive => 'Archiver';

  @override
  String get chatsUnarchive => 'Désarchiver';

  @override
  String get chatsMute => 'Mettre en sourdine';

  @override
  String get chatsUnmute => 'Réactiver le son';

  @override
  String get chatsTag => 'Étiqueter';

  @override
  String chatsTagNamed(String name) {
    return 'Étiqueter $name';
  }

  @override
  String get chatsBlock => 'Bloquer';

  @override
  String chatsBlockTitle(String name) {
    return 'Bloquer $name ?';
  }

  @override
  String get chatsBlockBody =>
      'Cette personne ne pourra plus t\'écrire ni t\'appeler. Elle ne sera pas prévenue.';

  @override
  String get chatsPinLimit => 'Trois discussions épinglées au maximum.';

  @override
  String get chatsMute8h => '8 heures';

  @override
  String get chatsMute1w => '1 semaine';

  @override
  String get chatsMuteAlways => 'Toujours';

  @override
  String get chatsAddContact => 'Ajouter à mes contacts';

  @override
  String get chatsActionFailed => 'Action impossible pour le moment.';

  @override
  String get chatsNoResult => 'Aucun résultat.';

  @override
  String get chatsConnectFailed => 'Connexion impossible.';

  @override
  String get navModules => 'Modules';

  @override
  String get navBroadcasts => 'Listes de diffusion';

  @override
  String get navYou => 'Toi';

  @override
  String get convProductFallback => 'Produit';

  @override
  String get convOrderUpdated => 'Commande mise à jour';

  @override
  String get convReactionFailed => 'Réaction impossible.';

  @override
  String get convPermissionDenied => 'Permission refusée.';

  @override
  String get convAttachDocument => 'Document';

  @override
  String get convAttachGallery => 'Photo (galerie)';

  @override
  String get convAttachVideo => 'Vidéo (galerie)';

  @override
  String get convAttachCamera => 'Appareil photo';

  @override
  String get convEditTitle => 'Modifier le message';

  @override
  String get convEditHint => 'Ton message';

  @override
  String convForwarded(String name) {
    return 'Message transféré à $name.';
  }

  @override
  String get convForwardFailed => 'Transfert impossible.';

  @override
  String get convRecordVoice => 'Enregistrer une note vocale';

  @override
  String get mediaVoiceNote => 'Note vocale';

  @override
  String get mediaMessage => 'Message';

  @override
  String get newChatInviteAction => 'Inviter';

  @override
  String get profileGallery => 'Galerie';

  @override
  String get profileCamera => 'Appareil photo';

  @override
  String get profileEdit => 'Modifier le profil';

  @override
  String get profileFullName => 'Nom complet';

  @override
  String get profileAbout => 'À propos';

  @override
  String get profileUpdateFailed => 'Mise à jour impossible.';

  @override
  String get profileVerifiedPhone => 'Identité vérifiée par téléphone';

  @override
  String get profilePrivacySecurity => 'Confidentialité & Sécurité';

  @override
  String get profileShieldMode => 'Mode Bouclier';

  @override
  String get profileShieldOn => 'Mode Bouclier activé';

  @override
  String get profileShieldOff => 'Mode Bouclier désactivé';

  @override
  String get profileConnection => 'Connexion';

  @override
  String get profileEncryptedTls => 'Chiffrée (TLS)';

  @override
  String get profileStatusVisibility => 'Visibilité des statuts';

  @override
  String get commonEnabled => 'Activé';

  @override
  String get commonDisabled => 'Désactivé';

  @override
  String get commonLoading => 'Chargement…';

  @override
  String get profileDevices => 'Appareils connectés';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileStorage => 'Stockage et données';

  @override
  String get profileDataSaver => 'Économie de données';

  @override
  String get profileSystemPrefs => 'Préférences système';

  @override
  String get profileSignOut => 'Se déconnecter';

  @override
  String modulesActivated(String name) {
    return '$name est activé.';
  }

  @override
  String get modulesUnavailable => 'Modules indisponibles';

  @override
  String get modulesCheckNetwork => 'Vérifie ta connexion et réessaie.';

  @override
  String get modulesEmptyTitle => 'Rien à ajouter pour l\'instant';

  @override
  String get modulesEmptyBody =>
      'De nouveaux modules arriveront ici. Tu n\'as rien à faire en attendant.';

  @override
  String get modulesMine => 'Mes apps';

  @override
  String get modulesRecommended => 'Recommandés';

  @override
  String get modulesRecommendedBy => 'Choisis par notre équipe';

  @override
  String get modulesPopular => 'Populaires';

  @override
  String get modulesPopularSub => 'Les plus activés en ce moment';

  @override
  String get modulesEnable => 'Activer';

  @override
  String get modulesDisable => 'Désactiver';

  @override
  String get modulesEnableFailed => 'L\'activation n\'a pas pu aboutir.';

  @override
  String modulesComingSoon(String name) {
    return '$name arrive bientôt. Mets l\'application à jour pour en profiter dès sa sortie.';
  }

  @override
  String modulesUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes l\'utilisent',
      one: '1 personne l\'utilise',
    );
    return '$_temp0';
  }

  @override
  String get sparkEnableLocation => 'Active la localisation sur ton téléphone.';

  @override
  String get sparkLocationNeeded =>
      'Sans position, Spark ne peut pas savoir qui est autour de toi.';

  @override
  String get sparkLocationFailed => 'La position n\'a pas pu être relevée.';

  @override
  String get sparkFeedUnavailable => 'Flux indisponible';

  @override
  String get sparkPickIntentTitle => 'Choisis ta carte du moment';

  @override
  String get sparkPickIntentBody =>
      'Dis ce que tu cherches aujourd\'hui pour voir qui cherche la même chose.';

  @override
  String get sparkLocationStale => 'Ta position n\'est pas à jour';

  @override
  String get sparkLocationStaleBody =>
      'Spark ne montre que des gens à moins de 5 km. Sans position fraîche, il ne peut rien afficher.';

  @override
  String get sparkShareLocation => 'Partager ma position';

  @override
  String get sparkQuotaTitle => 'Tu as vu tes profils du jour';

  @override
  String get sparkQuotaBody =>
      'Reviens demain, ou prends Spark+ pour voir sans compter.';

  @override
  String get sparkNobodyTitle => 'Personne pour l\'instant';

  @override
  String get sparkNobodyBody =>
      'Peu de monde cherche la même chose que toi, ici et maintenant. Réessaie plus tard — ou change de carte.';

  @override
  String get sparkPickCard => 'Choisis ta carte';

  @override
  String get sparkTodayLooking => 'Ce que tu cherches aujourd\'hui';

  @override
  String get sparkCardExpired => 'Ta carte a expiré';

  @override
  String sparkHoursLeft(int hours) {
    return 'Encore $hours h';
  }

  @override
  String sparkMinutesLeft(int minutes) {
    return 'Encore $minutes min';
  }

  @override
  String get sparkIntentSheetTitle => 'Aujourd\'hui, je cherche';

  @override
  String get sparkIntentSheetBody =>
      'Ta carte expire dans 24 h. Tu ne verras que des gens qui ont choisi la même chose.';

  @override
  String get sparkLikesExhausted =>
      'Tes likes du jour sont épuisés. Prends un pack dans « Moi ».';

  @override
  String get sparkMatchesUnavailable => 'Matchs indisponibles';

  @override
  String get sparkNoMatchTitle => 'Aucun match pour l\'instant';

  @override
  String get sparkNoMatchBody =>
      'Quand vous vous likez tous les deux, une salle de dix minutes s\'ouvre. C\'est là que ça se joue.';

  @override
  String get sparkOpenRooms => 'Salles ouvertes';

  @override
  String get sparkRoomsClose => 'Elles se referment toutes seules';

  @override
  String get sparkMyMatches => 'Mes matchs';

  @override
  String get sparkNext => 'Suite';

  @override
  String get sparkPhotoFailed => 'La photo n\'a pas pu être ajoutée.';

  @override
  String get sparkGoFaster => 'Aller plus vite';

  @override
  String get sparkNoExpiry => 'Sans expiration';

  @override
  String get sparkPlusActive => 'Actif — prolonge ton abonnement';

  @override
  String get sparkPlusPitch => 'Profils illimités, un mois';

  @override
  String get sparkBoost => 'Top Profil';

  @override
  String get sparkBoostPitch => 'En tête du flux pendant une heure';

  @override
  String get sparkAroundMe => 'Autour de moi';

  @override
  String get sparkSafety => 'Sécurité';

  @override
  String get sparkSafetyPitch => 'Alerte discrète et cercle de confiance';

  @override
  String get sparkWingman => 'Avis de mes potes';

  @override
  String get sparkWingmanPitch =>
      'Les profils sur lesquels on te demande un avis';

  @override
  String get sparkUploading => 'Envoi…';

  @override
  String get sparkKarma => 'Street Cred';

  @override
  String get sparkCanInvite => 'Tu peux inviter';

  @override
  String get sparkCannotInvite =>
      'Trop bas pour inviter. Honore tes rendez-vous.';

  @override
  String sparkLikersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes t\'ont liké',
      one: 'Une personne t\'a liké',
    );
    return '$_temp0';
  }

  @override
  String get sparkSeeWho => 'Voir qui';

  @override
  String get sparkFindInDiscover => 'Retrouve-les dans Découvrir.';

  @override
  String get sparkPaymentPendingLikers =>
      'La liste s\'ouvrira dès la confirmation du paiement.';

  @override
  String get sparkPaymentPendingLikes =>
      'Tes likes arriveront dès la confirmation du paiement.';

  @override
  String get sparkPaymentPendingPlus =>
      'Spark+ s\'activera dès la confirmation du paiement.';

  @override
  String get sparkPaymentPendingBoost =>
      'Ton profil remontera dès la confirmation du paiement.';

  @override
  String get sparkBirthDateLabel => 'Ta date de naissance';

  @override
  String get sparkNameAndBirthNeeded =>
      'Un prénom et une date de naissance, au minimum.';

  @override
  String get sparkProfileFailed => 'La fiche n\'a pas pu être créée.';

  @override
  String get sparkCreateProfile => 'Crée ta fiche';

  @override
  String get sparkStep1Title => 'Tu dis ce que tu cherches, aujourd\'hui';

  @override
  String get sparkStep1Body =>
      'Ta carte expire en 24 h. Tu ne vois que des gens qui cherchent la même chose, à moins de 5 km.';

  @override
  String get sparkStep2Title => 'Dix minutes de vocal avant d\'écrire';

  @override
  String get sparkStep2Body =>
      'Après un match, une salle s\'ouvre : vocaux et stickers seulement. Les faux profils ne passent pas cette étape.';

  @override
  String get sparkStep3Title => 'Tes proches savent où tu es';

  @override
  String get sparkStep3Body =>
      'Un geste discret prévient ton cercle avec ta position. On te demande aussi si tout va bien pendant le rendez-vous.';

  @override
  String get sparkSeparateTitle => 'Ta fiche est séparée de Pokou';

  @override
  String get sparkSeparateBody =>
      'Ton nom et ton numéro Pokou ne sont jamais montrés ici. Choisis ce que tu veux afficher.';

  @override
  String get sparkDisplayName => 'Prénom affiché';

  @override
  String get sparkNameExample => 'Ex : Ama';

  @override
  String get sparkBirthDate => 'Date de naissance';

  @override
  String get sparkBirthDateLocked =>
      'Elle ne pourra plus être modifiée ensuite.';

  @override
  String get sparkChoose => 'Choisir';

  @override
  String get sparkYouAre => 'Tu es';

  @override
  String get sparkWoman => 'Une femme';

  @override
  String get sparkMan => 'Un homme';

  @override
  String get sparkOther => 'Autre';

  @override
  String get sparkBioLabel => 'Deux mots sur toi (facultatif)';

  @override
  String get sparkBioHint => 'Ce qu\'il faut savoir avant de te rencontrer';

  @override
  String get sparkCreateAction => 'Créer ma fiche';

  @override
  String get truthSubtitle => 'Une question payée, une réponse libre';

  @override
  String get truthAsk => 'Poser une question';

  @override
  String get truthForMe => 'Pour moi';

  @override
  String get truthMine => 'Mes questions';

  @override
  String get truthUnavailable => 'Questions indisponibles';

  @override
  String get truthEmptyTitle => 'Aucune question pour le moment';

  @override
  String get truthEmptyBody =>
      'Quand quelqu\'un paiera pour te poser une question, elle apparaîtra ici. Tu resteras libre de refuser.';

  @override
  String get truthYourAnswer => 'Ta réponse';

  @override
  String get truthAnswerPrivacy =>
      'Elle ne va qu\'à la personne qui a payé. Pokou ne la republie nulle part.';

  @override
  String get truthWhatToSay => 'Ce que tu veux dire';

  @override
  String get truthSendAnswer => 'Envoyer ma réponse';

  @override
  String get truthAskedAnon => 'Demandé anonymement';

  @override
  String get truthDecline => 'Refuser';

  @override
  String get truthAnswer => 'Répondre';

  @override
  String get truthDeclineFree =>
      'Refuser ne te coûte rien. Tu n\'es payé qu\'en répondant.';

  @override
  String get truthHistoryUnavailable => 'Historique indisponible';

  @override
  String get truthNothingAsked => 'Tu n\'as encore rien demandé';

  @override
  String get truthNothingAskedBody =>
      'Pose une question à quelqu\'un : il verra le montant et la question, jamais ton nom.';

  @override
  String get truthAnswered => 'Répondu';

  @override
  String get truthDeclined => 'Refusé';

  @override
  String get truthPending => 'En attente';

  @override
  String truthToSomeone(String name) {
    return 'À $name';
  }

  @override
  String get truthSomeone => 'quelqu\'un';

  @override
  String get truthPreferredNot => 'Cette personne a préféré ne pas répondre.';

  @override
  String get truthAwaitingAnswer => 'En attente d\'une réponse.';

  @override
  String get truthToWhom => 'À qui ?';

  @override
  String truthQuestionTo(String name) {
    return 'Une question à $name';
  }

  @override
  String get truthAnonTitle => 'Ton nom n\'est pas montré';

  @override
  String get truthAnonBody =>
      'La personne voit le montant et la question, jamais qui les a envoyés.';

  @override
  String get truthFreeTitle => 'Elle reste libre de refuser';

  @override
  String get truthFreeBody =>
      'Refuser ne lui rapporte rien : elle n\'est payée qu\'en répondant.';

  @override
  String get truthPrivateTitle => 'La réponse ne va qu\'à toi';

  @override
  String get truthPrivateBody =>
      'Pokou ne la republie nulle part, et elle expire au bout de sept jours sans réponse.';

  @override
  String get truthYourQuestion => 'Ta question';

  @override
  String get truthQuestionHint => 'Ce que tu aimerais vraiment savoir';

  @override
  String get truthHowMuch => 'Combien tu proposes';

  @override
  String truthAskForAmount(int amount) {
    return 'Poser la question — $amount FCFA';
  }

  @override
  String get truthWriteFirst => 'Écris d\'abord ta question.';

  @override
  String get truthPaymentPending =>
      'Ta question partira dès la confirmation du paiement.';

  @override
  String get hypeFinished => 'Terminé';

  @override
  String get hypeSubtitle => 'Un objectif, toute la salle';

  @override
  String get hypeLaunch => 'Lancer un objectif';

  @override
  String get hypeOngoing => 'En cours';

  @override
  String get hypeMine => 'Les miens';

  @override
  String get hypeNoneTitle => 'Aucun objectif en cours';

  @override
  String get hypeNoneBody =>
      'Quand un créateur lance un objectif, il apparaît ici jusqu\'à ce que le palier tombe.';

  @override
  String get hypeMineEmpty => 'Rien pour le moment';

  @override
  String get hypeMineEmptyBody =>
      'Tes objectifs et ceux que tu as soutenus apparaîtront ici.';

  @override
  String get hypeUnavailable => 'Objectifs indisponibles';

  @override
  String get hypeCreator => 'Créateur';

  @override
  String get hypeTierReached => 'Palier atteint';

  @override
  String get hypeGoal => 'Objectif';

  @override
  String get hypeNotFound => 'Objectif introuvable';

  @override
  String get hypeMaybeRemoved => 'Il a peut-être été retiré.';

  @override
  String get hypeUnlocked => 'Le palier est tombé. La promesse est débloquée.';

  @override
  String get hypeContribute => 'Faire avancer la barre';

  @override
  String get hypePushers => 'Ceux qui poussent';

  @override
  String get hypeBeFirst => 'Personne encore. Sois le premier.';

  @override
  String get hypeContributor => 'Contributeur';

  @override
  String commonDueToYou(int amount) {
    return 'Te revient : $amount FCFA';
  }

  @override
  String get commonManualPayout =>
      'Le versement se fait par l\'équipe Pokou, sur demande.';

  @override
  String get hypeStepTogetherTitle => 'Tout le monde pousse ensemble';

  @override
  String get hypeStepTogetherBody =>
      'Chaque participation fait monter la barre, et tout le monde voit le palier tomber en même temps.';

  @override
  String get hypeStepPromiseTitle => 'Ce que tu promets';

  @override
  String get hypeStepPromiseBody =>
      'Visible avant que quiconque ne paie. C\'est ton engagement si l\'objectif est atteint.';

  @override
  String get hypeStepOneTitle => 'Un seul objectif à la fois';

  @override
  String get hypeStepOneBody =>
      'Deux objectifs simultanés mettraient tes contributeurs en concurrence avec eux-mêmes.';

  @override
  String get commonTitle => 'Titre';

  @override
  String get hypeTitleExample => 'Ex : 100 000 et je chante';

  @override
  String get hypePromiseLabel => 'Ce que tu débloques si l\'objectif tombe';

  @override
  String get hypePromiseHint =>
      'Sois précis : c\'est ce que tes contributeurs achètent.';

  @override
  String get hypeGoalAmount => 'Objectif en FCFA';

  @override
  String get commonDuration => 'Durée';

  @override
  String get hypeLaunchAction => 'Lancer';

  @override
  String get hypeFieldsNeeded =>
      'Titre, promesse et objectif sont nécessaires.';

  @override
  String get hypeAlreadyRunning => 'Tu as déjà un objectif en cours.';

  @override
  String get hypeContributeNote =>
      'Ta participation fait avancer la barre et débloque un contenu. Elle n\'est pas remboursable.';

  @override
  String get commonAmount => 'Montant';

  @override
  String hypeJoinForAmount(int amount) {
    return 'Participer — $amount FCFA';
  }

  @override
  String get hypePaymentPending =>
      'La barre avancera dès la confirmation du paiement.';

  @override
  String get ceremonyWedding => 'Mariage';

  @override
  String get ceremonyBaptism => 'Baptême';

  @override
  String get ceremonyFuneral => 'Deuil';

  @override
  String get ceremonyOther => 'Autre';

  @override
  String get ceremonyTitle => 'Cagnottes';

  @override
  String get ceremonySubtitle => 'Les cotisations, sans les relances';

  @override
  String get ceremonyNew => 'Nouvelle cagnotte';

  @override
  String get ceremonyUnavailable => 'Cagnottes indisponibles';

  @override
  String get ceremonyNone => 'Aucune cagnotte';

  @override
  String get ceremonyNoneBody =>
      'Mariage, baptême, deuil : crée la cagnotte, invite, et chacun contribue comme il peut.';

  @override
  String ceremonyGoalHint(int amount) {
    return 'Objectif indicatif : $amount FCFA';
  }

  @override
  String get ceremonyOne => 'Cagnotte';

  @override
  String get ceremonyNotFound => 'Cagnotte introuvable';

  @override
  String get ceremonyMaybeClosed => 'Elle a peut-être été clôturée.';

  @override
  String get ceremonyJoin => 'Participer';

  @override
  String get ceremonyClose => 'Clôturer la cagnotte';

  @override
  String get ceremonyContributions => 'Participations';

  @override
  String get ceremonyNobodyYet => 'Personne n\'a encore participé.';

  @override
  String get ceremonyAnonGift => 'Participation anonyme';

  @override
  String get ceremonyContributor => 'Contributeur';

  @override
  String get ceremonyCollected => 'collectés';

  @override
  String get ceremonyYouOrganize => 'tu organises';

  @override
  String get ceremonyNewSubtitle =>
      'Tu suis les participations. Pokou n\'envoie aucune relance à ceux qui n\'ont pas donné.';

  @override
  String get ceremonyOccasion => 'Occasion';

  @override
  String get ceremonyTitleExample => 'Ex : Mariage de Kossi et Ama';

  @override
  String get ceremonyFewWords => 'Quelques mots (facultatif)';

  @override
  String get ceremonyFewWordsHint =>
      'La date, le lieu, à quoi servira l\'argent.';

  @override
  String get ceremonyGoalOptional => 'Objectif en FCFA (facultatif)';

  @override
  String get ceremonyGoalNote =>
      'Indicatif : la cagnotte continue d\'accepter au-delà.';

  @override
  String get ceremonyCreate => 'Créer la cagnotte';

  @override
  String get ceremonyNeedTitle => 'Donne un titre à la cagnotte.';

  @override
  String ceremonyJoinTo(String title) {
    return 'Participer — $title';
  }

  @override
  String get ceremonyOtherAmount => 'Ou un autre montant';

  @override
  String get ceremonyWordOptional => 'Un mot (facultatif)';

  @override
  String get ceremonyWordHint => 'Ce que tu veux leur dire';

  @override
  String get ceremonyAnonToggle => 'Participer anonymement';

  @override
  String get ceremonyAnonNote =>
      'Ton nom sera masqué. Le montant reste dans le total.';

  @override
  String ceremonyJoinAmount(int amount) {
    return 'Participer — $amount FCFA';
  }

  @override
  String get ceremonyMinimum => 'Le minimum est de 100 FCFA.';

  @override
  String get ceremonyPaymentPending =>
      'Ta participation apparaîtra dès la confirmation du paiement.';

  @override
  String get vipSubtitle => 'Tes abonnés, ton espace';

  @override
  String get vipDiscover => 'Découvrir';

  @override
  String get vipMySubs => 'Mes abonnements';

  @override
  String get vipMyRoom => 'Mon salon';

  @override
  String get vipNoRoomOpen => 'Aucun salon ouvert';

  @override
  String get vipNoRoomOpenBody =>
      'Les salons que des créateurs ouvrent apparaîtront ici.';

  @override
  String get vipNoSub => 'Aucun abonnement';

  @override
  String get vipNoSubBody =>
      'Abonne-toi à un salon pour retrouver ici tout ce que son créateur publie.';

  @override
  String get vipUnavailable => 'Salons indisponibles';

  @override
  String get vipCreator => 'Créateur';

  @override
  String vipUntil(String date) {
    return 'Jusqu\'au $date';
  }

  @override
  String get vipPaymentPending =>
      'Le salon s\'ouvrira dès la confirmation du paiement.';

  @override
  String get vipRoom => 'Salon';

  @override
  String get vipNotFound => 'Salon introuvable';

  @override
  String get vipMaybeClosed => 'Il a peut-être été fermé.';

  @override
  String get vipStepAllTitle => 'Tout ce qui est publié ici';

  @override
  String get vipStepAllBody =>
      'Tu vois immédiatement les publications déjà en ligne, et celles qui suivront.';

  @override
  String get vipStepDaysTitle => 'Trente jours';

  @override
  String get vipStepDaysBody =>
      'L\'accès s\'arrête tout seul au terme. Rien ne continue sans que tu le décides.';

  @override
  String get vipStepNoRenewTitle => 'Aucune reconduction automatique';

  @override
  String get vipStepNoRenewBody =>
      'Pokou ne conserve pas ton moyen de paiement. Pour continuer, tu repaies, une fois.';

  @override
  String vipSubscribeFor(int amount) {
    return 'S\'abonner — $amount FCFA';
  }

  @override
  String get vipLockedTitle => 'Contenu réservé aux abonnés';

  @override
  String get vipLockedBody =>
      'Le reste du salon s\'ouvre dès la confirmation du paiement.';

  @override
  String get vipNothingYet => 'Rien encore';

  @override
  String get vipNothingYetBody => 'Ce salon n\'a pas encore de publication.';

  @override
  String get vipPosts => 'Publications';

  @override
  String get vipRoomUnavailable => 'Salon indisponible';

  @override
  String get vipOpenYourRoom => 'Ouvre ton salon';

  @override
  String get vipOpenYourRoomBody =>
      'Tes abonnés paient une fois pour trente jours et voient tout ce que tu publies ici. Tu fixes le prix.';

  @override
  String get vipOpenAction => 'Ouvrir mon salon';

  @override
  String get vipPublish => 'Publier';

  @override
  String get vipSeeMyRoom => 'Voir mon salon';

  @override
  String get vipOpen => 'Ouvert';

  @override
  String get vipClosed => 'Fermé';

  @override
  String get vipEarnings => 'Tes revenus';

  @override
  String vipCollected(int amount) {
    return '$amount FCFA collectés';
  }

  @override
  String get vipDueNote =>
      'Montant qui te revient. Le versement se fait par l\'équipe Pokou, sur demande.';

  @override
  String get vipEditRoom => 'Modifier mon salon';

  @override
  String get vipPriceNote =>
      'Un nouveau prix ne s\'applique qu\'aux abonnements suivants : chacun a payé le sien d\'avance.';

  @override
  String get vipRoomName => 'Nom du salon';

  @override
  String get vipRoomNameHint => 'Ex : Les coulisses';

  @override
  String get vipPitchLabel => 'Ce que tes abonnés y trouveront';

  @override
  String get vipPitchNote =>
      'Visible avant de payer — c\'est ce qui donne envie de s\'abonner.';

  @override
  String get vipPitchHint => 'Des photos, des annonces, des messages vocaux…';

  @override
  String get vipMonthlyPrice => 'Prix mensuel en FCFA';

  @override
  String get vipAcceptNew => 'Accepter de nouveaux abonnés';

  @override
  String get vipAcceptNewNote =>
      'Tes abonnés actuels gardent leur accès jusqu\'au terme.';

  @override
  String get vipFieldsNeeded => 'Nom, description et prix sont nécessaires.';

  @override
  String get vipPublishTitle => 'Publier dans mon salon';

  @override
  String get vipPublishNote => 'Visible uniquement par tes abonnés en cours.';

  @override
  String get vipYourMessage => 'Ton message';

  @override
  String get vipShareHint => 'Ce que tu veux partager';

  @override
  String vipEarningsSummary(int count, int amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abonnements',
      one: '1 abonnement',
    );
    return '$_temp0 • $amount FCFA collectés';
  }

  @override
  String get datesUnavailable => 'Sorties indisponibles';

  @override
  String get datesNone => 'Aucune sortie prévue';

  @override
  String get datesNoneBody =>
      'Une fois la salle passée, propose un endroit. Tu paies d\'avance, et l\'argent n\'est versé qu\'une fois que vous confirmez tous les deux.';

  @override
  String get datesNotNow => 'Ce n\'est pas le moment pour ce geste.';

  @override
  String get datesCancelTitle => 'Annuler la sortie ?';

  @override
  String get datesCancelFree =>
      'Tu es à plus de 24 h : tu seras intégralement remboursé.';

  @override
  String get datesCancelLate =>
      'Il reste moins de 24 h. L\'établissement a déjà réservé, ton paiement lui reste acquis.';

  @override
  String get datesKeep => 'Garder';

  @override
  String get datesCancelAction => 'Annuler la sortie';

  @override
  String get datesAwaitingPayment => 'En attente de paiement';

  @override
  String get datesPaidToConfirm => 'Payé — à confirmer';

  @override
  String get datesDone => 'Terminé';

  @override
  String get datesRefunded => 'Remboursé';

  @override
  String get datesNoShow => 'Lapin signalé';

  @override
  String get datesCancelled => 'Annulé';

  @override
  String get datesOne => 'Sortie';

  @override
  String datesWithPeer(String venue, String name) {
    return '$venue • avec $name';
  }

  @override
  String get datesYourMatch => 'ton match';

  @override
  String get datesWentWell => 'Ça s\'est bien passé';

  @override
  String get datesYouConfirmed =>
      'Tu as confirmé. On attend la confirmation de l\'autre.';

  @override
  String get datesNoShowAction => 'Il n\'est pas venu';

  @override
  String get datesVoucher => 'Ton bon, à donner sur place';

  @override
  String get datesPickBoth => 'Choisis une formule et un moment.';

  @override
  String get datesVoucherPending =>
      'Ton bon sera émis dès la confirmation du paiement.';

  @override
  String get datesBookingFailed => 'La réservation n\'a pas abouti.';

  @override
  String get datesWhereTo => 'Où allez-vous ?';

  @override
  String get datesStepPayTitle => 'Tu paies d\'avance, rien n\'est versé';

  @override
  String get datesStepPayBody =>
      'L\'argent est bloqué. Il ne part chez l\'établissement que si vous confirmez tous les deux.';

  @override
  String get datesStepCancelTitle => 'Annulation libre à plus de 24 h';

  @override
  String get datesStepCancelBody =>
      'Remboursement intégral. En deçà, l\'établissement a déjà réservé et garde ton paiement.';

  @override
  String get datesStepNoShowTitle => 'Si l\'autre ne vient pas';

  @override
  String get datesStepNoShowBody =>
      'La moitié te revient. L\'application ne prend rien sur un rendez-vous manqué.';

  @override
  String get datesThePackage => 'La formule';

  @override
  String get datesPacksUnavailable =>
      'Les formules ne sont pas disponibles pour le moment.';

  @override
  String get datesNoPackNearby =>
      'Aucune formule n\'est proposée près de chez toi pour l\'instant.';

  @override
  String get datesWhen => 'Quand ?';

  @override
  String get datesPickWhen => 'Choisir la date et l\'heure';

  @override
  String get datesBook => 'Réserver';

  @override
  String datesBookAmount(int amount) {
    return 'Réserver — $amount FCFA';
  }

  @override
  String get roomNeedMic =>
      'Sans micro, il n\'y a que les stickers — la salle est vocale.';

  @override
  String get roomVoiceFailed => 'Le vocal n\'est pas parti.';

  @override
  String get roomBothYes =>
      'C\'est parti. Tu peux maintenant proposer une sortie.';

  @override
  String get roomWaitingOther =>
      'C\'est noté. On attend sa réponse avant la fin du compte à rebours.';

  @override
  String get roomExtendPending =>
      'Dix minutes de plus dès la confirmation du paiement.';

  @override
  String get roomTitle => 'Salle d\'entrée';

  @override
  String get roomNotFound => 'Salle introuvable';

  @override
  String get roomMaybeClosed => 'Elle s\'est peut-être refermée.';

  @override
  String get roomVoiceOnly => 'Vocaux et stickers seulement';

  @override
  String get roomTimeUp => 'Le temps est écoulé.';

  @override
  String roomTimeLeft(String clock) {
    return 'Il reste $clock pour décider ensemble';
  }

  @override
  String get roomSaySomething => 'Dites quelque chose';

  @override
  String get roomNoTextBody =>
      'Pas de texte ici : un vocal ou un sticker. C\'est ce qui fait la différence entre une vraie personne et un message recopié.';

  @override
  String get roomVoice => 'Vocal';

  @override
  String get roomWaitingReply => 'En attente de sa réponse';

  @override
  String roomExtendFor(int amount) {
    return 'Dix minutes de plus — $amount FCFA';
  }

  @override
  String get roomBothSaidYes => 'Vous avez tous les deux dit oui.';

  @override
  String get roomSaved => 'Le match est sauvé. Tu peux proposer une sortie.';

  @override
  String get roomClosedNoAnswer => 'La salle s\'est refermée sans réponse.';

  @override
  String get roomSuggestDate => 'Proposer une sortie';

  @override
  String get safetyCheckin => 'Tout va bien ?';

  @override
  String get safetyCheckinBody =>
      'Sans réponse de ta part dans les cinq minutes, ton cercle de sécurité sera prévenu avec ta position.';

  @override
  String get safetyAllGood => 'Oui, tout va bien';

  @override
  String get safetyCircleAlerted => 'Ton cercle a été prévenu.';

  @override
  String get safetyNoCircle =>
      'Alerte enregistrée. Ajoute des proches pour qu\'ils soient prévenus la prochaine fois.';

  @override
  String get safetyWhoToAlert => 'Qui prévenir ?';

  @override
  String get safetyWhoToAlertBody =>
      'Ces personnes recevront ta position en direct si tu déclenches une alerte.';

  @override
  String get safetyTitle => 'Sécurité';

  @override
  String get safetySubtitle => 'Qui est prévenu si ça tourne mal';

  @override
  String get safetyQuietAlert => 'Alerte discrète';

  @override
  String get safetyQuietAlertBody =>
      'Prévient ton cercle avec ta position. Rien ne s\'affiche à l\'écran de ton téléphone.';

  @override
  String get safetyTrigger => 'Déclencher une alerte';

  @override
  String get safetyMyCircle => 'Mon cercle';

  @override
  String get safetyThreeEnough => 'Trois personnes suffisent';

  @override
  String get safetyNobodyYet =>
      'Personne pour l\'instant. Sans cercle, une alerte est enregistrée mais ne prévient personne.';

  @override
  String get safetyAddSomeone => 'Ajouter quelqu\'un';

  @override
  String get wingmanTitle => 'Avis de potes';

  @override
  String get wingmanAnon => 'Ton avis reste anonyme';

  @override
  String get wingmanUnavailable => 'Demandes indisponibles';

  @override
  String get wingmanNothing => 'Rien à valider';

  @override
  String get wingmanNothingBody =>
      'Quand un ami te demandera ce que tu penses d\'un profil, il apparaîtra ici.';

  @override
  String wingmanAsksYou(String name) {
    return '$name demande ton avis';
  }

  @override
  String get wingmanMeh => 'Bof';

  @override
  String get wingmanWorthIt => 'Ça vaut le coup';

  @override
  String get wingmanPrivacy =>
      'Ton ami verra seulement si le groupe valide, jamais qui a répondu quoi.';

  @override
  String get marketLocationOff => 'Service de localisation désactivé.';

  @override
  String get marketGpsDenied => 'Permission GPS refusée.';

  @override
  String get marketGpsApplied => 'Localisation GPS appliquée.';

  @override
  String get marketGpsFailed => 'Impossible de récupérer ta position.';

  @override
  String get marketYourArea => 'Ta zone';

  @override
  String get marketCityOrArea => 'Ville et quartier';

  @override
  String get marketLocationCleared => 'Localisation désactivée.';

  @override
  String get marketUseGps => 'Utiliser ma position GPS';

  @override
  String get marketApply => 'Appliquer';

  @override
  String marketRemoveProduct(String name) {
    return 'Retirer « $name » ?';
  }

  @override
  String get marketProductUnavailable => 'Produit indisponible.';

  @override
  String get marketPaymentUnavailable => 'Paiement Mobile Money indisponible.';

  @override
  String get marketCheckoutUnreachable => 'Checkout Mobile Money inaccessible.';

  @override
  String get marketBoostDone => 'Paiement effectué : annonce sponsorisée.';

  @override
  String get marketBoostPending => 'Paiement du boost en attente.';

  @override
  String get marketBoostFailed => 'Boost impossible pour le moment.';

  @override
  String get marketTitle => 'Assimé';

  @override
  String get marketBecomeSeller => 'Devenir vendeur vérifié';

  @override
  String get marketAddProduct => 'Ajouter un produit';

  @override
  String get marketAroundYou => 'Près de chez toi';

  @override
  String get marketMyGps => 'Ma position GPS';

  @override
  String get marketPickArea => 'Choisir une zone';

  @override
  String get marketNearYou => 'Près de chez toi';

  @override
  String get marketUnavailable => 'Marketplace indisponible.';

  @override
  String get marketNoProduct => 'Aucun produit publié.';

  @override
  String get marketNoMatch => 'Aucun produit ne correspond à cette recherche.';

  @override
  String get marketAllShown => 'Tous les produits sont affichés';

  @override
  String get marketMyCatalogue => 'Mon catalogue';

  @override
  String get marketSwipeCatalogue => 'Glisse pour voir toutes tes annonces';

  @override
  String get marketCatalogueEmpty => 'Tu n\'as pas encore d\'annonce';

  @override
  String get marketCatalogueEmptyBody =>
      'Publie ta première annonce pour commencer à vendre !';

  @override
  String get marketBoosted => 'Sponsorisé';

  @override
  String get vitrineSeeProduct => 'Voir l\'article';

  @override
  String get vitrineHint => 'Touche l\'article pour l\'ouvrir';

  @override
  String get vitrineTitle => 'Vitrine du Marché';

  @override
  String get versesMorning => 'Verset du matin';

  @override
  String get versesEvening => 'Verset du soir';

  @override
  String get versesChannel => 'Versets du jour';

  @override
  String get versesChannelDesc => 'Les versets de 6 h et de 18 h';

  @override
  String get versesSchedule => 'Chaque jour à 6 h et à 18 h';

  @override
  String get versesThisMorning => 'Ce matin';

  @override
  String get versesThisEvening => 'Ce soir';

  @override
  String get versesBibleTitle => 'Versets bibliques';

  @override
  String get versesQuranTitle => 'Versets coraniques';

  @override
  String get versesShare => 'Partager';

  @override
  String get versesOfflineHint =>
      'Les versets arrivent même sans connexion : ils sont déjà sur ton téléphone.';

  @override
  String get marketBoosted48h => 'Sponsorisé';

  @override
  String get marketBoost => 'Mettre en avant';

  @override
  String get marketRemove => 'Retirer';

  @override
  String get marketGpsSaved => 'Position GPS enregistrée.';

  @override
  String get marketNameAndPrice => 'Un nom et un prix sont nécessaires.';

  @override
  String get marketEditProduct => 'Modifier le produit';

  @override
  String get marketMainPhoto => 'Photo principale';

  @override
  String get marketOtherPhotos => 'Autres photos';

  @override
  String get marketDescription => 'Description';

  @override
  String get marketCurrency => 'Devise';

  @override
  String get marketCategory => 'Catégorie';

  @override
  String get marketPickCategory => 'Choisir une catégorie';

  @override
  String get marketSpecifyCategory => 'Préciser la catégorie';

  @override
  String marketGpsCoords(String lat, String lon) {
    return 'Coordonnées GPS : $lat, $lon';
  }

  @override
  String get marketUploadingPhoto => 'Envoi de la photo…';

  @override
  String get marketAddPhoto => 'Ajouter une photo';

  @override
  String get groupEditName => 'Modifier le nom';

  @override
  String get groupAddPhoto => 'Ajouter une photo';

  @override
  String get groupChangePhoto => 'Changer la photo';

  @override
  String get groupRemovePhoto => 'Retirer la photo';

  @override
  String get groupNoLink => 'Aucun lien actif';

  @override
  String get groupLinkActive => 'Un lien est actif';

  @override
  String get groupCreator => 'Créateur';

  @override
  String get groupAdmin => 'Administrateur';

  @override
  String get groupAddMembers => 'Ajouter des participants';

  @override
  String get groupLeave => 'Quitter le groupe';

  @override
  String get groupName => 'Nom du groupe';

  @override
  String get groupCopyLink => 'Copier le lien';

  @override
  String get groupRegenLink => 'Régénérer le lien';

  @override
  String get groupDisableLink => 'Désactiver le lien';

  @override
  String get groupLinkCopied => 'Lien copié.';

  @override
  String get groupLinkDisabled => 'Lien désactivé.';

  @override
  String get groupAllContactsIn =>
      'Tous tes contacts Pokou sont déjà dans ce groupe.';

  @override
  String get groupAddToGroup => 'Ajouter au groupe';

  @override
  String groupMembersAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants ajoutés.',
      one: 'Participant ajouté.',
    );
    return '$_temp0';
  }

  @override
  String get groupLeaveTitle => 'Quitter le groupe ?';

  @override
  String groupLeaveBody(String name) {
    return 'Tu ne recevras plus les messages de « $name ». Tes messages restent chez les autres membres, et les administrateurs sont prévenus.';
  }

  @override
  String get groupLeaveAction => 'Quitter';

  @override
  String get groupNoMessage => 'Aucun message. Lance la discussion.';

  @override
  String get groupNotEncryptedNotice =>
      'Chiffré de bout en bout : seuls les membres peuvent lire ces messages.';

  @override
  String get botLabel => 'Bot';

  @override
  String get botConversationNotice =>
      'Tu écris au bot d\'une entreprise. Ces messages ne sont pas chiffrés de bout en bout : l\'entreprise lit ce que tu lui envoies.';

  @override
  String get groupAdminsOnly => 'Réservé aux administrateurs';

  @override
  String get groupCallOngoing => 'Appel en cours';

  @override
  String get communityEdit => 'Modifier la communauté';

  @override
  String get commonName => 'Nom';

  @override
  String get communityEditFailed => 'Modification impossible.';

  @override
  String get communityAddGroup => 'Ajouter un groupe';

  @override
  String get communityNewGroup => 'Créer un nouveau groupe';

  @override
  String get communityAttachGroup => 'Rattacher un groupe existant';

  @override
  String communityDetachTitle(String name) {
    return 'Détacher « $name » ?';
  }

  @override
  String get communityDetachBody =>
      'Le groupe quitte la communauté mais continue d\'exister : sa conversation et ses participants ne changent pas.';

  @override
  String get communityDetach => 'Détacher';

  @override
  String get communityDetachFailed => 'Impossible de détacher ce groupe.';

  @override
  String get communityLinkNote =>
      'Qui a ce lien rejoint la communauté et son groupe Annonces — pas les autres groupes, qui restent à rejoindre un par un.';

  @override
  String get communityActionFailed => 'Action impossible.';

  @override
  String get communityLeaveTitle => 'Quitter la communauté ?';

  @override
  String get communityLeaveBody =>
      'Tu ne recevras plus ses annonces. Les groupes que tu as rejoints restent les tiens.';

  @override
  String get communityLeave => 'Quitter la communauté';

  @override
  String get communityLeaveFailed => 'Impossible de quitter la communauté.';

  @override
  String get communityOne => 'Communauté';

  @override
  String get communityUnavailable =>
      'Communauté indisponible — vérifie ta connexion.';

  @override
  String get communityGroups => 'GROUPES';

  @override
  String get communityAnnouncements => 'Annonces · réservé aux administrateurs';

  @override
  String get communityOnlyAdminGroups =>
      'Seuls les groupes que tu administres peuvent rejoindre une communauté.';

  @override
  String get channelPostsUnavailable => 'Publications indisponibles.';

  @override
  String get channelReactionFailed => 'Réaction non enregistrée.';

  @override
  String get channelPostFailed => 'Publication impossible.';

  @override
  String get channelEditPost => 'Modifier la publication';

  @override
  String get channelEditTooOld =>
      'Modification impossible — publication trop ancienne.';

  @override
  String get channelDeletePost => 'Supprimer la publication ?';

  @override
  String get channelDeleteBody => 'Elle disparaîtra pour tous les abonnés.';

  @override
  String get channelDeleteFailed => 'Suppression impossible.';

  @override
  String get channelLinkCopied => 'Lien de la chaîne copié.';

  @override
  String get channelLinkUnavailable => 'Lien indisponible.';

  @override
  String get channelEdit => 'Modifier la chaîne';

  @override
  String get channelPublish => 'Publier';

  @override
  String channelFollowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abonnés',
      one: '1 abonné',
    );
    return '$_temp0';
  }

  @override
  String get channelFollowing => 'Abonné';

  @override
  String get channelEdited => '· modifié';

  @override
  String get channelImageFailed => 'Image non envoyée.';

  @override
  String get channelNewPost => 'Nouvelle publication';

  @override
  String get channelPostHint => 'Ton annonce…';

  @override
  String pollAnswerN(int index) {
    return 'Réponse $index';
  }

  @override
  String get pollAddAnswer => 'Ajouter une réponse';

  @override
  String get pollMultiple => 'Plusieurs réponses possibles';

  @override
  String get pollAddImage => 'Ajouter une image';

  @override
  String get pollRemove => 'Retirer le sondage';

  @override
  String get pollOne => 'Sondage';

  @override
  String get pollQuestion => 'Ta question';

  @override
  String get commonSending => 'Envoi…';

  @override
  String channelPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count publications',
      one: '1 publication',
    );
    return '$_temp0';
  }

  @override
  String get lockChooseCode => 'Choisir un code';

  @override
  String get lockCodeRule =>
      '4 à 8 chiffres. Le code ne quitte jamais ce téléphone et ne peut pas être retrouvé — en cas d\'oubli, le verrou se lève en vérifiant ton numéro de téléphone.';

  @override
  String get lockCode => 'Code';

  @override
  String get lockConfirmCode => 'Confirmer le code';

  @override
  String get lockTooShort => 'Le code doit faire au moins 4 chiffres.';

  @override
  String get lockMismatch => 'Les deux codes ne correspondent pas.';

  @override
  String get lockCurrentCode => 'Code actuel';

  @override
  String get lockValidate => 'Valider';

  @override
  String get lockEnabledToast => 'Verrouillage activé.';

  @override
  String get lockSaveFailed => 'Impossible d\'enregistrer le code.';

  @override
  String get lockEnterCurrent => 'Saisir le code actuel';

  @override
  String get lockWrongCode => 'Code incorrect.';

  @override
  String get lockCodeChanged => 'Code modifié.';

  @override
  String get lockEnterToDisable => 'Saisir le code pour désactiver';

  @override
  String get lockDisabledToast => 'Verrouillage désactivé.';

  @override
  String get lockTitle => 'Verrouillage de l\'application';

  @override
  String get lockByCode => 'Verrouiller par code';

  @override
  String get lockOn => 'Activé';

  @override
  String get lockOff => 'Désactivé';

  @override
  String get lockChangeCode => 'Changer le code';

  @override
  String get lockFootnoteKeystore =>
      'Pokou demande le code à chaque retour au premier plan. Le code est gardé dans le coffre sécurisé du système (Keystore), pas envoyé au serveur : il protège l\'écran, pas les données de l\'appareil lui-même.';

  @override
  String get lockFootnoteBiometrics =>
      'L\'empreinte digitale n\'est pas encore proposée — elle demande un changement de configuration Android (FlutterFragmentActivity et la permission USE_BIOMETRIC).';

  @override
  String get lockScreenTitle => 'Pokou est verrouillé';

  @override
  String get lockEnterToContinue => 'Saisis ton code pour continuer.';

  @override
  String get lockUnlock => 'Déverrouiller';

  @override
  String get lockForgotQuestion => 'Code oublié ?';

  @override
  String get lockSendFailed => 'Envoi impossible — vérifie ta connexion.';

  @override
  String get lockRemovedToast =>
      'Verrouillage retiré. Tu peux choisir un nouveau code dans Profil.';

  @override
  String get lockVerifyFailed =>
      'Vérification impossible — vérifie ta connexion.';

  @override
  String get lockLogoutQuestion => 'Se déconnecter ?';

  @override
  String get lockLogoutBody =>
      'À utiliser si tu n\'as plus accès à ce numéro. Tes discussions restent sur le serveur, mais il faudra un numéro joignable pour te reconnecter.';

  @override
  String get lockLogout => 'Se déconnecter';

  @override
  String get lockForgotTitle => 'Code oublié';

  @override
  String get lockNoPhoneOnDevice =>
      'Impossible de retrouver ton numéro sur ce téléphone.';

  @override
  String lockEnterSentCode(String phone) {
    return 'Saisis le code envoyé au $phone par SMS et WhatsApp.';
  }

  @override
  String lockForgotExplain(String phone) {
    return 'Le code de verrouillage n\'est stocké que sur ce téléphone et ne peut pas être retrouvé. Pour lever le verrou, vérifie ton numéro $phone.';
  }

  @override
  String get lockLift => 'Lever le verrouillage';

  @override
  String get lockSendCode => 'Envoyer un code';

  @override
  String get lockResendCode => 'Renvoyer le code';

  @override
  String get lockNoAccessToNumber => 'Je n\'ai plus accès à ce numéro';

  @override
  String get notifInApp => 'Dans l\'application';

  @override
  String get notifMessages => 'Messages';

  @override
  String get notifMessagesSub => 'Conversations individuelles';

  @override
  String get notifMessagesSemantic => 'Notifications de messages';

  @override
  String get notifGroups => 'Groupes';

  @override
  String get notifGroupsSub => 'Conversations de groupe';

  @override
  String get notifGroupsSemantic => 'Notifications de groupes';

  @override
  String get notifCallsSub => 'Appels audio et vidéo entrants';

  @override
  String get notifCallsSemantic => 'Notifications d\'appels';

  @override
  String get notifSound => 'Son et vibration';

  @override
  String get notifSoundSemantic => 'Son des notifications';

  @override
  String get notifCallsFootnote =>
      'Couper les appels ici ne supprime que la bannière affichée quand Pokou est ouvert : un appel entrant continue de sonner en plein écran, sinon tu manquerais des appels sans le savoir.';

  @override
  String get notifSystem => 'Système';

  @override
  String get notifWebEnable => 'Activer les notifications Web';

  @override
  String get notifWebEnableSub =>
      'Autoriser ce navigateur à recevoir les notifications Pokou.';

  @override
  String get notifWebEnabled => 'Notifications du navigateur activées.';

  @override
  String get notifWebEnableFailed =>
      'Impossible d\'activer les notifications. Vérifie les réglages de ce site dans le navigateur.';

  @override
  String get notifAndroidSettings => 'Réglages Android';

  @override
  String get notifAndroidSettingsSub => 'Autorisation, canaux, son par canal';

  @override
  String get notifSystemFootnote =>
      'Quand Pokou est fermé, c\'est Android qui affiche les notifications reçues, sans passer par l\'application : seuls les réglages système ci-dessus peuvent les modifier.';

  @override
  String get devicesRemoveTitle => 'Retirer cet appareil ?';

  @override
  String get devicesRemoveCurrentBody =>
      'Ce téléphone ne recevra plus de notifications tant que tu n\'ouvriras pas Pokou à nouveau.';

  @override
  String get devicesRemoveOtherBody =>
      'Cet appareil ne recevra plus de notifications. Il reste connecté jusqu\'à sa prochaine déconnexion.';

  @override
  String get devicesRemove => 'Retirer';

  @override
  String get devicesRemoveFailed => 'Impossible de retirer cet appareil.';

  @override
  String get devicesTitle => 'Appareils connectés';

  @override
  String get devicesUnavailable =>
      'Liste indisponible — vérifie ta connexion, puis tire pour rafraîchir.';

  @override
  String get devicesEmpty =>
      'Aucun appareil enregistré pour les notifications. Elles s\'activent à la première ouverture de Pokou sur un appareil.';

  @override
  String get devicesThisDevice => ' · cet appareil';

  @override
  String devicesLastSeen(String date, String hint) {
    return 'Actif le $date · …$hint';
  }

  @override
  String get devicesFootnote =>
      'Un appareil apparaît ici dès qu\'il s\'enregistre pour les notifications push. Le retirer coupe ses notifications ; cela ne ferme pas sa session, qui expire d\'elle-même.';

  @override
  String get devicesBrowser => 'Navigateur';

  @override
  String devicesTodayAt(String time) {
    return 'aujourd\'hui à $time';
  }

  @override
  String get storageNoCachedMedia => 'Aucun média en cache.';

  @override
  String storageFilesCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers supprimés du cache.',
      one: '1 fichier supprimé du cache.',
    );
    return '$_temp0';
  }

  @override
  String get storageTitle => 'Stockage et données';

  @override
  String get storageCachedMedia => 'Médias en cache';

  @override
  String get storageMediaLabel => 'Photos, vidéos et notes vocales';

  @override
  String get storageComputing => 'Calcul en cours…';

  @override
  String get storageNoFile => 'Aucun fichier';

  @override
  String storageFileCount(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0 · $size';
  }

  @override
  String get storageClearCache => 'Vider le cache';

  @override
  String get storageClearFootnote =>
      'Les fichiers vidés sont retéléchargés à la demande quand tu rouvres la discussion : rien n\'est perdu, seulement libéré.';

  @override
  String get storageMobileData => 'En données mobiles';

  @override
  String get storageDataSaver => 'Économie de données';

  @override
  String get storageDataSaverSub =>
      'Ne pas télécharger les médias automatiquement';

  @override
  String get storageDataSaverFootnote =>
      'Activée, les photos et vidéos reçues attendent que tu les touches pour se télécharger, et les photos que tu envoies sont compressées davantage.';

  @override
  String get profileAvatarFailed =>
      'Impossible de mettre à jour la photo de profil.';

  @override
  String get profileChooseMonitor => 'Choisir un moniteur';

  @override
  String get profileBabaMessaging => 'Messagerie Baba';

  @override
  String profileMonitorAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alertes de $count moniteurs',
      one: 'Alertes de 1 moniteur',
    );
    return '$_temp0';
  }

  @override
  String get profileBabaAssistant => 'Assistant Baba';

  @override
  String get profileShieldModeBody =>
      'Met en attente les appels et met en veilleuse les discussions non prioritaires pendant que tu es concentré. Tes contacts étiquetés Business, Client, Fournisseur ou Boss passent toujours.';

  @override
  String get contactConnectFailed => 'Connexion impossible.';

  @override
  String get contactCallFailed => 'Appel impossible pour l\'instant.';

  @override
  String contactBlockTitle(String name) {
    return 'Bloquer $name ?';
  }

  @override
  String get contactBlockBody =>
      'Cette personne ne pourra plus t\'écrire ni t\'appeler. Elle n\'en sera pas informée.';

  @override
  String get contactActionFailed => 'Action impossible pour le moment.';

  @override
  String get contactSavedToast => 'Contact enregistré';

  @override
  String get contactCall => 'Appel';

  @override
  String get contactSharedTitle => 'Éléments échangés';

  @override
  String get contactSharedMedia => 'Médias';

  @override
  String get contactSharedDocuments => 'Documents';

  @override
  String get contactSharedLinks => 'Liens';

  @override
  String get contactNoMedia => 'Aucune photo ni vidéo échangée.';

  @override
  String get contactNoDocuments => 'Aucun document échangé.';

  @override
  String get contactNoLinks => 'Aucun lien échangé.';

  @override
  String contactCommonGroups(int count) {
    return 'Groupes en commun ($count)';
  }

  @override
  String contactCatalog(int count) {
    return 'Catalogue ($count)';
  }

  @override
  String contactUnblockName(String name) {
    return 'Débloquer $name';
  }

  @override
  String contactBlockName(String name) {
    return 'Bloquer $name';
  }

  @override
  String get contactUnblockHint =>
      'Cette personne peut à nouveau t\'écrire et t\'appeler.';

  @override
  String get contactBlockHint =>
      'Elle ne pourra plus t\'écrire ni t\'appeler, sans en être informée.';

  @override
  String get adNeedTitleBody => 'Donne un titre et un message à ta publicité.';

  @override
  String get adSendFailed => 'La demande n\'a pas pu être envoyée.';

  @override
  String get adCreateTitle => 'Créer une publicité';

  @override
  String get adWhoSeesTitle => 'Qui la verra';

  @override
  String get adWhoSeesBody =>
      'Tous les utilisateurs de Pokou dans Assimé, ou entre deux statuts — à toi de choisir.';

  @override
  String get adReviewTitle => 'Une relecture avant diffusion';

  @override
  String get adReviewBody =>
      'Notre équipe lit chaque campagne avant qu\'elle ne parte. Compte quelques heures.';

  @override
  String get adCountdownTitle => 'Le décompte part de la validation';

  @override
  String get adCountdownBody =>
      'Tes jours de diffusion commencent une fois la campagne acceptée, pas au paiement.';

  @override
  String get adRefundTitle => 'Refusée ? Tu es remboursé';

  @override
  String get adRefundBody =>
      'Si la campagne ne peut pas être diffusée, contacte-nous : la somme t\'est rendue.';

  @override
  String get adTitleHint => 'Ex : Ciment CIMTOGO en promotion';

  @override
  String get adBodyHint => 'Ce que tu proposes, et comment te joindre.';

  @override
  String get adMediaLabel => 'Photo ou vidéo (facultatif)';

  @override
  String get adMediaHint =>
      'Une vidéo de 30 secondes au maximum. Sans image, seul le texte est diffusé.';

  @override
  String get adVideo30s => 'Vidéo 30 s';

  @override
  String get adPlacement => 'Emplacement';

  @override
  String get adPlacementMarket => 'Onglet Marché';

  @override
  String get adPlacementStatus => 'Entre les statuts';

  @override
  String get adDuration => 'Durée';

  @override
  String get adOneWeek => '1 semaine';

  @override
  String get adTwoWeeks => '2 semaines';

  @override
  String get adOneMonth => '1 mois';

  @override
  String get adPayCaption => 'Paiement Mobile Money';

  @override
  String get adPayAction => 'Payer et envoyer';

  @override
  String productInterestedMessage(String name, String price, String currency) {
    return 'Bonjour, je suis intéressé par ton annonce « $name » à $price $currency. Est-elle toujours disponible ?';
  }

  @override
  String get productWriteFailed =>
      'Impossible d\'écrire au vendeur pour l\'instant.';

  @override
  String get productCallFirstWrite => 'Appel impossible — écris-lui d\'abord.';

  @override
  String get productRateSeller => 'Noter ce vendeur';

  @override
  String get productEditReview => 'Modifier mon avis';

  @override
  String get productReviewScope =>
      'L\'avis porte sur le VENDEUR, pas sur un produit : c\'est la confiance dans la personne qui compte, et elle reste même si l\'article quitte le catalogue.';

  @override
  String get productReviewHint => 'Ton commentaire (facultatif)';

  @override
  String get productDeleteReview => 'Supprimer mon avis';

  @override
  String get productReviewFailed => 'Avis non enregistré.';

  @override
  String get productTitle => 'Produit';

  @override
  String get productOpening => 'Ouverture…';

  @override
  String get productDiscuss => 'Discuter';

  @override
  String get productCallAction => 'Appeler';

  @override
  String get productReviews => 'Avis';

  @override
  String get productNoReviewYet => 'Pas encore d\'avis';

  @override
  String productRatingSummary(String rating, int reviews) {
    String _temp0 = intl.Intl.pluralLogic(
      reviews,
      locale: localeName,
      other: '$reviews avis',
      one: '1 avis',
    );
    return '$rating ★ · $_temp0';
  }

  @override
  String productCountSuffix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits',
      one: '1 produit',
    );
    return ' · $_temp0';
  }

  @override
  String get productCertified => 'Compte vérifié par l\'équipe Pokou.';

  @override
  String get productReviewMine => 'Toi';

  @override
  String get verifNeedDocument => 'Ajoute une photo de ta pièce d\'identité.';

  @override
  String get verifTitle => 'Devenir vendeur vérifié';

  @override
  String get verifBadgeTitle => 'Un badge bleu sur tes annonces';

  @override
  String get verifBadgeBody =>
      'Les acheteurs voient que ton identité a été vérifiée par notre équipe.';

  @override
  String get verifWhyTitle => 'Pourquoi ça change tout';

  @override
  String get verifWhyBody =>
      'Un acheteur envoie plus facilement de l\'argent Mobile Money à quelqu\'un dont l\'identité est confirmée qu\'à un inconnu.';

  @override
  String get verifNeedTitle => 'Ce qu\'il faut fournir';

  @override
  String get verifNeedBody =>
      'Une photo nette de ta carte d\'identité, passeport ou permis. Le nom doit être lisible.';

  @override
  String get verifUseTitle => 'Ce que nous en faisons';

  @override
  String get verifUseBody =>
      'Elle est lue par notre équipe pour la seule vérification, n\'apparaît jamais sur ton profil, et n\'est montrée à aucun acheteur.';

  @override
  String get verifOneYearTitle => 'Valable un an';

  @override
  String get verifOneYearBody =>
      'Le badge dure douze mois. Compte quelques jours pour l\'examen du dossier.';

  @override
  String get verifDocumentLabel => 'Ta pièce d\'identité';

  @override
  String get verifPayCaption => 'Paiement Mobile Money · 1 an';

  @override
  String get verifChoosePhoto => 'Choisir une photo';

  @override
  String get verifChange => 'Changer';

  @override
  String get marketRemoveBody =>
      'L\'annonce disparaît d\'Assimé. Tes discussions à son sujet restent lisibles, et les acheteurs qui l\'ont déjà reçue gardent leur historique.';

  @override
  String get marketRemoveFailed => 'L\'annonce n\'a pas pu être retirée.';

  @override
  String get marketImageFailed => 'Image non envoyée — réessaie.';

  @override
  String get marketMainPhotoHint =>
      'C\'est elle qui illustre le produit dans la liste.';

  @override
  String get marketName => 'Nom';

  @override
  String get marketPrice => 'Prix';

  @override
  String get marketNoReviewYet => 'pas encore d\'avis';

  @override
  String get marketSearchHint => 'Rechercher une annonce';

  @override
  String get callLogEmpty => 'Aucun appel pour l\'instant.';

  @override
  String get callLogUnknownUser => 'Utilisateur';

  @override
  String get callStatusMissed => 'Manqué';

  @override
  String get callStatusNoAnswer => 'Sans réponse';

  @override
  String get callStatusDeclined => 'Refusé';

  @override
  String get callStatusReceived => 'Reçu';

  @override
  String get callStatusEnded => 'Terminé';

  @override
  String get callStatusOngoing => 'En cours';

  @override
  String get callStatusOutgoing => 'Appelé';

  @override
  String get callVideoTitle => 'Appel vidéo';

  @override
  String get callAudioTitle => 'Appel audio';

  @override
  String callRedialQuestion(String name) {
    return 'Rappeler $name ?';
  }

  @override
  String get callJoinFailed => 'Connexion à l\'appel impossible.';

  @override
  String get callNobodyToAdd => 'Personne d\'autre à ajouter.';

  @override
  String get callAddToCall => 'Ajouter à l\'appel';

  @override
  String get callAdd => 'Ajouter';

  @override
  String get callAddFailed => 'Impossible d\'ajouter ce participant.';

  @override
  String get callReactionFailed => 'Impossible d\'envoyer cette réaction.';

  @override
  String get callLeaveConfirmTitle => 'Quitter l\'appel ?';

  @override
  String get callLeaveConfirmBody =>
      'Les autres participants peuvent encore parler. Pour revenir à l\'appel, tu peux fermer cet écran sans raccrocher.';

  @override
  String get callYou => 'Toi';

  @override
  String get callContact => 'Contact';

  @override
  String get callConnecting => 'Connexion à l\'appel…';

  @override
  String get callPreparing => 'L\'appel est en cours de préparation';

  @override
  String get callWaiting => 'En attente…';

  @override
  String get callJoinImpossible => 'Impossible de rejoindre l\'appel.';

  @override
  String get callEncryptedJoinFailed =>
      'Cet appel chiffré n\'a pas pu être ouvert sur ce téléphone. L\'appelant en est averti.';

  @override
  String get callIncoming => 'Appel entrant';

  @override
  String callIncomingFrom(String name) {
    return '$name t\'appelle';
  }

  @override
  String get callIncomingGroup => 'Appel de groupe entrant';

  @override
  String get streakSubtitle =>
      'Un jour manqué, quelques minutes pour le rattraper';

  @override
  String get streakUnavailable => 'Chaînes indisponibles';

  @override
  String get streakCheckConnection => 'Vérifie ta connexion et réessaie.';

  @override
  String get streakEmptyTitle => 'Aucune chaîne pour le moment';

  @override
  String get streakEmptyBody =>
      'Échange un message chaque jour avec la même personne : la chaîne démarre au premier aller-retour.';

  @override
  String get streakToRescue => 'À sauver maintenant';

  @override
  String get streakToRescueSub => 'Passé le délai, la chaîne repart de zéro';

  @override
  String get streakMine => 'Mes chaînes';

  @override
  String get streakRunning => 'En cours';

  @override
  String streakRecord(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return 'Record : $_temp0';
  }

  @override
  String get streakLongest => 'Ta plus longue chaîne';

  @override
  String get streakRestorePending =>
      'Ta chaîne repartira dès la confirmation du paiement.';

  @override
  String get streakDeadlinePassed => 'Le délai est peut-être passé.';

  @override
  String streakBroken(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Chaîne de $days jours rompue',
      one: 'Chaîne de 1 jour rompue',
    );
    return '$_temp0';
  }

  @override
  String get streakExpired => 'Le délai est passé. La chaîne repart de zéro.';

  @override
  String streakCountdown(String time) {
    return 'Encore $time pour la sauver';
  }

  @override
  String streakRescueAction(int amount) {
    return 'Sauver la chaîne — $amount FCFA';
  }

  @override
  String get leagueSubtitle => 'Ta ligue monte avec ce que tu reçois';

  @override
  String get leagueUnavailable => 'Classement indisponible';

  @override
  String get leagueRanking => 'Classement';

  @override
  String get leagueProtectPending =>
      'Ta protection sera active dès la confirmation du paiement.';

  @override
  String get leaguePaymentFailed => 'Le paiement n\'a pas pu être lancé.';

  @override
  String get leagueAtTop => 'Tu es au sommet du classement.';

  @override
  String leaguePointsNeeded(int points, String label) {
    return 'Encore $points points pour $label.';
  }

  @override
  String get leagueProtected =>
      'Tes points sont protégés. Rien ne baisse cette semaine.';

  @override
  String get leagueDecayNow => 'Tes points baissent au prochain passage.';

  @override
  String leagueDecayIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tes points baissent dans $days jours sans activité.',
      one: 'Tes points baissent dans 1 jour sans activité.',
    );
    return '$_temp0';
  }

  @override
  String get leagueProtectAction => 'Protéger mes points — 500 FCFA';

  @override
  String get leagueNobodyRanked =>
      'Personne n\'est encore classé. Sois le premier.';

  @override
  String leagueMyRank(int rank, int points) {
    return 'Tu es $rankᵉ avec $points points.';
  }

  @override
  String get reactWith => 'Réagir avec…';

  @override
  String get reactPickEmoji => 'Choisir un émoji sur le clavier';

  @override
  String get reactAction => 'Réagir';

  @override
  String get mediaPoll => 'Sondage';

  @override
  String get mediaContact => 'Contact';

  @override
  String get mediaSharedContact => 'Contact partagé';

  @override
  String get convEdited => '· modifié';

  @override
  String get convFallbackName => 'Conversation';

  @override
  String get convSomeone => 'Quelqu\'un';

  @override
  String get contactsTagFailed => 'Impossible de mettre à jour l\'étiquette.';

  @override
  String get contactsTag => 'Étiqueter';

  @override
  String get contactsTitle => 'Contacts';

  @override
  String get contactsTyping => 'écrit…';

  @override
  String contactsTypingNamed(String name) {
    return '$name écrit…';
  }

  @override
  String contactsPreviewMine(String preview) {
    return 'Toi : $preview';
  }

  @override
  String contactsPreviewSender(String name, String preview) {
    return '$name : $preview';
  }

  @override
  String contactsNotInContacts(String preview) {
    return '$preview · pas dans tes contacts';
  }

  @override
  String get contactsAssistantSub => 'Pose-moi une question sur Pokou.';

  @override
  String get addContactTitle => 'Ajouter un contact';

  @override
  String get addContactName => 'Nom';

  @override
  String get addContactAction => 'Ajouter';

  @override
  String get addContactFirstName => 'Prénom';

  @override
  String get addContactLastName => 'Nom';

  @override
  String get addContactPhone => 'Numéro de téléphone';

  @override
  String get addContactPhoneLocked =>
      'Le numéro de cette discussion. Il ne peut pas être modifié.';

  @override
  String get addContactSaveToPhone => 'Enregistrer aussi sur ce téléphone';

  @override
  String get addContactSaveToPhoneHint =>
      'Le contact apparaîtra dans l\'application Contacts de ton téléphone.';

  @override
  String get addContactNameRequired => 'Indique au moins un prénom ou un nom.';

  @override
  String get addContactInvalidPhone => 'Ce numéro ne semble pas valide.';

  @override
  String get addContactPhoneDenied =>
      'Contact enregistré sur Pokou, mais pas sur ton téléphone : Pokou n\'a pas accès à tes contacts. Tu peux l\'autoriser dans les réglages.';

  @override
  String get addContactPhoneFailed =>
      'Contact enregistré sur Pokou, mais ton téléphone n\'a pas pu l\'ajouter à ses contacts.';

  @override
  String get addContactOpenSettings => 'Réglages';

  @override
  String get addContactPhoneHidden =>
      'Cette personne a masqué son numéro : tu ne peux pas l\'enregistrer dans tes contacts. Tu peux quand même lui répondre.';

  @override
  String get joinLinkTitle => 'Rejoindre par lien';

  @override
  String get joinLinkBody =>
      'Colle le lien qu\'on t\'a envoyé. Groupe ou communauté, on reconnaît lequel.';

  @override
  String get joinLinkContinue => 'Continuer';

  @override
  String get joinLinkUnreadable => 'Lien d\'invitation illisible.';

  @override
  String joinAlreadyMember(String name) {
    return 'Tu es déjà dans « $name ».';
  }

  @override
  String joinGroupQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '1 participant',
    );
    return '$_temp0. Rejoindre ce groupe ?';
  }

  @override
  String get joinAction => 'Rejoindre';

  @override
  String get joinGroupFailed => 'Impossible de rejoindre ce groupe.';

  @override
  String joinCommunityCounts(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members membres',
      one: '1 membre',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups groupes',
      one: '1 groupe',
    );
    return '$_temp0 · $_temp1.';
  }

  @override
  String get joinCommunityBody =>
      'Tu recevras ses annonces. Les autres groupes restent à rejoindre un par un.';

  @override
  String get joinCommunityFailed => 'Impossible de rejoindre cette communauté.';

  @override
  String get newChatOwnNumber => 'C\'est ton propre numéro.';

  @override
  String get phoneLookupFailed => 'Numéro invalide ou vérification impossible.';

  @override
  String get phoneNotOnPokou => 'Ce numéro n\'utilise pas encore Pokou.';

  @override
  String get phoneInviteWhatsApp => 'Inviter par WhatsApp';

  @override
  String get phoneInviteText =>
      'Salut ! Je t\'invite à essayer Pokou, une messagerie privée — télécharge l\'app et ajoute-moi.';

  @override
  String get contactCardTitle => 'Carte de visite';

  @override
  String get viewOnceSeen => 'Consultée';

  @override
  String get viewOnceTapToSee => 'Vue unique — toucher pour voir';

  @override
  String get audioPlayFailed => 'Lecture impossible';

  @override
  String mediaPhotoSize(Object size) {
    return 'Photo · $size';
  }

  @override
  String get mediaTapToDownload => 'Toucher pour télécharger';

  @override
  String get mediaVideoUnavailable => 'Vidéo indisponible';

  @override
  String get mediaOpenDocFailed => 'Impossible d\'ouvrir ce document.';

  @override
  String get mediaOpenRetry => 'Échec de l\'ouverture — toucher pour réessayer';

  @override
  String get dayToday => 'Aujourd\'hui';

  @override
  String get dayYesterday => 'Hier';

  @override
  String get weekdayMonday => 'lundi';

  @override
  String get weekdayTuesday => 'mardi';

  @override
  String get weekdayWednesday => 'mercredi';

  @override
  String get weekdayThursday => 'jeudi';

  @override
  String get weekdayFriday => 'vendredi';

  @override
  String get weekdaySaturday => 'samedi';

  @override
  String get weekdaySunday => 'dimanche';

  @override
  String liveHoursLeft(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours h restantes',
      one: '1 h restante',
    );
    return '$_temp0';
  }

  @override
  String liveMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min restantes',
      one: '1 min restante',
    );
    return '$_temp0';
  }

  @override
  String get liveAlmostOver => 'bientôt terminé';

  @override
  String liveLocation(String remaining) {
    return 'En direct · $remaining';
  }

  @override
  String get openInMaps => 'Ouvrir dans Maps';

  @override
  String get composerEditPhoto => 'Modifier la photo';

  @override
  String get composerEditorFailed => 'L\'éditeur n\'a pas pu s\'ouvrir.';

  @override
  String get composerCropRotate => 'Rogner ou pivoter';

  @override
  String get composerCaptionHint => 'Ajouter une légende…';

  @override
  String composerTo(String name) {
    return 'à $name';
  }

  @override
  String get composerSend => 'Envoyer';

  @override
  String get convOfflineNotCached =>
      'Hors ligne — cette conversation n\'est pas encore en mémoire.';

  @override
  String get convLoadFailed => 'Impossible de charger la conversation.';

  @override
  String get convEmptyEdit => 'Un message vide ne peut pas remplacer un texte.';

  @override
  String get convEditFailed =>
      'Modification impossible — vérifie ta connexion.';

  @override
  String get convOrderUpdateFailed =>
      'Impossible de mettre à jour la commande.';

  @override
  String get convDeleteFailed => 'Impossible de supprimer le message.';

  @override
  String get convForwardFailedMsg => 'Impossible de transférer le message.';

  @override
  String get convOfflineAttachment =>
      'Hors ligne — les pièces jointes exigent une connexion.';

  @override
  String get convAttachmentFailed => 'Pièce jointe non envoyée — réessaie.';

  @override
  String get groupOfflineNotCached =>
      'Hors ligne — ce groupe n\'est pas encore en mémoire.';

  @override
  String get groupLoadFailed => 'Impossible de charger le groupe.';

  @override
  String get groupRenameFailed => 'Impossible de renommer le groupe.';

  @override
  String get groupPhotoFailed => 'Photo du groupe non enregistrée.';

  @override
  String get groupClearPhotoFailed => 'Impossible de retirer la photo.';

  @override
  String get groupRoleFailed => 'Impossible de changer ce rôle.';

  @override
  String get groupInviteCreateFailed =>
      'Impossible de créer le lien d\'invitation.';

  @override
  String get groupInviteRevokeFailed => 'Impossible de désactiver le lien.';

  @override
  String get groupLeaveFailed => 'Impossible de quitter le groupe.';

  @override
  String get groupRemoveMemberFailed => 'Impossible de retirer ce membre.';

  @override
  String get apiNetworkSilent => 'Le réseau ne répond pas';

  @override
  String apiError(int code) {
    return 'Erreur ($code)';
  }

  @override
  String get orderProductDiscussed => 'Article discuté';

  @override
  String get orderValidate => 'Valider la commande';

  @override
  String get orderMarkShipped => 'Marquer comme expédié';

  @override
  String get orderMarkDelivered => 'Marquer comme livré';

  @override
  String get orderBuyerWaiting => 'Cet acheteur attend ta réponse.';

  @override
  String get orderNextStep => 'Étape suivante de la commande.';

  @override
  String get msgNotSentRetry => 'Non envoyé · Réessayer';

  @override
  String get msgPendingSend => 'En attente d\'envoi';

  @override
  String convSearchHint(String name) {
    return 'Rechercher dans $name…';
  }

  @override
  String get convSearchPrompt =>
      'Tape un mot pour retrouver un message de cette discussion.';

  @override
  String get convSearchEmpty => 'Aucun message trouvé.';

  @override
  String get commonUnknownName => 'Inconnu';

  @override
  String get groupInviteLink => 'Lien d\'invitation';

  @override
  String get groupDemoteAdmin => 'Retirer l\'administration';

  @override
  String get groupPromoteAdmin => 'Nommer administrateur';

  @override
  String get groupInviteLinkBody =>
      'Toute personne qui ouvre ce lien rejoint le groupe directement, sans autre étape. Régénère-le pour invalider celui déjà partagé.';

  @override
  String get groupNewLinkCreated =>
      'Nouveau lien créé — l\'ancien ne fonctionne plus.';

  @override
  String get groupAddFailed => 'Ajout impossible.';

  @override
  String get groupCreateFailed => 'Création du groupe impossible.';

  @override
  String get groupNewTitle => 'Nouveau groupe';

  @override
  String get groupCreateAction => 'Créer';

  @override
  String get groupNameHint => 'Nom du groupe';

  @override
  String get groupPickParticipants => 'Choisis les participants';

  @override
  String groupSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants sélectionnés',
      one: '1 participant sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get pushIncomingVideoCall => 'Appel vidéo entrant';

  @override
  String get pushIncomingAudioCall => 'Appel audio entrant';

  @override
  String get pushAnswer => 'Répondre';

  @override
  String get pushDecline => 'Refuser';

  @override
  String get pushMessagesChannel => 'Messages';

  @override
  String get pushMessagesChannelDesc =>
      'Notifications pour les nouveaux messages Pokou';

  @override
  String get pushCallsChannel => 'Appels';

  @override
  String get pushCallsChannelDesc =>
      'Notifications pour les appels entrants Pokou';

  @override
  String get pushGroupFallback => 'Groupe';

  @override
  String get notifNewMessage => 'Nouveau message';

  @override
  String get notifPhoto => '📷 Photo';

  @override
  String get notifVideo => '🎥 Vidéo';

  @override
  String get notifVoice => '🎤 Message vocal';

  @override
  String get notifDocument => '📄 Document';

  @override
  String get notifSticker => 'Autocollant';

  @override
  String get notifLocation => '📍 Position';

  @override
  String get notifContact => '👤 Contact';

  @override
  String get notifPoll => '📊 Sondage';

  @override
  String get notifMe => 'Moi';

  @override
  String get notifReply => 'Répondre';

  @override
  String get notifReplyHint => 'Ton message';

  @override
  String get notifMarkRead => 'Marquer comme lu';

  @override
  String get notifReplyQueued => 'envoi à l\'ouverture de Pokou';

  @override
  String get notifReplyFailed =>
      'Réponse non envoyée — ouvre Pokou pour réessayer';

  @override
  String notifSummary(int count, int conversations) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '1 message',
    );
    String _temp1 = intl.Intl.pluralLogic(
      conversations,
      locale: localeName,
      other: '$conversations conversations',
      one: '1 conversation',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get audienceContacts => 'Mes contacts';

  @override
  String get audienceNobody => 'Personne';

  @override
  String get audienceExcept => 'Mes contacts sauf…';

  @override
  String get audienceOnly => 'Seulement avec…';

  @override
  String get audienceContactsDesc =>
      'Tous les contacts enregistrés sur ton téléphone';

  @override
  String get audienceNobodyDesc => 'Tes statuts ne seront visibles que par toi';

  @override
  String get audienceExceptDesc =>
      'Tes contacts, à l\'exception de ceux que tu choisis';

  @override
  String get audienceOnlyDesc => 'Seules les personnes que tu choisis';

  @override
  String get statusViewerFallback => 'Utilisateur';

  @override
  String get statusPrivacySaved => 'Visibilité enregistrée.';

  @override
  String get statusPrivacySaveFailed =>
      'Enregistrement impossible — vérifie ta connexion.';

  @override
  String get statusPrivacyTitle => 'Qui voit mes statuts';

  @override
  String get statusExcludePeople => 'Personnes à exclure';

  @override
  String get statusAllowedPeople => 'Personnes autorisées';

  @override
  String get statusNoContactToOffer =>
      'Aucun contact Pokou à proposer pour le moment.';

  @override
  String get statusExceptFootnote =>
      'Ces personnes ne verront pas tes statuts, même si elles sont dans tes contacts.';

  @override
  String get statusOnlyFootnote =>
      'Seules ces personnes verront tes statuts. Elles n\'ont pas besoin de t\'avoir en contact.';

  @override
  String get status24hFootnote =>
      'Un statut disparaît de toute façon au bout de 24 heures, pour tout le monde.';

  @override
  String get statusGallery => 'Galerie';

  @override
  String get statusCamera => 'Appareil photo';

  @override
  String get statusNewTitle => 'Nouveau statut';

  @override
  String get statusText => 'Texte';

  @override
  String get statusTypeHint => 'Tape ton statut…';

  @override
  String get statusPublish => 'Publier';

  @override
  String get statusFeedTitle => 'Statuts';

  @override
  String get statusFeedUnavailable => 'Statuts indisponibles — réessayer';

  @override
  String get statusSection => 'Statuts';

  @override
  String get statusMine => 'Moi';

  @override
  String get channelsSection => 'Chaînes';

  @override
  String get bcastNeedName => 'Donne un nom à cette liste.';

  @override
  String get bcastNeedRecipient => 'Choisis au moins un destinataire.';

  @override
  String get bcastSaveFailed => 'Enregistrement impossible.';

  @override
  String get bcastNewTitle => 'Nouvelle diffusion';

  @override
  String get bcastEditTitle => 'Modifier la liste';

  @override
  String get bcastNameHint => 'Nom de la liste (visible par toi seul)';

  @override
  String get bcastNoRecipient => 'Aucun destinataire';

  @override
  String bcastRecipientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinataires',
      one: '1 destinataire',
    );
    return '$_temp0';
  }

  @override
  String get bcastContactsUnavailable => 'Contacts indisponibles.';

  @override
  String get bcastNobodyOnPokou =>
      'Aucun de tes contacts n\'est encore sur Pokou.';

  @override
  String get bcastNewList => 'Nouvelle liste';

  @override
  String get bcastListsTitle => 'Listes de diffusion';

  @override
  String get bcastListsUnavailable => 'Listes indisponibles.';

  @override
  String bcastDeleteTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get bcastDeleteBody =>
      'Les messages déjà envoyés restent chez leurs destinataires. Seule la liste disparaît.';

  @override
  String get bcastEmptyTitle => 'Annonce une fois, à plusieurs';

  @override
  String get bcastEmptyBody =>
      'Chaque destinataire reçoit le message dans sa discussion privée. Il ne voit pas les autres, et ne répond qu\'à toi — contrairement à un groupe, où tout le monde se voit.';

  @override
  String bcastSentTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyé à $count destinataires.',
      one: 'Envoyé à 1 destinataire.',
    );
    return '$_temp0';
  }

  @override
  String bcastSentPartly(int sent, int total, int skipped) {
    return 'Envoyé à $sent sur $total — $skipped ne reçoit plus tes messages.';
  }

  @override
  String get bcastSendFailed => 'L\'envoi a échoué.';

  @override
  String get bcastEditRecipients => 'Modifier les destinataires';

  @override
  String get bcastHistoryUnavailable => 'Historique indisponible.';

  @override
  String get bcastNothingSent => 'Rien n\'a encore été diffusé.';

  @override
  String get bcastMessageHint => 'Message à diffuser';

  @override
  String get bcastPrivacyNotice =>
      'Chaque destinataire reçoit ce message en privé. Il ne voit pas les autres, et sa réponse t\'arrive dans ta discussion avec lui.';

  @override
  String get channelNameRequired => 'Le nom de la chaîne est obligatoire.';

  @override
  String get channelSaveFailed => 'Impossible d\'enregistrer la chaîne.';

  @override
  String get channelEditTitle => 'Modifier la chaîne';

  @override
  String get channelNewTitle => 'Nouvelle chaîne';

  @override
  String get channelAddImage => 'Ajouter une image';

  @override
  String get channelChangeImage => 'Changer l\'image';

  @override
  String get channelRemoveImage => 'Retirer l\'image';

  @override
  String get channelNameLabel => 'Nom de la chaîne';

  @override
  String get channelNameHint => 'Ex. Actualités de mon entreprise';

  @override
  String get channelDescriptionLabel => 'Description';

  @override
  String get channelDescriptionHint => 'Présente ta chaîne';

  @override
  String get channelSaveChanges => 'Enregistrer les modifications';

  @override
  String get channelCreateAction => 'Créer la chaîne';

  @override
  String get channelLinkCopiedClipboard => 'Lien copié dans le presse-papiers.';

  @override
  String get channelLinkUnavailableShort => 'Lien indisponible.';

  @override
  String get channelSearchTooltip => 'Rechercher une chaîne';

  @override
  String get channelCreateTooltip => 'Créer une chaîne';

  @override
  String get channelEmptyHint =>
      'Crée une chaîne pour partager tes actualités.';

  @override
  String get channelGenerateLink => 'Générer un lien';

  @override
  String get channelEditTooltip => 'Modifier';

  @override
  String get channelSearchHint => 'Rechercher une chaîne…';

  @override
  String get channelSearchPrompt =>
      'Cherche par nom ou par description. Les chaînes certifiées apparaissent en premier.';

  @override
  String get channelSearchEmpty => 'Aucune chaîne trouvée.';

  @override
  String get channelNothingPublishedAdmin =>
      'Rien de publié pour l\'instant — touche + pour ta première publication.';

  @override
  String get channelNothingPublished => 'Cette chaîne n\'a encore rien publié.';

  @override
  String get channelFollow => 'S\'abonner';

  @override
  String get channelFallbackName => 'Chaîne';

  @override
  String get communityNewTitle => 'Nouvelle communauté';

  @override
  String get communityNewBody =>
      'Une communauté regroupe plusieurs groupes autour des mêmes personnes. Un groupe « Annonces » est créé avec elle : toi seul y écris, tous ses membres y lisent.';

  @override
  String get communityNameHint => 'Nom de la communauté';

  @override
  String get communityDescriptionHint => 'Description (facultatif)';

  @override
  String get communityCreateAction => 'Créer';

  @override
  String get communityCreateFailed => 'Création impossible.';

  @override
  String get communityNoGroupToAttach =>
      'Tu n\'as pas d\'autre groupe à rattacher. Seuls les groupes que tu administres peuvent rejoindre une communauté.';

  @override
  String get communityAddGroupFailed => 'Impossible d\'ajouter ce groupe.';

  @override
  String get communityLinkFailed => 'Impossible de créer le lien.';

  @override
  String get communityCreateLink => 'Créer un lien';

  @override
  String get sparkOpenRoomsSub => 'Elles se referment toutes seules';

  @override
  String get sparkMore => 'Suite';

  @override
  String sparkRoomOpen(String time) {
    return 'Salle ouverte — $time';
  }

  @override
  String get sparkBothYes => 'Vous avez dit oui tous les deux';

  @override
  String get sparkMatchSaved => 'Match sauvé';

  @override
  String get sparkRoomClosed => 'Salle fermée';

  @override
  String get sparkMatch => 'Match';

  @override
  String get sparkUnavailable => 'Spark est indisponible';

  @override
  String get sparkTodaysDate => 'Le rendez-vous d\'aujourd\'hui';

  @override
  String get sparkTabOutings => 'Sorties';

  @override
  String sparkPersonAge(String name, int age) {
    return '$name, $age';
  }

  @override
  String get aiSuggestSummary => 'Résumé';

  @override
  String get aiSuggestSummarySub => 'Vue d\'ensemble rapide';

  @override
  String get aiSuggestSummaryPrompt =>
      'Fais-moi un résumé de la situation actuelle.';

  @override
  String get aiSuggestTrend => 'Tendance';

  @override
  String get aiSuggestTrendSub => 'Analyser une évolution';

  @override
  String get aiSuggestTrendPrompt =>
      'Quelle est la tendance sur les 7 derniers jours ?';

  @override
  String get aiSuggestAlerts => 'Alertes';

  @override
  String get aiSuggestAlertsSub => 'Derniers signaux';

  @override
  String get aiSuggestAlertsPrompt =>
      'Y a-t-il des alertes récentes à connaître ?';

  @override
  String get aiSuggestAdvice => 'Conseil';

  @override
  String get aiSuggestAdviceSub => 'Demander une idée';

  @override
  String get aiSuggestAdvicePrompt =>
      'Donne-moi un conseil pour organiser ma journée.';

  @override
  String get aiSuggestWrite => 'Rédiger';

  @override
  String get aiSuggestWriteSub => 'Écrire un texte';

  @override
  String get aiSuggestWritePrompt => 'Aide-moi à rédiger un message.';

  @override
  String get aiSuggestQuestion => 'Question';

  @override
  String get aiSuggestQuestionSub => 'N\'importe quoi';

  @override
  String get aiSuggestQuestionPrompt => 'J\'ai une question à te poser.';

  @override
  String get aiMessageHint => 'Message…';

  @override
  String get aiHowCanIHelp => 'Comment puis-je t\'aider ?';

  @override
  String get aiAskAnything => 'Pose-moi n\'importe quelle question.';

  @override
  String get aiAskAboutData => 'Pose une question sur tes données connectées.';

  @override
  String get aiThinking => 'Baba réfléchit';

  @override
  String aiHelloIm(String name) {
    return 'Bonjour, je suis $name';
  }

  @override
  String get aiPartner => 'Ton partenaire numérique';

  @override
  String get aiGreetMorning => 'Bonjour';

  @override
  String get aiGreetAfternoon => 'Bon après-midi';

  @override
  String get aiGreetEvening => 'Bonsoir';

  @override
  String get aiNewChat => 'Nouvelle discussion';

  @override
  String get aiCopy => 'Copier';

  @override
  String get aiCopied => 'Copié';

  @override
  String get aiGenerated => 'Généré par l\'IA';

  @override
  String get aiVoiceListening => 'Je t\'écoute…';

  @override
  String get aiVoiceTranscribing => 'Transcription…';

  @override
  String get aiVoiceFailed => 'Je n\'ai pas pu t\'entendre. Réessaie.';

  @override
  String get aiVoiceSpeak => 'Parler à l\'assistant';

  @override
  String get aiVoiceRestart => 'Recommencer';

  @override
  String get aiVoiceSend => 'Envoyer';

  @override
  String get aiVoiceStop => 'Terminer';

  @override
  String get aiSendFailed => 'Message non envoyé — réessaie.';

  @override
  String get digestTitle => 'Récap du jour';

  @override
  String get digestUnread => 'Messages non lus :';

  @override
  String get digestMissedCalls => 'Appels manqués :';

  @override
  String get digestVideoSuffix => ' (vidéo)';

  @override
  String digestShieldDeferred(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages mis en attente par le Mode Bouclier.',
      one: '1 message mis en attente par le Mode Bouclier.',
    );
    return '$_temp0';
  }

  @override
  String digestMonitorSignals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count signaux de tes moniteurs à consulter.',
      one: '1 signal de tes moniteurs à consulter.',
    );
    return '$_temp0';
  }

  @override
  String get digestNothing => 'Rien à signaler aujourd\'hui — bonne soirée !';

  @override
  String get shieldUnknownNumber => 'Numéro inconnu';

  @override
  String shieldFlushSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages mis en attente pendant ta réunion.',
      one: '1 message mis en attente pendant ta réunion.',
    );
    return '$_temp0';
  }

  @override
  String get shieldPendingMessages => 'Messages en attente';

  @override
  String shieldHandleSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count messages mis en attente par le Mode Bouclier — glisser vers le bas pour les afficher',
      one:
          '1 message mis en attente par le Mode Bouclier — glisser vers le bas pour l\'afficher',
    );
    return '$_temp0';
  }

  @override
  String shieldCallFrom(Object name) {
    return 'Appel de $name';
  }

  @override
  String get shieldCallHeld => 'En attente — Mode Bouclier';

  @override
  String get statusViewersUnavailable => 'Liste des vues indisponible.';

  @override
  String statusRewrapPending(String name) {
    return 'Ce statut a été publié avant ton changement de téléphone. Il s\'affichera dès que $name ouvrira Pokou.';
  }

  @override
  String get statusRewrapUnavailable =>
      'Ce statut n\'est plus disponible sur ce téléphone.';

  @override
  String statusSeenBy(int count) {
    return 'Vu par $count';
  }

  @override
  String get statusNobodySeen => 'Personne ne l\'a encore vu.';

  @override
  String get statusDeleteTitle => 'Supprimer ce statut ?';

  @override
  String get statusDeleteBody =>
      'Il disparaîtra pour tous ceux qui peuvent le voir.';

  @override
  String get statusDeleteFailed =>
      'Suppression impossible — vérifie ta connexion.';

  @override
  String get statusPublishFailed =>
      'Publication impossible — vérifie ta connexion et réessaie.';

  @override
  String get modulesSubtitle => 'Ajoute ce qui te sert, laisse le reste';

  @override
  String get modulePaymentFailed => 'Le paiement n\'a pas pu être lancé.';

  @override
  String deeplinkFollowedChannel(String name) {
    return 'Abonné à la chaîne « $name »';
  }

  @override
  String get deeplinkOpenFailed =>
      'Ce lien d\'invitation n\'a pas pu être ouvert pour l\'instant.';

  @override
  String get cropTitle => 'Recadrer';

  @override
  String get cropHint => 'Pince pour zoomer, glisse pour cadrer';

  @override
  String get cropConfirm => 'Valider';

  @override
  String get inviteJoinMe => 'Rejoins-moi sur Pokou Messenger';

  @override
  String inviteJoinMeNamed(String name) {
    return '$name, rejoins-moi sur Pokou Messenger';
  }

  @override
  String get otpNoCodeReceived => 'Tu n\'as pas reçu de code ?';

  @override
  String get countryDialCode => 'Indicatif du pays';

  @override
  String get countrySearchHint => 'Pays ou indicatif (ex. Bénin, 229)';

  @override
  String get countryNoneFound => 'Aucun pays trouvé.';

  @override
  String get presenceSomeone => 'Quelqu\'un';

  @override
  String atTime(String time) {
    return 'à $time';
  }

  @override
  String dateAtTime(String date, String time) {
    return '$date à $time';
  }

  @override
  String truthAskedTo(String name) {
    return 'À $name';
  }

  @override
  String get devicesNoPushHere =>
      'Cet appareil ne reçoit pas les notifications.';

  @override
  String get devicesNoPushHereBody =>
      'Il n\'a pas pu s\'enregistrer auprès du service de notifications. Touche pour réessayer.';

  @override
  String get devicesRetryDone =>
      'Cet appareil reçoit désormais les notifications.';

  @override
  String get devicesRetryFailed =>
      'Toujours pas d\'enregistrement possible — réessaie plus tard.';

  @override
  String get chatsProfileMissing =>
      'Profil indisponible — vérifie ta connexion, puis réessaie.';

  @override
  String get recSlideToCancel => 'Glisse pour annuler';

  @override
  String get recReleaseToCancel => 'Relâcher pour annuler';

  @override
  String get recLocked => 'Verrouillé';

  @override
  String get recSlideUpToLock => 'Glisser vers le haut pour verrouiller';

  @override
  String get recDelete => 'Supprimer l\'enregistrement';

  @override
  String get recHoldToRecord => 'Maintenir pour enregistrer';

  @override
  String get composerViewOnce => 'Vue unique';

  @override
  String get composerViewOnceOn =>
      'Vue unique activée — la photo disparaîtra après avoir été ouverte.';

  @override
  String get composerViewOnceOff => 'Vue unique désactivée.';

  @override
  String get channelSuggestedTitle => 'Des chaînes à suivre';

  @override
  String get channelSuggestedBody =>
      'Tu n\'en suis aucune pour l\'instant. En voici quelques-unes.';

  @override
  String get channelSuggestedNone => 'Aucune chaîne à proposer pour le moment.';

  @override
  String channelFollowed(String name) {
    return 'Abonné à « $name »';
  }

  @override
  String get channelFollowFailed =>
      'Abonnement impossible — vérifie ta connexion.';

  @override
  String get certifyTitle => 'Chaîne certifiée';

  @override
  String get certifyWhyTitle => 'Un badge, et la tête des suggestions';

  @override
  String get certifyWhyBody =>
      'Les chaînes certifiées apparaissent en premier à qui cherche quoi suivre, et le badge se voit sur chacune de tes publications.';

  @override
  String get certifyReviewTitle => 'Un examen, pas un achat';

  @override
  String get certifyReviewBody =>
      'Notre équipe lit ta chaîne avant d\'accorder le badge. Un badge qui s\'achète sans regard ne vaudrait rien — c\'est ce qui fait sa valeur.';

  @override
  String get certifyRefundTitle => 'Refusée ? Tu es remboursé';

  @override
  String get certifyRefundBody =>
      'Si le badge ne peut pas être accordé, contacte-nous : la somme t\'est rendue.';

  @override
  String get certifyRenewTitle => 'Un abonnement, pas un acquis';

  @override
  String get certifyRenewBody =>
      'Le badge dure le temps de la formule choisie. Renouveler avant l\'échéance prolonge sans rien perdre.';

  @override
  String get certifyPlanMonthly => 'Mensuel — 3 000 FCFA';

  @override
  String get certifyPlanAnnual => 'Annuel — 30 000 FCFA (deux mois offerts)';

  @override
  String get certifyAction => 'Payer et envoyer la demande';

  @override
  String get certifyPending =>
      'Ta demande part à l\'équipe dès la confirmation du paiement.';

  @override
  String get certifyFailed => 'Demande impossible — réessaie.';

  @override
  String get certifyAlready => 'Cette chaîne est certifiée';

  @override
  String get certifyTooltip => 'Faire certifier cette chaîne';

  @override
  String get chatsStartTitle => 'Commence une discussion';

  @override
  String get chatsStartBody =>
      'Tes contacts sont déjà sur Pokou. Touche un nom pour lui écrire.';

  @override
  String get chatsSeeAllContacts => 'Voir tous mes contacts';

  @override
  String get chatsNoNetworkTitle => 'Tes proches ne sont pas encore sur Pokou';

  @override
  String get chatsNoNetworkBody =>
      'Invite quelqu\'un, ou suis une chaîne en attendant qu\'on te réponde.';

  @override
  String get chatsInviteContacts => 'Inviter des contacts';

  @override
  String get chatsDiscoverChannels => 'Découvrir des chaînes';

  @override
  String get e2eeEncrypted => 'Chiffré de bout en bout';

  @override
  String get e2eeNotEncrypted => 'Non chiffré';

  @override
  String get e2eeNotEncryptedBody =>
      'Cette personne doit mettre Pokou à jour pour le chiffrement.';

  @override
  String get e2eeIdentityChangedTitle =>
      'Les informations de sécurité de ce contact ont changé';

  @override
  String e2eeIdentityChangedBody(String name) {
    return 'La clé de sécurité de $name a changé (nouveau téléphone ou réinstallation). En cas de doute, vérifie avec $name.';
  }

  @override
  String get e2eeIdentityAccept => 'J\'ai vérifié, continuer';

  @override
  String get e2eeBlockedTitle => 'Message non envoyé';

  @override
  String get e2eeBlockedLookup =>
      'Impossible de récupérer la clé de chiffrement. Le message n\'a pas été envoyé — Pokou ne l\'enverra jamais en clair à ton insu.';

  @override
  String get e2eeBlockedInvalid =>
      'La clé reçue est inexploitable. Le message n\'a pas été envoyé, par précaution.';

  @override
  String get e2eeBlockedIdentity =>
      'La clé de ce contact a changé. Vérifie son identité avant d\'envoyer.';

  @override
  String get e2eeBlockedCrypto =>
      'Le chiffrement a échoué. Le message n\'a pas été envoyé.';

  @override
  String get e2eeRetry => 'Réessayer';

  @override
  String get profileTheme => 'Apparence';

  @override
  String get themeSystem => 'Comme le téléphone';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeHint =>
      'Le mode sombre repose les yeux le soir et économise la batterie sur les écrans OLED.';

  @override
  String get a11yBack => 'Retour';

  @override
  String get a11yRefresh => 'Actualiser';

  @override
  String get a11yMoreOptions => 'Plus d\'options';

  @override
  String get a11yVoiceCall => 'Appel audio';

  @override
  String get a11yVideoCall => 'Appel vidéo';

  @override
  String get a11yAttach => 'Joindre un fichier';

  @override
  String get a11yRate => 'Noter';

  @override
  String get a11yAudioLevel => 'Niveau sonore';

  @override
  String get marketCreateAd => 'Créer une publicité';

  @override
  String get adSponsored => 'Sponsorisé';

  @override
  String get adYours => 'Ta publicité';

  @override
  String get adContact => 'Contacter';

  @override
  String get adContactFailed => 'Impossible de contacter l\'annonceur.';

  @override
  String get mediaSaveToPhone => 'Enregistrer sur le téléphone';

  @override
  String get mediaUndecryptable =>
      'Pièce jointe chiffrée illisible sur ce téléphone.';

  @override
  String get mediaSaved => 'Enregistré dans ta galerie';

  @override
  String get mediaExported => 'Choisis où l\'enregistrer';

  @override
  String get mediaSavePermission =>
      'Pokou a besoin d\'accéder à tes photos pour enregistrer ce fichier.';

  @override
  String get mediaSaveNoSpace => 'Pas assez d\'espace sur le téléphone.';

  @override
  String get mediaSaveFailed => 'Enregistrement impossible.';

  @override
  String get composerEmoji => 'Emojis';

  @override
  String get convAttachGif => 'GIF';

  @override
  String get stickerTabEmoji => 'Emoji';

  @override
  String get stickerTabStickers => 'Stickers';

  @override
  String get stickerSearchHint => 'Rechercher un sticker';

  @override
  String get stickerRecents => 'Récents';

  @override
  String get stickerFavorites => 'Favoris';

  @override
  String get stickerNoResult => 'Aucun sticker trouvé';

  @override
  String get stickerEmptyPanel => 'Aucun sticker pour l\'instant';

  @override
  String get stickerBrowsePacks => 'Parcourir les packs';

  @override
  String get stickerManagePacks => 'Gérer les packs';

  @override
  String get stickerPacksTitle => 'Packs de stickers';

  @override
  String get stickerPackAdd => 'Ajouter';

  @override
  String get stickerPackAdded => 'Ajouté';

  @override
  String get stickerPackRemove => 'Retirer';

  @override
  String get stickerPackDelete => 'Supprimer le pack';

  @override
  String get stickerPackDeleteConfirm =>
      'Supprimer ce pack et tous ses stickers ?';

  @override
  String get stickerMyPackName => 'Mes stickers';

  @override
  String get stickerCreateFromPhoto => 'Créer depuis une photo';

  @override
  String get stickerCreated => 'Sticker ajouté à tes stickers';

  @override
  String get stickerLimitReached => 'Ton pack personnel est plein';

  @override
  String get stickerSendFailed => 'Sticker non envoyé — réessaie';

  @override
  String get stickerLabel => 'Sticker';

  @override
  String get stickerFavoriteAdded => 'Ajouté aux favoris';

  @override
  String get stickerFavoriteRemoved => 'Retiré des favoris';

  @override
  String get stickerStoreEmpty => 'Aucun pack disponible pour l\'instant';

  @override
  String get stickerSaveToMine => 'Ajouter à mes stickers';

  @override
  String get stickerSaved => 'Sticker ajouté à tes stickers';

  @override
  String get navBaba => 'Baba';

  @override
  String get appBarOnline => 'En ligne';

  @override
  String get appBarOffline => 'Hors ligne';

  @override
  String get marketNegotiate => 'Négocier';

  @override
  String get callsCallBack => 'Rappeler';

  @override
  String get callsFilterMissed => 'Manqués';

  @override
  String get callsFilterAll => 'Tous';

  @override
  String get chatsFilterAll => 'Toutes';

  @override
  String get chatsFilterUnread => 'Non lues';

  @override
  String get chatsFilterGroups => 'Groupes';

  @override
  String get chatsSearchOrAsk => 'Rechercher ou demander à Baba…';

  @override
  String get convEncryptedHint => 'Message chiffré…';

  @override
  String get chatsArchivedSection => 'Discussions archivées';

  @override
  String get statusMineTitle => 'Mon statut';

  @override
  String get statusMineBody => 'Touche pour ajouter un statut';

  @override
  String get statusMineVisibility => 'Visible par : Mes contacts';

  @override
  String get callLeaveConference => 'Quitter la conférence';

  @override
  String get callQualityExcellent => 'Excellent';

  @override
  String get callQualityGood => 'Correct';

  @override
  String get callQualityPoor => 'Faible';

  @override
  String get callYouShort => 'Toi';

  @override
  String get callMutedShort => 'Coupé';

  @override
  String get callMuteLabel => 'Micro';

  @override
  String get callCameraLabel => 'Caméra';

  @override
  String get callSpeakerLabel => 'Haut-parleur';

  @override
  String get callFlipCamera => 'Retourner la caméra';

  @override
  String get callFlipCameraFailed => 'Impossible de changer de caméra.';

  @override
  String get callNoAnswer => 'Pas de réponse.';

  @override
  String callOngoingBanner(String duration) {
    return 'Appel en cours · $duration — toucher pour revenir';
  }

  @override
  String get callOngoingBannerRinging =>
      'Appel en cours — toucher pour revenir';

  @override
  String get callHangUp => 'Raccrocher';

  @override
  String get callInviteLabel => 'Inviter';

  @override
  String get e2eeReassurance =>
      'Chiffré de bout en bout : personne d’autre, pas même Pokou, ne peut lire ces messages.';

  @override
  String get chatsEncryptionFooter =>
      'Tes discussions sont chiffrées de bout en bout.';

  @override
  String get callsRecentSection => 'RÉCENTS';

  @override
  String get callsGroupChip => 'Groupe';

  @override
  String get callGroupNotEncrypted =>
      'Appel de groupe standard — non chiffré de bout en bout';

  @override
  String get marketCatalogueSeeAll => 'Tout voir';

  @override
  String get marketCatalogueOpen => 'Ouvrir mon catalogue';

  @override
  String get marketCatalogueTotal => 'Annonces';

  @override
  String get marketCatalogueOnline => 'En ligne';

  @override
  String get marketCatalogueBoostedLabel => 'Boostées';

  @override
  String get marketCatalogueWithdrawn => 'Retirées';

  @override
  String get marketFilterAll => 'Toutes';

  @override
  String get marketCertifiedSellers => 'Vendeurs certifiés';

  @override
  String get marketCatalogueNoneInFilter => 'Aucune annonce dans ce filtre.';

  @override
  String get marketStatusModerated => 'Retirée du marché';

  @override
  String get marketStatusModeratedBody =>
      'Elle n\'est plus visible par les acheteurs. Écris au support si tu penses que c\'est une erreur.';

  @override
  String get callsFilterDirect => 'En tête-à-tête';

  @override
  String get profileMyAccount => 'Mon compte';

  @override
  String get profileVerifyAccount => 'Vérifier mon compte';

  @override
  String get profileVerifyAccountBody =>
      'Obtiens le badge vendeur vérifié d\'Assimé';

  @override
  String get profileCertificationPending => 'Certification en cours';

  @override
  String get profileCertificationPendingBody =>
      'Ta demande est en cours d\'examen.';

  @override
  String get profileCertificationActive => 'Compte certifié';

  @override
  String get profileCertificationActiveBody =>
      'Le badge de certification apparaît à côté de votre nom.';

  @override
  String get profileSellerCertified => 'Vendeur vérifié';

  @override
  String profileSellerCertifiedUntil(String date) {
    return 'Badge vendeur actif jusqu\'au $date.';
  }

  @override
  String get verifPlanLabel => 'Choisis ta formule';

  @override
  String get callEventAudio => 'Appel audio';

  @override
  String get callEventVideo => 'Appel vidéo';

  @override
  String get callEventGroup => 'Appel de groupe';

  @override
  String get callEventMissed => 'Appel manqué';

  @override
  String get callEventNoAnswer => 'Sans réponse';

  @override
  String get callEventDeclined => 'Refusé';

  @override
  String get callEventYouDeclined => 'Tu as refusé';

  @override
  String get callEventEnded => 'Terminé';

  @override
  String callEventSeconds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count s',
      one: '1 s',
    );
    return '$_temp0';
  }

  @override
  String callEventMinutes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String callEventHours(Object hours, Object minutes) {
    return '$hours h $minutes';
  }

  @override
  String callEventParticipants(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '1 participant',
    );
    return '$_temp0';
  }

  @override
  String get mediaCall => 'Appel';

  @override
  String get mediaSticker => 'Sticker';

  @override
  String get identityVerifiedAccount => 'Compte certifié';

  @override
  String get privacyTitle => 'Confidentialité';

  @override
  String get privacyIntro =>
      'Ces réglages sont appliqués par le serveur : ce que tu masques n\'est pas envoyé aux autres, pas seulement caché dans l\'application.';

  @override
  String get privacySectionWhoSees => 'Qui peut voir mes informations';

  @override
  String get privacySectionMessages => 'Messages';

  @override
  String get privacySectionGroups => 'Groupes';

  @override
  String get privacyLastSeen => 'Dernière activité';

  @override
  String get privacyLastSeenBody =>
      'À quelle heure tu étais connecté pour la dernière fois.';

  @override
  String get privacyOnline => 'Présence en ligne';

  @override
  String get privacyOnlineBody =>
      'Le point vert qui dit que tu es joignable maintenant. Indépendant de la dernière activité.';

  @override
  String get privacyProfilePhoto => 'Photo de profil';

  @override
  String get privacyProfilePhotoBody => 'Ta photo, partout où elle apparaît.';

  @override
  String get privacyProfileInfo => 'Informations du profil';

  @override
  String get privacyProfileInfoBody =>
      'Ta description et ce que tu as renseigné sur toi.';

  @override
  String get privacyReadReceipts => 'Confirmations de lecture';

  @override
  String get privacyReadReceiptsBody =>
      'Les désactiver te prive aussi de celles des autres. Les accusés de réception (une coche) restent visibles.';

  @override
  String get privacyGroupInvites => 'Qui peut m\'inviter dans un groupe';

  @override
  String get privacyGroupInvitesBody =>
      'Les autres t’envoient une invitation : tu gardes le dernier mot sur chacune.';

  @override
  String get privacyGroupMembership =>
      'Visibilité de mon appartenance aux groupes';

  @override
  String get privacyGroupMembershipBody =>
      'Qui peut voir dans quels groupes tu es. Les membres d\'un groupe continuent de se connaître entre eux.';

  @override
  String get privacyEveryone => 'Tout le monde';

  @override
  String get privacyMyContacts => 'Mes contacts';

  @override
  String get privacyNobody => 'Personne';

  @override
  String get privacySaveFailed => 'Réglage non enregistré — réessaie.';

  @override
  String get privacyUnavailable => 'Réglages de confidentialité indisponibles.';

  @override
  String get privacyStatusesNote =>
      'La confidentialité des statuts se règle depuis l\'onglet Statuts, où tu peux aussi exclure des personnes précises.';

  @override
  String groupInvitesSent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations envoyées',
      one: 'Invitation envoyée',
      zero: 'Aucune invitation envoyée',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationTitle => 'Invitation à un groupe';

  @override
  String groupInvitationFrom(Object name) {
    return '$name t\'invite';
  }

  @override
  String groupInvitationMembers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationAccept => 'Rejoindre';

  @override
  String get groupInvitationReject => 'Refuser';

  @override
  String groupInvitationExpires(Object hours) {
    return 'Expire dans $hours h';
  }

  @override
  String get groupInvitationExpiresSoon => 'Expire bientôt';

  @override
  String groupInvitationsHeader(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations',
      one: '1 invitation',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationFailed =>
      'Action impossible — l\'invitation n\'est peut-être plus valable.';

  @override
  String get mediaStatePreparing => 'Préparation…';

  @override
  String get mediaStateSending => 'Envoi…';

  @override
  String mediaStateSendingPercent(Object percent) {
    return 'Envoi · $percent %';
  }

  @override
  String get mediaStateWaitingNetwork => 'En attente de connexion';

  @override
  String get mediaStateFailed => 'Envoi impossible';

  @override
  String get mediaStateFileGone => 'Fichier introuvable sur cet appareil';

  @override
  String get channelPrivateLabel => 'Chaîne privée';

  @override
  String get channelPrivateBody =>
      'Introuvable par la recherche. Seules les personnes à qui tu donnes le lien peuvent la rejoindre et lire ses publications. Ce choix ne pourra pas être modifié ensuite.';

  @override
  String get channelPrivateBadge => 'Privée';

  @override
  String get mahizuConnectTitle => 'Connecte ton compte Mahizu';

  @override
  String mahizuConnectBody(String phone) {
    return 'L\'assistant est un service Mahizu, distinct de Pokou. Pour l\'utiliser, rattache ton compte Mahizu : un code sera envoyé au $phone.';
  }

  @override
  String get mahizuSendCode => 'Recevoir le code';

  @override
  String get mahizuCodeLabel => 'Code reçu';

  @override
  String get mahizuPinLabel => 'Code de ton compte Mahizu';

  @override
  String get mahizuConfirm => 'Connecter';

  @override
  String get mahizuRestart => 'Recommencer';

  @override
  String get navHome => 'Accueil';

  @override
  String get navKory => 'Kory';

  @override
  String get navMore => 'Plus';

  @override
  String homeGreeting(String name) {
    return 'Bonjour $name';
  }

  @override
  String get homeSeeAll => 'Tout voir';

  @override
  String get homeNoChats => 'Aucune discussion pour l\'instant';

  @override
  String get homeKoryEmpty => 'Aucune cagnotte en cours';

  @override
  String get homeSearchHint => 'Rechercher une discussion';

  @override
  String get moreCertifiedTitle => 'Pokou certifié';

  @override
  String get moreCertifiedSub => 'Nom vérifié et mode preuve · essai d’un mois';

  @override
  String get accountEmailTitle => 'Adresse e-mail';

  @override
  String get accountEmailSub =>
      'Facultative · pour te joindre en cas de besoin';

  @override
  String get accountEmailAdd => 'Ajouter';

  @override
  String get accountEmailHint => 'ton.adresse@exemple.com';

  @override
  String get accountEmailSave => 'Enregistrer';

  @override
  String get accountEmailRemove => 'Retirer l’adresse';

  @override
  String get accountEmailSaved => 'Adresse e-mail enregistrée.';

  @override
  String get accountEmailRemoved => 'Adresse e-mail retirée.';

  @override
  String get moreCertifiedBody =>
      'Identité vérifiée et mode preuve : bientôt disponible.';

  @override
  String get moreSectionServices => 'Services';

  @override
  String get moreSectionSettings => 'Réglages';

  @override
  String get moreAccount => 'Compte et sécurité';

  @override
  String get moreEdit => 'Modifier';

  @override
  String get koryTitle => 'Kory';

  @override
  String get korySubtitle => 'Cagnottes & tontines';

  @override
  String get koryMyPots => 'Mes cagnottes';

  @override
  String get koryMonthTotal => 'Mes contributions confirmées ce mois-ci';

  @override
  String get koryNoMoney =>
      'Pokou ne touche pas l\'argent : il va directement de ton compte Mobile Money à celui du collecteur.';

  @override
  String get koryCreate => 'Créer une cagnotte';

  @override
  String get koryJoin => 'Rejoindre';

  @override
  String get koryJournalTab => 'Journal';

  @override
  String get koryJoinTitle => 'Rejoindre avec un code';

  @override
  String get koryJoinHint => 'Code de la cagnotte';

  @override
  String get koryJoinUnknown => 'Code inconnu ou cagnotte clôturée.';

  @override
  String get koryNone => 'Aucune cagnotte en cours';

  @override
  String get koryNoneBody =>
      'Crée une cagnotte pour un mariage, un baptême ou une cotisation, ou rejoins-en une avec son code.';

  @override
  String get koryUnavailable => 'Kory est indisponible';

  @override
  String get koryKindCagnotte => 'Cagnotte';

  @override
  String get koryKindCotisation => 'Cotisation';

  @override
  String get koryTotalConfirmed => 'Total confirmé';

  @override
  String koryGoal(String amount) {
    return 'Objectif : $amount';
  }

  @override
  String koryDue(String date) {
    return 'Échéance : $date';
  }

  @override
  String koryMyShare(String amount) {
    return 'Ma part confirmée : $amount';
  }

  @override
  String koryToReview(String count) {
    return 'À confirmer : $count';
  }

  @override
  String get koryClosed => 'Clôturée';

  @override
  String get koryOpen => 'Ouverte';

  @override
  String koryCollector(String name) {
    return 'Collecteur : $name';
  }

  @override
  String koryPayTo(String phone) {
    return 'Envoie ta contribution depuis ton compte Mobile Money au $phone, puis déclare-la ici.';
  }

  @override
  String koryPerMember(String amount, String period) {
    return '$amount par membre, $period';
  }

  @override
  String get koryDeclare => 'J\'ai contribué';

  @override
  String get koryDeclareTitle => 'Déclarer ma contribution';

  @override
  String get koryAmount => 'Montant (FCFA)';

  @override
  String get koryWalletRef => 'Référence de la transaction (facultatif)';

  @override
  String get koryWalletRefHelp =>
      'Elle figure dans le SMS de ton opérateur. Seuls toi et le collecteur la voyez.';

  @override
  String get koryNote => 'Message (facultatif)';

  @override
  String get koryPeriodLabel => 'Période couverte (ex. 2026-11)';

  @override
  String get koryJournal => 'Journal des contributions';

  @override
  String get koryJournalEmpty =>
      'Aucune contribution déclarée pour l\'instant.';

  @override
  String get koryStatusDeclared => 'En attente du collecteur';

  @override
  String get koryStatusConfirmed => 'Confirmée';

  @override
  String get koryStatusRejected => 'Contestée';

  @override
  String get koryConfirm => 'Reçu';

  @override
  String get koryReject => 'Pas reçu';

  @override
  String get koryCloseAction => 'Clôturer';

  @override
  String get koryCloseConfirm =>
      'Clôturer la cagnotte ? Plus personne ne pourra déclarer de contribution.';

  @override
  String koryShareCode(String code) {
    return 'Code : $code';
  }

  @override
  String koryShareText(String title, String code) {
    return 'Rejoins la cagnotte « $title » sur Pokou avec le code $code.';
  }

  @override
  String get koryCreateTitle => 'Nouvelle collecte';

  @override
  String get koryFieldTitle => 'Titre';

  @override
  String get koryFieldDescription => 'Description (facultatif)';

  @override
  String get koryFieldGoal => 'Objectif en FCFA (facultatif)';

  @override
  String get koryFieldPerMember => 'Montant par membre (FCFA)';

  @override
  String get koryPeriodMonthly => 'chaque mois';

  @override
  String get koryPeriodWeekly => 'chaque semaine';

  @override
  String get koryFieldDue => 'Échéance (facultatif)';

  @override
  String get koryNeedTitle => 'Donne un titre (3 caractères au moins).';

  @override
  String get koryNeedAmount => 'Indique un montant d\'au moins 100 FCFA.';

  @override
  String get koryCollectorIsYou =>
      'Tu es le collecteur : les contributions arrivent sur ton compte Mobile Money, et c\'est toi qui les confirmes.';

  @override
  String get koryYou => 'Toi';

  @override
  String get koryTontinePlus => 'Tontine en rotation : bientôt avec Kory Plus';

  @override
  String get koryDeclared =>
      'Contribution déclarée. Le collecteur va la confirmer.';

  @override
  String get koryCopyPhone => 'Copier le numéro';

  @override
  String get koryCopied => 'Copié';

  @override
  String get koryActionFailed => 'L\'opération n\'a pas abouti. Réessaie.';

  @override
  String get welcomePromise => 'Plus qu\'une messagerie, une communauté.';

  @override
  String get welcomeSignature => 'Ensemble, plus forts.';

  @override
  String get welcomeServiceChats => 'Discussions, groupes et appels';

  @override
  String get welcomeServiceKory => 'Cagnottes & tontines';

  @override
  String get legalPrivacy => 'Confidentialité';

  @override
  String get legalTerms => 'Conditions d\'utilisation';

  @override
  String get legalSales => 'Conditions générales de vente';

  @override
  String get legalUnavailable => 'Document indisponible pour l\'instant.';

  @override
  String onbStep(String step) {
    return 'Étape $step sur 3';
  }

  @override
  String get onbProfileTitle => 'Ton profil';

  @override
  String get onbProfileBody =>
      'Ton prénom ou un surnom, 25 caractères au plus. La photo est facultative.';

  @override
  String get onbDisplayName => 'Nom affiché';

  @override
  String get onbNameRequired => 'Indique un nom (2 caractères au moins).';

  @override
  String get onbPhotoLater =>
      'Tu pourras ajouter une photo plus tard, depuis ton profil.';

  @override
  String get onbContinue => 'Continuer';

  @override
  String get onbTermsTitle => 'Avant de commencer';

  @override
  String get onbAcceptTerms =>
      'J\'ai lu et j\'accepte les conditions d\'utilisation et la politique de confidentialité.';

  @override
  String get onbAge => 'J\'ai l\'âge requis pour utiliser Pokou.';

  @override
  String get onbOptional => 'Facultatif';

  @override
  String get onbAnalytics => 'Statistiques d\'utilisation';

  @override
  String get onbMarketing => 'Nouveautés de Pokou';

  @override
  String get onbFinish => 'Terminer';

  @override
  String get onbFailed => 'L\'enregistrement n\'a pas abouti. Réessaie.';

  @override
  String get moreConsents => 'Statistiques et communications';

  @override
  String get navHonam => 'Honam';

  @override
  String get honamSubtitle => 'Pharmacies & livraison';

  @override
  String get honamIntro =>
      'Une pharmacie proche t\'envoie un devis. Tu la paies depuis ton compte Mobile Money, puis un coursier te la livre.';

  @override
  String get honamSend => 'Envoyer une ordonnance';

  @override
  String get honamPhotograph => 'Photographier l\'ordonnance';

  @override
  String get honamFromGallery => 'Choisir une photo';

  @override
  String get honamUrgent => 'Urgence';

  @override
  String get honamNotEmergency => 'Pokou n\'est pas un service d\'urgence.';

  @override
  String get honamNearby => 'Pharmacies proches';

  @override
  String get honamOnDuty => 'De garde';

  @override
  String get honamNoPharmacy => 'Aucune pharmacie partenaire pour l\'instant.';

  @override
  String get honamCurrentOrder => 'Commande en cours';

  @override
  String get honamMyOrders => 'Mes commandes';

  @override
  String get honamChoosePharmacy => 'Choisir la pharmacie';

  @override
  String get honamAddress => 'Adresse de livraison';

  @override
  String get honamNote => 'Note pour le pharmacien (facultatif)';

  @override
  String get honamSubmit => 'Envoyer à la pharmacie';

  @override
  String get honamNeedPhoto => 'Ajoute la photo de l\'ordonnance.';

  @override
  String get honamNeedAddress => 'Indique l\'adresse de livraison.';

  @override
  String get honamFailed => 'L\'opération n\'a pas abouti. Réessaie.';

  @override
  String honamOrderTitle(String id) {
    return 'Commande n° $id';
  }

  @override
  String get honamStSubmitted => 'Envoyée, en attente du pharmacien';

  @override
  String get honamStQuoted => 'Devis reçu';

  @override
  String get honamStAccepted => 'Devis accepté, à payer';

  @override
  String get honamStPaid => 'Payée, en préparation';

  @override
  String get honamStReady => 'Prête, coursier attendu';

  @override
  String get honamStInDelivery => 'En livraison';

  @override
  String get honamStDelivered => 'Livrée';

  @override
  String get honamStRejected => 'Ordonnance refusée';

  @override
  String get honamStExpired => 'Devis expiré';

  @override
  String get honamStCancelled => 'Annulée';

  @override
  String get honamQuote => 'Devis';

  @override
  String get honamUnavailableItem => 'Indisponible';

  @override
  String get honamMedicines => 'Médicaments';

  @override
  String get honamDelivery => 'Livraison';

  @override
  String get honamTotal => 'Total à payer';

  @override
  String get honamAcceptQuote => 'Accepter le devis';

  @override
  String honamPayTo(String amount, String phone) {
    return 'Envoie $amount depuis ton compte Mobile Money au $phone (la pharmacie), puis confirme.';
  }

  @override
  String get honamDeclarePaid => 'J\'ai payé la pharmacie';

  @override
  String get honamPaidDeclared =>
      'Paiement signalé : la pharmacie va le confirmer.';

  @override
  String get honamPaymentNotReceived =>
      'La pharmacie n\'a pas reçu ton paiement. Vérifie le numéro et le montant.';

  @override
  String get honamCode => 'Ton code de remise';

  @override
  String get honamCodeHelp =>
      'Donne ce code au coursier, seulement quand tu as le colis en main.';

  @override
  String get honamOriginal => 'Le coursier récupérera l\'ordonnance originale.';

  @override
  String honamRefundDue(String amount, String reason) {
    return 'La pharmacie te doit $amount : $reason';
  }

  @override
  String get honamRefundReceived => 'J\'ai reçu le remboursement';

  @override
  String get honamCancel => 'Annuler la commande';

  @override
  String get honamResend => 'Envoyer à une autre pharmacie';

  @override
  String honamReason(String reason) {
    return 'Motif : $reason';
  }

  @override
  String get honamTimeline => 'Suivi';

  @override
  String get honamOrderMessages => 'Messages de la commande';

  @override
  String get honamWriteMessage => 'Écrire un message';

  @override
  String get honamCourierMode => 'Mode coursier';

  @override
  String get honamCourierJoin => 'Rejoindre Win Pokou';

  @override
  String get honamCourierJoinBody =>
      '5 courses d\'essai sans commission pendant un mois. Ensuite : adhésion Win Pokou et pack de courses payé d\'avance.';

  @override
  String honamRidesLeft(String count) {
    return 'Courses restantes : $count';
  }

  @override
  String get honamUnlimited => 'Courses illimitées';

  @override
  String honamMembership(String amount) {
    return 'Adhésion Win Pokou : $amount HT / mois';
  }

  @override
  String get honamPayMembership => 'Payer l\'adhésion';

  @override
  String get honamPacks => 'Packs de courses';

  @override
  String honamPackPrice(String amount) {
    return '$amount HT';
  }

  @override
  String get honamAvailableRides => 'Courses disponibles';

  @override
  String get honamMyRides => 'Mes courses';

  @override
  String get honamNoRides => 'Aucune course pour l\'instant.';

  @override
  String get honamAcceptRide => 'Accepter la course';

  @override
  String get honamPickup => 'Colis récupéré';

  @override
  String get honamDeliver => 'Valider la remise';

  @override
  String get honamEnterCode => 'Code donné par le patient';

  @override
  String get honamCoursePaid => 'J\'ai reçu le prix de la course';

  @override
  String get honamPaymentLinkOpened =>
      'Termine le paiement dans la page qui s\'ouvre.';

  @override
  String get honamCourierSuspended =>
      'Compte coursier suspendu après 3 défauts de livraison. Contacte le support pour un recours.';

  @override
  String get honamPriceNote => 'Prix hors taxes, TVA du pays en sus.';

  @override
  String get certTitle => 'Pokou certifié';

  @override
  String get certPitch => 'Ton nom vérifié, et la trace de ce qu\'on t\'écrit.';

  @override
  String get certHowItWorks =>
      'Ton identité est vérifiée par le nom du titulaire du compte Mobile Money qui paie.';

  @override
  String certStartTrial(String days) {
    String _temp0 = intl.Intl.selectLogic(days, {
      '30': 'Commencer l\'essai d\'un mois',
      'other': 'Commencer l\'essai de $days jours',
    });
    return '$_temp0';
  }

  @override
  String get certTrialNote =>
      'Pendant l\'essai, le mode preuve est disponible. Le badge s\'affiche au premier paiement, qui vérifie ton nom.';

  @override
  String certPlanPrice(String ht, String ttc) {
    return '$ht HT · $ttc TTC';
  }

  @override
  String get certSubscribe => 'Choisir';

  @override
  String get certActive => 'Badge actif';

  @override
  String certTrialUntil(String date) {
    return 'Essai jusqu\'au $date';
  }

  @override
  String certActiveUntil(String date) {
    return 'Actif jusqu\'au $date';
  }

  @override
  String get certExpired => 'Abonnement expiré';

  @override
  String get certMismatchTitle => 'Les noms ne correspondent pas';

  @override
  String get certMismatchBody =>
      'Le nom saisi ne correspond pas à celui du titulaire du compte Mobile Money qui a payé. Corrige-le tel qu\'il figure sur sa pièce d\'identité.';

  @override
  String get proofModeTitle => 'Mode preuve';

  @override
  String get proofModeOnBanner =>
      'Mode preuve actif. Les messages supprimés restent visibles, barrés, pour tous.';

  @override
  String get proofModeEnable => 'Activer le mode preuve';

  @override
  String get proofModeDisable => 'Désactiver le mode preuve';

  @override
  String get proofModeNeedsCert =>
      'Le mode preuve demande Pokou certifié (essai gratuit disponible).';

  @override
  String get deleteForAll => 'Supprimer pour tous';

  @override
  String get deleteProofWarning =>
      'Le mode preuve est actif. Ton message restera visible, barré, pour tous les participants, avec l’heure de la suppression.';

  @override
  String get deletedKept => 'Message supprimé, conservé par le mode preuve';

  @override
  String get certCorrectName => 'Nom complet du titulaire';

  @override
  String get certRetryName => 'Vérifier ce nom';

  @override
  String get certStillMismatch => 'Ce nom ne correspond toujours pas.';

  @override
  String get proofExport => 'Exporter la discussion en PDF';

  @override
  String proofModeOn(String name) {
    return '$name a activé le mode preuve';
  }

  @override
  String proofModeOff(String name) {
    return '$name a désactivé le mode preuve';
  }

  @override
  String proofOriginal(String text) {
    return 'Version d\'origine : $text';
  }

  @override
  String get proofDisableReserved =>
      'Seule la personne qui l\'a activé, ou un administrateur au badge payant, peut le désactiver.';

  @override
  String get marketBoost3 => '3 jours · 600 FCFA';

  @override
  String get marketBoost7 => '7 jours · 1 300 FCFA';

  @override
  String get marketUseHonam =>
      'Les médicaments ne se vendent pas sur Assimé : passe par Honam.';

  @override
  String get honamMissingTitle => 'Un produit manque';

  @override
  String honamMissingBody(String amount, String reason) {
    return '$amount manquent : $reason. Que préfères-tu ?';
  }

  @override
  String get honamKeepRest => 'Recevoir le reste';

  @override
  String get honamCancelAll => 'Tout annuler';

  @override
  String get honamRefundDelay =>
      'La pharmacie te rembourse sous 2 h, sur le numéro qui a payé.';

  @override
  String get honamZones => 'Zones et créneaux (ex. Bè, Tokoin — soirs)';

  @override
  String get honamWallet =>
      'Numéro du compte Mobile Money qui reçoit le prix des courses';

  @override
  String get honamRules =>
      'J\'accepte les règles d\'or : je remets le colis seulement contre le code, je ne regarde pas les ordonnances, je reste courtois.';

  @override
  String get honamApply => 'Envoyer ma candidature';

  @override
  String get honamPending =>
      'Candidature envoyée : l\'équipe Pokou la vérifie.';

  @override
  String get honamLaunch =>
      'Ville qui ouvre : 2 mois d’adhésion offerts et 5 courses gratuites, puis ton pack.';

  @override
  String get honamQueenLocked =>
      'Queen Pokou se débloque après un mois sans défaut de livraison.';

  @override
  String koryDeclaredTotal(String amount) {
    return 'Total déclaré : $amount';
  }

  @override
  String koryRemaining(String amount) {
    return 'Reste à collecter : $amount';
  }

  @override
  String get onbBabaWelcome =>
      'Bienvenue sur Pokou ! Moi, c\'est Baba, l\'assistant de l\'application. Comment veux-tu que tes proches t\'appellent ?';

  @override
  String get onbContactsTitle => 'Retrouve tes proches';

  @override
  String get onbContactsBody =>
      'Je peux chercher lesquels de tes contacts sont déjà sur Pokou. Leurs numéros sont comparés sans que ton carnet d\'adresses soit conservé. Tu pourras changer d\'avis dans Confidentialité.';

  @override
  String get onbContactsAllow => 'Oui, retrouve-les';

  @override
  String get onbLater => 'Plus tard';

  @override
  String get proofModeDirectHint =>
      'Tout ce qui s\'écrit reste prouvable : un message supprimé reste barré, une modification garde l\'original. Seule toi pourras le couper.';

  @override
  String get proofDisableReservedDirect =>
      'Seule la personne qui a activé le mode preuve peut le désactiver.';

  @override
  String get proofExportMe => 'Moi';

  @override
  String get proofExportTitle => 'Pokou — export du mode preuve';

  @override
  String proofExportBetween(String me, String contact) {
    return 'Discussion entre $me et $contact';
  }

  @override
  String proofExportPeriod(String since, String now) {
    return 'Mode preuve actif depuis le $since · exporté le $now depuis ce téléphone';
  }

  @override
  String proofExportFooter(String page, String pages) {
    return 'Page $page sur $pages — produit sur l\'appareil : le serveur Pokou n\'a pas accès aux messages chiffrés.';
  }

  @override
  String get proofExportAttachment => '[pièce jointe]';

  @override
  String proofExportEdited(String at) {
    return 'Modifié le $at';
  }

  @override
  String proofExportDeleted(String at) {
    return 'Supprimé le $at, conservé par le mode preuve';
  }

  @override
  String get proTitle => 'Pokou certifié Pro';

  @override
  String get proTeaser => 'Pour une activité : nom commercial et « Géré par »';

  @override
  String get proPitch =>
      'Ton nom commercial s\'affiche en premier, avec « Géré par » et ton nom vérifié. Le profil Pro accueillera tes annonces Assimé.';

  @override
  String proSteps(String hours) {
    return '1. Tu envoies ton justificatif. 2. Le support le vérifie sous $hours h. 3. Tu ne paies qu\'après la validation.';
  }

  @override
  String proPending(String due) {
    return 'Vérification en cours. Réponse au plus tard le $due.';
  }

  @override
  String get proApproved =>
      'Justificatif validé : tu peux activer Pokou certifié Pro.';

  @override
  String get proPay => 'Payer Pokou certifié Pro';

  @override
  String get proCorrection => 'Justificatif à corriger';

  @override
  String get proRejected => 'Dossier refusé';

  @override
  String get proActivity => 'Ton activité';

  @override
  String get proBusinessName => 'Nom commercial';

  @override
  String get proActivityField => 'Activité (couture, boutique, transport…)';

  @override
  String get proDocument => 'Ajouter le justificatif';

  @override
  String get proDocumentChosen => 'Justificatif ajouté — toucher pour changer';

  @override
  String get proDocumentNote =>
      'Registre de commerce, carte professionnelle ou patente. Vu par le support seulement, jamais affiché.';

  @override
  String get proSend => 'Envoyer pour vérification';

  @override
  String proManagedBy(String name) {
    return 'Géré par $name';
  }

  @override
  String get proProfileNote =>
      'C\'est ainsi que les autres voient ton profil Pro.';

  @override
  String get actionDone => 'Terminé';

  @override
  String get badgeProLabel => 'Pokou certifié Pro';

  @override
  String get certAdvantageNameTitle => 'Un nom vérifié';

  @override
  String get certAdvantageNameBody =>
      'Ton badge montre que tu es bien toi, grâce au compte Mobile Money qui paie.';

  @override
  String get certAdvantageProofTitle => 'Le mode preuve';

  @override
  String get certAdvantageProofBody =>
      'Dans une conversation, les messages supprimés restent visibles, barrés, pour tous.';

  @override
  String get certAdvantageExportTitle => 'L\'export daté';

  @override
  String get certAdvantageExportBody =>
      'Garde une conversation en PDF, avec les dates et les heures.';

  @override
  String get certFormulaLabel => 'Formule';

  @override
  String get certMonthlyLabel => 'Au mois';

  @override
  String get certYearlyLabel => 'À l\'année';

  @override
  String certMonthsOffered(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mois offerts',
      two: 'Deux mois offerts',
      one: 'Un mois offert',
    );
    return '$_temp0';
  }

  @override
  String certTtcPerMonth(String amount) {
    return '$amount TTC par mois';
  }

  @override
  String certTtcPerYear(String amount) {
    return '$amount TTC par an';
  }

  @override
  String get certSeeProOffer => 'Professionnel ? Voir Pokou certifié Pro';

  @override
  String get certPayNowShowBadge => 'Payer maintenant et afficher mon badge';

  @override
  String get certPayTitle => 'Vérifier et payer';

  @override
  String get certNameFieldLabel =>
      'Nom et prénom, comme sur ta pièce d\'identité';

  @override
  String get certNameFieldHelp =>
      'Pokou le compare au nom du titulaire du compte Mobile Money, déjà vérifié par ton opérateur. Ce nom s\'affichera avec ton badge.';

  @override
  String get certPayWith => 'Payer avec';

  @override
  String get certOwnWallet => 'Le compte Mobile Money de ce numéro';

  @override
  String get certOtherWallet => 'Un autre compte Mobile Money';

  @override
  String get certOtherWalletHint => 'Numéro du compte Mobile Money';

  @override
  String certVatLabel(String rate) {
    return 'TVA $rate %';
  }

  @override
  String get certTotalLabel => 'Total';

  @override
  String get certPaymentNote =>
      'Paiement sécurisé sur pokou.app. Facture disponible dans ton compte.';

  @override
  String certVerifyAndPay(String amount) {
    return 'Vérifier et payer $amount';
  }

  @override
  String get certMismatchAlertBody =>
      'Le nom du titulaire de ce compte Mobile Money ne correspond pas à ton nom. Corrige ton nom ou paie depuis ton propre compte Mobile Money.';

  @override
  String get certNameNeverShown =>
      'Le nom du titulaire n\'est jamais affiché. Ton essai et le mode preuve continuent en attendant.';

  @override
  String get certBadgeActiveTitle => 'Ton badge est actif';

  @override
  String get certBadgeActiveBody =>
      'Tes contacts voient désormais ton nom vérifié.';

  @override
  String certNameVerifiedBy(String operator) {
    return 'Nom vérifié par $operator';
  }

  @override
  String get certNextPaymentLabel => 'Prochain paiement';

  @override
  String get certDownloadInvoice => 'Télécharger la facture';

  @override
  String get proofModeActivatesAnywhere =>
      'Le mode preuve s\'active dans toutes tes discussions, à deux ou en groupe.';

  @override
  String certTrialEndingTitle(String days, String date) {
    return 'Ton essai se termine dans $days jours, le $date.';
  }

  @override
  String get certIfYouPay => 'Si tu paies';

  @override
  String get certIfYouPayBadge =>
      'Ton badge s\'affiche, ton nom est vérifié par ton compte Mobile Money';

  @override
  String get certIfYouPayProof => 'Le mode preuve et l\'export daté continuent';

  @override
  String get certWithoutPayment => 'Sans paiement';

  @override
  String get certWithoutPaymentActivate =>
      'Tu ne peux plus activer le mode preuve dans une nouvelle discussion';

  @override
  String get certWithoutPaymentTraces =>
      'Ce qui a déjà été enregistré reste visible de tous';

  @override
  String get certPayAndShowBadge => 'Payer et afficher mon badge';

  @override
  String get certLater => 'Plus tard';

  @override
  String get certPausedScreenTitle => 'Badge en pause';

  @override
  String get proofLearnMore => 'En savoir plus';

  @override
  String get proofLearnMoreBody =>
      'Le mode preuve n\'est jamais caché : un message système l\'annonce et un bandeau reste en haut de la discussion. Un message supprimé par son auteur reste visible, barré, pour tous, avec l\'heure de la suppression ; un message modifié garde sa version d\'origine. La trace reste chez les autres participants même si quelqu\'un supprime la discussion, quitte le groupe ou change de téléphone. Tu peux exporter la discussion en PDF daté.';

  @override
  String get proofDirectHeaderSubtitle =>
      'Discussion à deux · mode preuve actif';

  @override
  String proofGroupHeaderSubtitle(String count) {
    return '$count membres · mode preuve actif';
  }

  @override
  String get proofActivateTitle => 'Activer le mode preuve ?';

  @override
  String proofActivateGroupBody(String name, String count) {
    return 'Dans « $name », un message supprimé par son auteur restera visible, barré, pour les $count membres, avec l\'heure de la suppression.';
  }

  @override
  String proofActivateGroupBodyAll(String name) {
    return 'Dans « $name », un message supprimé par son auteur restera visible, barré, pour tous les membres, avec l\'heure de la suppression.';
  }

  @override
  String proofActivateDirectBody(String name) {
    return 'Dans ta discussion avec $name, un message supprimé par son auteur restera visible, barré, pour vous deux, avec l\'heure de la suppression.';
  }

  @override
  String get proofActivateBulletGroupNotice =>
      'Tous les membres sont prévenus : un message dans le groupe et un bandeau permanent.';

  @override
  String proofActivateBulletDirectNotice(String name) {
    return '$name est prévenu : un message dans la discussion et un bandeau permanent.';
  }

  @override
  String get proofActivateBulletFromNow =>
      'Seuls les messages envoyés à partir de maintenant sont concernés.';

  @override
  String get proofActivateBulletCanDisable =>
      'Tu pourras le désactiver ; les messages envoyés pendant le mode gardent la règle.';

  @override
  String get proofDeactivateTitle => 'Désactiver le mode preuve ?';

  @override
  String get proofDeactivateBulletNotice =>
      'Les participants sont prévenus par un message dans la discussion.';

  @override
  String get proofDeactivateBulletKeepsRule =>
      'Les messages envoyés pendant le mode gardent la règle : leur version d\'origine reste visible.';

  @override
  String get proofDeactivateBulletReenable =>
      'Tu pourras le réactiver quand tu veux.';

  @override
  String get proofKeepMode => 'Garder le mode preuve';

  @override
  String get proofReservedTitle => 'Désactiver le mode preuve';

  @override
  String get proofReservedBody =>
      'Dans un groupe, il se désactive par la personne qui l\'a activé ou par un administrateur qui a un badge payant, Pokou certifié ou Pro. L\'essai ne suffit pas.';

  @override
  String get proofReservedYourBadge => 'Ton badge';

  @override
  String get proofReservedLevelRequired => 'Niveau requis';

  @override
  String get proofReservedPaidBadge => 'Badge payant';

  @override
  String get proofReservedTrial => 'Essai';

  @override
  String get proofReservedNote =>
      'Le paiement vérifie ton nom et affiche ton badge ; tu peux alors désactiver le mode preuve. Les commerçants et associations peuvent choisir Pokou certifié Pro.';

  @override
  String get proofDeleteTitle => 'Supprimer ce message ?';

  @override
  String get proofDeleteWarningTitle => 'Le mode preuve est actif.';

  @override
  String get proofDeleteForMeOnly => 'Supprimer pour moi seulement';

  @override
  String proofBannerBy(String name) {
    return 'Mode preuve activé par $name.';
  }

  @override
  String get proofBannerRule =>
      'Les messages supprimés restent visibles, barrés, pour tous.';

  @override
  String get proofChooseDiscussion => 'Choisis une discussion';

  @override
  String get proofChooseDiscussionNote =>
      'Avec ton badge, le mode preuve s\'active dans n\'importe quelle discussion : à deux ou en groupe, que tu en sois administrateur ou non. Les participants sont toujours prévenus.';

  @override
  String get proofSearchDiscussion => 'Rechercher une discussion';

  @override
  String get proofDirectSubtitle => 'Discussion à deux';

  @override
  String get proofGroupSubtitle => 'Groupe';

  @override
  String proofActivatedFor(String name) {
    return 'Mode preuve activé dans « $name »';
  }

  @override
  String get proofExportOptionsTitle => 'Exporter la discussion';

  @override
  String get proofExportPeriodLabel => 'Période';

  @override
  String get proofExportSinceActivation =>
      'Depuis l\'activation du mode preuve';

  @override
  String get proofExportAllDiscussion => 'Toute la discussion';

  @override
  String get proofExportCustomDates => 'Choisir des dates';

  @override
  String get proofIncludeMedia => 'Inclure les photos et les documents';

  @override
  String get proofIncludeMediaNote => 'Le PDF sera plus lourd';

  @override
  String get proofExportContains => 'Le PDF contient';

  @override
  String get proofExportContainsDates => 'Date et heure de chaque message';

  @override
  String get proofExportContainsDeleted =>
      'Messages supprimés ou modifiés, avec leur version d\'origine';

  @override
  String get proofExportContainsHash =>
      'Empreinte d\'intégrité du fichier (SHA-256)';

  @override
  String get proofExportLegalNote =>
      'Le PDF est créé sur ton téléphone ; Pokou n\'en garde aucune copie. Sa valeur juridique est appréciée par le juge.';

  @override
  String get proofCreatePdf => 'Créer le PDF';

  @override
  String get proofReadyTitle => 'PDF prêt';

  @override
  String proofReadySubtitle(String name, String size) {
    return '$name · $size Ko';
  }

  @override
  String get proofReadyPreviewNote =>
      'Le PDF reprend chaque message avec sa date et son heure, les messages supprimés barrés et les versions d\'origine.';

  @override
  String get proofIntegrityHash => 'Empreinte d\'intégrité (SHA-256)';

  @override
  String get proofIntegrityNote =>
      'Garde le fichier tel quel : la moindre modification change l\'empreinte.';

  @override
  String get proOfferTitle => 'Pour les commerçants et les organisations';

  @override
  String get proOfferAudience =>
      'Commerçants, vendeurs, entreprises, associations';

  @override
  String get proOfferPointName =>
      'Ton nom commercial vérifié, avec le badge Pro';

  @override
  String get proOfferPointProfile =>
      'Un profil Pro : adresse, horaires, activité';

  @override
  String get proOfferPointBadge =>
      'Le badge Pro sur tes statuts, puis sur tes annonces Assimé';

  @override
  String get proOfferPointBadgeLot1 =>
      'Le badge Pro sur ton profil et sur tes statuts';

  @override
  String get proOfferPointProof =>
      'Le mode preuve et l\'export daté, comme Pokou certifié';

  @override
  String get proPerMonth => 'par mois';

  @override
  String proPriceTtcCancel(String amount) {
    return '$amount TTC · résiliable à tout moment';
  }

  @override
  String get proHowItWorks => 'Comment ça marche';

  @override
  String get proStepSendTitle => 'Envoie ton justificatif';

  @override
  String get proStepSendBody => 'RCCM, NIF ou récépissé d\'association';

  @override
  String proStepCheckTitle(String hours) {
    return 'Pokou vérifie sous $hours h';
  }

  @override
  String get proStepCheckBody => 'Tu es prévenu dès la décision';

  @override
  String get proStepPayTitle => 'Tu paies et ton badge s\'affiche';

  @override
  String get proStepPayBody => 'Aucun paiement avant la validation';

  @override
  String get proStart => 'Commencer';

  @override
  String proStepOf(String step) {
    return 'Pokou certifié Pro · étape $step sur 3';
  }

  @override
  String get proActivityLabel => 'Activité';

  @override
  String get proAddressLabel => 'Adresse ou repère';

  @override
  String get proDocumentLabel => 'Justificatif';

  @override
  String get proDocRccm => 'RCCM';

  @override
  String get proDocNif => 'NIF';

  @override
  String get proDocRecepisse => 'Récépissé';

  @override
  String proDocumentSize(String size) {
    return 'Photo · $size Mo';
  }

  @override
  String get proChange => 'Changer';

  @override
  String get proDocumentNameNote =>
      'Le nom commercial doit figurer sur le justificatif. Ton nom vérifié reste visible sous le nom commercial : « Géré par… ».';

  @override
  String get proPendingTitle => 'Vérification en cours';

  @override
  String proPendingBody(String hours) {
    return 'Le support de Pokou vérifie ton justificatif sous $hours h. Tu reçois une notification dès la décision.';
  }

  @override
  String get proStepSent => 'Justificatif envoyé';

  @override
  String get proStepSupport => 'Vérification par le support';

  @override
  String proAtTheLatest(String date) {
    return 'Au plus tard le $date';
  }

  @override
  String get proStepPayBadge => 'Paiement et badge Pro';

  @override
  String get proAfterValidation => 'Après la validation';

  @override
  String get proPendingKeep =>
      'En attendant, tu gardes ton badge Pokou certifié, tes discussions et le mode preuve.';

  @override
  String get proNameMismatchTitle => 'Le nom ne correspond pas';

  @override
  String get proWhatToDo => 'Que veux-tu faire ?';

  @override
  String proUseDocumentName(String name) {
    return 'Utiliser « $name »';
  }

  @override
  String proNameOnDocument(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'Le nom inscrit sur ton NIF',
      'RECEPISSE': 'Le nom inscrit sur ton récépissé',
      'other': 'Le nom inscrit sur ton RCCM',
    });
    return '$_temp0';
  }

  @override
  String get proSendOtherDocument => 'Envoyer un autre justificatif';

  @override
  String get proNoPaymentTaken =>
      'Aucun paiement n\'a été pris. Tu peux renvoyer autant de fois que nécessaire.';

  @override
  String get proCorrectAndResend => 'Corriger et renvoyer';

  @override
  String get proContactSupport => 'Contacter le support';

  @override
  String get proSupportHint =>
      'Réponds à la notification de la décision : elle arrive au support.';

  @override
  String proGoodNews(String name) {
    return 'Bonne nouvelle : $name est vérifiée.';
  }

  @override
  String proDocumentVerifiedBySupport(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'NIF vérifié par le support',
      'RECEPISSE': 'Récépissé vérifié par le support',
      'other': 'RCCM vérifié par le support',
    });
    return '$_temp0';
  }

  @override
  String get proNameShownAfterPayment =>
      'Ton nom commercial s\'affiche dès le paiement';

  @override
  String get proReplacesCertified =>
      'Ton badge Pokou certifié s\'arrête : le badge Pro le remplace, sans double paiement.';

  @override
  String proPayTtc(String amount) {
    return 'Payer $amount TTC';
  }

  @override
  String get proProfileTitle => 'Profil';

  @override
  String proManagedByVerified(String name) {
    return 'Géré par $name · nom vérifié';
  }

  @override
  String get proDeclaredAddress => 'Adresse déclarée';

  @override
  String proHoursLine(String days, String open, String close) {
    return '$days, $open à $close';
  }

  @override
  String get proOpenNow => 'Ouvert';

  @override
  String get proClosedNow => 'Fermé';

  @override
  String proSinceDate(String date) {
    return 'Pokou certifié Pro depuis $date';
  }

  @override
  String contactReport(String name) {
    return 'Signaler $name';
  }

  @override
  String get contactReportReasonHint => 'Ce qui ne va pas';

  @override
  String get contactReportSend => 'Signaler';

  @override
  String get contactReportSent => 'Signalement envoyé à l\'équipe Pokou.';

  @override
  String get honamCity => 'Ville';

  @override
  String get honamOtherCity => 'Une autre ville';

  @override
  String get honamYourCity => 'Ta ville';

  @override
  String get honamNotServed =>
      'Honam ne livre pas encore dans cette ville. Inscris-toi : on te prévient à l\'ouverture.';

  @override
  String get honamJoinWaitlist => 'M\'inscrire sur la liste d\'attente';

  @override
  String honamWaitlistDone(String city) {
    return 'Inscrit·e pour $city';
  }

  @override
  String get honamWaitlistBody =>
      'On te prévient dès que Honam livre dans ta ville. Rien d\'autre.';

  @override
  String get honamReferralCodeField => 'Code de parrainage (facultatif)';

  @override
  String get honamReferralTitle => 'Invite un coursier';

  @override
  String honamReferralBody(String rides) {
    return '$rides courses offertes à la première livraison de ton filleul.';
  }

  @override
  String get honamReferralShare => 'Partager mon code';

  @override
  String honamReferralMessage(String code) {
    return 'Livre pour Honam avec Pokou : utilise mon code de parrainage $code dans le mode coursier.';
  }

  @override
  String honamReferralCount(String count) {
    return 'Filleuls : $count';
  }

  @override
  String get honamTrialEnded => 'Ton essai est terminé';

  @override
  String honamRecommendedPack(String pack) {
    return 'D\'après tes courses du mois, le pack $pack te suffit.';
  }

  @override
  String get honamNavigate => 'Itinéraire dans mon appli de cartes';

  @override
  String get honamLocationShared =>
      'Ta position est partagée toutes les 15 s pendant la course, jamais après.';

  @override
  String get honamLocationDenied =>
      'Autorise la localisation pour que le patient suive sa livraison.';

  @override
  String get honamCourier => 'le coursier';

  @override
  String honamTrackingTitle(String name) {
    return '$name est en route';
  }

  @override
  String get honamTrackingWaiting => 'Position pas encore reçue.';

  @override
  String honamTrackingDistance(String km) {
    return 'À $km km de chez toi';
  }

  @override
  String honamTrackingUpdated(String minutes) {
    return 'Mise à jour il y a $minutes min';
  }

  @override
  String get honamTrackingStale => 'Position non à jour';

  @override
  String get honamTrackingShowMap => 'Afficher la carte';

  @override
  String get honamTrackingMapDataSaver =>
      'Voir sur la carte (consomme des données)';

  @override
  String get assimeFavoritesAlerts => 'Favoris et alertes';

  @override
  String get assimeFavorites => 'Favoris';

  @override
  String get assimeAlerts => 'Alertes';

  @override
  String get assimeNoFavorites => 'Aucun favori';

  @override
  String get assimeFavoritesHint =>
      'Touche le cœur d\'une annonce pour la garder ici.';

  @override
  String get assimeAddFavorite => 'Ajouter aux favoris';

  @override
  String get assimeRemoveFavorite => 'Retirer des favoris';

  @override
  String get assimeNewAlert => 'Nouvelle alerte';

  @override
  String get assimeAlertQuery => 'Ce que tu cherches';

  @override
  String get assimeAlertMaxPrice => 'Prix maximum (facultatif)';

  @override
  String get assimeAlertNote =>
      'On te prévient quand une annonce correspond. L\'alerte ne lit que les annonces, jamais tes messages.';

  @override
  String get assimeNoAlerts => 'Aucune alerte pour l\'instant.';

  @override
  String assimeAlertUpTo(String price) {
    return 'jusqu\'à $price FCFA';
  }

  @override
  String assimeAlertMatches(String count) {
    return '$count annonce(s) trouvée(s)';
  }

  @override
  String get assimeSponsored => 'Sponsorisé';

  @override
  String get assimeWhyTitle => 'Pourquoi je vois cette annonce ?';

  @override
  String get assimeWhyNotSponsored =>
      'Cette annonce n\'est plus mise en avant.';

  @override
  String get assimeReportTitle => 'Bilan de la mise en avant';

  @override
  String get assimeReportEmpty =>
      'Pas encore de mise en avant pour cette annonce.';

  @override
  String assimeReportPeriod(String days, String start, String end) {
    return '$days jours · du $start au $end';
  }

  @override
  String assimeReportImpressions(String count) {
    return 'Vue en tête des résultats : $count fois';
  }

  @override
  String assimeReportStatusViews(String count) {
    return 'Vue dans les statuts : $count fois';
  }

  @override
  String assimeReportContacts(String count) {
    return 'Personnes qui t\'ont contacté : $count';
  }

  @override
  String get assimeStatusPending =>
      'Place dans les statuts : en relecture par la modération';

  @override
  String get assimeStatusRejected =>
      'Place dans les statuts refusée par la modération';

  @override
  String get koryKindTontine => 'Tontine';

  @override
  String get koryFieldStake => 'Mise de chacun par tour (FCFA)';

  @override
  String get koryRotation => 'Ordre des tours';

  @override
  String get koryRotationHint =>
      'Glisse pour ordonner. L\'ordre est fixé à l\'ouverture et ne change plus.';

  @override
  String get koryRemoveFromRotation => 'Retirer de la tontine';

  @override
  String get koryNeedRotation =>
      'Une tontine demande au moins deux participants.';

  @override
  String get koryTontineNote =>
      'Chaque tour, chacun envoie sa mise au compte Mobile Money du bénéficiaire, qui confirme ce qu\'il a reçu. Pokou ne touche jamais l\'argent.';

  @override
  String get koryRounds => 'Les tours';

  @override
  String koryRoundNumber(String number) {
    return 'Tour $number';
  }

  @override
  String koryRoundConfirmed(String confirmed, String expected) {
    return '$confirmed confirmés sur $expected';
  }

  @override
  String get koryNextRound => 'Passer au tour suivant';

  @override
  String get koryNextRoundBody =>
      'Le tour en cours se termine. Les contributions déjà déclarées restent à confirmer par son bénéficiaire.';

  @override
  String get koryLastRoundBody =>
      'C\'était le dernier tour : la tontine sera clôturée. Le journal reste consultable.';

  @override
  String get welcomeStart => 'Commencer';

  @override
  String get authAcceptAndContinue => 'Accepter et continuer';

  @override
  String get authAcceptNotice =>
      'En touchant « Accepter et continuer », tu acceptes les conditions d\'utilisation et la politique de confidentialité, et tu déclares avoir l\'âge requis.';

  @override
  String get deleteAccountTitle => 'Supprimer mon compte';

  @override
  String get deleteAccountWarning => 'Cette action est définitive.';

  @override
  String get deleteAccountRemovedTitle => 'Ce qui est supprimé';

  @override
  String get deleteAccountRemovedProfile =>
      'Ton profil, ta photo et ta sauvegarde';

  @override
  String get deleteAccountRemovedChats => 'Tes discussions sur ce téléphone';

  @override
  String get deleteAccountRemovedBadge =>
      'Ton badge, sans remboursement du mois en cours';

  @override
  String get deleteAccountKeptTitle => 'Ce qui reste';

  @override
  String get deleteAccountKeptMessages =>
      'Les messages déjà reçus par tes contacts';

  @override
  String get deleteAccountKeptProof =>
      'Les traces du mode preuve chez les autres participants';

  @override
  String get deleteAccountKeptKory =>
      'Le journal des cagnottes Kory, qui ne s’efface pas';

  @override
  String get deleteAccountConfirmLabel => 'Confirme ton numéro';

  @override
  String get deleteAccountMismatch =>
      'Ce numéro ne correspond pas à ton compte.';

  @override
  String get deleteAccountFailed => 'La suppression a échoué. Réessaie.';

  @override
  String get helpTitle => 'Aide et support';

  @override
  String get helpSearchHint => 'Rechercher dans l’aide';

  @override
  String get helpAskBaba => 'Demander à Baba';

  @override
  String get helpAskBabaSub => 'L’assistant IA répond tout de suite';

  @override
  String get helpFaqTitle => 'Questions fréquentes';

  @override
  String get helpQMoney => 'Pokou touche-t-il mon argent ?';

  @override
  String get helpAMoney =>
      'Non. Cagnottes, pharmacies et coursiers se paient de compte Mobile Money à compte Mobile Money. Pokou ne garde jamais ton argent.';

  @override
  String get helpQProof => 'Comment marche le mode preuve ?';

  @override
  String get helpAProof =>
      'Activé par un titulaire de Pokou certifié, il garde visibles, barrés, les messages supprimés ou modifiés. C’est toujours affiché en tête de la discussion.';

  @override
  String get helpQSms => 'Je ne reçois pas le code SMS';

  @override
  String get helpASms =>
      'Vérifie le numéro et le réseau, puis attends la fin du compte à rebours pour redemander un code. Pokou ne te demandera jamais ce code, ni par message ni par appel.';

  @override
  String get helpQCourier => 'Comment rejoindre Win Pokou ?';

  @override
  String get helpACourier =>
      'Dans Plus, ouvre la carte Win Pokou : identité, zones, compte Mobile Money et règles d’or. Win Pokou ouvre ville par ville.';

  @override
  String get helpQScam => 'Comment repérer une arnaque ?';

  @override
  String get helpAScam =>
      'Méfie-toi de qui demande un code reçu par SMS, ton code PIN ou un paiement urgent. Pokou ne le fait jamais. Bloque et signale le contact.';

  @override
  String get helpSupport => 'Écrire au support';

  @override
  String get helpSupportSub => 'Réponse dans l’application';

  @override
  String get helpReport => 'Signaler un problème';

  @override
  String get supportContactIntro =>
      'Pose ta question : l’équipe Pokou te répond ici, dans l’application.';

  @override
  String get supportMessageHint => 'Ton message';

  @override
  String get supportSend => 'Envoyer';

  @override
  String get supportSent => 'Message envoyé au support.';

  @override
  String get supportMyRequests => 'Mes demandes';

  @override
  String get supportNoRequests => 'Aucune demande pour l’instant.';

  @override
  String get supportStatusOpen => 'En attente';

  @override
  String get supportStatusAnswered => 'Répondu';

  @override
  String get supportStatusClosed => 'Clôturé';

  @override
  String get supportKindQuestion => 'Question au support';

  @override
  String get supportKindProblem => 'Problème signalé';

  @override
  String get supportReplyLabel => 'Réponse de l’équipe';

  @override
  String supportSentOn(String date) {
    return 'Envoyée le $date';
  }

  @override
  String get supportTooShort => 'Écris au moins 10 caractères.';

  @override
  String get supportTooMany =>
      'Tu as déjà envoyé plusieurs demandes. L’équipe y répond : réessaie plus tard.';

  @override
  String get supportFailed =>
      'Envoi impossible. Vérifie ta connexion et réessaie.';

  @override
  String get supportLoadFailed => 'Impossible de charger tes demandes.';

  @override
  String get supportProblemIntro =>
      'Dis-nous ce qui ne marche pas : l’équipe Pokou s’en occupe.';

  @override
  String get supportCategoryLabel => 'Catégorie';

  @override
  String get supportCategoryAccount => 'Compte et connexion';

  @override
  String get supportCategoryMessages => 'Messages';

  @override
  String get supportCategoryCalls => 'Appels';

  @override
  String get supportCategoryNotifications => 'Notifications';

  @override
  String get supportCategoryCrash => 'L’application se ferme ou bloque';

  @override
  String get supportCategoryOther => 'Autre';

  @override
  String get supportDescriptionLabel => 'Description';

  @override
  String get supportDescriptionHint => 'Que s’est-il passé ? Qu’attendais-tu ?';

  @override
  String get supportScreenshotAdd => 'Ajouter une capture d’écran';

  @override
  String get supportScreenshotOptional => 'Facultatif';

  @override
  String get supportScreenshotRemove => 'Retirer';

  @override
  String get supportDiagnosticsNote =>
      'La version de l’application et le système de ton téléphone sont joints, rien d’autre. Tes messages restent chiffrés : l’équipe ne les voit pas.';

  @override
  String get supportProblemSentTitle => 'Merci, c’est transmis';

  @override
  String get supportProblemSentBody =>
      'L’équipe Pokou va examiner ton signalement. Tu en suis l’état dans « Écrire au support ».';

  @override
  String get supportDone => 'Terminé';

  @override
  String get helpNoResult => 'Aucune question ne correspond. Demande à Baba.';

  @override
  String get aboutTitle => 'À propos de Pokou';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutTagline => 'La super app panafricaine';

  @override
  String get aboutIntro =>
      'Pokou réunit tes échanges, ta communauté et tes services du quotidien dans une seule application. Tu peux discuter, cotiser à plusieurs, te faire livrer tes médicaments, vendre et acheter près de chez toi.\n\nPokou est née de nos cultures africaines et s\'adresse à tous les peuples du monde. Elle est faite pour tout le monde.';

  @override
  String get aboutNamesTitle => 'Le sens de nos noms';

  @override
  String get aboutPokou =>
      'le Nom de la reine Abla Pokou, reine Akan, fille du Roi Oseï Tutu du Ghana, et devenue la figure fondatrice du peuple Baoulé.';

  @override
  String get aboutKory =>
      'le cauris, symbole ancestral d\'échange et de partage. C\'est le service de cagnottes et de tontines.';

  @override
  String get aboutHonam =>
      '« aide-moi » en éwé. C\'est le service d\'accès aux pharmacies et de livraison de médicaments.';

  @override
  String get aboutAssime =>
      '« au marché » en éwé. C\'est le service de petites annonces.';

  @override
  String get aboutKimia => '“la paix” en lingala';

  @override
  String get aboutKomi => 'désigne les natifs du “Samedi” en éwé.';

  @override
  String get aboutNanaOhene =>
      'prononcé “Nana Ohini” en Akan (Ghana) signifie “le grand père, le sage”';

  @override
  String get aboutNanaOhemaa =>
      'signifie “la Reine mère, grand mère, l\'ancêtre, ou encore Queen mother”';

  @override
  String get aboutNana => 'est un titre royal qui signifie “votre altesse”.';

  @override
  String get aboutWetri => '« mois », en éwé';

  @override
  String get aboutEpe => '« année », en éwé';

  @override
  String get aboutNextNames =>
      'Ce n\'est qu\'un début : chaque nouveau service portera lui aussi un nom venu d\'une langue africaine.';

  @override
  String get aboutCommitmentTitle => 'Notre engagement';

  @override
  String get aboutCommitmentBody =>
      'Pokou est un écosystème de services numériques exploité par P & ASSOCIÉS.\n\nPokou n\'émet pas de monnaie électronique, ne tient pas de comptes de paiement et ne conserve aucun fonds. Tes paiements partent directement de ton compte Mobile Money et passent par des prestataires de services de paiement habilités.\n\nHONAM ne vend pas de médicaments. Il facilite l\'envoi de tes ordonnances et l\'organisation de la livraison, sous la responsabilité de ton pharmacien.';

  @override
  String get aboutContactTitle => 'Nous contacter';

  @override
  String get aboutContactSupport => 'Service client';

  @override
  String get aboutContactGeneral => 'Contact';

  @override
  String get aboutContactPrivacy => 'Protection des données';

  @override
  String get aboutContactPhone => 'Téléphone et Pokou';

  @override
  String get aboutLicenses => 'Licences des logiciels libres';

  @override
  String get legalEssentials => 'L’essentiel';

  @override
  String get legalFullText => 'Texte complet';

  @override
  String get termsE1 =>
      'Pokou ne touche jamais l’argent : cagnottes, pharmacies et coursiers se paient de compte Mobile Money à compte Mobile Money.';

  @override
  String get termsE2 =>
      'Le mode preuve garde la trace des messages supprimés, et c’est toujours affiché.';

  @override
  String get termsE3 => 'Honam n’est pas un service d’urgence.';

  @override
  String get termsE4 => 'Les badges payants se résilient à tout moment.';

  @override
  String get privacyE1 =>
      'Ton numéro n’est jamais montré à un vendeur ni à un coursier.';

  @override
  String get privacyE2 =>
      'Pokou ne lit pas tes messages. Un signalement n’envoie que les 5 derniers au support.';

  @override
  String get privacyE3 =>
      'La position du coursier n’est pas conservée après la livraison.';

  @override
  String get privacyE4 =>
      'Les annonces sponsorisées sont ciblées par ville, jamais à partir de tes messages.';

  @override
  String get languageNote =>
      'La langue de l’application ne change pas celle de tes messages. Les noms Pokou, Kory, Honam et Assimé restent les mêmes dans toutes les langues.';

  @override
  String get securityPinWarning =>
      'Pokou ne te demandera jamais ton code PIN ni le code reçu par SMS, ni par message ni par appel.';

  @override
  String get statusReplyPrivate =>
      'Ta réponse arrive en privé, dans votre discussion à deux.';

  @override
  String get statusViewersNote =>
      'Toi seul vois cette liste. Les réponses arrivent en privé, dans vos discussions.';

  @override
  String get statusWhoSees => 'Qui voit mes statuts';

  @override
  String get attachCompressNote =>
      'Photos et vidéos sont compressées avant l’envoi pour économiser tes données.';

  @override
  String get otpTitle => 'Saisis le code';

  @override
  String get pinForgot => 'Code PIN oublié ?';

  @override
  String get pinTitle => 'Ton code PIN';

  @override
  String statusReplyHint(String name) {
    return 'Répondre à $name…';
  }

  @override
  String get statusReplyQuote => '↩ En réponse à ton statut';

  @override
  String get statusReplySent => 'Réponse envoyée en privé.';

  @override
  String get changeNumberTitle => 'Changer de numéro';

  @override
  String get changeNumberOld => 'Ancien numéro';

  @override
  String get changeNumberNew => 'Nouveau numéro';

  @override
  String get changeNumberNotify => 'Prévenir mes contacts';

  @override
  String get changeNumberNotifyAll => 'Tous mes contacts';

  @override
  String get changeNumberNotifyChatted => 'Ceux avec qui j’ai discuté';

  @override
  String get changeNumberNotifyNone => 'Personne';

  @override
  String get changeNumberNotifyNoneSub => 'Tes groupes sont toujours prévenus';

  @override
  String get changeNumberInfo =>
      'Ton compte, tes discussions, ton badge Pokou certifié et tes cagnottes Kory te suivent. Un code est envoyé au nouveau numéro.';

  @override
  String get changeNumberKoryWarning =>
      'Si tu es collecteur d’une cagnotte, ton numéro de collecte ne change pas tout seul : modifie-le dans Kory, les membres en seront prévenus.';

  @override
  String get changeNumberSendCode => 'Envoyer le code';

  @override
  String get changeNumberCodeLabel => 'Code reçu par SMS';

  @override
  String get changeNumberConfirm => 'Confirmer le changement';

  @override
  String get changeNumberDone => 'Ton numéro est changé.';

  @override
  String get pinForgotIntro =>
      'Sans ton code PIN, tu retrouves ton compte ainsi :';

  @override
  String get pinForgotWait => 'Attendre 7 jours';

  @override
  String get pinForgotWaitSub =>
      'Ensuite, tu te connectes sans code PIN avec le code SMS, à condition de garder ton numéro';

  @override
  String get pinForgotWarning =>
      'Le délai de 7 jours empêche quelqu’un qui aurait volé ta carte SIM de prendre ton compte tout de suite.';

  @override
  String get pinForgotMeanwhile =>
      'Pendant l’attente, tes contacts continuent de te voir et tes messages t’attendent.';

  @override
  String get pinForgotContinue => 'Continuer';

  @override
  String pinForgotScheduled(String date) {
    return 'C’est noté. À partir du $date, le code SMS suffira pour te connecter.';
  }

  @override
  String get groupDelete => 'Supprimer le groupe';

  @override
  String groupDeleteTitle(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get groupDeleteBody =>
      'Le groupe disparaît pour tous ses membres, avec ses messages. Cette action est définitive.';

  @override
  String get groupDeleteFailed => 'Suppression impossible — réessaie.';

  @override
  String get groupManageTitle => 'Gérer le groupe';

  @override
  String get groupManageSubtitle =>
      'Autorisations, nouveaux membres, messages éphémères';

  @override
  String get groupPermissions => 'Autorisations';

  @override
  String get groupEditInfoSetting => 'Modifier le nom et la photo';

  @override
  String get groupSendSetting => 'Envoyer des messages';

  @override
  String get groupApproveSetting => 'Approuver les nouveaux membres';

  @override
  String get groupApproveSettingSub =>
      'Un administrateur valide chaque entrée par lien';

  @override
  String get groupAllMembers => 'Tous les membres';

  @override
  String get groupDisappearing => 'Messages éphémères';

  @override
  String get groupDisappearingOff => 'Désactivés';

  @override
  String get groupDisappearing24h => '24 heures';

  @override
  String get groupDisappearing7d => '7 jours';

  @override
  String get groupDisappearing90d => '90 jours';

  @override
  String get groupJoinRequests => 'Demandes d’entrée';

  @override
  String get groupNoJoinRequest => 'Aucune demande en attente.';

  @override
  String get groupApprove => 'Accepter';

  @override
  String get groupReject => 'Refuser';

  @override
  String get groupJoinPending =>
      'Demande envoyée : un administrateur doit valider ton entrée.';

  @override
  String get groupSettingsSaveFailed => 'Réglage non enregistré — réessaie.';

  @override
  String get groupLeaveKoryNote =>
      'Quitter le groupe ne supprime pas la cagnotte en cours : tes contributions restent dans le journal Kory.';

  @override
  String get messageWaiting => 'En attente de ce message…';

  @override
  String get messageUnavailable => 'Ce message n’est plus disponible';

  @override
  String get messageWaitingTitle => 'En attente de ce message';

  @override
  String get messageWaitingHelp =>
      'Ce message est chiffré de bout en bout et ton téléphone n’a pas pu l’ouvrir, par exemple après une réinstallation. Pokou a demandé à l’expéditeur de te le renvoyer : il s’affichera dès que son téléphone sera connecté.';

  @override
  String get messageUnavailableHelp =>
      'L’expéditeur ne peut plus renvoyer ce message : il ne l’a plus sur son téléphone, ou tu n’étais pas encore dans le groupe quand il a été écrit. Tu peux lui demander de te le réécrire.';

  @override
  String get messageWaitingRetry => 'Redemander';

  @override
  String get callWaitingNotice =>
      'Tu es déjà en appel. Refuser le garde ; accepter le termine.';

  @override
  String get callEndAndAccept => 'Terminer et accepter';

  @override
  String get koryOverline => 'Épargne solidaire';

  @override
  String koryActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count actives',
      one: '1 active',
    );
    return '$_temp0';
  }

  @override
  String get searchIntro =>
      'Cherche dans tes messages, les chaînes et les annonces d’Assimé.';

  @override
  String get searchRecent => 'Recherches récentes';

  @override
  String get homeTagline => 'Tout ce qui compte, au même endroit.';

  @override
  String get homeWhatToDo => 'Que veux-tu faire ?';

  @override
  String get homeInProgress => 'En cours';

  @override
  String get homeKoryPitch =>
      'Collecte à plusieurs pour un projet, un événement ou une tontine.';

  @override
  String get homeHonamPitch =>
      'Envoie ton ordonnance et reçois les devis des pharmacies proches.';

  @override
  String get homeAssimeTitle => 'Assimé';

  @override
  String get homeAssimeSubtitle => 'Petites annonces';

  @override
  String get homeAssimePitch =>
      'Achète et vends près de chez toi, en toute confiance.';

  @override
  String get homeAssimeCta => 'Voir les annonces';

  @override
  String get koryPledgeTitle => 'Je m’engage';

  @override
  String koryPledgeSubtitleDue(Object date, Object title) {
    return '$title · clôture le $date';
  }

  @override
  String get koryPledgeStart => 'Montant de départ';

  @override
  String get koryPledgeDailyToggle => 'Ajouter un montant journalier';

  @override
  String get koryPledgeDailyToggleSub =>
      'Ajouté chaque jour à ton engagement, jusqu’à la clôture';

  @override
  String get koryPledgePerDay => 'Montant par jour';

  @override
  String get koryPledgeStartRow => 'Départ';

  @override
  String koryPledgeDailyRow(Object amount, Object days) {
    return '$amount × $days jours';
  }

  @override
  String koryPledgeTotalAt(Object date) {
    return 'Total engagé au $date';
  }

  @override
  String get koryPledgeEditableNotice =>
      'Tu peux modifier ton engagement pendant 8 h. Ensuite il devient ferme : il s’inscrit au journal et le collecteur le voit.';

  @override
  String get koryPledgeConfirm => 'Confirmer mon engagement';

  @override
  String get koryPledgeNeedDue =>
      'Un montant journalier demande une date de fin.';

  @override
  String get koryMyPledgeTitle => 'Mon engagement';

  @override
  String koryEditableFor(Object duration) {
    return 'Modifiable encore $duration';
  }

  @override
  String koryFirmToday(Object time) {
    return 'Devient ferme aujourd’hui à $time';
  }

  @override
  String koryFirmOn(Object date, Object time) {
    return 'Devient ferme le $date à $time';
  }

  @override
  String get koryDailyRow => 'Montant journalier';

  @override
  String koryPerDay(Object amount) {
    return '$amount par jour';
  }

  @override
  String get koryPledgeEdit => 'Modifier mon engagement';

  @override
  String get koryTimelineSaved => 'Engagement enregistré';

  @override
  String get koryTimelineEditable => 'Modifiable pendant 8 h';

  @override
  String koryTimelineUntil(Object time) {
    return 'Jusqu’à $time · le collecteur ne le voit pas encore';
  }

  @override
  String get koryTimelineFirm => 'Engagement ferme';

  @override
  String get koryTimelineFirmSub => 'Inscrit au journal, visible du collecteur';

  @override
  String get koryPayNowOrLater =>
      'Tu peux verser dès maintenant, ou attendre la clôture : Pokou te rappellera ce qu’il reste à verser.';

  @override
  String get koryPayNow => 'Verser maintenant';

  @override
  String koryFirmSince(Object date) {
    return 'Ferme depuis le $date';
  }

  @override
  String get koryPaidConfirmed => 'Versé et confirmé';

  @override
  String get koryRemainingToPay => 'Reste à verser';

  @override
  String koryNextDailyAdd(Object amount) {
    return 'Prochain ajout journalier : demain, +$amount';
  }

  @override
  String get koryFirmNotice =>
      'Un engagement ferme ne se modifie plus. En cas d’imprévu, écris au collecteur : lui seul peut l’annuler, et c’est noté au journal.';

  @override
  String koryPayAmount(Object amount) {
    return 'Verser $amount';
  }

  @override
  String koryWriteTo(Object name) {
    return 'Écrire à $name';
  }

  @override
  String koryMyPledgeTotal(Object amount) {
    return 'Engagé : $amount';
  }

  @override
  String get koryContestedTitle => 'Contribution contestée';

  @override
  String koryContestedHead(Object name) {
    return '$name n’a pas constaté ton envoi';
  }

  @override
  String koryContestedDeclared(Object amount, Object time) {
    return '$amount déclarés à $time';
  }

  @override
  String koryContestedReason(Object reason) {
    return 'Motif : « $reason »';
  }

  @override
  String get koryCheckReference => 'Vérifier la référence';

  @override
  String get koryAddSmsCapture => 'Ajouter une capture du SMS';

  @override
  String get koryContestedOperatorNotice =>
      'Si tu as envoyé sur un autre numéro, seul ton opérateur peut récupérer l’argent : il ne passe jamais par Pokou.';

  @override
  String get koryResubmitted =>
      'Renvoyé au collecteur pour une nouvelle vérification.';

  @override
  String get koryRejectReasonTitle => 'Pourquoi ne l’as-tu pas reçu ?';

  @override
  String get koryRejectReasonHint =>
      'Ex. Rien reçu sur mon compte Mobile Money à cette heure-là.';

  @override
  String get koryFinishTitle => 'Fin de la collecte';

  @override
  String koryFinishSubtitle(Object title) {
    return '$title · vue du collecteur';
  }

  @override
  String get koryFinishDueNotice =>
      'La date de fin est atteinte : à toi de clôturer ou de prolonger.';

  @override
  String get koryEngaged => 'Engagé';

  @override
  String koryParticipantsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '1 participant',
    );
    return '$_temp0';
  }

  @override
  String get koryConfirmedLabel => 'Confirmé';

  @override
  String koryOnGoal(Object amount) {
    return 'sur $amount';
  }

  @override
  String get koryToConfirmLabel => 'À confirmer';

  @override
  String koryDeclarationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count déclarations',
      one: '1 déclaration',
    );
    return '$_temp0';
  }

  @override
  String get koryWhatDoYouDo => 'Que fais-tu ?';

  @override
  String get koryCloseCollect => 'Clôturer la collecte';

  @override
  String get koryCloseCollectSub =>
      'Chacun reçoit ce qu’il lui reste à verser, et le lien vers son compte Mobile Money';

  @override
  String get koryExtend => 'Prolonger';

  @override
  String koryExtendSub(Object date) {
    return 'Nouvelle date de fin : $date · les engagements restent fermes';
  }

  @override
  String get koryFinishJournalNote =>
      'Les participants sont prévenus par une notification. Le journal garde la date et ton choix.';

  @override
  String koryCloseAndNotify(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Clôturer et prévenir les $count participants',
      one: 'Clôturer et prévenir le participant',
    );
    return '$_temp0';
  }

  @override
  String koryExtendTo(Object date) {
    return 'Prolonger jusqu’au $date';
  }

  @override
  String get koryFinishCta => 'Clôturer ou prolonger';

  @override
  String get koryClosedTitle => 'Collecte clôturée';

  @override
  String koryClosedSubtitle(Object title) {
    return '$title · vue du participant';
  }

  @override
  String koryClosedBody(Object date, Object name) {
    return '$name a clôturé la collecte le $date. Il te reste à verser la fin de ton engagement.';
  }

  @override
  String get koryAlreadyConfirmed => 'Déjà confirmé';

  @override
  String get koryToPay => 'À verser';

  @override
  String get korySendTo => 'Envoie à';

  @override
  String koryReferenceToGive(Object reference) {
    return 'Référence à indiquer $reference';
  }

  @override
  String get koryCopyReference => 'Copier la référence';

  @override
  String koryPayFromWallet(Object amount) {
    return 'Verser $amount depuis mon compte Mobile Money';
  }

  @override
  String get koryAlreadySent => 'J’ai déjà envoyé';

  @override
  String get notifCenterTitle => 'Notifications';

  @override
  String get notifReadAll => 'Tout lire';

  @override
  String get notifToday => 'Aujourd’hui';

  @override
  String get notifYesterday => 'Hier';

  @override
  String get notifEarlier => 'Plus tôt';

  @override
  String get notifMessagesElsewhere =>
      'Les messages n’apparaissent pas ici : ils restent dans Discussions.';

  @override
  String get notifEmpty => 'Aucune notification pour l’instant.';

  @override
  String get notifServiceCertified => 'Pokou certifié';

  @override
  String get notifSettings => 'Réglages des notifications';

  @override
  String get certPausedTitle => 'Badge en pause';

  @override
  String certPausedBody(Object days, Object due, Object since) {
    return 'Le paiement du $due n’a pas abouti. Ton badge est masqué depuis le $since, après $days jours de grâce.';
  }

  @override
  String get certWhatRemains => 'Ce qui reste';

  @override
  String get certRemainsChats => 'Tes discussions et tes contacts';

  @override
  String get certRemainsTraces =>
      'Les traces déjà enregistrées par le mode preuve';

  @override
  String get certWhatPaused => 'Ce qui est en pause';

  @override
  String get certPausedBadge => 'Le badge et le nom vérifié';

  @override
  String get certPausedProof =>
      'Le mode preuve des nouveaux messages et l’export daté';

  @override
  String get certPausedWallet =>
      'Le paiement se fait par ton compte Mobile Money. Si ton solde était insuffisant, recharge-le puis réessaie.';

  @override
  String certPausedPay(Object amount) {
    return 'Payer $amount et réafficher mon badge';
  }

  @override
  String get certChangePlan => 'Changer de formule';

  @override
  String get annSoldTitle => 'Marquer comme vendue';

  @override
  String get annSoldWho =>
      'À qui l’as-tu vendue ? Cette personne pourra noter la transaction.';

  @override
  String annSoldDiscussionOf(Object date) {
    return 'Discussion du $date';
  }

  @override
  String get annSoldOutside => 'Quelqu’un hors de Pokou';

  @override
  String get annSoldOutsideSub => 'Pas de note possible pour cette vente';

  @override
  String get annSoldFinalPrice => 'Prix final';

  @override
  String get annSoldPriceHelp => 'Visible seulement de toi et de l’acheteur';

  @override
  String get annSoldConfirm => 'Confirmer la vente';

  @override
  String get annSoldBadge => 'Vendue';

  @override
  String get annSoldDone => 'Vente enregistrée.';

  @override
  String get annRateTitle => 'Noter la transaction';

  @override
  String get annRateHow => 'Comment s’est passée ta transaction ?';

  @override
  String get annRate1 => 'Décevant';

  @override
  String get annRate2 => 'Moyen';

  @override
  String get annRate3 => 'Correct';

  @override
  String get annRate4 => 'Très bien';

  @override
  String get annRate5 => 'Excellent';

  @override
  String annRateStars(Object count) {
    return '$count étoiles sur 5';
  }

  @override
  String get annRateWentWell => 'Ce qui s’est bien passé';

  @override
  String get annTagAsDescribed => 'Conforme à l’annonce';

  @override
  String get annTagPunctual => 'Ponctuelle';

  @override
  String get annTagFairPrice => 'Prix respecté';

  @override
  String get annTagFriendly => 'Aimable';

  @override
  String get annTagCommunication => 'Bonne communication';

  @override
  String get annRateComment => 'Ton avis (facultatif)';

  @override
  String get annRateNotice =>
      'Ton avis s’affiche avec ton prénom et l’initiale de ton nom. Seule une vente confirmée par le vendeur peut être notée, une seule fois.';

  @override
  String get annRatePublish => 'Publier mon avis';

  @override
  String get annRatePublished => 'Merci, ton avis est publié.';

  @override
  String get annRateAlready => 'Tu as déjà noté cette vente.';

  @override
  String annRateSubtitle(Object product, Object seller) {
    return '$seller · $product';
  }

  @override
  String get backupTitle => 'Sauvegarde';

  @override
  String get backupWhere => 'Pokou, chiffrée sur ton téléphone';

  @override
  String get backupLast => 'Dernière sauvegarde';

  @override
  String get backupContent => 'Contenu';

  @override
  String backupContentValue(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count discussions',
      one: '1 discussion',
    );
    return '$_temp0 · $size';
  }

  @override
  String get backupNever => 'Jamais';

  @override
  String get backupExplain =>
      'Tes discussions sont chiffrées sur ce téléphone avec ton mot de passe avant d’être envoyées. Sans lui, personne ne peut les lire, pas même Pokou : garde-le précieusement.';

  @override
  String get backupSetPassword => 'Choisir un mot de passe';

  @override
  String get backupChangePassword => 'Changer le mot de passe';

  @override
  String get backupPasswordLabel => 'Mot de passe de sauvegarde';

  @override
  String get backupPasswordConfirm => 'Confirme le mot de passe';

  @override
  String get backupPasswordTooShort => '8 caractères au moins.';

  @override
  String get backupPasswordMismatch =>
      'Les deux mots de passe ne correspondent pas.';

  @override
  String get backupNow => 'Sauvegarder maintenant';

  @override
  String get backupDone => 'Sauvegarde terminée.';

  @override
  String get backupDaily =>
      'Une sauvegarde est faite chaque jour, à l’ouverture de Pokou.';

  @override
  String get backupDelete => 'Supprimer la sauvegarde';

  @override
  String get backupFailed => 'La sauvegarde n’a pas abouti. Réessaie.';

  @override
  String welcomeBackBaba(Object name) {
    return 'Bon retour, $name ! J’ai retrouvé ton compte et ta sauvegarde. Tes groupes, tes cagnottes Kory et ton badge te suivent.';
  }

  @override
  String get welcomeBackOrder =>
      'Discussions et état du mode preuve d’abord ; photos et vidéos ensuite, en Wi-Fi.';

  @override
  String get welcomeBackOldPhone => 'Ton ancien téléphone sera déconnecté.';

  @override
  String get welcomeBackRestore => 'Restaurer';

  @override
  String get welcomeBackSkip => 'Continuer sans restaurer';

  @override
  String get restoreWrongPassword =>
      'Ce mot de passe ne correspond pas à la sauvegarde.';

  @override
  String get restoreCardTitle => 'Restauration de tes discussions';

  @override
  String restoreCardBody(Object done, Object total) {
    return '$done discussions sur $total. Photos et vidéos ensuite, en Wi‑Fi.';
  }

  @override
  String get restoreDone => 'Tes discussions sont de retour.';

  @override
  String get koryParticipantsTitle => 'Participants';

  @override
  String koryStepOf(Object step, Object title, Object total) {
    return '$title · étape $step sur $total';
  }

  @override
  String get koryLastName => 'Nom';

  @override
  String get koryFirstName => 'Prénom';

  @override
  String get koryPhoneField => 'Numéro';

  @override
  String get koryAddParticipant => 'Ajouter';

  @override
  String koryAddedCount(Object count) {
    return 'Ajoutés · $count';
  }

  @override
  String get koryFromContacts => 'Depuis mes contacts';

  @override
  String get koryOnPokou => 'Sur Pokou';

  @override
  String get koryInvitedChip => 'Invité·e';

  @override
  String get koryCollectorChip => 'Collecteur';

  @override
  String koryRemoveParticipant(Object name) {
    return 'Retirer $name';
  }

  @override
  String get koryInviteNote =>
      'Sans Pokou, la personne reçoit un SMS d’invitation. Elle reste « Invitée » jusqu’à son inscription, puis s’engage comme les autres.';

  @override
  String koryContinueWith(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Continuer avec $count participants',
      one: 'Continuer avec 1 participant',
      zero: 'Continuer sans participant',
    );
    return '$_temp0';
  }

  @override
  String get koryInvalidPhone => 'Ce numéro n’est pas valide.';

  @override
  String get storageManage => 'Gérer le stockage';

  @override
  String get storageBigFiles => 'Fichiers de plus de 5 Mo';

  @override
  String get storageAutoDownload => 'Téléchargement automatique';

  @override
  String get storageOnWifi => 'En Wi-Fi';

  @override
  String get autoDownloadNone => 'Rien';

  @override
  String get autoDownloadPhotos => 'Photos';

  @override
  String get autoDownloadPhotosVideos => 'Photos et vidéos';

  @override
  String get autoDownloadAll => 'Tout';

  @override
  String get storageCallSaver => 'Économiser les données pendant les appels';

  @override
  String get storageCallSaverSub => 'Qualité réduite, appel plus stable';

  @override
  String storagePokouUses(Object size) {
    return 'Pokou · $size';
  }

  @override
  String get storageOtherDiscussion => 'Autres fichiers';

  @override
  String get callReconnecting => 'Reconnexion…';

  @override
  String get homeSearchEverything =>
      'Rechercher un contact, un service, une annonce';

  @override
  String get homeBabaTitle => 'Besoin d’un coup de main ?';

  @override
  String get homeBabaSub => 'Pose ta question à Baba, il s’occupe du reste.';

  @override
  String homeAlertsActive(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alertes actives',
      one: '1 alerte active',
    );
    return '$_temp0';
  }

  @override
  String homeSeeAllUnread(Object count) {
    return 'Tout voir ($count non lus)';
  }

  @override
  String get homeServicesSub =>
      'Des services simples, pensés pour ton quotidien.';

  @override
  String get homeKoryOverline => 'CAGNOTTES & TONTINES';

  @override
  String get homeHonamOverline => '« AIDE-MOI »';

  @override
  String get homeAssimeOverline => '« AU MARCHÉ »';

  @override
  String get homeKoryInProgress => 'KORY • CAGNOTTE';

  @override
  String get homeHonamInProgress => 'HONAM • SANTÉ';

  @override
  String get homeKoryNoMoney => 'Pokou ne touche pas l’argent';

  @override
  String get discussionsStatusesNews => 'STATUTS';

  @override
  String get statusMyStatus => 'Mon statut';

  @override
  String get babaAlwaysThere =>
      'Toujours là pour traduire, résumer ou répondre à tes questions.';

  @override
  String get koryHeadline => 'Kory · Le cauris';

  @override
  String get koryWalletChip => 'COMPTE MOBILE MONEY À COMPTE MOBILE MONEY';

  @override
  String get koryNeverTouches =>
      'Pokou ne touche jamais ton argent. Les contributions passent directement de compte Mobile Money à compte Mobile Money, sans intermédiaire.';

  @override
  String get koryMonthActivity => 'ACTIVITÉ DU MOIS';

  @override
  String get backupDestTitle => 'Où sauvegarder';

  @override
  String get backupDestDrive => 'Google Drive';

  @override
  String get backupDestDriveSub =>
      'Sur ton compte Google, dans un dossier caché que seul Pokou peut lire';

  @override
  String get backupDestPokou => 'Pokou';

  @override
  String get backupGoogleAccount => 'Compte Google';

  @override
  String get backupChangeAccount => 'Changer de compte';

  @override
  String get backupNoAccount => 'Aucun compte choisi';

  @override
  String backupWhereDrive(Object email) {
    return 'Google Drive · $email';
  }

  @override
  String get restoreFindDrive => 'Retrouver ma sauvegarde Google Drive';

  @override
  String get restoreNoDrive => 'Aucune sauvegarde Pokou sur ce compte Google.';

  @override
  String get restoreWelcomeNoBackup =>
      'Bon retour ! Si tu avais sauvegardé tes discussions sur Google Drive, retrouve-les ici.';

  @override
  String get marketPriceInvalid =>
      'Ce prix n\'est pas valide. Écris seulement le montant, par exemple 5000.';

  @override
  String get marketPublishFailed =>
      'L\'annonce n\'a pas pu être publiée. Rien n\'est perdu : vérifie ta connexion et réessaie.';

  @override
  String get statusChangeFont => 'Changer la police';

  @override
  String get statusChangeBackground => 'Changer le fond';

  @override
  String statusBackgroundNumber(String number) {
    return 'Fond $number';
  }

  @override
  String get statusVisible24h =>
      'Visible 24 h, par les contacts que tu as choisis.';

  @override
  String homeUnreadSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages non lus',
      one: '1 message non lu',
    );
    return '$_temp0';
  }

  @override
  String get homeServicesTitle => 'Services';

  @override
  String get homeKoryShort => 'Cagnottes et tontines à plusieurs';

  @override
  String get homeHonamShort => 'Tes médicaments livrés';

  @override
  String get homeAssimeShort => 'Acheter et vendre près de chez toi';

  @override
  String homeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
      zero: 'Dernier jour',
    );
    return '$_temp0';
  }

  @override
  String get emojiNoRecents => 'Tes emojis récents apparaîtront ici.';

  @override
  String get emojiSearchHint => 'Rechercher un emoji';

  @override
  String get composerBackspace => 'Effacer';

  @override
  String get messageCopy => 'Copier';

  @override
  String get messageCopied => 'Message copié';

  @override
  String get messageSelectText => 'Sélectionner le texte';

  @override
  String get messageSelectHint =>
      'Appui long sur un mot pour le sélectionner, puis étends la sélection.';

  @override
  String get messageCopyAll => 'Tout copier';

  @override
  String get honamUiFilterToReceive => 'À recevoir';

  @override
  String get honamUiFilterCompleted => 'Terminées';

  @override
  String get honamUiFilterCancelled => 'Annulées';

  @override
  String honamUiInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commandes en cours',
      one: '1 commande en cours',
    );
    return '$_temp0';
  }

  @override
  String honamUiOrderNo(String id) {
    return 'N° $id';
  }

  @override
  String get honamUiPrescription => 'Ordonnance';

  @override
  String get honamUiQuotePending => 'Devis en attente';

  @override
  String get honamUiQuotePendingBody =>
      'Le pharmacien n\'a pas encore envoyé son devis.';

  @override
  String honamUiItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
    );
    return '$_temp0';
  }

  @override
  String get honamUiSeeMore => 'Voir plus';

  @override
  String get honamUiSeeLess => 'Voir moins';

  @override
  String get honamUiSeeOrder => 'Voir la commande';

  @override
  String honamUiDateAt(String date, String time) {
    return '$date à $time';
  }

  @override
  String honamUiSubmittedOn(String date) {
    return 'Envoyée le $date';
  }

  @override
  String honamUiQuotedOn(String date) {
    return 'Devis reçu le $date';
  }

  @override
  String honamUiDeliveredOn(String date) {
    return 'Livrée le $date';
  }

  @override
  String honamUiRejectedOn(String date) {
    return 'Refusée le $date';
  }

  @override
  String honamUiExpiredOn(String date) {
    return 'Devis expiré le $date';
  }

  @override
  String honamUiCancelledOn(String date) {
    return 'Annulée le $date';
  }

  @override
  String honamUiStepOf(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get honamUiEmptyTitle => 'Aucune commande';

  @override
  String get honamUiEmptyBody =>
      'Photographie ton ordonnance : une pharmacie proche t\'envoie un devis, et un coursier te livre.';

  @override
  String get honamUiEmptyCompleted =>
      'Aucune commande terminée pour l\'instant.';

  @override
  String get honamUiEmptyCancelled => 'Aucune commande annulée.';

  @override
  String get honamUiOrdersError => 'Impossible de charger tes commandes';

  @override
  String get honamUiPharmaciesError => 'Impossible de charger les pharmacies';

  @override
  String honamUiKm(String km) {
    return '$km km';
  }

  @override
  String honamUiCall(String name) {
    return 'Appeler $name';
  }

  @override
  String get honamUiSamu => 'SAMU';

  @override
  String get honamUiFire => 'Pompiers';

  @override
  String get honamUiPolice => 'Police';

  @override
  String get honamUiHeadSubmitted => 'Ordonnance envoyée';

  @override
  String get honamUiHelpSubmitted =>
      'Le pharmacien prépare ton devis. On te prévient dès qu\'il arrive.';

  @override
  String get honamUiHeadQuoted => 'Ton devis est arrivé';

  @override
  String get honamUiHelpQuoted =>
      'Vérifie les articles et le total, puis accepte le devis.';

  @override
  String get honamUiHeadAccepted => 'Paie la pharmacie';

  @override
  String get honamUiHelpAccepted =>
      'Envoie le montant depuis ton compte Mobile Money, puis confirme ton paiement.';

  @override
  String get honamUiHeadPaid => 'Commande en préparation';

  @override
  String get honamUiHelpPaid =>
      'La pharmacie prépare ton colis. Garde ton code de remise sous la main.';

  @override
  String get honamUiHeadReady => 'Ton colis est prêt';

  @override
  String get honamUiHelpReady =>
      'Un coursier vient le chercher à la pharmacie.';

  @override
  String get honamUiHeadInDelivery => 'Ta commande est en route';

  @override
  String get honamUiHelpInDelivery =>
      'Donne ton code au coursier seulement quand tu as le colis en main.';

  @override
  String get honamUiHeadDelivered => 'Commande livrée !';

  @override
  String get honamUiHelpDelivered =>
      'Merci d\'avoir commandé avec Honam. Prends soin de toi.';

  @override
  String get honamUiHeadRejected => 'Ordonnance refusée';

  @override
  String get honamUiHelpRejected => 'Tu peux l\'envoyer à une autre pharmacie.';

  @override
  String get honamUiHeadExpired => 'Devis expiré';

  @override
  String get honamUiHelpExpired =>
      'Le devis n\'a pas été accepté à temps. Tu peux renvoyer ton ordonnance.';

  @override
  String get honamUiHeadCancelled => 'Commande annulée';

  @override
  String get honamUiHelpCancelled => 'Cette commande n\'ira pas plus loin.';

  @override
  String get honamUiDeliveryInfo => 'Suivi de livraison';

  @override
  String get honamUiNoSteps => 'Aucune étape enregistrée pour l\'instant.';

  @override
  String get honamUiItemsTitle => 'Articles de la commande';

  @override
  String get honamUiOrderId => 'N° de commande';

  @override
  String get honamUiCopy => 'Copier';

  @override
  String get honamUiOrderIdCopied => 'Numéro de commande copié';

  @override
  String get honamUiOrderTime => 'Commande passée';

  @override
  String get honamUiQuoteTime => 'Devis reçu';

  @override
  String get honamUiPaymentTime => 'Paiement confirmé';

  @override
  String get honamUiShipTime => 'Départ du coursier';

  @override
  String get honamUiDeliveredTime => 'Remise du colis';

  @override
  String get honamUiClosedTime => 'Fin de la commande';

  @override
  String get honamUiPharmacy => 'Pharmacie';

  @override
  String get honamUiCourier => 'Coursier';

  @override
  String get honamUiNoMessages => 'Aucun message pour l\'instant.';

  @override
  String get honamUiTrack => 'Suivre ma commande';

  @override
  String get honamUiRefundTitle => 'Remboursement';

  @override
  String honamUiUnitPrice(String price) {
    return '$price l\'unité';
  }

  @override
  String get koryHomeNewPot => 'Nouvelle cagnotte';

  @override
  String koryHomeActivePots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cagnottes actives',
      one: '1 cagnotte active',
      zero: 'Aucune cagnotte active',
    );
    return '$_temp0';
  }

  @override
  String koryHomeCollected(String amount) {
    return '$amount réunis';
  }

  @override
  String get koryHomeSearchHint => 'Trouver une cagnotte';

  @override
  String get koryHomeSearchClear => 'Effacer la recherche';

  @override
  String get koryHomeFilterAll => 'Toutes';

  @override
  String get koryHomeFilterCagnottes => 'Cagnottes';

  @override
  String get koryHomeFilterCotisations => 'Cotisations';

  @override
  String get koryHomeFilterTontines => 'Tontines';

  @override
  String get koryHomeFilterOpen => 'En cours';

  @override
  String get koryHomeFilterClosed => 'Clôturées';

  @override
  String get koryHomeFeatured => 'À la une';

  @override
  String koryHomeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours restants',
      one: '1 jour restant',
      zero: 'Dernier jour aujourd’hui',
    );
    return '$_temp0';
  }

  @override
  String get koryHomeOverdue => 'Échéance dépassée';

  @override
  String get koryHomeContribute => 'Contribuer';

  @override
  String get koryHomeView => 'Consulter';

  @override
  String koryHomeRoundOf(String current, String total) {
    return 'Tour $current sur $total';
  }

  @override
  String koryHomeBeneficiary(String name) {
    return 'Bénéficiaire : $name';
  }

  @override
  String get koryHomeNoMatch => 'Aucune cagnotte ne correspond';

  @override
  String get koryHomeNoMatchBody => 'Essaie un autre nom, ou retire le filtre.';

  @override
  String get koryHomeShowAll => 'Tout afficher';

  @override
  String koryHomePercent(String percent) {
    return '$percent %';
  }

  @override
  String get groupClosedDeleted => 'Ce groupe a été supprimé.';

  @override
  String get groupClosedRemoved => 'Tu ne fais plus partie de ce groupe.';

  @override
  String get statusVideoTooLong =>
      'Vidéo trop longue : 60 secondes au plus pour un statut.';

  @override
  String get statusVideoLimitHint => 'Vidéo de 60 secondes au plus';

  @override
  String get homeAdLabel => 'Sponsorisé';

  @override
  String get homeAdCta => 'Découvrir';

  @override
  String get homeBabaHello => 'Moi, c’est Baba.';

  @override
  String get homeBabaCta => 'Parler à Baba';

  @override
  String get koryXAcceptInvite => 'Accepter l’invitation';

  @override
  String get koryXAcceptSwap => 'Accepter l’échange';

  @override
  String get koryXAccepted => 'Accepté';

  @override
  String koryXAcceptedOf(String accepted, String total) {
    return 'Ont accepté : $accepted sur $total';
  }

  @override
  String get koryXAcceptedToast => 'C’est noté : tu fais partie de la tontine.';

  @override
  String get koryXAddMemberHint =>
      'Ajouter un membre : il cotise dès l’échéance suivante';

  @override
  String koryXAdminOnly(String title) {
    return '$title · réservé à l’administrateur';
  }

  @override
  String koryXAdminWithDeputy(String admin, String deputy) {
    return '$admin · suppléant $deputy';
  }

  @override
  String get koryXAdministrator => 'Administrateur';

  @override
  String koryXAllAccepted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count membres ont accepté. La tontine est ouverte.',
      one: 'Le membre a accepté. La tontine est ouverte.',
    );
    return '$_temp0';
  }

  @override
  String get koryXAllGroupMembers => 'Tous les membres de la discussion';

  @override
  String get koryXAllPaid =>
      'Tu es à jour : aucune échéance à régler pour l’instant.';

  @override
  String get koryXAmount => 'Montant';

  @override
  String get koryXAmountHidden => 'un montant masqué';

  @override
  String get koryXAmountLabel => 'Montant';

  @override
  String koryXAmountPer(String amount, String period) {
    return '$amount, $period';
  }

  @override
  String koryXAmountTo(String amount, String name) {
    return '$amount à $name';
  }

  @override
  String get koryXAmountsLabel => 'Montants individuels';

  @override
  String get koryXApproveSwap => 'Valider l’échange';

  @override
  String get koryXBeneficiary => 'Bénéficiaire';

  @override
  String get koryXBeneficiaryField => 'Bénéficiaire (facultatif)';

  @override
  String get koryXCalendar => 'Calendrier des tours';

  @override
  String koryXCalendarDay(String day) {
    return 'Calendrier des tours · levée le $day';
  }

  @override
  String get koryXCalendarUpdated =>
      'Échange validé : le calendrier est à jour.';

  @override
  String get koryXCancelled => 'Annulé';

  @override
  String get koryXCancelledRounds => 'Tours annulés';

  @override
  String get koryXCaptureAdded => 'Capture du SMS ajoutée';

  @override
  String get koryXChangeAmount => 'Changer le montant';

  @override
  String get koryXChangeCollector => 'Changer de collecteur';

  @override
  String get koryXChangeCollectorSub =>
      'Un membre de la cotisation ; tous sont prévenus';

  @override
  String get koryXCheckAndCreate => 'Vérifier et créer';

  @override
  String get koryXCheckWallet =>
      'Vérifie dans ton application Mobile Money ou dans le SMS de l’opérateur. Chaque réponse est horodatée dans le journal.';

  @override
  String get koryXCheckWalletShort =>
      'Vérifie ton compte Mobile Money, puis réponds';

  @override
  String get koryXChoose => 'Choisir';

  @override
  String get koryXChooseMembers => 'Choisir les membres';

  @override
  String get koryXChooseMembersSub =>
      'Par exemple, seulement les adultes du groupe';

  @override
  String koryXClosesOn(String date) {
    return 'clôture le $date';
  }

  @override
  String get koryXClosing => 'Clôture';

  @override
  String get koryXCoOrganizer => 'Co-organisateur · confirme';

  @override
  String get koryXCollectType => 'Type de collecte';

  @override
  String get koryXCollectorLabel => 'Collecteur';

  @override
  String koryXCollectorWallet(String wallet) {
    return 'Collecteur · $wallet';
  }

  @override
  String koryXConcernedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membres concernés · $count',
      one: 'Membre concerné · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXConfirmReceipts => 'Confirment les réceptions';

  @override
  String koryXConfirmedOf(String done, String total) {
    return 'Confirmées : $done sur $total';
  }

  @override
  String koryXConfirmedOnExpected(String expected) {
    return 'confirmés sur $expected attendus';
  }

  @override
  String koryXConfirmedOnPlanned(String planned) {
    return 'confirmés sur $planned prévus';
  }

  @override
  String koryXContestedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contestées',
      one: '1 contestée',
    );
    return '$_temp0';
  }

  @override
  String get koryXContestedThenConfirmed => 'contestée, puis confirmée';

  @override
  String get koryXContinue => 'Continuer';

  @override
  String koryXContinueWithMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Continuer avec $count membres',
      one: 'Continuer avec 1 membre',
    );
    return '$_temp0';
  }

  @override
  String koryXContributeAmount(String amount) {
    return 'Contribuer $amount';
  }

  @override
  String koryXContributionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contributions',
      one: '1 contribution',
      zero: 'Aucune contribution',
    );
    return '$_temp0';
  }

  @override
  String get koryXCotisationJournal => 'Journal de la cotisation';

  @override
  String get koryXCotisationStopped =>
      'Cette cotisation est arrêtée. Le journal reste consultable.';

  @override
  String get koryXCreateCagnotte => 'Créer la cagnotte';

  @override
  String get koryXCreateCotisation => 'Créer la cotisation';

  @override
  String get koryXCsvAmount => 'Montant (FCFA)';

  @override
  String get koryXCsvDate => 'Date';

  @override
  String get koryXCsvEvent => 'Évènement';

  @override
  String get koryXCsvPerson => 'Personne';

  @override
  String get koryXCsvReference => 'Référence';

  @override
  String get koryXCsvStatus => 'Statut';

  @override
  String get koryXDeclared => 'Déclarée';

  @override
  String get koryXDeclaredLabel => 'Total déclaré';

  @override
  String koryXDeclaredUntil(String name) {
    return 'Ta contribution reste « Déclarée » jusqu’à ce que $name confirme l’avoir reçue. Tu es prévenu dès qu’il confirme ou conteste.';
  }

  @override
  String get koryXDeclineConfirm =>
      'Tu ne feras pas partie de la tontine. L’administrateur est prévenu.';

  @override
  String get koryXDeclineInvite => 'Refuser l’invitation';

  @override
  String get koryXDeclinedInvite => 'A refusé';

  @override
  String get koryXDeputy => 'Suppléant';

  @override
  String koryXDeputyIs(String name) {
    return 'Suppléant de l’administrateur : $name';
  }

  @override
  String koryXDeputyNotice(String name) {
    return '$name a les mêmes droits que toi sur la tontine : relancer, valider un échange de mois, passer au tour suivant, dissoudre.';
  }

  @override
  String koryXDialUssd(String operator) {
    return 'Composer le code USSD $operator';
  }

  @override
  String get koryXDissolve => 'Dissoudre la tontine';

  @override
  String get koryXDissolveFinal =>
      'Dissoudre arrête la tontine pour tous. C’est définitif.';

  @override
  String get koryXDissolveNoMoreRounds => 'Plus aucun tour n’est appelé.';

  @override
  String koryXDissolveNotified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count membres sont prévenus, avec le motif.',
      one: 'Le membre est prévenu, avec le motif.',
    );
    return '$_temp0';
  }

  @override
  String get koryXDissolveSettle =>
      'Ce qui a été versé entre membres se règle entre vous : Pokou n’a jamais touché l’argent.';

  @override
  String get koryXDissolved => 'Dissoute';

  @override
  String koryXDissolvedReason(String reason) {
    return 'Motif : « $reason ». Le journal et le rapport restent consultables.';
  }

  @override
  String get koryXDissolvedTitle => 'Tontine dissoute';

  @override
  String koryXDrawAt(String date, String time) {
    return 'Tirage au sort · $date, $time';
  }

  @override
  String get koryXDrawAtStart => 'Tirage au sort au démarrage';

  @override
  String get koryXDrawAtStartSub => 'Fait par Pokou, journalisé, non rejouable';

  @override
  String get koryXDrawLogged => 'Tirage au sort journalisé';

  @override
  String koryXDrawnOn(String date) {
    return 'Ordre tiré au sort le $date, journalisé.';
  }

  @override
  String get koryXDue => 'À venir';

  @override
  String koryXDueOn(String month, String day) {
    return '$month · échéance le $day';
  }

  @override
  String koryXEach(String amount) {
    return '$amount chacun';
  }

  @override
  String get koryXEditCotisation => 'Modifier ou arrêter la cotisation';

  @override
  String get koryXEditCotisationTitle => 'Modifier la cotisation';

  @override
  String koryXEditNotice(int count, String month) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ce qui est dû pour $month reste dû, et les mois passés restent au journal. Les $count membres sont prévenus.',
      one:
          'Ce qui est dû pour $month reste dû, et les mois passés restent au journal. Le membre est prévenu.',
    );
    return '$_temp0';
  }

  @override
  String koryXEditableRemaining(String amount) {
    return 'Modifiable · reste $amount à verser';
  }

  @override
  String get koryXEnd => 'Fin';

  @override
  String get koryXEveryFortnight => 'Chaque quinzaine';

  @override
  String get koryXEveryMonth => 'Chaque mois';

  @override
  String get koryXEveryQuarter => 'Chaque trimestre';

  @override
  String get koryXEveryWeek => 'Chaque semaine';

  @override
  String get koryXEvtClosed => 'La collecte est clôturée.';

  @override
  String koryXEvtConfirmed(String reviewer, String amount, String who) {
    return '$reviewer a confirmé $amount de $who';
  }

  @override
  String koryXEvtContested(String reviewer, String amount, String who) {
    return '$reviewer a contesté $amount de $who';
  }

  @override
  String koryXEvtContestedReason(
    String reviewer,
    String amount,
    String who,
    String reason,
  ) {
    return '$reviewer a contesté $amount de $who : « $reason »';
  }

  @override
  String koryXEvtCreated(String name, String kind) {
    return '$name a créé la collecte ($kind)';
  }

  @override
  String koryXEvtDeclared(String who, String amount) {
    return '$who a déclaré $amount';
  }

  @override
  String koryXEvtDeclaredRef(String who, String amount, String ref) {
    return '$who a déclaré $amount · réf. $ref';
  }

  @override
  String koryXEvtDissolved(String reason) {
    return 'La tontine est dissoute : « $reason »';
  }

  @override
  String koryXEvtDrawn(String seal) {
    return 'Pokou a tiré l’ordre des tours au sort · empreinte $seal';
  }

  @override
  String koryXEvtExtended(String date) {
    return 'La collecte est prolongée jusqu’au $date';
  }

  @override
  String get koryXEvtOrderFixed =>
      'L’ordre des tours est fixé ; la tontine démarre';

  @override
  String koryXEvtSwap(String a, String b) {
    return '$a et $b ont échangé leurs mois';
  }

  @override
  String get koryXExportCsv => 'Exporter en CSV';

  @override
  String get koryXExportPdf => 'Exporter en PDF';

  @override
  String get koryXFilterAll => 'Tout';

  @override
  String get koryXFilterConfirmed => 'Confirmées';

  @override
  String get koryXFilterContested => 'Contestées';

  @override
  String koryXFirmRemaining(String amount) {
    return 'Ferme · reste $amount à verser';
  }

  @override
  String get koryXFirstDue => 'Première échéance';

  @override
  String get koryXFirstRound => 'Premier tour';

  @override
  String get koryXFixOrder => 'Je fixe l’ordre moi-même';

  @override
  String get koryXFixOrderSub => 'Chacun voit son mois dès l’ouverture';

  @override
  String koryXFixedAt(String date) {
    return 'Ordre fixé par l’administrateur · $date';
  }

  @override
  String koryXFixedOn(String date) {
    return 'Ordre fixé par l’administrateur le $date, journalisé.';
  }

  @override
  String get koryXFixedOrder => 'Ordre fixé par l’administrateur';

  @override
  String get koryXFreeNotice =>
      'Sans frais. Pokou ne touche pas l’argent : chacun verse depuis son compte Mobile Money au collecteur.';

  @override
  String koryXFromDueOf(String date) {
    return 'À partir de l’échéance du $date';
  }

  @override
  String get koryXGoalLabel => 'Objectif';

  @override
  String koryXGroupPeople(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count personnes',
      one: '$name · 1 personne',
    );
    return '$_temp0';
  }

  @override
  String koryXHaveContributed(String done, String total) {
    return 'Ont cotisé : $done sur $total';
  }

  @override
  String koryXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count h',
      one: 'il y a 1 h',
    );
    return '$_temp0';
  }

  @override
  String get koryXISent => 'J’ai envoyé';

  @override
  String get koryXInProgress => 'en cours';

  @override
  String koryXIncludingYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count, dont toi',
      one: 'Toi seul',
    );
    return '$_temp0';
  }

  @override
  String get koryXIndividualAmounts => 'Montants individuels';

  @override
  String get koryXInvitation => 'Invitation';

  @override
  String get koryXJoinAndPledge => 'Rejoindre et m’engager';

  @override
  String get koryXJoinNotice =>
      'Pokou ne touche pas l’argent. Tu t’engages sur un montant, puis tu verses depuis ton compte Mobile Money au collecteur et tu déclares ton versement.';

  @override
  String get koryXJournalLocked =>
      'Chaque action est horodatée et ne peut pas être effacée, même par l’organisateur.';

  @override
  String get koryXKoryPlus => 'Kory Plus';

  @override
  String get koryXLastDue => 'Dernière échéance';

  @override
  String koryXLastDueOn(String date) {
    return 'Dernière échéance : $date';
  }

  @override
  String get koryXLate => 'En retard';

  @override
  String koryXLateCount(String count) {
    return 'En retard · $count';
  }

  @override
  String koryXLeveeCaption(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres × $amount',
      one: '1 membre × $amount',
    );
    return '$_temp0';
  }

  @override
  String get koryXLeveePerRound => 'Levée de chaque tour';

  @override
  String koryXLinkFrom(String name) {
    return 'Organisée par $name';
  }

  @override
  String get koryXLinkedChat => 'Discussion liée';

  @override
  String get koryXMakeCoOrganizer => 'Désigner co-organisateur';

  @override
  String get koryXMakeDeputy => 'Désigner suppléant';

  @override
  String get koryXMembersAndOrder => 'Membres et ordre';

  @override
  String get koryXMembersAndRounds => 'Membres et tours';

  @override
  String koryXMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membres · $count',
      one: 'Membres · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersLabel => 'Membres';

  @override
  String get koryXMembersNoticeAlone =>
      'Tu confirmes les réceptions. Un membre qui rejoint le groupe plus tard ne cotise pas d’office : tu l’ajoutes depuis la cotisation, et il cotise dès l’échéance suivante.';

  @override
  String koryXMembersNoticeWith(String name) {
    return 'Toi et $name confirmez les réceptions. Un membre qui rejoint le groupe plus tard ne cotise pas d’office : tu l’ajoutes depuis la cotisation, et il cotise dès l’échéance suivante.';
  }

  @override
  String koryXMembersTimes(int count, String amount, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres × $amount, $period',
      one: '1 membre × $amount, $period',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersTitle => 'Membres';

  @override
  String get koryXMessageOptional => 'Message (facultatif)';

  @override
  String koryXMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count min',
      one: 'il y a 1 min',
    );
    return '$_temp0';
  }

  @override
  String get koryXMoreActions => 'Plus d’actions';

  @override
  String get koryXMyDues => 'Mes échéances';

  @override
  String get koryXMyLevee => 'Ma levée';

  @override
  String koryXMyLeveeOf(String month) {
    return 'Ta levée de $month';
  }

  @override
  String koryXMyPledgeAmount(String amount) {
    return 'Mon engagement · $amount';
  }

  @override
  String get koryXName => 'Nom';

  @override
  String get koryXNeedFirstDue => 'Choisis la date de la première échéance.';

  @override
  String get koryXNeedGroup =>
      'Une tontine s’ouvre depuis une discussion de groupe : choisis-la.';

  @override
  String get koryXNewAmountPerMember => 'Nouveau montant par membre';

  @override
  String get koryXNewCotisation => 'Nouvelle cotisation';

  @override
  String get koryXNewTontine => 'Nouvelle tontine';

  @override
  String koryXNextDueIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Prochaine échéance · $date, dans $days jours',
      one: 'Prochaine échéance · $date, demain',
      zero: 'Prochaine échéance · $date, aujourd’hui',
    );
    return '$_temp0';
  }

  @override
  String get koryXNextDues => 'Prochaines échéances';

  @override
  String get koryXNextRounds => 'Prochains tours';

  @override
  String get koryXNoDeputyNotice =>
      'Sans suppléant, toi seul administres la tontine : relances, échanges de mois, tour suivant, dissolution.';

  @override
  String get koryXNoDueYet =>
      'Pas encore d’échéance : le calendrier commence à la première date choisie.';

  @override
  String get koryXNoEnd => 'Sans date de fin';

  @override
  String get koryXNoGroups => 'Aucune discussion de groupe pour l’instant.';

  @override
  String get koryXNoLinkedChat => 'Aucune discussion';

  @override
  String get koryXNoSwapPossible => 'Aucun mois à venir ne peut être échangé.';

  @override
  String get koryXNoTransferNotice =>
      'Pokou ne transfère pas l’argent. Vérifie le nom du destinataire affiché par ton opérateur avant de valider. Les frais de ton opérateur s’appliquent.';

  @override
  String get koryXNotNow => 'Pas maintenant';

  @override
  String get koryXNothingToConfirm => 'Rien à confirmer pour l’instant.';

  @override
  String koryXOfWhichToConfirm(String amount) {
    return 'dont $amount à confirmer';
  }

  @override
  String koryXOnDay(String date) {
    return 'le $date';
  }

  @override
  String koryXOnGoalOf(String amount) {
    return 'sur un objectif de $amount';
  }

  @override
  String get koryXOnlyYouConfirm =>
      'Vérifie dans ton application Mobile Money ou dans le SMS de l’opérateur. Tu es le seul à confirmer ce que tu as reçu ; chaque réponse est horodatée au journal.';

  @override
  String get koryXOnlyYouConfirmShort => 'C’est ta levée : toi seul confirmes';

  @override
  String koryXOpenAndInvite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ouvrir et inviter $count membres',
      one: 'Ouvrir et inviter 1 membre',
    );
    return '$_temp0';
  }

  @override
  String get koryXOpenPot => 'Voir la collecte';

  @override
  String get koryXOrganizerCollector => 'Organisateur · collecteur';

  @override
  String get koryXOrganizerSide => 'vue de l’organisateur';

  @override
  String koryXOrganizerView(String title) {
    return '$title · vue de l’organisateur';
  }

  @override
  String koryXOutOf(String done, String total) {
    return '$done sur $total';
  }

  @override
  String koryXOverdueSince(String date) {
    return 'Échéance du $date dépassée';
  }

  @override
  String koryXPaidOf(String paid, String total) {
    return 'À jour : $paid sur $total';
  }

  @override
  String get koryXParticipants => 'Participants';

  @override
  String get koryXPastRounds => 'Tours passés';

  @override
  String get koryXPause => 'Mettre en pause';

  @override
  String koryXPauseSub(String date) {
    return 'Pas d’échéance le $date ; reprise à la suivante';
  }

  @override
  String koryXPendingSubtitle(String group) {
    return 'Kory Plus · $group · en attente des membres';
  }

  @override
  String koryXPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
    );
    return '$_temp0';
  }

  @override
  String get koryXPeriodBiweekly => 'chaque quinzaine';

  @override
  String koryXPeriodCounts(String up, String pending, String late) {
    return 'À jour : $up · à confirmer : $pending · en retard : $late';
  }

  @override
  String get koryXPeriodQuarterly => 'chaque trimestre';

  @override
  String get koryXPeriodicity => 'Périodicité';

  @override
  String get koryXPickCollector => 'Choisis le nouveau collecteur.';

  @override
  String get koryXPlannedPerDue => 'Total prévu à chaque échéance';

  @override
  String koryXPlannedTo(String name) {
    return 'Prévue · à verser à $name';
  }

  @override
  String get koryXPreviousDues => 'Échéances précédentes';

  @override
  String get koryXReasonRequired => 'Motif (obligatoire)';

  @override
  String koryXRecapNotice(int count, String group) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Les $count membres sont prévenus par une notification de « $group ».',
      one: 'Le membre est prévenu par une notification de « $group ».',
    );
    return '$_temp0';
  }

  @override
  String get koryXRecapNoticeAlone =>
      'Ensuite, ajoute les membres par leur numéro, ou partage le lien de la cotisation.';

  @override
  String koryXRefShort(String ref) {
    return 'réf. $ref';
  }

  @override
  String get koryXReferenceLabel => 'Référence à indiquer';

  @override
  String get koryXRefuse => 'Refuser';

  @override
  String get koryXRejectNeedsReason =>
      '« Pas reçu » demande un motif ; la contribution passe en « Contestée » et la personne est prévenue.';

  @override
  String get koryXRemainingLabel => 'Reste à collecter';

  @override
  String get koryXRemindHint => 'Relance-les : chacun reçoit une notification.';

  @override
  String get koryXRemindLate => 'Relancer les retardataires';

  @override
  String koryXRemindMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Relancer les $count membres',
      one: 'Relancer 1 membre',
      zero: 'Tout le monde a répondu',
    );
    return '$_temp0';
  }

  @override
  String get koryXRemindTooSoon =>
      'Une relance a déjà été envoyée il y a moins de 12 h.';

  @override
  String koryXReminded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes relancées.',
      one: '1 personne relancée.',
      zero: 'Personne à relancer.',
    );
    return '$_temp0';
  }

  @override
  String koryXRemindedAt(String date, String time) {
    return 'Relancés le $date à $time ; chacun peut couper ses notifications.';
  }

  @override
  String get koryXRemoveCapture => 'Retirer la capture';

  @override
  String get koryXReport => 'Rapport';

  @override
  String get koryXReportKept =>
      'Le rapport et le journal restent consultables et exportables par chacun, même si la tontine est dissoute.';

  @override
  String get koryXReportMeaning =>
      '« A cotisé » veut dire « confirmé par le bénéficiaire du tour » : Pokou ne voit jamais l’argent.';

  @override
  String get koryXReportTitle => 'Rapport de la tontine';

  @override
  String get koryXRequestSent => 'Demande envoyée.';

  @override
  String koryXRoundCounts(String confirmed, String declared, String late) {
    return 'Confirmées : $confirmed · déclarées : $declared · en retard : $late';
  }

  @override
  String koryXRoundOfMonth(String number, String total, String month) {
    return 'Tour $number sur $total · $month';
  }

  @override
  String koryXRoundsSpan(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count · de $from à $to',
      one: '1 · en $from',
    );
    return '$_temp0';
  }

  @override
  String koryXSaveAndNotify(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enregistrer et prévenir les $count membres',
      one: 'Enregistrer et prévenir le membre',
    );
    return '$_temp0';
  }

  @override
  String get koryXSavedAndNotified => 'Enregistré. Les membres sont prévenus.';

  @override
  String koryXSeal(String seal) {
    return 'Fait par Pokou, journalisé, non rejouable · empreinte $seal';
  }

  @override
  String get koryXSeeJournal => 'Voir tout le journal';

  @override
  String get koryXSeeReport => 'Voir le rapport de la tontine';

  @override
  String get koryXSendRequest => 'Envoyer la demande';

  @override
  String koryXSendRequestTo(String name) {
    return 'Envoyer la demande à $name';
  }

  @override
  String get koryXSentAt => 'Envoyé';

  @override
  String get koryXShareLink => 'Partager le lien';

  @override
  String get koryXSmsCaptureAttached => 'Capture du SMS jointe';

  @override
  String get koryXSomeoneDeclined =>
      'Quelqu’un a refusé : quand tous les autres auront accepté, tu pourras démarrer sans lui, ou dissoudre.';

  @override
  String koryXStakeDue(String amount, String date) {
    return '$amount par membre · échéance le $date';
  }

  @override
  String get koryXStakeLabel => 'Cotisation par membre';

  @override
  String get koryXStakePerMember => 'Cotisation par membre';

  @override
  String koryXStartWithout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Démarrer sans les $count personnes qui ont refusé',
      one: 'Démarrer sans la personne qui a refusé',
    );
    return '$_temp0';
  }

  @override
  String get koryXStartsWhenAllAccept =>
      'La tontine démarre quand tous les membres ont accepté l’invitation. Chacun est prévenu, et l’ordre des tours est alors fixé.';

  @override
  String get koryXStatusAfter => 'Statut après déclaration';

  @override
  String get koryXStepParams => 'Étape 1 sur 3 · paramètres';

  @override
  String get koryXStopConfirm =>
      'Plus aucune échéance après celle en cours. Ce qui est dû reste dû, et le journal reste consultable.';

  @override
  String get koryXStopCotisation => 'Arrêter la cotisation';

  @override
  String get koryXSwapCalendarNotice =>
      'Le calendrier change pour tous ; c’est noté au journal.';

  @override
  String get koryXSwapMyMonth => 'Échanger mon mois';

  @override
  String get koryXSwapNotice =>
      'Chacun voit ce calendrier. Un échange de mois se fait entre deux membres, avec l’accord de l’administrateur.';

  @override
  String koryXSwapRequest(String a, String b) {
    return 'Échange de mois entre $a et $b';
  }

  @override
  String koryXSwapRounds(String a, String b) {
    return 'Tour $a contre tour $b';
  }

  @override
  String get koryXSwapStep1 => 'Tu envoies la demande';

  @override
  String koryXSwapStep2(String name) {
    return '$name accepte';
  }

  @override
  String koryXSwapStep3(String name) {
    return '$name, l’administrateur, valide';
  }

  @override
  String get koryXSwapWaitingAdmin =>
      'Accepté · en attente de l’administrateur';

  @override
  String koryXSwapWaitingMember(String name) {
    return 'En attente de la réponse de $name';
  }

  @override
  String get koryXThisRound => 'Ce tour';

  @override
  String koryXToConfirmCount(String count) {
    return 'À confirmer · $count';
  }

  @override
  String koryXTodayAt(String time) {
    return 'Aujourd’hui, $time';
  }

  @override
  String get koryXTontineDone =>
      'La tontine est terminée : tous les tours ont eu lieu.';

  @override
  String koryXTontineInviteFrom(String name) {
    return 'Tontine Kory Plus · invitation de $name';
  }

  @override
  String get koryXTontinePlus => 'Tontine Plus';

  @override
  String get koryXTontineStarts => 'La tontine démarre';

  @override
  String koryXTontineStep(String step) {
    return 'Kory Plus · étape $step sur 3';
  }

  @override
  String koryXTontineStepOf(String title, String step) {
    return '$title · étape $step sur 3';
  }

  @override
  String get koryXTransactionRef => 'Référence de transaction';

  @override
  String get koryXTransactionRefHelp =>
      'Elle figure dans le SMS de confirmation de ton opérateur.';

  @override
  String get koryXUpcoming => 'À venir';

  @override
  String get koryXVisibleToAll => 'Visibles de tous';

  @override
  String koryXVisibleToAllMembers(String title) {
    return '$title · visible de tous les membres';
  }

  @override
  String get koryXVisibleToCollector => 'Visibles du collecteur seulement';

  @override
  String get koryXWaiting => 'En attente';

  @override
  String get koryXWhatHappensNext => 'Ce qui se passe ensuite';

  @override
  String get koryXWhatToChange => 'Que veux-tu changer ?';

  @override
  String get koryXWhichJournal => 'Quel journal ouvrir ?';

  @override
  String get koryXWithAnotherMember => 'avec un autre membre';

  @override
  String get koryXWithWhom => 'Avec qui ?';

  @override
  String get koryXWithdrawRequest => 'Retirer ma demande';

  @override
  String get koryXYouAccepted =>
      'Tu as accepté. La tontine démarre dès que tous auront répondu.';

  @override
  String koryXYouAnd(String name) {
    return 'Toi et $name';
  }

  @override
  String get koryXYouDeclined => 'Tu as refusé cette invitation.';

  @override
  String get koryXYouReceive => 'Tu reçois la levée de ce tour';

  @override
  String get koryXYourContributions => 'Tes cotisations';

  @override
  String get koryXYourMonth => 'Ton mois';

  @override
  String get koryXUpToDate => 'À jour';

  @override
  String get koryXPlusFeeTitle => 'Frais d’ouverture Kory Plus';

  @override
  String koryXPlusFeeBody(String ht, String ttc) {
    return '$ht HT ($ttc TTC) par membre, une fois, par mobile money ou carte.';
  }

  @override
  String koryXPlusFeePaidOf(String paid, String total) {
    return '$paid membres sur $total ont payé';
  }

  @override
  String koryXPayAndJoin(String amount) {
    return 'Payer $amount et rejoindre';
  }

  @override
  String koryXPayMyFee(String amount) {
    return 'Payer mes frais · $amount';
  }

  @override
  String get koryXFeePaymentPending =>
      'Paiement en cours de confirmation. La page se met à jour dès qu’il est reçu.';

  @override
  String get koryXFeePaid => 'Payé';

  @override
  String get koryXFeeYouPaid =>
      'Tes frais sont réglés : tu fais partie de la tontine.';

  @override
  String get koryXStartsWhenAllPaid =>
      'La tontine démarre dès que tous les membres ont payé leurs frais d’ouverture.';

  @override
  String get linkCall => 'Appeler';

  @override
  String get linkWriteOnPokou => 'Écrire sur Pokou';

  @override
  String get linkCopy => 'Copier';

  @override
  String get linkCopied => 'Copié';

  @override
  String get linkDial => 'Composer ce code';

  @override
  String get linkOpen => 'Ouvrir le lien';

  @override
  String get linkSendEmail => 'Écrire un e-mail';

  @override
  String get linkOpenFailed => 'Impossible d’ouvrir ce lien sur ce téléphone.';

  @override
  String get koryFrozenTitle => 'Collecte suspendue par l’équipe Pokou';

  @override
  String koryFrozenBody(String reason) {
    return 'Le temps d’une vérification, on peut la consulter mais plus rien n’y bouge. Motif : $reason';
  }

  @override
  String get courierStatusRejected => 'Candidature refusée';

  @override
  String get courierRejectedBody =>
      'L’équipe Pokou n’a pas retenu ta candidature de coursier. Tu peux écrire au support pour en savoir plus.';

  @override
  String get welcomeServiceStatus => 'Partage tes statuts, visibles 24 h';

  @override
  String get welcomeServiceProof => 'Garde la preuve de tes échanges';

  @override
  String get authPhoneGenericHint => 'Numéro de téléphone';

  @override
  String get authContactsNotice =>
      'Les personnes qui ont déjà ton numéro dans leurs contacts pourront te trouver sur Pokou.';

  @override
  String get authAcceptIntro =>
      'En continuant, tu confirmes avoir au moins 13 ans et tu acceptes les ';

  @override
  String get authAcceptAnd => ' et la ';

  @override
  String get authAcceptEnd => '.';

  @override
  String get authVerifyButton => 'Vérifier';

  @override
  String get otpDigitsLabel => 'Code à 6 chiffres';

  @override
  String get otpAutoFilled => 'Code rempli automatiquement';

  @override
  String get otpAutoVerifyNote =>
      'Dès les 6 chiffres saisis, la vérification part toute seule.';

  @override
  String get otpErrorHint =>
      'Vérifie le dernier SMS reçu. Au 5e échec, la saisie est bloquée 15 minutes.';

  @override
  String otpWrongAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Code incorrect. Il te reste $count essais.',
      one: 'Code incorrect. Il te reste 1 essai.',
    );
    return '$_temp0';
  }

  @override
  String get twoStepPinLabel => 'Code PIN à 6 chiffres';

  @override
  String get twoStepRecoveryNote =>
      'Sans ton code PIN, la reconnexion reste possible au bout de 7 jours. Ce délai bloque une personne qui aurait récupéré ton numéro.';

  @override
  String get homeKoryCardSubtitle => 'Cagnottes';

  @override
  String get homeHonamCardSubtitle => 'Pharmacies';

  @override
  String get marketSubtitle => 'Petites annonces';

  @override
  String get onbAnalyticsSub => 'Anonymes, pour améliorer l\'application';

  @override
  String get onbMarketingSub => 'Par notification ou par SMS';

  @override
  String get onbStart => 'C\'est parti';

  @override
  String get onbAiTag => 'IA';

  @override
  String get onbBabaRole => 'Assistant de Pokou';

  @override
  String get onbBabaAiNotice =>
      'Baba est une intelligence artificielle : seuls les messages que tu lui écris sont envoyés à son service d\'IA, après ton accord. Il ne lit pas tes autres discussions et ne te demandera jamais un code reçu par SMS.';

  @override
  String onbBabaReady(String name) {
    return 'Ton compte est prêt, $name ! Je suis là pour t\'aider à prendre Pokou en main.';
  }

  @override
  String onbFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'C\'est fait ! $count de tes contacts sont déjà sur Pokou :',
      one: 'C\'est fait ! 1 de tes contacts est déjà sur Pokou :',
    );
    return '$_temp0';
  }

  @override
  String onbSeeAllFound(int count) {
    return 'Voir les $count contacts';
  }

  @override
  String get onbWrite => 'Écrire';

  @override
  String get onbInviteOthers =>
      'Pour les autres, je prépare une invitation à envoyer par SMS ou WhatsApp, si tu veux.';

  @override
  String get onbInviteMine => 'Inviter mes proches';

  @override
  String get onbGoToChats => 'Aller à mes discussions';

  @override
  String get emptyChatsTitle => 'Tes discussions arrivent ici';

  @override
  String get emptyChatsBody =>
      'Retrouve les proches qui ont déjà Pokou, ou invite les autres par SMS.';

  @override
  String get emptyChatsFind => 'Retrouver mes proches';

  @override
  String get emptyChatsInviteSms => 'Inviter par SMS';

  @override
  String get emptyKoryTitle => 'Aucune cagnotte pour l\'instant';

  @override
  String get emptyKoryBody =>
      'Un anniversaire, un mariage, une tontine entre collègues : chacun s\'engage, puis verse depuis son compte Mobile Money.';

  @override
  String get emptyKoryJoinLink => 'Rejoindre avec un lien';

  @override
  String get emptyKoryNoMoney =>
      'Pokou ne touche jamais l\'argent et ne prend aucune commission sur les cagnottes.';

  @override
  String get emptyHonamNotEmergency =>
      'Honam n\'est pas un service d\'urgence. En cas d\'urgence, appelle les secours.';

  @override
  String get emptyAssimeTitle => 'Aucune annonce';

  @override
  String emptyAssimeTitleIn(String city) {
    return 'Aucune annonce à $city';
  }

  @override
  String emptyAssimeBody(String query) {
    return 'Personne ne vend de « $query » près de chez toi pour l\'instant.';
  }

  @override
  String get emptyAssimeAlert => 'Créer une alerte';

  @override
  String get emptyAssimeAlertDone =>
      'Alerte créée : tu seras prévenu dès qu\'une annonce correspond.';

  @override
  String emptyAssimeWholeCountry(String country) {
    return 'Chercher dans tout le $country';
  }

  @override
  String get emptyAssimeEverywhere => 'Chercher partout';

  @override
  String get emptyAssimeAlertNote =>
      'L’alerte t’envoie au plus une notification par jour.';

  @override
  String get lot1SoonTitle => 'Bientôt : Kory, Honam, Assimé';

  @override
  String get lot1SoonBody =>
      'Cagnottes, pharmacie et petites annonces arrivent ville par ville.';

  @override
  String get lot1SoonNotify => 'Me prévenir';

  @override
  String get lot1SoonNoted =>
      'C\'est noté : tu seras prévenu dès l\'ouverture dans ta ville.';

  @override
  String welcomeBackBabaLot1(String name) {
    return 'Bon retour, $name ! J\'ai retrouvé ton compte et ta sauvegarde. Tes groupes, tes discussions et ton badge te suivent.';
  }

  @override
  String get notifDirect => 'Discussions à deux';

  @override
  String get notifPreview => 'Aperçu du message';

  @override
  String get notifPreviewSub =>
      'Le texte n\'apparaît pas sur l\'écran verrouillé';

  @override
  String get notifReactions => 'Réactions';

  @override
  String get notifRingtone => 'Sonnerie';

  @override
  String get notifVibrate => 'Vibreur';

  @override
  String get notifModules => 'Modules';

  @override
  String get notifModuleKorySub =>
      'Engagements, rappels de versement, clôtures';

  @override
  String get notifModuleHonamSub => 'Devis, livraison, code de remise';

  @override
  String get notifModuleAssimeSub =>
      'Alertes de recherche, au plus une par jour';

  @override
  String get notifRingtoneNote =>
      'La sonnerie de Pokou est la seule proposée pour l\'instant.';

  @override
  String get accountSecurityTitle => 'Compte et sécurité';

  @override
  String get accountSecurityWarning =>
      'Pokou ne te demandera jamais ton code PIN ni le code reçu par SMS, ni par message ni par appel.';

  @override
  String get accountPinTitle => 'Code PIN';

  @override
  String get accountPinRowSub => 'Demandé sur un nouveau téléphone';

  @override
  String get accountPinOn => 'Activé';

  @override
  String get accountPinOff => 'Désactivé';

  @override
  String get accountPinUnknown => 'Indisponible';

  @override
  String get accountPinIntro =>
      'Choisis un code à 6 chiffres. Il est demandé quand ton numéro se connecte sur un nouveau téléphone.';

  @override
  String get accountPinCurrent => 'Ton code actuel';

  @override
  String get accountPinChoose => 'Choisis ton code';

  @override
  String get accountPinConfirm => 'Confirme ton code';

  @override
  String get accountPinMismatch =>
      'Les deux codes ne correspondent pas. Choisis-le à nouveau.';

  @override
  String get accountPinReminder => 'Me le redemander de temps en temps';

  @override
  String get accountPinReminderSub => 'Pour ne pas l\'oublier';

  @override
  String get accountPinNote =>
      'Ton code PIN protège ton compte si quelqu\'un récupère ta carte SIM. Ne le note pas dans ton téléphone.';

  @override
  String get accountPinEnable => 'Activer le code PIN';

  @override
  String get accountPinSave => 'Enregistrer le code PIN';

  @override
  String get accountPinEnabled => 'Code PIN activé.';

  @override
  String get accountPinChanged => 'Code PIN modifié.';

  @override
  String get accountPinChange => 'Modifier le code PIN';

  @override
  String get accountPinDisable => 'Désactiver le code PIN';

  @override
  String get accountPinDisableConfirm => 'Désactiver';

  @override
  String get accountPinDisabled => 'Code PIN désactivé.';

  @override
  String get accountPinReminderTitle => 'Ton code PIN';

  @override
  String get accountPinReminderBody =>
      'Saisis ton code PIN pour vérifier que tu t\'en souviens.';

  @override
  String get accountPinReminderLater => 'Plus tard';

  @override
  String get accountPinReminderOk => 'C\'est bien ton code.';

  @override
  String get accountExport => 'Télécharger mes données';

  @override
  String get accountExportSub => 'Profil, contacts et réglages, en fichier';

  @override
  String get accountExportFailed => 'Export impossible — vérifie ta connexion.';

  @override
  String get privacyWhoCanSee => 'Qui peut voir';

  @override
  String get privacySeenAt => 'Vu à';

  @override
  String get privacyStatuses => 'Statuts';

  @override
  String get privacyReadReceiptsTitle => 'Accusés de lecture';

  @override
  String get privacyReadReceiptsSub =>
      'Désactivés, tu ne vois plus ceux des autres';

  @override
  String get privacyGroupsAndStrangers => 'Groupes et inconnus';

  @override
  String get privacyGroupAdd => 'Qui peut m\'ajouter aux groupes';

  @override
  String get privacyGroupAddSub => 'Les autres t\'envoient une invitation';

  @override
  String get privacySilenceUnknown => 'Couper les appels d\'inconnus';

  @override
  String get privacySilenceUnknownSub => 'Ils restent dans la liste des appels';

  @override
  String get privacyBlocked => 'Bloqués';

  @override
  String get privacyBlockedEmpty => 'Personne n\'est bloqué.';

  @override
  String get privacyBlockedNote =>
      'Une personne bloquée ne peut plus t\'écrire ni t\'appeler. Elle n\'en est pas prévenue.';

  @override
  String get privacyUnblock => 'Débloquer';

  @override
  String storagePhone(Object size) {
    return 'Téléphone · $size';
  }

  @override
  String storagePokouOnly(Object size) {
    return 'Pokou · $size';
  }

  @override
  String storageFreeSpace(Object size) {
    return '$size libres';
  }

  @override
  String get storageOthers => 'Autres';

  @override
  String get storageFreeLabel => 'Libre';

  @override
  String storageFree(Object size) {
    return 'Libérer $size';
  }

  @override
  String storageFreed(Object size) {
    return '$size libérés.';
  }

  @override
  String get storageFreeBody =>
      'Les photos, vidéos et documents de cette discussion sont retirés du téléphone. Ils se retéléchargeront si tu les rouvres ; les messages restent.';

  @override
  String get languageNoteLot1 =>
      'La langue de l\'application ne change pas celle de tes messages. Le nom Pokou reste le même dans toutes les langues.';

  @override
  String get helpQCertified => 'Comment payer Pokou certifié ?';

  @override
  String get helpACertified =>
      'Dans Réglages, touche « Pokou certifié » et choisis ta formule. Le paiement se fait depuis ton compte Mobile Money : ton identité est vérifiée par le nom de son titulaire. Le badge se résilie à tout moment.';

  @override
  String get helpQBlock => 'Comment bloquer un inconnu ?';

  @override
  String get helpABlock =>
      'Ouvre la discussion, touche son nom en haut, puis « Bloquer ». Il ne peut plus t\'écrire ni t\'appeler, et n\'en est pas prévenu. Dans Réglages › Confidentialité, tu peux aussi couper les appels d\'inconnus.';

  @override
  String get aboutNameTitle => 'Le sens de notre nom';

  @override
  String get legalPrivacyPolicy => 'Politique de confidentialité';

  @override
  String legalUpdatedOn(Object date) {
    return 'Mise à jour : $date';
  }

  @override
  String get legalDownloadPdf => 'Télécharger en PDF';

  @override
  String get legalPdfFailed => 'PDF impossible à produire pour l\'instant.';

  @override
  String get termsLot1Messaging =>
      'Pokou est une messagerie : chacun reste responsable de ce qu\'il envoie.';

  @override
  String get privacyLot1Numbers =>
      'Aucun numéro de téléphone n\'est affiché dans les discussions de groupe.';

  @override
  String get privacyLot1Codes =>
      'Une demande de code secret est repérée sur ton téléphone, sans que Pokou lise le message.';

  @override
  String get actionEdit => 'Modifier';

  @override
  String statusVisibleBy(Object audience) {
    return 'Visible par : $audience';
  }

  @override
  String get statusFeedSubtitle => 'Visibles 24 h, puis ils disparaissent';

  @override
  String get statusRecent => 'Récents';

  @override
  String get statusSeen => 'Vus';

  @override
  String get statusNoneYet => 'Aucun statut pour l\'instant.';

  @override
  String get statusJustNow => 'À l\'instant';

  @override
  String statusMinutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count minutes',
      one: 'Il y a 1 minute',
    );
    return '$_temp0';
  }

  @override
  String statusHoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count heures',
      one: 'Il y a 1 heure',
    );
    return '$_temp0';
  }

  @override
  String statusYesterdayAt(Object time) {
    return 'Hier, $time';
  }

  @override
  String get statusLikeAction => 'Aimer';

  @override
  String statusReportBody(Object name) {
    return 'Signaler le statut de $name à l\'équipe Pokou ?';
  }

  @override
  String get statusReportSent => 'Statut signalé.';

  @override
  String get changeNumberHint => 'Numéro';

  @override
  String get changeNumberInfoLot1 =>
      'Ton compte, tes discussions et ton badge Pokou certifié te suivent. Un code est envoyé au nouveau numéro.';

  @override
  String statusExcludedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts exclus',
      one: '1 contact exclu',
      zero: 'Aucun contact exclu',
    );
    return '$_temp0';
  }

  @override
  String statusAllowedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
      zero: 'Personne pour le moment',
    );
    return '$_temp0';
  }

  @override
  String get statusRule24h => 'Un statut disparaît après 24 h';

  @override
  String get statusRuleViewers => 'Toi seul vois qui a vu tes statuts';

  @override
  String get statusRuleViewersSub => 'Personne d\'autre ne voit ce nombre';

  @override
  String get statusRuleReply => 'Une réponse arrive en privé';

  @override
  String get statusRuleReplySub => 'Dans votre discussion à deux';

  @override
  String get statusRuleReport => 'Tout statut peut être signalé';

  @override
  String get statusProofNote =>
      'Les statuts ne sont pas des messages d\'une discussion : le mode preuve ne les concerne pas.';

  @override
  String get koryMqVerified => 'vérifié';

  @override
  String koryMqCollectorLine(String name, String wallet) {
    return 'Collecteur : $name · $wallet · vérifié par code';
  }

  @override
  String koryMqBeneficiaryLine(String name) {
    return 'Bénéficiaire : $name';
  }

  @override
  String koryMqOpenOperatorApp(String operator) {
    return 'Ouvrir l’application $operator';
  }

  @override
  String get koryMqDialUssd => 'Composer le code USSD';

  @override
  String get koryMqPrefilled => 'prérempli';

  @override
  String koryMqCheckWalletOf(String operator) {
    return 'Vérifie dans ton application $operator ou dans le SMS de l’opérateur. Chaque réponse est horodatée dans le journal.';
  }

  @override
  String koryMqRoundSubtitle(String title, String current, String total) {
    return '$title · tour $current sur $total';
  }

  @override
  String koryMqAmountConfirmed(String amount) {
    return '$amount confirmés';
  }

  @override
  String koryMqOnExpected(String amount) {
    return 'sur $amount attendus';
  }

  @override
  String koryMqTimesStake(String count, String amount) {
    return '$count × $amount';
  }

  @override
  String koryMqLeveeCounts(String confirmed, String toConfirm, String late) {
    return '$confirmed confirmées · $toConfirm à confirmer · $late en retard';
  }

  @override
  String koryMqReminded(String when) {
    return 'relance $when';
  }

  @override
  String get koryMqThisMorning => 'ce matin';

  @override
  String koryMqTodayAt(String time) {
    return 'aujourd’hui à $time';
  }

  @override
  String get koryMqYesterday => 'hier';

  @override
  String koryMqOnDay(String day) {
    return 'le $day';
  }

  @override
  String get koryMqLeveeDay => 'Jour de la levée';

  @override
  String get koryMqDueDay => 'Jour de l’échéance';

  @override
  String get koryMqDue => 'Échéance';

  @override
  String koryMqEveryWeekday(String weekday) {
    return 'chaque $weekday';
  }

  @override
  String koryMqDayOfMonth(String day) {
    return 'le $day du mois';
  }

  @override
  String get koryMqBeneficiary => 'Bénéficiaire';

  @override
  String get koryMqGoalOptional => 'Objectif (facultatif)';

  @override
  String get koryMqAmountPerMember => 'Montant par membre';

  @override
  String get koryMqMembers => 'Membres';

  @override
  String get koryMqRounds => 'Tours';

  @override
  String koryMqPlusFeeNotice(String ht, String ttc) {
    return 'Kory Plus · $ht HT ($ttc TTC) par membre, une fois, à l’ouverture. Les cotisations vont directement au bénéficiaire de chaque tour.';
  }

  @override
  String get koryMqFreeNoticeDue =>
      'Sans frais. Pokou ne touche pas l’argent : à chaque échéance, chacun verse depuis son compte Mobile Money au collecteur.';

  @override
  String koryMqRoundCounts(String confirmed, String declared, String late) {
    return '$confirmed confirmées · $declared déclarées · $late en retard';
  }

  @override
  String get koryMqStake => 'Cotisation';

  @override
  String koryMqTtc(String amount) {
    return '$amount TTC';
  }

  @override
  String koryMqFeeHtOnce(String amount) {
    return '$amount HT, une fois, par mobile money ou carte';
  }

  @override
  String koryMqPayForRemaining(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Payer pour les $count restants · $amount TTC',
      one: 'Payer pour le dernier · $amount TTC',
    );
    return '$_temp0';
  }

  @override
  String koryMqPayTtcByCashPay(String amount) {
    return 'Payer $amount TTC';
  }

  @override
  String get koryMqStartsWhenAllPaid =>
      'La tontine démarre quand tous ont payé leurs frais et accepté. Frais non remboursables une fois la tontine ouverte.';

  @override
  String get koryMqAdd => 'Ajouter';

  @override
  String get koryMqAddMember => 'Ajouter un membre';

  @override
  String get koryMqEveryoneIn =>
      'Tous les membres de la discussion sont déjà dans la tontine.';

  @override
  String get koryMqOnPokou => 'Sur Pokou';

  @override
  String get koryMqRemoveDeputy => 'Retirer le rôle de suppléant';

  @override
  String get koryMqRemoveMember => 'Retirer de la tontine';

  @override
  String koryMqAndOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count autres',
      one: 'et 1 autre',
    );
    return '$_temp0';
  }

  @override
  String get koryMqRemindersTitle => 'Rappels de cette cotisation';

  @override
  String get koryMqRemindersSub => 'J−2, jour J et relance J+1';

  @override
  String koryMqConfirmedOf(String done, String total) {
    return '$done confirmées sur $total';
  }

  @override
  String get koryMqUpToDate => 'À jour';

  @override
  String koryMqConfirmedDeclared(String confirmed, String declared) {
    return '$confirmed confirmées · $declared déclarées';
  }

  @override
  String koryMqLateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en retard',
      one: '1 en retard',
    );
    return '$_temp0';
  }

  @override
  String koryMqHaveContributed(String done, String total) {
    return '$done sur $total ont cotisé';
  }

  @override
  String get koryMqPlusFeeNotRefunded =>
      'Les frais Kory Plus ne sont pas remboursés.';

  @override
  String get koryMqSeeTontine => 'Voir la tontine';

  @override
  String koryMqAllPaid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count membres ont payé leurs frais. La tontine est ouverte.',
      one: 'Le membre a payé ses frais. La tontine est ouverte.',
    );
    return '$_temp0';
  }

  @override
  String get koryMqAmounts => 'Montants';

  @override
  String get koryMqVerifiedByCode => 'vérifié par code';

  @override
  String koryMqOnPlanned(String amount) {
    return 'sur $amount prévus';
  }

  @override
  String koryMqPeriodCounts(String up, String pending, String late) {
    return '$up à jour · $pending à confirmer · $late en retard';
  }

  @override
  String get koryMqPreviousMonths => 'Mois précédents';

  @override
  String koryMqAmountMonthlyOn(String amount, String day) {
    return '$amount, le $day de chaque mois';
  }

  @override
  String get koryMqOutsidersAfter => 'Hors du groupe : après création';

  @override
  String get koryMqAddOutside => 'Ajouter hors du groupe';

  @override
  String get koryMqConfirms => 'Confirme';

  @override
  String koryMqAndOtherMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'et $count autres membres',
      one: 'et 1 autre membre',
    );
    return '$_temp0';
  }

  @override
  String koryMqDueFrom(String day, String date) {
    return '$day, dès le $date';
  }

  @override
  String get koryMqRemindersNotice =>
      'Rappels à J−2 et le jour J, relance à J+1 si rien n’est déclaré ; chacun peut les couper pour lui.';

  @override
  String get koryMqChangeCollectorSub =>
      'Nouveau numéro vérifié par code ; tous prévenus';

  @override
  String get offiEntryTitle => 'Espace pharmacie';

  @override
  String offiEntryToDo(String pharmacy, int count) {
    return '$pharmacy · $count à traiter';
  }

  @override
  String get offiNotStaffTitle => 'Aucune pharmacie sur ce compte';

  @override
  String get offiNotStaffBody =>
      'Ce numéro n’est rattaché à l’équipe d’aucune pharmacie Honam.';

  @override
  String get offiTabOrders => 'Commandes';

  @override
  String get offiTabHistory => 'Historique';

  @override
  String get offiTabSubscription => 'Abonnement';

  @override
  String get offiTabAccount => 'Compte';

  @override
  String get offiLeave => 'Quitter l’espace pharmacie';

  @override
  String get offiOpen => 'Ouverte';

  @override
  String get offiHidden => 'Non visible';

  @override
  String offiSuspended(String reason) {
    return 'Pharmacie suspendue : $reason';
  }

  @override
  String get offiWalletNotVerified =>
      'Les patients ne vous voient pas encore : votre compte Mobile Money doit être vérifié par l’équipe Pokou.';

  @override
  String get offiRenewToShow =>
      'Les patients ne vous voient plus : abonnement ou crédit à renouveler.';

  @override
  String get offiPatient => 'Patiente';

  @override
  String get offiAgoNow => 'à l’instant';

  @override
  String offiAgoMinutes(int minutes) {
    return 'il y a $minutes min';
  }

  @override
  String offiAgoHours(int hours) {
    return 'il y a $hours h';
  }

  @override
  String get offiStepReceived => 'Reçue';

  @override
  String get offiStepQuote => 'Devis';

  @override
  String get offiStepPaid => 'Payée';

  @override
  String get offiStepReady => 'Prête';

  @override
  String get offiStepDelivered => 'Livrée';

  @override
  String offiStepSemantics(String step) {
    return 'Étape en cours : $step';
  }

  @override
  String get offiTimelineQuoted => 'Devis envoyé';

  @override
  String get offiTimelineAccepted => 'Devis accepté';

  @override
  String get offiOrdersTitle => 'Commandes';

  @override
  String offiSegToDo(int count) {
    return 'À traiter · $count';
  }

  @override
  String offiSegOngoing(int count) {
    return 'En cours · $count';
  }

  @override
  String offiSegDelivered(int count) {
    return 'Livrées · $count';
  }

  @override
  String get offiEmptyToDo => 'Rien à traiter';

  @override
  String get offiEmptyOngoing => 'Aucune commande en cours';

  @override
  String get offiEmptyDelivered => 'Aucune commande livrée';

  @override
  String get offiEmptyBody =>
      'Les nouvelles ordonnances arrivent ici dès qu’une patiente vous les envoie.';

  @override
  String get offiTagNew => 'Nouvelle ordonnance';

  @override
  String get offiTagQuoteSent => 'Devis envoyé';

  @override
  String get offiTagPaymentToConfirm => 'Paiement à confirmer';

  @override
  String get offiTagPaymentAwaited => 'Paiement attendu';

  @override
  String get offiTagMissingChoice => 'Choix de la patiente attendu';

  @override
  String get offiTagReadyToGo => 'Prête à partir';

  @override
  String get offiTagSearching => 'Recherche d’un coursier';

  @override
  String get offiTagCourierComing => 'Coursier en route';

  @override
  String get offiTagInDelivery => 'En livraison';

  @override
  String get offiTagCourseToPay => 'Course à payer';

  @override
  String get offiTagDelivered => 'Livrée';

  @override
  String get offiTagCancelled => 'Annulée';

  @override
  String get offiTagRejected => 'Refusée';

  @override
  String get offiTagExpired => 'Expirée';

  @override
  String get offiTagRefunded => 'Remboursée';

  @override
  String offiAwaitedOnWallet(String amount) {
    return '$amount attendus sur votre compte Mobile Money';
  }

  @override
  String offiPaidAt(String amount, String time) {
    return 'Payée $amount à $time';
  }

  @override
  String get offiNoCourierYet => 'Aucun coursier pour l’instant';

  @override
  String offiDeliveredBy(String time, String courier) {
    return 'Livrée à $time · $courier';
  }

  @override
  String get offiMakeQuote => 'Établir le devis';

  @override
  String get offiCheckPayment => 'Vérifier le paiement';

  @override
  String get offiAskCourier => 'Demander un coursier';

  @override
  String offiQuoteTitle(String patient) {
    return 'Devis pour $patient';
  }

  @override
  String offiReceivedAt(String time) {
    return 'reçue à $time';
  }

  @override
  String offiPrescriptionOf(String patient) {
    return 'Ordonnance de $patient';
  }

  @override
  String get offiZoom => 'Agrandir';

  @override
  String get offiOriginalToCollect => 'Ordonnance originale à récupérer';

  @override
  String offiOriginalNotice(String patient) {
    return '$patient sera prévenue : « Prépare l’original de ton ordonnance pour le coursier. » Le coursier le rapporte à la pharmacie.';
  }

  @override
  String get offiProducts => 'Produits';

  @override
  String get offiAddProduct => 'Ajouter un produit';

  @override
  String get offiAddProductTitle => 'Ajouter un produit';

  @override
  String get offiEditProduct => 'Modifier le produit';

  @override
  String get offiRemoveProduct => 'Retirer le produit';

  @override
  String get offiProductName => 'Produit';

  @override
  String get offiProductNameHint => 'Ex. Amoxicilline 500 mg, 12 gélules';

  @override
  String get offiProductQuantity => 'Quantité';

  @override
  String get offiProductUnitPrice => 'Prix unitaire';

  @override
  String get offiAvailable => 'Disponible';

  @override
  String get offiUnavailable => 'Indisponible';

  @override
  String get offiAvailableHint =>
      'Un produit indisponible reste visible sur le devis, sans être compté.';

  @override
  String offiQuantity(int count) {
    return '× $count';
  }

  @override
  String get offiSave => 'Enregistrer';

  @override
  String get offiMedicines => 'Médicaments';

  @override
  String get offiCourseAddedByHonam => 'Course, ajoutée par Honam';

  @override
  String get offiOriginalReturn => 'Retour de l’original';

  @override
  String get offiTotalToPay => 'Total à payer';

  @override
  String get offiCourseNote =>
      'Le prix de la course est fixé par Honam selon le pays ; vous le reversez au coursier après la livraison.';

  @override
  String offiQuoteSend(String patient) {
    return 'Envoyer le devis à $patient';
  }

  @override
  String get offiQuoteUpdate => 'Modifier le devis';

  @override
  String offiQuoteSent(String patient) {
    return 'Devis envoyé à $patient';
  }

  @override
  String get offiQuoteNothingAvailable =>
      'Aucun produit disponible : refusez plutôt l’ordonnance.';

  @override
  String offiQuoteWaiting(String patient, String date) {
    return 'Devis envoyé : $patient a jusqu’au $date pour l’accepter.';
  }

  @override
  String get offiRejectPrescription => 'Refuser l’ordonnance';

  @override
  String get offiRejectTitle => 'Refuser l’ordonnance';

  @override
  String offiPatientReceivedAt(String patient, String time) {
    return '$patient · reçue à $time';
  }

  @override
  String get offiReason => 'Motif';

  @override
  String get offiReasonUnavailable => 'Produits indisponibles';

  @override
  String offiReasonUnavailableHint(String patient) {
    return '$patient verra d’autres pharmacies proches';
  }

  @override
  String get offiReasonIllegible => 'Ordonnance illisible ou incomplète';

  @override
  String get offiReasonIllegibleHint => 'Une nouvelle photo suffit souvent';

  @override
  String get offiReasonInPerson => 'Délivrance en personne obligatoire';

  @override
  String offiReasonInPersonHint(String patient) {
    return '$patient pourra la retirer à la pharmacie';
  }

  @override
  String get offiReasonExpired => 'Ordonnance périmée ou douteuse';

  @override
  String get offiReasonExpiredHint => 'À présenter en personne à un pharmacien';

  @override
  String get offiReasonOutOfZone => 'Hors de votre zone de livraison';

  @override
  String offiReasonOutOfZoneHint(String patient) {
    return '$patient verra des pharmacies plus proches';
  }

  @override
  String get offiReasonOther => 'Autre motif';

  @override
  String get offiReasonOtherHint => 'Expliquez-le dans le message';

  @override
  String offiMessageFor(String patient) {
    return 'Message pour $patient';
  }

  @override
  String offiRejectMsgUnavailable(String patient) {
    return 'Bonjour $patient, nous n’avons pas tous les produits de votre ordonnance aujourd’hui. Honam vous propose des pharmacies proches qui peuvent vous servir.';
  }

  @override
  String offiRejectMsgIllegible(String patient) {
    return 'Bonjour $patient, votre ordonnance est illisible ou incomplète sur la photo. Pouvez-vous la renvoyer, bien à plat et nette ?';
  }

  @override
  String offiRejectMsgInPerson(String patient) {
    return 'Bonjour $patient, ce traitement doit être délivré en personne. Vous pouvez venir le retirer à la pharmacie.';
  }

  @override
  String offiRejectMsgExpired(String patient) {
    return 'Bonjour $patient, cette ordonnance est périmée ou nous ne pouvons pas la valider à distance. Présentez-la en personne à un pharmacien.';
  }

  @override
  String offiRejectMsgOutOfZone(String patient) {
    return 'Bonjour $patient, votre adresse est hors de notre zone de livraison. Honam vous propose des pharmacies plus proches.';
  }

  @override
  String offiRejectMsgOther(String patient) {
    return 'Bonjour $patient, nous ne pouvons pas servir cette ordonnance : ';
  }

  @override
  String get offiAskNewPhoto => 'Plutôt demander une nouvelle photo';

  @override
  String offiAskPhotoMessage(String patient) {
    return 'Bonjour $patient, la photo de votre ordonnance n’est pas lisible. Pouvez-vous en envoyer une nouvelle, bien à plat et nette ?';
  }

  @override
  String offiMessageSentTo(String patient) {
    return 'Message envoyé à $patient';
  }

  @override
  String offiRejectAndNotify(String patient) {
    return 'Refuser et prévenir $patient';
  }

  @override
  String get offiRejectedTitle => 'Ordonnance refusée';

  @override
  String get offiExpiredTitle => 'Devis expiré';

  @override
  String get offiExpiredBody =>
      'Le devis n’a pas été accepté à temps : la commande est close, sans rien à rembourser.';

  @override
  String offiPatientNotifiedAt(String patient, String time) {
    return '$patient · prévenue à $time';
  }

  @override
  String offiRejectedNothingPaid(String patient) {
    return '$patient n’a rien payé : il n’y a rien à rembourser.';
  }

  @override
  String offiMessageSentToTitle(String patient) {
    return 'Message envoyé à $patient';
  }

  @override
  String get offiWhatNext => 'Ce qui se passe ensuite';

  @override
  String offiNext1(String patient) {
    return '$patient reçoit votre message et le motif.';
  }

  @override
  String get offiNext2 =>
      'Honam lui propose les pharmacies ouvertes les plus proches : elle y renvoie son ordonnance d’un geste.';

  @override
  String get offiNext3 =>
      'La commande passe dans votre historique, avec son motif.';

  @override
  String offiPaymentTitle(String patient) {
    return 'Paiement de $patient';
  }

  @override
  String get offiPaymentPendingTitle => 'Paiement en attente';

  @override
  String offiQuoteSentAt(String time) {
    return 'Devis envoyé à $time';
  }

  @override
  String offiPatientRemindedAt(String patient, String time) {
    return '$patient · relancée à $time';
  }

  @override
  String get offiAmountAwaited => 'Montant attendu';

  @override
  String offiOnYourWallet(String wallet) {
    return 'Sur votre compte Mobile Money · $wallet';
  }

  @override
  String get offiPending => 'En attente';

  @override
  String offiPatientDeclaredPaid(String patient, String time) {
    return '$patient a signalé son paiement à $time';
  }

  @override
  String get offiCheckBeforeValidating =>
      'Vérifiez la réception dans votre application Mobile Money ou dans le SMS de l’opérateur avant de valider. L’argent ne passe pas par Pokou.';

  @override
  String get offiFollowUp => 'Suivi';

  @override
  String get offiOrder => 'Commande';

  @override
  String get offiCourse => 'Course';

  @override
  String offiOtherNumberNote(String patient) {
    return 'Si $patient a payé sur un autre numéro, seul son opérateur peut récupérer l’argent : il ne passe jamais par Pokou.';
  }

  @override
  String get offiPaymentReceived => 'Paiement reçu, je prépare';

  @override
  String get offiPaymentFinallyReceived => 'Paiement reçu finalement';

  @override
  String get offiNotYetReceived => 'Pas encore reçu';

  @override
  String get offiConfirmPaymentTitle => 'Paiement reçu ?';

  @override
  String offiConfirmPaymentBody(String amount) {
    return 'Confirmez-vous avoir reçu $amount sur votre compte Mobile Money ? La commande passe en préparation et 100 FCFA sont décomptés de votre crédit.';
  }

  @override
  String get offiConfirmPaymentYes => 'Oui, reçu';

  @override
  String get offiCancelOrder => 'Annuler la commande';

  @override
  String get offiCancelOrderTitle => 'Annuler la commande ?';

  @override
  String get offiCancelOrderYes => 'Annuler la commande';

  @override
  String get offiCancelUnpaidBody =>
      'Rien n’a été reçu : la commande est close sans remboursement, et la patiente est prévenue.';

  @override
  String get offiCancelUnpaidReason => 'Paiement non reçu par la pharmacie';

  @override
  String get offiPaymentMissingTitle => 'Paiement non reçu';

  @override
  String offiPatientAwaits(String patient, String amount) {
    return '$patient · $amount attendus';
  }

  @override
  String offiWhatPatientSaid(String patient) {
    return 'Ce qu’a signalé $patient';
  }

  @override
  String get offiTime => 'Heure';

  @override
  String get offiAmount => 'Montant';

  @override
  String get offiWhatYouSee => 'Ce que vous constatez';

  @override
  String get offiNothingReceived => 'Rien reçu';

  @override
  String offiNothingReceivedHint(String patient) {
    return '$patient doit vérifier le numéro et le montant';
  }

  @override
  String get offiDifferentAmount => 'Montant différent reçu';

  @override
  String offiDifferentAmountHint(String patient) {
    return 'Indiquez-le : $patient devra payer le reste';
  }

  @override
  String get offiAmountReceived => 'Montant reçu';

  @override
  String get offiDontPrepareYet =>
      'Ne préparez rien tant que l’argent n’apparaît pas sur votre compte. Une capture d’écran ou un SMS transféré ne prouvent pas un paiement.';

  @override
  String offiNotifyPatient(String patient) {
    return 'Prévenir $patient';
  }

  @override
  String get offiWaitMore => 'Attendre encore';

  @override
  String offiNotReceivedMessage(String patient, String amount, String wallet) {
    return 'Bonjour $patient, la pharmacie n’a pas reçu vos $amount sur $wallet. Vérifiez le numéro et le montant, puis renvoyez la référence du paiement.';
  }

  @override
  String offiDifferentAmountMessage(
    String patient,
    String received,
    String expected,
    String rest,
  ) {
    return 'Bonjour $patient, la pharmacie a reçu $received au lieu de $expected. Il reste $rest à payer pour que nous préparions votre commande.';
  }

  @override
  String offiPreparationTitle(String patient) {
    return 'Préparation de $patient';
  }

  @override
  String get offiProductsToPrepare => 'Produits à préparer';

  @override
  String get offiMissing => 'Manquant';

  @override
  String get offiMissingProduct => 'Produit manquant';

  @override
  String offiMissingReason(String names) {
    return 'Manquant : $names';
  }

  @override
  String offiHonamProposes(String patient) {
    return 'Honam propose à $patient';
  }

  @override
  String get offiReceiveRest => 'Recevoir le reste';

  @override
  String get offiReceiveRestHint => 'Les autres produits sont livrés';

  @override
  String get offiCancelAll => 'Tout annuler';

  @override
  String get offiCancelAllHint => 'Et commander ailleurs';

  @override
  String get offiRefunded => 'remboursés';

  @override
  String offiWaitingChoice(String patient) {
    return 'En attente du choix de $patient';
  }

  @override
  String get offiWaitingChoiceShort => 'Choix attendu';

  @override
  String get offiPatientKeeps => 'Reçoit le reste';

  @override
  String offiRefundToDo(String amount, String patient) {
    return 'Rembourser $amount à $patient';
  }

  @override
  String offiRefundConfirmedShort(String amount) {
    return 'Remboursement de $amount confirmé';
  }

  @override
  String get offiNoCourierYetNote =>
      'Aucun coursier n’a encore été appelé : il ne l’est qu’une fois la commande prête. Un manque se signale maintenant, pas après.';

  @override
  String get offiCancelWholeOrder => 'Annuler toute la commande';

  @override
  String offiCancelPaidBody(String patient, String amount) {
    return '$patient sera remboursée de $amount en totalité, sous 2 h, uniquement sur le numéro qui a payé.';
  }

  @override
  String get offiCancelPaidReason =>
      'Commande annulée par la pharmacie ; remboursement complet';

  @override
  String offiRefundTitle(String patient) {
    return 'Rembourser $patient';
  }

  @override
  String offiCancelledAt(String time) {
    return 'Commande annulée à $time';
  }

  @override
  String offiRequestedAt(String time) {
    return 'Demandé à $time';
  }

  @override
  String offiPatientKeepsRest(String patient) {
    return '$patient reçoit le reste';
  }

  @override
  String offiPatientCancelsAll(String patient) {
    return '$patient préfère tout annuler';
  }

  @override
  String get offiToRefund => 'À rembourser';

  @override
  String offiOnTheirNumber(String phone) {
    return 'Sur son numéro · $phone';
  }

  @override
  String get offiTheNumberThatPaid => 'Le numéro qui vous a payé';

  @override
  String get offiCopyNumber => 'Copier le numéro';

  @override
  String get offiRefundOnlyThisNumber =>
      'Remboursez uniquement ce numéro, même si quelqu’un vous en donne un autre.';

  @override
  String get offiTransferReference => 'Référence du transfert';

  @override
  String get offiTransferReferenceHint =>
      'Elle figure dans le SMS de confirmation';

  @override
  String offiRefundBefore(String time, String patient, String amount) {
    return 'À faire avant $time. $patient doit recevoir $amount : si des frais s’appliquent, ils sont pour vous.';
  }

  @override
  String offiIRefunded(String patient) {
    return 'J’ai remboursé $patient';
  }

  @override
  String offiWaitingPatientConfirm(String patient) {
    return 'En attente de la confirmation de $patient';
  }

  @override
  String get offiCancelledTitle => 'Commande annulée';

  @override
  String offiPatientCancelledAt(String patient, String time) {
    return '$patient · annulée à $time';
  }

  @override
  String get offiRefundConfirmed => 'Remboursement confirmé';

  @override
  String offiRefundSentTo(String amount, String patient) {
    return '$amount envoyés à $patient';
  }

  @override
  String offiRefundSentToAt(String amount, String patient, String time) {
    return '$amount envoyés à $patient à $time';
  }

  @override
  String offiReference(String reference) {
    return 'Réf. $reference';
  }

  @override
  String offiPatientConfirmedAt(String patient, String time) {
    return '$patient a confirmé la réception à $time';
  }

  @override
  String get offiCancelledNothingPaid =>
      'Commande annulée avant paiement : rien à rembourser.';

  @override
  String offiCollectedFrom(String patient) {
    return 'Encaissé auprès de $patient';
  }

  @override
  String offiRefundedTo(String patient) {
    return 'Remboursé à $patient';
  }

  @override
  String get offiCourseNoCourier => 'Course, aucun coursier appelé';

  @override
  String get offiLeftForPharmacy => 'Reste pour la pharmacie';

  @override
  String get offiWhatHonamKeeps => 'Ce que retient Honam';

  @override
  String offiKeptInHistory(String reason) {
    return 'La commande reste dans votre historique avec son motif : $reason';
  }

  @override
  String get offiAskCourierTitle => 'Demander un coursier';

  @override
  String offiOrderOf(String patient, String address) {
    return 'Commande de $patient · $address';
  }

  @override
  String get offiSearching => 'Recherche en cours…';

  @override
  String offiSince(int minutes, int seconds) {
    return 'Depuis $minutes min $seconds';
  }

  @override
  String get offiProposedAttached => 'Proposée à vos coursiers rattachés';

  @override
  String offiProposedAttachedHint(int minutes) {
    return 'Ils la voient $minutes min avant les autres';
  }

  @override
  String get offiProposedZone => 'Proposée aux coursiers de la zone';

  @override
  String get offiCourierAccepts => 'Un coursier accepte';

  @override
  String get offiCourierAcceptsHint =>
      'Vous voyez son nom, et l’écran passe à la livraison';

  @override
  String get offiCoursePaidToCourier => 'Course payée au coursier';

  @override
  String get offiBy => 'Par';

  @override
  String get offiByYourWallet => 'Votre pharmacie, sur son compte Mobile Money';

  @override
  String offiSealedNote(String patient) {
    return 'Le colis reste fermé, au nom de $patient. Le coursier ne voit ni l’ordonnance ni les produits.';
  }

  @override
  String get offiNoCourierTitle => 'Aucun coursier disponible';

  @override
  String offiNoCourierBody(int minutes) {
    return 'Aucun coursier n’a accepté la course depuis $minutes minutes.';
  }

  @override
  String get offiRetrySearch => 'Actualiser la recherche';

  @override
  String get offiProposePickupTitle => 'Proposer le retrait à la pharmacie';

  @override
  String offiProposePickupBody(String patient, String amount) {
    return '$patient est prévenue. Si elle accepte de venir, vous lui remboursez la course de $amount.';
  }

  @override
  String get offiProposePickup => 'Proposer le retrait';

  @override
  String offiPickupMessage(String patient, String amount) {
    return 'Bonjour $patient, aucun coursier n’est disponible pour le moment. Vous pouvez retirer votre commande à la pharmacie : nous vous rembourserons alors la course de $amount.';
  }

  @override
  String get offiInviteCouriers => 'Inviter vos livreurs habituels';

  @override
  String get offiBackToOrders => 'Retour aux commandes';

  @override
  String offiDeliveryTitle(String patient) {
    return 'Livraison de $patient';
  }

  @override
  String get offiVerifiedCourier => 'Coursier vérifié';

  @override
  String offiAcceptedAt(String time) {
    return 'A accepté la course à $time.';
  }

  @override
  String get offiWrite => 'Écrire';

  @override
  String get offiHandover => 'Remise du colis';

  @override
  String offiCheckSealed(String patient) {
    return 'Sachet fermé, au nom de $patient.';
  }

  @override
  String get offiCheckDosage => 'Posologie notée sur chaque boîte';

  @override
  String get offiCheckPhoto => 'La personne au comptoir est celle de la photo';

  @override
  String get offiAfterDelivery => 'Après la livraison';

  @override
  String offiAfterDeliveryBody(String patient, String courier) {
    return '$patient donne son code à $courier, qui le saisit dans Honam : la commande se clôt.';
  }

  @override
  String offiCourseToPay(String courier) {
    return 'Course à payer à $courier';
  }

  @override
  String offiHandedTo(String courier) {
    return 'Colis remis à $courier';
  }

  @override
  String get offiFollowDelivery => 'Suivre la livraison';

  @override
  String get offiReportDefault => 'Signaler un défaut du coursier';

  @override
  String offiHandedAt(String courier, String time) {
    return 'Colis remis à $courier à $time';
  }

  @override
  String get offiTrackingNote =>
      'Position mise à jour toutes les 15 secondes, visible jusqu’à la saisie du code. Elle n’est pas conservée après la livraison.';

  @override
  String offiDeliveredTo(String patient) {
    return 'Livrée à $patient';
  }

  @override
  String offiCodeEnteredBy(String courier, String time) {
    return 'Code saisi par $courier à $time';
  }

  @override
  String get offiToSettle => 'À régler';

  @override
  String offiPayCourierOn(String courier) {
    return 'Payez $courier sur son compte Mobile Money :';
  }

  @override
  String get offiNoFeeOnPayment => 'Pokou ne prélève rien sur ce paiement.';

  @override
  String offiPaidToCourier(String courier) {
    return 'Course reversée à $courier';
  }

  @override
  String offiIPaid(String courier) {
    return 'J’ai payé $courier';
  }

  @override
  String offiWaitingCourierConfirm(String courier) {
    return 'En attente de la confirmation de $courier';
  }

  @override
  String get offiOriginal => 'Ordonnance originale';

  @override
  String get offiOriginalBack => 'Reçue';

  @override
  String offiOriginalCollected(String courier, String time) {
    return 'Récupérée par $courier à $time, à rapporter à son prochain passage.';
  }

  @override
  String offiOriginalWithCourier(String courier) {
    return 'Chez $courier, à rapporter à son prochain passage.';
  }

  @override
  String offiOriginalReturnedAt(String date) {
    return 'Rapportée à la pharmacie le $date.';
  }

  @override
  String get offiOriginalReceived => 'Original reçu';

  @override
  String get offiClosedTitle => 'Commande close';

  @override
  String offiPatientDeliveredAt(String patient, String time) {
    return '$patient · livrée à $time';
  }

  @override
  String get offiCourseSettled => 'Course réglée';

  @override
  String offiCourseSettledBody(String amount, String courier, String time) {
    return '$amount payés à $courier ; $courier a confirmé la réception à $time.';
  }

  @override
  String get offiReportDeliveryDefault => 'Signaler un défaut de livraison';

  @override
  String get offiCouriersTitle => 'Vos coursiers';

  @override
  String get offiInviteYourCouriers => 'Invitez vos livreurs habituels';

  @override
  String offiInviteYourCouriersBody(int minutes) {
    return 'Vos courses leur sont proposées en premier, pendant $minutes min, avant les autres coursiers de la zone. Ils restent libres d’accepter d’autres pharmacies. Ils doivent être coursiers Pokou validés.';
  }

  @override
  String get offiNoAttachedCourier => 'Aucun coursier rattaché pour l’instant.';

  @override
  String offiDefaults(int count) {
    return '$count défaut(s)';
  }

  @override
  String offiUnpaidCourses(int count) {
    return '$count course(s) à payer';
  }

  @override
  String offiCoursesCount(int count) {
    return '$count courses';
  }

  @override
  String get offiAttached => 'Rattaché';

  @override
  String get offiCourierSuspended => 'Suspendu';

  @override
  String get offiShareLink => 'Partager le lien';

  @override
  String get offiAttachByNumber => 'Rattacher';

  @override
  String get offiAttachHint => 'Le numéro d’un coursier Pokou déjà validé.';

  @override
  String get offiCourierNumber => 'Numéro du coursier';

  @override
  String get offiAttach => 'Rattacher';

  @override
  String get offiCourierAttached => 'Coursier rattaché';

  @override
  String get offiCouriersNote =>
      'Sans coursier rattaché disponible, la course part aux coursiers de la zone, comme d’habitude.';

  @override
  String get offiDetachHint => 'Appui long sur un coursier pour le retirer.';

  @override
  String offiDetachTitle(String name) {
    return 'Retirer $name ?';
  }

  @override
  String get offiDetachBody => 'Il ne verra plus vos courses en premier.';

  @override
  String get offiDetach => 'Retirer';

  @override
  String offiCourierInviteText(String pharmacy) {
    return 'Livre pour $pharmacy avec Honam : installe Pokou et deviens coursier';
  }

  @override
  String offiChatSubtitle(String patient) {
    return 'Coursier vérifié · course de $patient';
  }

  @override
  String offiChatNotice(String patient) {
    return 'Discussion entre la pharmacie et le coursier, liée à la course de $patient. La patiente ne la voit pas. Les numéros restent masqués.';
  }

  @override
  String get offiQuickReady => 'Le colis est prêt';

  @override
  String get offiQuickWhere => 'Où êtes-vous ?';

  @override
  String get offiQuickThanks => 'Merci';

  @override
  String offiWriteTo(String courier) {
    return 'Écrire à $courier…';
  }

  @override
  String get offiSend => 'Envoyer';

  @override
  String get offiDefectTitle => 'Signaler un défaut';

  @override
  String offiCourseOf(String courier, String date) {
    return 'Course de $courier · $date';
  }

  @override
  String get offiWhatHappened => 'Que s’est-il passé ?';

  @override
  String get offiDefectNoShow => 'Coursier jamais venu';

  @override
  String get offiDefectLate => 'Retard important, sans prévenir';

  @override
  String get offiDefectDamaged => 'Colis ouvert ou abîmé';

  @override
  String get offiDefectOriginal => 'Original de l’ordonnance non rapporté';

  @override
  String get offiDefectBehaviour => 'Comportement inapproprié';

  @override
  String get offiDetails => 'Précisions';

  @override
  String offiDefectNoteOngoing(String courier) {
    return 'Le défaut est compté à $courier et la commande revient à « prête » pour un autre coursier. Au 3e défaut, le compte coursier est suspendu.';
  }

  @override
  String offiDefectNoteDelivered(String courier) {
    return 'Le défaut est compté à $courier. Au 3e défaut, le compte coursier est suspendu.';
  }

  @override
  String get offiSendReport => 'Envoyer le signalement';

  @override
  String get offiDefaultSent => 'Signalement envoyé';

  @override
  String get offiHistoryTitle => 'Historique';

  @override
  String get offiPreviousMonth => 'Mois précédent';

  @override
  String get offiNextMonth => 'Mois suivant';

  @override
  String get offiStatDelivered => 'Livrées';

  @override
  String get offiStatCollected => 'Encaissé';

  @override
  String get offiStatCollectedHint => 'médicaments et courses';

  @override
  String get offiStatCancelled => 'Annulées';

  @override
  String get offiFilterAll => 'Toutes';

  @override
  String get offiFilterDelivered => 'Livrées';

  @override
  String get offiFilterCancelled => 'Annulées';

  @override
  String get offiHistoryEmpty => 'Rien ce mois-ci';

  @override
  String get offiHistoryEmptyBody =>
      'Les commandes livrées, refusées ou annulées s’affichent ici.';

  @override
  String offiDeliveredAtShort(String time) {
    return 'livrée à $time';
  }

  @override
  String get offiExportMonth => 'Exporter le mois en CSV';

  @override
  String get offiCsvDate => 'Date';

  @override
  String get offiCsvOrder => 'Commande';

  @override
  String get offiCsvPatient => 'Patiente';

  @override
  String get offiCsvStatus => 'Statut';

  @override
  String get offiCsvMedicines => 'Médicaments (FCFA)';

  @override
  String get offiCsvCourse => 'Course (FCFA)';

  @override
  String get offiCsvTotal => 'Encaissé (FCFA)';

  @override
  String get offiCsvRefunded => 'Remboursé (FCFA)';

  @override
  String get offiCsvCourier => 'Coursier';

  @override
  String get offiSubscriptionTitle => 'Abonnement';

  @override
  String get offiPlanWetri => 'Wétri HONAM';

  @override
  String get offiPlanEpe => 'ÉPÉ HONAM';

  @override
  String get offiActive => 'Actif';

  @override
  String offiPerMonthHt(String amount) {
    return '$amount HT par mois';
  }

  @override
  String offiTtcWithVat(String amount, int vat) {
    return 'Soit $amount TTC avec la TVA de $vat %';
  }

  @override
  String offiNextPayment(String date) {
    return 'Prochain paiement le $date';
  }

  @override
  String get offiRenewNow => 'Renouveler maintenant';

  @override
  String get offiChoose => 'Choisir cette formule';

  @override
  String get offiPaidByCashPay =>
      'Paiement sur pokou.app : mobile money ou carte';

  @override
  String offiFreeMonths(int months) {
    return '$months mois offerts';
  }

  @override
  String offiEpePitch(String price, String instead, String ttc) {
    return '$price HT par an au lieu de $instead, soit $ttc TTC';
  }

  @override
  String get offiSwitchToYearly => 'Passer à l’annuel';

  @override
  String get offiCreditTitle => 'Crédit de commandes';

  @override
  String get offiCreditSubtitle => '100 FCFA par commande payée';

  @override
  String get offiCreditBalance => 'Crédit';

  @override
  String offiOrdersLeft(int count) {
    return 'Soit $count commandes payées';
  }

  @override
  String get offiCreditLow => 'Crédit bientôt épuisé';

  @override
  String offiBuyCredit(String ht, String ttc) {
    return 'Acheter $ht HT · $ttc TTC';
  }

  @override
  String get offiPricesHt =>
      'Prix hors taxes, TVA du pays en sus. Rien n’est accordé avant la confirmation du paiement.';

  @override
  String get offiPaymentPending =>
      'Paiement en cours : l’abonnement ou le crédit s’affiche dès sa confirmation.';

  @override
  String get offiAccountTitle => 'Compte';

  @override
  String get offiOpeningHours => 'Horaires';

  @override
  String get offiCounterPhone => 'Téléphone du comptoir';

  @override
  String get offiReceivingWallet => 'Compte Mobile Money de réception';

  @override
  String get offiWalletVerified => 'vérifié';

  @override
  String get offiWalletPending => 'vérification en attente';

  @override
  String offiAttachedCount(int count) {
    return '$count rattaché(s)';
  }

  @override
  String get offiOnDuty => 'Pharmacie de garde';

  @override
  String get offiOnDutyHint =>
      'Les patients voient la mention « De garde » dans l’annuaire.';

  @override
  String get offiTeamNote =>
      'Pour changer d’adresse, d’horaires, de compte Mobile Money ou ajouter un collaborateur, écrivez au support Pokou.';

  @override
  String get courierTransportMoto => 'moto';

  @override
  String get courierTransportBike => 'vélo';

  @override
  String get courierTransportWalk => 'à pied';

  @override
  String get honamPAddAddress => 'Ajouter l’adresse de livraison';

  @override
  String get honamPAmountToSend => 'Montant à envoyer';

  @override
  String honamPArrivesAround(String name, String time) {
    return '$name arrive vers $time';
  }

  @override
  String honamPArrivesIn(String name, int minutes) {
    return '$name arrive dans $minutes min';
  }

  @override
  String honamPAtKm(String km) {
    return 'à $km km';
  }

  @override
  String honamPCallRelayed(String name) {
    return 'Appeler $name par Pokou, numéro masqué';
  }

  @override
  String honamPCancelAllBody(String amount) {
    return 'Rien n’est livré. La pharmacie te rembourse $amount.';
  }

  @override
  String honamPCheckRecipient(String pharmacy) {
    return 'Vérifie que ton opérateur affiche bien « $pharmacy » avant de valider. Les frais de l’opérateur s’appliquent.';
  }

  @override
  String get honamPCodeLater =>
      'Ton code de remise s’affiche quand le coursier est en route. Ne le donne qu’à lui, au moment où il te remet le colis.';

  @override
  String get honamPCopyAmount => 'Copier le montant';

  @override
  String honamPCurrentLine(String pharmacy, String amount) {
    return '$pharmacy · $amount, course comprise';
  }

  @override
  String get honamPCurrentOrder => 'Commande en cours';

  @override
  String honamPDeliverTo(String address) {
    return 'Livrer à $address';
  }

  @override
  String get honamPDeliveryByHonam => 'Course, ajoutée par Honam';

  @override
  String get honamPDialUssd => 'Composer le code USSD';

  @override
  String get honamPFollowOrder => 'Suivre ma commande';

  @override
  String get honamPFollowWithoutMap => 'Suivre sans la carte';

  @override
  String get honamPGeneric => 'Générique';

  @override
  String honamPGenericOffered(String names) {
    return 'Un générique t’est proposé pour : $names. Une question ? Écris à la pharmacie avant de payer.';
  }

  @override
  String honamPGiveCodeOnly(String name) {
    return 'Donne-le seulement à $name, quand il te remet le colis.';
  }

  @override
  String honamPGoingToPharmacy(String name) {
    return '$name va chercher ta commande à la pharmacie';
  }

  @override
  String get honamPHome => 'Chez toi';

  @override
  String get honamPInDelivery => 'Commande en livraison';

  @override
  String get honamPInProgress => 'En cours';

  @override
  String honamPKeepRestBody(String amount) {
    return 'Le reste de ta commande est livré. La pharmacie te rembourse $amount.';
  }

  @override
  String honamPLandmark(String landmark) {
    return 'Repère : $landmark';
  }

  @override
  String get honamPLandmarkHint => 'Portail bleu face au kiosque';

  @override
  String get honamPLandmarkLabel => 'Repère pour le coursier';

  @override
  String get honamPLater => 'Plus tard';

  @override
  String get honamPLightTracking =>
      'Suivi léger, presque sans données : la carte se charge seulement si tu la demandes. C’est le mode par défaut avec l’économie de données.';

  @override
  String get honamPMessageHint => 'À livrer avant 13 h, merci';

  @override
  String get honamPMessageToPharmacy => 'Message à la pharmacie';

  @override
  String honamPMissingLead(String pharmacy, String reason) {
    return '$pharmacy n’a plus ce produit : $reason. Que préfères-tu ?';
  }

  @override
  String get honamPMissingNoAnswer =>
      'Sans réponse de ta part sous 15 minutes, tout est annulé et remboursé.';

  @override
  String get honamPMore => 'Plus d’options';

  @override
  String get honamPMyOrder => 'Ma commande';

  @override
  String honamPNothingPaid(String pharmacy) {
    return '$pharmacy · rien n’a été payé';
  }

  @override
  String get honamPOnItsWallet => 'Sur son application Mobile Money';

  @override
  String honamPOrderOf(String pharmacy) {
    return 'Commande de $pharmacy';
  }

  @override
  String honamPPaidOrderOf(String pharmacy) {
    return '$pharmacy · commande payée';
  }

  @override
  String get honamPPast => 'Passées';

  @override
  String get honamPPastQuestion =>
      'Une question sur une commande passée ? Ouvre-la : la discussion avec la pharmacie y reste.';

  @override
  String honamPPayAmount(String amount) {
    return 'Payer $amount';
  }

  @override
  String get honamPPayDirectly =>
      'Tu paies la pharmacie directement depuis ton compte Mobile Money. Pokou ne touche pas l’argent et ne prend rien sur les médicaments.';

  @override
  String get honamPPayTitle => 'Payer la pharmacie';

  @override
  String honamPPharmacyHonam(String pharmacy) {
    return '$pharmacy · Honam';
  }

  @override
  String get honamPPhotoAdded => 'Photo ajoutée';

  @override
  String get honamPPhotoHelp =>
      'Toute la page est visible, nom du médecin compris.';

  @override
  String get honamPPillCancelled => 'Annulée';

  @override
  String get honamPPillDelivered => 'Livrée';

  @override
  String get honamPPillExpired => 'Expirée';

  @override
  String get honamPPillOnTheWay => 'En route';

  @override
  String get honamPPillPreparing => 'En préparation';

  @override
  String get honamPPillRefundPending => 'Remboursement attendu';

  @override
  String get honamPPillRefunded => 'Remboursée';

  @override
  String get honamPPillRejected => 'Refusée';

  @override
  String get honamPPillToPay => 'Devis à payer';

  @override
  String get honamPPillWaitingQuote => 'Devis attendu';

  @override
  String get honamPPrescriptionSent => 'Ordonnance envoyée';

  @override
  String get honamPPrivacyNotice =>
      'Seule la pharmacie choisie voit ta photo. Le coursier ne voit ni l’ordonnance ni les produits.';

  @override
  String honamPProducts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits',
      one: '1 produit',
    );
    return '$_temp0';
  }

  @override
  String honamPQuoteFrom(String pharmacy) {
    return 'Devis de $pharmacy';
  }

  @override
  String get honamPReason => 'Motif';

  @override
  String honamPReceivedAt(String when) {
    return 'Reçu $when';
  }

  @override
  String honamPRef(String reference) {
    return 'réf. $reference';
  }

  @override
  String honamPReferenceHelp(String operator) {
    return 'Dans le SMS de confirmation $operator';
  }

  @override
  String honamPRefundDone(String amount) {
    return 'Remboursement de $amount reçu.';
  }

  @override
  String honamPRefundToPayer(String wallet) {
    return 'Le remboursement arrive sous 2 h, uniquement sur le numéro qui a payé : $wallet.';
  }

  @override
  String get honamPRefuseQuote => 'Refuser le devis';

  @override
  String get honamPRefusedTitle => 'Ordonnance refusée';

  @override
  String get honamPRetake => 'Reprendre';

  @override
  String get honamPSamePhoto =>
      'La même photo est envoyée : tu n’as rien à refaire.';

  @override
  String get honamPSeeQuoteAndPay => 'Voir le devis et payer';

  @override
  String get honamPSendElsewhere => 'Envoyer à une autre pharmacie';

  @override
  String honamPSendTo(String pharmacy) {
    return 'Envoyer à $pharmacy';
  }

  @override
  String honamPSentAt(String pharmacy, String when) {
    return '$pharmacy · envoyée $when';
  }

  @override
  String get honamPShowMap => 'Afficher la carte';

  @override
  String get honamPStepDelivered => 'Livrée';

  @override
  String get honamPStepOnTheWay => 'En route';

  @override
  String get honamPStepPaid => 'Payée';

  @override
  String get honamPStepPaymentReceived => 'La pharmacie a reçu ton paiement';

  @override
  String get honamPStepPaymentSignaled => 'Paiement signalé';

  @override
  String get honamPStepPharmacyChecks => 'La pharmacie vérifie la réception';

  @override
  String get honamPStepPreparing => 'Préparation, puis départ du coursier';

  @override
  String get honamPStepPreparingBody =>
      'Tu suis la livraison et reçois ton code';

  @override
  String get honamPStepQuote => 'Devis';

  @override
  String get honamPStepSent => 'Envoyée';

  @override
  String honamPToPharmacy(String pharmacy) {
    return 'À $pharmacy';
  }

  @override
  String honamPTodayAt(String time) {
    return 'aujourd’hui, $time';
  }

  @override
  String honamPTomorrowAt(String time) {
    return 'demain, $time';
  }

  @override
  String get honamPTotalToPay => 'Total à payer';

  @override
  String honamPUpdatedSecondsAgo(int seconds) {
    return 'mis à jour il y a $seconds s';
  }

  @override
  String honamPValidUntil(String when) {
    return 'valable jusqu’à $when';
  }

  @override
  String get honamPValidateChoice => 'Valider mon choix';

  @override
  String get honamPVerifiedCourier => 'Coursier vérifié';

  @override
  String honamPWaitingQuoteBody(String pharmacy) {
    return '$pharmacy lit ton ordonnance et prépare le devis. Tu reçois une notification dès qu’il arrive.';
  }

  @override
  String get honamPWriteToPharmacy => 'Écrire à la pharmacie';

  @override
  String honamPYesterdayAt(String time) {
    return 'hier, $time';
  }

  @override
  String get courierAccept => 'Accepter';

  @override
  String get courierAcceptConditions => 'J’accepte les conditions coursier';

  @override
  String get courierAccident => 'Accident ou panne';

  @override
  String get courierAccidentBody =>
      'La pharmacie est prévenue et la course est réattribuée';

  @override
  String get courierAddZone => 'Ajouter un quartier';

  @override
  String get courierAddressNotFound => 'Adresse introuvable';

  @override
  String courierAddressNotFoundBody(String name) {
    return '$name est prévenu(e) et peut te guider par message';
  }

  @override
  String courierAfterHandover(String pharmacy, String amount) {
    return 'Après la remise : la course est décomptée de ton essai ou de ton pack, et $pharmacy te paie $amount sur ton compte Mobile Money. Tu confirmes la réception dans le mode coursier.';
  }

  @override
  String get courierAfternoon => 'Après-midi';

  @override
  String get courierAlreadyValidated => 'Déjà validé';

  @override
  String get courierAnswerIn30 => 'Réponds dans 30 secondes';

  @override
  String get courierApplicationOpen30 =>
      'Ta candidature reste ouverte 30 jours.';

  @override
  String courierAskCode(String name) {
    return 'Demande le code à $name : il s’affiche dans son application. Saisis-le quand tu lui remets le colis.';
  }

  @override
  String courierAtTheLatest(String when) {
    return 'Au plus tard $when';
  }

  @override
  String get courierAvailable => 'Disponible';

  @override
  String get courierAvailableBody =>
      'Les courses t’arrivent, même quand tu discutes';

  @override
  String get courierAwaitingPayment =>
      'Livrée · paiement de la pharmacie en attente';

  @override
  String get courierBack => 'le verso';

  @override
  String get courierBackToPokou => 'Retour à Pokou';

  @override
  String get courierBackWhereYouWere =>
      'Tu étais dans une autre section : tu y reviens après ta réponse.';

  @override
  String get courierBecome => 'Je rejoins Win Pokou';

  @override
  String courierBefore(String when) {
    return 'avant $when';
  }

  @override
  String get courierBirthDate => 'Date de naissance';

  @override
  String courierCallAgain(String name) {
    return 'Rappeler $name, numéro masqué';
  }

  @override
  String courierCallPatient(String name) {
    return 'Appeler $name';
  }

  @override
  String get courierCallRelayed => 'Appel relayé par Pokou, numéro masqué';

  @override
  String get courierChooseDate => 'Choisir la date';

  @override
  String courierChoosePack(String pack) {
    return 'Choisir $pack';
  }

  @override
  String get courierChooseYourPack =>
      'Choisis ton pack pour continuer à livrer';

  @override
  String get courierCodeRefused => 'Le code est refusé';

  @override
  String courierCodeRefusedBody(String name) {
    return 'Vérifie les chiffres avec $name, puis réessaie';
  }

  @override
  String get courierContactSupport => 'Contacter le support';

  @override
  String get courierContest => 'Contestation';

  @override
  String get courierContestDefault => 'Contester ce défaut';

  @override
  String get courierContestHint => 'Ce qui s’est passé, en quelques mots';

  @override
  String get courierContestHow =>
      'Si tu contestes, le support compare l’heure de retrait, ta position pendant la course et les appels passés par Pokou.';

  @override
  String get courierContestSent => 'Contestation envoyée au support';

  @override
  String get courierContinue => 'Continuer';

  @override
  String get courierCopyLink => 'Copier mon lien';

  @override
  String get courierCouldNotVerify =>
      'Le support n’a pas pu vérifier ton identité.';

  @override
  String courierCountOf(int count, int total) {
    return '$count sur $total';
  }

  @override
  String courierDefaultLead(String pharmacy, String when) {
    return '$pharmacy a signalé un défaut sur la course du $when.';
  }

  @override
  String get courierDefaultTitle => 'Défaut signalé';

  @override
  String get courierDefaults => 'Défauts';

  @override
  String get courierDefaultsInProgress => 'Défauts en cours';

  @override
  String get courierDelivered => 'Colis remis : la course est validée.';

  @override
  String get courierDelivery => 'Livraison';

  @override
  String courierDeliveryAt(String address) {
    return 'Livraison : $address';
  }

  @override
  String courierDeliveryTo(String name) {
    return 'Livraison à $name';
  }

  @override
  String get courierDocCni => 'CNI';

  @override
  String get courierDocPassport => 'Passeport';

  @override
  String get courierDocVoter => 'Carte d’électeur';

  @override
  String get courierDone => 'Terminé';

  @override
  String courierEarned(String amount) {
    return '$amount gagnés';
  }

  @override
  String courierEarningsNote(String wallet) {
    return 'Chaque pharmacie te paie la course sur ton compte Mobile Money $wallet. Un paiement en retard se signale depuis la course.';
  }

  @override
  String get courierEarningsTitle => 'Mes courses et gains';

  @override
  String get courierEnterCode => 'Saisir le code';

  @override
  String get courierEvening => 'Soir';

  @override
  String get courierFirstDeliveryDone => 'Première livraison faite';

  @override
  String get courierFiveAttempts =>
      '5 essais au maximum. Chaque essai est enregistré.';

  @override
  String get courierFree => 'Gratuit';

  @override
  String get courierFri => 'Ven.';

  @override
  String get courierFriendActive => 'Coursier actif';

  @override
  String get courierFriendApplying => 'Inscription en cours';

  @override
  String get courierFriendDeclined => 'Non retenu';

  @override
  String courierFriendMessage(String code) {
    return 'Salut ! Je livre pour Honam avec Pokou : payé à chaque course, près de chez toi, quand tu veux. Rejoins-moi avec mon code $code.';
  }

  @override
  String get courierFriendNotice =>
      'Tu reçois des courses offertes quand ton ami termine sa première livraison. L’invitation est réservée aux 18 ans et plus, dans une ville où Honam est ouvert.';

  @override
  String courierFromPerMonth(String amount) {
    return '$amount par mois';
  }

  @override
  String get courierFront => 'le recto';

  @override
  String get courierGains => 'Gains';

  @override
  String courierGiftNotice(int count) {
    return 'Tu reçois $count courses offertes quand ton filleul termine sa première livraison.';
  }

  @override
  String get courierGoOffline => 'Passer indisponible';

  @override
  String get courierGoOnline => 'Passer disponible';

  @override
  String get courierGoToMode => 'Passer en mode coursier';

  @override
  String get courierHandoverCode => 'Code de remise';

  @override
  String get courierHonamOpen => 'Honam ouvert';

  @override
  String get courierHowDoYouDeliver => 'Comment livres-tu ?';

  @override
  String get courierHowMuch => 'Combien je peux gagner ?';

  @override
  String courierHt(String amount) {
    return '$amount HT';
  }

  @override
  String get courierIdDocument => 'Pièce d’identité';

  @override
  String get courierIdNameNotice =>
      'Le nom de ta pièce doit être celui du titulaire de ton compte Mobile Money.';

  @override
  String get courierIdPrivacy =>
      'Ta pièce sert seulement à vérifier ton identité. Elle est chiffrée et supprimée 30 jours après la décision.';

  @override
  String courierInviteMessage(String code, String link) {
    return 'Livre pour Honam avec moi : payé à chaque course, près de chez toi. Mon code : $code — $link';
  }

  @override
  String courierInviteSubtitle(int count) {
    return '$count courses offertes après sa première livraison';
  }

  @override
  String get courierInviteTitle => 'Invite un coursier';

  @override
  String courierInvitedBy(String name) {
    return 'Invité par $name';
  }

  @override
  String courierInviterCodeApplied(String code) {
    return 'Coursier vérifié · code $code appliqué';
  }

  @override
  String courierInviterGets(String name, int count) {
    return '$name t’a recommandé : il reçoit $count courses offertes quand tu termines ta première livraison.';
  }

  @override
  String get courierItemBack => 'Verso de la pièce illisible';

  @override
  String get courierItemFront => 'Recto de la pièce illisible';

  @override
  String get courierItemSelfie => 'Selfie';

  @override
  String get courierItemWallet => 'Compte Mobile Money';

  @override
  String get courierItinerary => 'Itinéraire';

  @override
  String courierKmAfterPickup(String km) {
    return '$km km après le retrait';
  }

  @override
  String courierKmFromYou(String km) {
    return 'à $km km de toi';
  }

  @override
  String get courierLaunchCaption =>
      '5 courses gratuites et 2 mois d’adhésion offerts : tu ne paies que ton pack';

  @override
  String get courierLaunchLine => 'Si Honam vient d’ouvrir dans ta ville';

  @override
  String get courierLetGo => 'Laisser passer cette course';

  @override
  String courierMembershipAndPack(String pack) {
    return 'Adhésion et pack $pack';
  }

  @override
  String courierMembershipAndPackOf(String month) {
    return 'Adhésion et pack de $month';
  }

  @override
  String courierMembershipAndPackTtc(String amount) {
    return 'Adhésion et pack : $amount TTC par mois';
  }

  @override
  String get courierMembershipFirst =>
      'L’adhésion se paie d’abord ; le pack se choisit ensuite, dans le même écran.';

  @override
  String get courierMembershipLine => 'Adhésion Win Pokou';

  @override
  String courierMinutesOf(int minutes, int total) {
    return '$minutes min sur $total';
  }

  @override
  String get courierMon => 'Lun.';

  @override
  String get courierMonthEarnings => 'Gains du mois';

  @override
  String get courierMoreRides => 'Courses en plus ce mois-ci';

  @override
  String get courierMorning => 'Matin';

  @override
  String get courierNeedAge => '18 ans ou plus, une pièce d’identité';

  @override
  String get courierNeedPhone => 'Un smartphone et un compte Mobile Money';

  @override
  String get courierNeedVehicle =>
      'Le permis A pour la moto, B pour la voiture ; sinon, un vélo ou tes pieds pour les courses proches';

  @override
  String get courierNetForYou => 'Net pour toi';

  @override
  String get courierNewRide => 'Nouvelle course';

  @override
  String get courierNewRideMode => 'Nouvelle course · mode coursier';

  @override
  String get courierNewRideNearby => 'Nouvelle course près de toi';

  @override
  String courierNoAnswer(String name) {
    return '$name ne répond pas';
  }

  @override
  String get courierNoAnswerBody =>
      'Pokou l’appelle et le prévient. Attends 10 minutes sur place.';

  @override
  String courierNoAnswerReturn(String pharmacy) {
    return 'Sans réponse à 10 min, tu rapportes le colis fermé à $pharmacy. Ce n’est pas un défaut pour toi.';
  }

  @override
  String get courierNoReferrals => 'Personne encore : partage ton lien.';

  @override
  String get courierNoon => 'Midi';

  @override
  String get courierNotNow => 'Pas maintenant';

  @override
  String courierNotYetBody(String city) {
    return 'Aucune pharmacie de $city n’a encore rejoint Honam : il n’y aurait pas de courses pour toi. On te prévient dès qu’elles arrivent.';
  }

  @override
  String courierNotYetIn(String city) {
    return 'Honam n’est pas encore à $city';
  }

  @override
  String get courierNotifyMe => 'Me prévenir';

  @override
  String courierOfferCityOpen(String city) {
    return '$city · Honam est ouvert';
  }

  @override
  String get courierOfferTitle => 'Rejoins Win Pokou';

  @override
  String get courierOriginalToReturn => 'Original à rapporter';

  @override
  String courierPackDifference(String from, String to) {
    return 'Différence $from → $to';
  }

  @override
  String courierPackExhausted(String pack) {
    return 'Ton pack $pack est épuisé';
  }

  @override
  String courierPackExhaustedBody(String amount, String pack) {
    return 'Cette course te rapporte $amount. Passe à $pack en payant seulement la différence et accepte-la.';
  }

  @override
  String get courierPackExhaustedNoNext =>
      'Tu as le plus grand pack : attends le mois prochain ou laisse passer cette course.';

  @override
  String get courierPackForYou => 'Le pack qui te convient';

  @override
  String courierPackLeft(String pack, int left, int total) {
    return '$pack : $left courses restantes sur $total';
  }

  @override
  String courierPackLine(String pack) {
    return 'Pack $pack';
  }

  @override
  String courierPackRides(String pack, int count) {
    return '$pack · $count courses';
  }

  @override
  String get courierPaid => 'Payée';

  @override
  String get courierPaidByPharmacy =>
      'versés par la pharmacie sur ton compte Mobile Money, quand tu veux, près de chez toi';

  @override
  String get courierPaidByPharmacyShort =>
      'payés par la pharmacie sur ton compte Mobile Money';

  @override
  String get courierPaidOnYourWallet =>
      'Payée par la pharmacie sur ton compte Mobile Money.';

  @override
  String courierPaidRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count courses payées',
      one: '1 course payée',
      zero: 'aucune course payée',
    );
    return '$_temp0';
  }

  @override
  String courierPayByCashPay(String amount) {
    return 'Payer $amount';
  }

  @override
  String get courierPending => 'En attente';

  @override
  String courierPeopleWaiting(String city) {
    return 'personnes attendent Honam à $city, coursiers et patients';
  }

  @override
  String courierPerRide(String amount) {
    return '$amount par course';
  }

  @override
  String get courierPharmacyWrote => 'Ce qu’a écrit la pharmacie';

  @override
  String courierPickedUpAt(String when) {
    return 'Colis retiré $when';
  }

  @override
  String courierPickupAt(String pharmacy) {
    return 'Retrait : $pharmacy';
  }

  @override
  String courierPlusRides(int count) {
    return '+$count courses';
  }

  @override
  String courierPositionShared(String name) {
    return 'Ta position est partagée avec $name et la pharmacie jusqu’à la remise.';
  }

  @override
  String get courierProblem => 'Un problème ?';

  @override
  String get courierProblemDuringRide => 'Un problème pendant la course ?';

  @override
  String get courierProposeToFriend => 'Proposer à un ami';

  @override
  String courierProposedFirst(String pharmacy) {
    return 'Proposée d’abord à toi : $pharmacy t’a invité';
  }

  @override
  String get courierQueenUnlocked => 'Débloqué : aucun défaut le mois dernier';

  @override
  String courierQuestionOf(int index, int total) {
    return 'Question $index sur $total';
  }

  @override
  String get courierQuiz1 =>
      'Le patient veut te payer la course en espèces. Que fais-tu ?';

  @override
  String get courierQuiz1Right => 'Je refuse : la pharmacie me paie';

  @override
  String get courierQuiz1Wrong => 'J’accepte, c’est plus simple';

  @override
  String get courierQuiz2 =>
      'Le patient te demande d’ouvrir le colis. Que fais-tu ?';

  @override
  String get courierQuiz2Right =>
      'Le colis reste fermé : il l’ouvre après la remise';

  @override
  String get courierQuiz2Wrong => 'Je l’ouvre devant lui';

  @override
  String get courierQuiz3 =>
      'Le patient ne retrouve pas son code. Que fais-tu ?';

  @override
  String get courierQuiz3Right =>
      'Je ne remets rien sans le code : il le retrouve dans son application';

  @override
  String get courierQuiz3Wrong => 'Je remets le colis quand même';

  @override
  String get courierQuizPassed => 'Quiz réussi : tu connais les règles d’or.';

  @override
  String get courierQuizRetry =>
      'Ce n’est pas la bonne réponse : relis les règles et réessaie.';

  @override
  String get courierRecommended => 'Recommandé';

  @override
  String get courierReminder =>
      'Rappel : le colis reste fermé, tu n’encaisses rien du patient, et c’est le patient qui te donne le code de remise.';

  @override
  String get courierRequestReview => 'Demander un réexamen';

  @override
  String get courierResendCode => 'Renvoyer le code';

  @override
  String courierRetake(String item) {
    return 'Reprendre : $item';
  }

  @override
  String get courierReturnParcel => 'Rapporter le colis à la pharmacie';

  @override
  String get courierReviewNotice =>
      'Tu peux demander un réexamen au support. Pendant ce temps, tes discussions, Kory et tes commandes Honam restent accessibles.';

  @override
  String get courierReviewRequested => 'Réexamen demandé';

  @override
  String get courierRides => 'Courses';

  @override
  String courierRidesAndDefaults(int rides, int defaults) {
    return '$rides courses livrées · $defaults défaut(s)';
  }

  @override
  String courierRidesLeftOf(int left, int total) {
    return '$left courses restantes sur $total';
  }

  @override
  String courierRidesPerMonth(int count) {
    return '$count courses par mois';
  }

  @override
  String get courierRule1 => 'Le colis reste fermé';

  @override
  String get courierRule1Body => 'Tu ne vois ni l’ordonnance ni les produits.';

  @override
  String get courierRule2 => 'Tu n’encaisses rien du patient';

  @override
  String get courierRule2Body =>
      'La pharmacie te paie la course sur ton compte Mobile Money.';

  @override
  String get courierRule3 => 'Le code vient du patient';

  @override
  String get courierRule3Body =>
      'Il s’affiche dans son application, à la remise.';

  @override
  String get courierRule4 => '3 défauts, compte suspendu';

  @override
  String get courierRule4Body => 'Avec un recours possible auprès du support.';

  @override
  String get courierRulesAccepted => 'Règles d’or acceptées';

  @override
  String get courierSat => 'Sam.';

  @override
  String get courierSeeAllPacks => 'Voir tous les packs';

  @override
  String get courierSeeDefault => 'Voir le défaut';

  @override
  String get courierSelfieDone => 'Selfie pris';

  @override
  String get courierSendCode => 'Recevoir le code par SMS';

  @override
  String get courierSendInvite => 'Envoyer l’invitation';

  @override
  String get courierSentBody =>
      'Le support vérifie ton identité sous 48 h. Tu reçois une notification dès que ton mode coursier est activé.';

  @override
  String get courierSentStep1 => 'Inscription envoyée';

  @override
  String get courierSentStep2 => 'Vérification de l’identité';

  @override
  String get courierSentStep3 => 'Mode coursier activé';

  @override
  String get courierSentStep3Body => 'Tu passes « Disponible » quand tu veux';

  @override
  String get courierShareLink => 'Partager mon lien';

  @override
  String courierShoot(String side) {
    return 'Photographier $side';
  }

  @override
  String courierShotDone(String side) {
    return '$side · pris';
  }

  @override
  String get courierShowOrShare => 'À montrer, ou à partager en lien';

  @override
  String get courierSkip => 'Passer';

  @override
  String get courierSlots => 'Créneaux';

  @override
  String get courierSmsCode => 'Code reçu par SMS';

  @override
  String get courierStepBefore => 'Avant de commencer';

  @override
  String get courierStepIdentity => 'Ton identité';

  @override
  String courierStepOf(int step, int total) {
    return 'Rejoindre Win Pokou · étape $step sur $total';
  }

  @override
  String get courierStepRules => 'Les règles d’or';

  @override
  String get courierStepSent => 'Candidature envoyée';

  @override
  String get courierStepWallet => 'Où recevoir tes gains';

  @override
  String get courierStepZones => 'Tes zones et tes créneaux';

  @override
  String get courierSun => 'Dim.';

  @override
  String courierSuspendedLead(int count) {
    return 'Tu as reçu $count défauts confirmés. Tu ne reçois plus de courses.';
  }

  @override
  String get courierSuspendedTitle => 'Compte coursier suspendu';

  @override
  String get courierSuspensionScope =>
      'La suspension ne touche que le mode coursier, pas ton compte Pokou.';

  @override
  String courierSwitchTo(String pack, String amount) {
    return 'Passer à $pack · $amount';
  }

  @override
  String get courierTakeSelfie => 'Prendre un selfie';

  @override
  String get courierThePatient => 'le patient';

  @override
  String get courierThenWinPokou => 'Ensuite, l’adhésion Win Pokou';

  @override
  String get courierThenWinPokouCaption => 'Plus un pack de courses, au choix';

  @override
  String get courierThirdDefault =>
      'Au 3e défaut confirmé, ton compte coursier est suspendu.';

  @override
  String get courierThisMonth => 'Ce mois-ci avec Pokou';

  @override
  String get courierThu => 'Jeu.';

  @override
  String get courierToComplete => 'Candidature à compléter';

  @override
  String get courierToPay => 'À payer';

  @override
  String get courierToRedo => 'À reprendre';

  @override
  String get courierTooYoung =>
      'Le mode coursier n’est pas accessible avant 18 ans.';

  @override
  String get courierTransportBikeTitle => 'Vélo';

  @override
  String get courierTransportMotoTitle => 'Moto';

  @override
  String get courierTransportNote =>
      'Les courses proposées tiennent compte de ton moyen de transport. Le mode coursier n’est pas accessible avant 18 ans.';

  @override
  String get courierTransportWalkTitle => 'À pied';

  @override
  String get courierTrial => 'Essai';

  @override
  String get courierTrialCaption => 'Dès la validation, sur un mois';

  @override
  String get courierTrialEndTitle => 'Ton essai est terminé';

  @override
  String courierTrialLeft(int left, int total) {
    return 'Essai : $left courses restantes sur $total';
  }

  @override
  String courierTrialLeftAfter(int count) {
    return 'Il te restera $count courses d’essai.';
  }

  @override
  String courierTrialOffered(int count) {
    return '$count courses d’essai offertes';
  }

  @override
  String get courierTrialOfferedBody =>
      'Sans adhésion ni pack, sur un mois. Tes premières courses portent sur des commandes de moins de 15 000 FCFA.';

  @override
  String courierTrialRides(int count) {
    return '$count courses offertes';
  }

  @override
  String courierTrialWaiting(int count) {
    return 'Dès l’activation, $count courses d’essai t’attendent, sans adhésion ni pack.';
  }

  @override
  String courierTtc(String amount) {
    return '$amount TTC';
  }

  @override
  String get courierTue => 'Mar.';

  @override
  String get courierUnavailable => 'Indisponible';

  @override
  String get courierUnavailableBody =>
      'Tu ne reçois pas de courses. Passe « Disponible » quand tu veux livrer.';

  @override
  String get courierUnderstood => 'J’ai compris';

  @override
  String courierUntil(String when) {
    return 'jusqu’au $when';
  }

  @override
  String courierUpToKm(String km) {
    return 'jusqu’à $km km';
  }

  @override
  String get courierValidateHandover => 'Valider la remise';

  @override
  String get courierWaitingOnSite => 'Attente sur place';

  @override
  String get courierWaitlistHelps =>
      'Ces inscriptions aident Pokou à choisir les prochaines villes.';

  @override
  String get courierWaitlistJoined => 'Tu seras prévenu';

  @override
  String get courierWallet => 'Compte Mobile Money';

  @override
  String courierWalletLabel(String wallet) {
    return 'Compte Mobile Money $wallet';
  }

  @override
  String get courierWalletNotice =>
      'Les pharmacies te paient directement sur ce compte Mobile Money après chaque livraison. Pokou ne touche jamais cet argent.';

  @override
  String get courierWalletNumber => 'Numéro du compte Mobile Money';

  @override
  String get courierWalletVerified => 'Numéro vérifié par SMS.';

  @override
  String get courierWed => 'Mer.';

  @override
  String courierWelcomeBody(String name) {
    return 'Ton identité est vérifiée, $name. Ton mode coursier est activé.';
  }

  @override
  String get courierWelcomeTitle => 'Bienvenue chez les coursiers';

  @override
  String get courierWhatItCosts => 'Ce que ça coûte';

  @override
  String get courierWhenAvailable => 'Quand es-tu souvent disponible ?';

  @override
  String courierWriteToPatient(String name) {
    return 'Écrire à $name';
  }

  @override
  String get courierYouEarn => 'Tu gagnes';

  @override
  String get courierYouNeed => 'Il faut';

  @override
  String get courierYourCode => 'Ton code';

  @override
  String courierYourCodeIs(String code) {
    return 'Ton code : $code';
  }

  @override
  String get courierYourMessage => 'Ton message, modifiable';

  @override
  String get courierYourReferrals => 'Tes filleuls';

  @override
  String get courierZones => 'Zones';

  @override
  String get courierZonesAndSlots => 'Zones et créneaux';

  @override
  String get courierZonesNotice =>
      'Ces choix servent à te proposer des courses. Tu restes libre : seul le bouton « Disponible » compte.';

  @override
  String get courierZonesTitle => 'Quartiers où tu livres';

  @override
  String get courierRideReleased =>
      'La course est rendue à la pharmacie, qui la réattribue. Ce n’est pas un défaut.';

  @override
  String get courierParcelReturned =>
      'Colis à rapporter fermé à la pharmacie. Ce n’est pas un défaut.';

  @override
  String get courierBecomeHonam => 'Rejoindre Win Pokou';

  @override
  String get courierOfferSubtitle => 'Payé à chaque course, près de chez toi';

  @override
  String get courierLaunchShort => 'Lancement · adhésion offerte';

  @override
  String courierTrialRidesLeftShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count courses d’essai restantes',
      one: '1 course d’essai restante',
    );
    return '$_temp0';
  }

  @override
  String get courierBannerTitle => 'Gagne dès 1 000 FCFA par course';

  @override
  String get courierDiscover => 'Découvrir';

  @override
  String courierAfterDelivery(String who) {
    return 'Livrée par $who. Toi aussi, tu peux livrer pour Honam quand tu veux.';
  }

  @override
  String get courierLearnMore => 'En savoir plus';

  @override
  String get courierDontPropose => 'Ne plus me proposer';

  @override
  String courierByAt(String name, String when) {
    return '$name $when';
  }

  @override
  String get forwardTitle => 'Transférer à…';

  @override
  String get forwardLimit => 'Jusqu\'à 5 discussions';

  @override
  String get forwardSearch => 'Rechercher';

  @override
  String get forwardRecent => 'Récentes';

  @override
  String get forwardContacts => 'Contacts';

  @override
  String get forwardGroup => 'Groupe';

  @override
  String get forwardNote =>
      'Le message porte la mention « Transféré ». Envoyé plus de 5 fois, il devient « Transféré plusieurs fois ».';

  @override
  String forwardSendTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer à $count discussions',
      one: 'Envoyer à 1 discussion',
      zero: 'Choisis jusqu\'à 5 discussions',
    );
    return '$_temp0';
  }

  @override
  String get forwardMaxReached => '5 discussions au maximum.';

  @override
  String forwardDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Transféré à $count discussions.',
      one: 'Transféré à 1 discussion.',
    );
    return '$_temp0';
  }

  @override
  String forwardPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Transfert impossible vers $count discussions.',
      one: 'Transfert impossible vers 1 discussion.',
    );
    return '$_temp0';
  }

  @override
  String get forwardedLabel => 'Transféré';

  @override
  String get forwardedManyLabel => 'Transféré plusieurs fois';

  @override
  String get contactAvailable => 'Disponible';

  @override
  String reportTitle(String name) {
    return 'Signaler $name';
  }

  @override
  String get reportGroup => 'Signaler le groupe';

  @override
  String get reportReasonScam => 'Arnaque ou demande d\'argent';

  @override
  String get reportReasonImpersonation => 'Se fait passer pour quelqu\'un';

  @override
  String get reportReasonSpam => 'Spam ou publicité';

  @override
  String get reportReasonShocking => 'Contenu choquant';

  @override
  String get reportReasonOther => 'Autre';

  @override
  String get reportNote =>
      'Ton signalement part au support de Pokou avec le motif choisi. Les messages ne sont joints que si tu coches la case ci-dessous.';

  @override
  String get reportAttachConsent =>
      'Joindre les 5 derniers messages de cette discussion pour aider le support à vérifier (ils seront déchiffrés sur ton téléphone et transmis au support de façon chiffrée)';

  @override
  String get reportAlsoBlock => 'Bloquer aussi ce numéro';

  @override
  String get reportSend => 'Envoyer le signalement';

  @override
  String get reportSent => 'Signalement envoyé. Merci.';

  @override
  String get reportSentBlocked => 'Signalement envoyé, numéro bloqué.';

  @override
  String get reportFailed => 'Signalement non envoyé — vérifie ta connexion.';

  @override
  String get blockedTitle => 'Contacts bloqués';

  @override
  String blockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
      zero: 'Aucune personne',
    );
    return '$_temp0';
  }

  @override
  String get blockedEmpty => 'Tu n\'as bloqué personne.';

  @override
  String get blockedInfo =>
      'Une personne bloquée ne peut ni t\'appeler ni t\'écrire. Elle ne voit plus ta photo, ton « Vu à » ni tes statuts. Elle n\'est pas prévenue.';

  @override
  String get blockedGroupsNote =>
      'Le blocage vaut aussi dans les groupes en commun : tu ne reçois plus ses appels de groupe.';

  @override
  String get blockedAdd => 'Bloquer un contact';

  @override
  String get blockedUnblock => 'Débloquer';

  @override
  String blockedUnblocked(String name) {
    return '$name est débloqué.';
  }

  @override
  String blockedOn(String date) {
    return 'Bloqué le $date';
  }

  @override
  String blockedOnAfterReport(String date) {
    return 'Bloqué le $date · après un signalement';
  }

  @override
  String get unknownSenderTitle => 'Ce numéro n\'est pas dans tes contacts';

  @override
  String get unknownSenderBody =>
      'Le nom affiché est choisi par l\'expéditeur : il n\'est pas vérifié. Pokou ne te demandera jamais ton code secret ni de l\'argent.';

  @override
  String get unknownSenderSubtitle => 'Pas dans tes contacts';

  @override
  String get unknownSenderBlock => 'Bloquer';

  @override
  String get unknownSenderReport => 'Signaler';

  @override
  String get unknownSenderAdd => 'Ajouter';

  @override
  String get secretCodeAlertTitle => 'Ce message demande un code secret.';

  @override
  String get secretCodeAlertBody => 'Ne le donne jamais, même à un agent.';

  @override
  String convEditWindow(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Pendant $minutes minutes après l\'envoi',
      one: 'Pendant 1 minute après l\'envoi',
    );
    return '$_temp0';
  }

  @override
  String get messageInfoTitle => 'Infos du message';

  @override
  String messageInfoSentAt(String time) {
    return 'Envoyé $time';
  }

  @override
  String messageInfoDeliveredAt(String time) {
    return 'Distribué $time';
  }

  @override
  String messageInfoReadAt(String time) {
    return 'Lu $time';
  }

  @override
  String get messageInfoSentOnly => 'Envoyé';

  @override
  String attachTo(String name) {
    return 'Joindre à $name';
  }

  @override
  String get attachGallery => 'Galerie';

  @override
  String get attachCamera => 'Caméra';

  @override
  String get attachPoll => 'Sondage';

  @override
  String get attachKory => 'Cagnotte Kory';

  @override
  String get attachKoryGroupsOnly =>
      'La cagnotte se crée seulement dans un groupe.';

  @override
  String get chatsMenuDirectChat => 'Discussion à deux';

  @override
  String get chatsMenuGroupChat => 'Groupe';

  @override
  String get chatsPinHint => 'Trois discussions épinglées au maximum';

  @override
  String get chatsAddFavorite => 'Ajouter aux favoris';

  @override
  String get chatsRemoveFavorite => 'Retirer des favoris';

  @override
  String get chatsFavoriteHint => 'Retrouve-la dans le filtre « Favoris »';

  @override
  String get chatsArchiveHint => 'Elle quitte la liste sans être supprimée';

  @override
  String get archivedScreenTitle => 'Archivées';

  @override
  String archivedScreenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count discussions',
      one: '1 discussion',
      zero: 'Aucune discussion',
    );
    return '$_temp0';
  }

  @override
  String get archivedScreenNote =>
      'Une discussion archivée reste ici quand un message arrive. Son contenu et le mode preuve ne changent pas.';

  @override
  String get archivedScreenHelpTitle => 'Appui long sur une discussion';

  @override
  String get archivedScreenUnarchive => 'Désarchiver';

  @override
  String get archivedScreenAddFavorite => 'Ajouter aux favoris';

  @override
  String get archivedScreenEmpty => 'Aucune discussion archivée.';

  @override
  String get callGroupTitle => 'Appel de groupe';

  @override
  String callParticipants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '1 participant',
    );
    return '$_temp0';
  }

  @override
  String callSpeaking(String name) {
    return '$name parle';
  }

  @override
  String get callPoorNetwork => 'Réseau faible. L\'appel continue.';

  @override
  String callPoorNetworkVideoPaused(String name) {
    return 'Réseau faible. La vidéo de $name est en pause, l\'appel continue en audio.';
  }

  @override
  String get callMinimize => 'Réduire';

  @override
  String get callFlipShort => 'Retourner';

  @override
  String get callVideoShort => 'Vidéo';

  @override
  String get callQuit => 'Quitter';

  @override
  String get callHangUpShort => 'Raccrocher';

  @override
  String get callIncomingAudioTitle => 'Appel audio entrant';

  @override
  String get callIncomingVideoTitle => 'Appel vidéo entrant';

  @override
  String get callIncomingPokouAudio => 'Pokou · appel audio';

  @override
  String get callIncomingPokouVideo => 'Pokou · appel vidéo';

  @override
  String get callReplyWithMessage => 'Répondre par message';

  @override
  String get callReplyCallBack => 'Je te rappelle';

  @override
  String get callReplyCantTalk => 'Je ne peux pas parler';

  @override
  String get callReplyWriteMe => 'Écris-moi';

  @override
  String get callReplyFailed => 'Message non envoyé — l\'appel a été refusé.';

  @override
  String get callDecline => 'Refuser';

  @override
  String get callAccept => 'Accepter';

  @override
  String get callsSearchHint => 'Rechercher un nom';

  @override
  String get callsIncoming => 'Entrant';

  @override
  String get callsOutgoing => 'Sortant';

  @override
  String get callsGroupAudio => 'Audio de groupe';

  @override
  String get callsGroupVideo => 'Vidéo de groupe';

  @override
  String callsPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
    );
    return '$_temp0';
  }

  @override
  String callsDurationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String callsDurationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String callsDurationMinSec(int minutes, String seconds) {
    return '$minutes min $seconds';
  }

  @override
  String get offlineMessagesWillSend =>
      'Pas de connexion. Tes messages partiront dès le retour du réseau.';

  @override
  String get groupInfoTitle => 'Infos du groupe';

  @override
  String groupInfoSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Groupe · $count membres',
      one: 'Groupe · 1 membre',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAudio => 'Audio';

  @override
  String get groupInfoVideo => 'Vidéo';

  @override
  String get groupInfoAdd => 'Ajouter';

  @override
  String get groupInfoProofOn => 'Mode preuve : activé';

  @override
  String get groupInfoProofOff => 'Mode preuve : désactivé';

  @override
  String get groupInfoProofHint =>
      'Tout membre titulaire du badge peut l\'activer';

  @override
  String get groupInfoProofEnable => 'Activer';

  @override
  String get groupInfoProofDisable => 'Désactiver';

  @override
  String get groupInfoInviteHint =>
      'Révocable à tout moment, réservé aux administrateurs';

  @override
  String groupInfoMessage(String name) {
    return 'Écrire à $name';
  }

  @override
  String get groupSettingsMembers => 'Membres';

  @override
  String get groupSettingsAdmins => 'Administrateurs';

  @override
  String get groupSettingsMe => 'toi';

  @override
  String get groupSettingsProof => 'Mode preuve';

  @override
  String get groupSettingsProofOn => 'Activé';

  @override
  String get groupSettingsProofOff => 'Désactivé';

  @override
  String groupKoryOngoing(String title) {
    return 'Cagnotte en cours · $title';
  }

  @override
  String groupKoryProgress(String collected, String goal) {
    return '$collected sur $goal FCFA';
  }

  @override
  String groupKoryCollected(String collected) {
    return '$collected FCFA confirmés';
  }

  @override
  String groupKoryCloses(String date) {
    return 'clôture le $date';
  }

  @override
  String get contactNotifications => 'Notifications';

  @override
  String get contactNotificationsOn => 'Activées';

  @override
  String get contactNotificationsMuted => 'En sourdine';

  @override
  String get contactInfoTitle => 'Infos du contact';

  @override
  String get composerWriteHint => 'Écrire un message…';

  @override
  String newChatOnPokouCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts sur Pokou',
      one: '1 contact sur Pokou',
      zero: 'Aucun contact sur Pokou',
    );
    return '$_temp0';
  }

  @override
  String get newChatNewGroupHint => 'Réunis tes proches dans une discussion';

  @override
  String get newChatInviteRow => 'Inviter sur Pokou';

  @override
  String get newChatInviteRowHint => 'Partager un lien d\'invitation';

  @override
  String get newChatOnPokouSection => 'Contacts sur Pokou';

  @override
  String get mentionPickerTitle => 'Mentionner';

  @override
  String statusReplyCardTitle(String name) {
    return '$name · Statut';
  }

  @override
  String get statusReplyCardMine => 'Ton statut';

  @override
  String get statusReplyUnavailable => 'Ce statut a expiré ou a été supprimé.';

  @override
  String statusReplyNotice(String name) {
    return 'Ta réponse au statut de $name est arrivée ici, en privé. Les autres contacts ne la voient pas.';
  }

  @override
  String get proofEditNote =>
      'Le mode preuve est actif. La version d\'origine de ton message restera visible pour vous deux, avec l\'heure de la modification.';

  @override
  String get pollKindSingle => 'Sondage · un seul choix';

  @override
  String get pollKindMultiple => 'Sondage · plusieurs choix';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes',
      one: '1 vote',
      zero: 'Aucun vote',
    );
    return '$_temp0';
  }

  @override
  String get pollSeeVotes => 'Voir les votes';

  @override
  String get pollVoterUnknown => 'Un membre';

  @override
  String get searchScopeAll => 'Tout';

  @override
  String get searchScopeChats => 'Discussions';

  @override
  String get searchScopeMessages => 'Messages';

  @override
  String get searchScopePhotos => 'Photos';

  @override
  String get searchScopeLinks => 'Liens';

  @override
  String get searchChatsSection => 'Discussions';

  @override
  String searchMessagesSection(int count) {
    return 'Messages · $count';
  }

  @override
  String searchPhotosSection(int count) {
    return 'Photos · $count';
  }

  @override
  String searchLinksSection(int count) {
    return 'Liens · $count';
  }

  @override
  String searchLastMessage(String text) {
    return 'Dernier message : $text';
  }

  @override
  String get viewerReply => 'Répondre';

  @override
  String get viewerForward => 'Transférer';

  @override
  String get viewerSave => 'Enregistrer';

  @override
  String get viewerReact => 'Réagir';

  @override
  String viewerSubtitle(String place, String when) {
    return '$place · $when';
  }

  @override
  String composerSendTo(String name) {
    return 'Envoyer à $name';
  }

  @override
  String get composerCompressedNote =>
      'Photos compressées pour économiser tes données.';

  @override
  String groupMembersChosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres choisis',
      one: '1 membre choisi',
      zero: 'Aucun membre choisi',
    );
    return '$_temp0';
  }

  @override
  String groupMembersSection(int count) {
    return 'Membres · $count';
  }

  @override
  String get groupNewAdminsOnly =>
      'Seuls les administrateurs modifient le groupe';

  @override
  String get groupNewAdminsOnlyHint => 'Nom, photo et description';

  @override
  String get groupNewInviteHint => 'Révocable à tout moment';

  @override
  String get groupNewFootnote =>
      'Tu gères le groupe et peux nommer d\'autres administrateurs. Chaque membre est prévenu de son ajout.';

  @override
  String get groupNewCreate => 'Créer le groupe';

  @override
  String get groupNoPokouContacts =>
      'Aucun de tes contacts n\'est encore sur Pokou. Invite-les pour créer un groupe.';

  @override
  String get groupCreateSettingsFailed =>
      'Groupe créé. La photo ou un réglage n\'a pas pu être appliqué : réessaie depuis Infos du groupe.';

  @override
  String get newChatNotOnPokou => 'Pas encore sur Pokou';

  @override
  String reportGroupNamed(String name) {
    return 'Signaler $name';
  }

  @override
  String get groupLeaveLot1Note =>
      'En quittant le groupe, tes messages restent chez les autres membres. Les administrateurs sont prévenus.';

  @override
  String get offiChatPatientSubtitle => 'Patiente · discussion de la commande';

  @override
  String offiChatPatientNotice(String patient) {
    return 'Discussion entre la pharmacie et $patient. Le coursier ne la voit pas. Les numéros restent masqués.';
  }

  @override
  String offiChatWithPatient(String patient) {
    return 'Écrire à $patient';
  }

  @override
  String offiPatientWriteToCourier(String courier) {
    return 'Écrire à $courier';
  }

  @override
  String get assimeFilters => 'Filtres';

  @override
  String assimeFiltersCount(int count) {
    return 'Filtres · $count';
  }

  @override
  String get assimeFiltersClear => 'Effacer';

  @override
  String get assimeFilterCategory => 'Catégorie';

  @override
  String get assimeFilterPrice => 'Prix';

  @override
  String get assimeFilterMin => 'Minimum';

  @override
  String get assimeFilterMax => 'Maximum';

  @override
  String get assimeFilterCondition => 'État';

  @override
  String get assimeConditionNew => 'Neuf';

  @override
  String get assimeConditionVeryGood => 'Très bon état';

  @override
  String get assimeConditionGood => 'Bon état';

  @override
  String get assimeConditionToRepair => 'À réparer';

  @override
  String get assimeFilterPublished => 'Publiée';

  @override
  String get assimeFilterPublishedAny => 'Peu importe';

  @override
  String assimeFilterPublishedDays(int days) {
    return 'Moins de $days jours';
  }

  @override
  String get assimeFilterCertified => 'Vendeurs certifiés seulement';

  @override
  String get assimeFilterCertifiedSub => 'Badge Pokou certifié ou Pro';

  @override
  String get assimeFilterApply => 'Voir les annonces';

  @override
  String assimeResultsCount(int count) {
    return '$count annonces';
  }

  @override
  String get assimeSortRecent => 'Plus récentes';

  @override
  String get assimeSortPriceAsc => 'Prix croissant';

  @override
  String get assimeSortPriceDesc => 'Prix décroissant';

  @override
  String get assimeReportListing => 'Signaler l’annonce';

  @override
  String get assimeReportScam => 'Arnaque ou paiement demandé d’avance';

  @override
  String get assimeReportForbidden => 'Produit interdit';

  @override
  String get assimeReportForbiddenSub => 'Médicament, arme, animal protégé…';

  @override
  String get assimeReportCounterfeit => 'Contrefaçon';

  @override
  String get assimeReportMisleading => 'Annonce trompeuse ou déjà vendue';

  @override
  String get assimeReportOther => 'Autre';

  @override
  String get assimeReportNote =>
      'Le vendeur n’est pas prévenu de ton signalement. Une annonce signalée plusieurs fois est masquée en attendant la revue.';

  @override
  String get assimeReportSend => 'Envoyer le signalement';

  @override
  String get assimeReportSent =>
      'Merci, ton signalement est transmis à l’équipe Pokou.';

  @override
  String get assimeShareTitle => 'Partager l’annonce';

  @override
  String get assimeShareChat => 'Une discussion';

  @override
  String get assimeShareCopy => 'Copier le lien';

  @override
  String get assimeShareOther => 'Autres applis';

  @override
  String get assimeShareCopied => 'Copié';

  @override
  String assimeShareSent(String name) {
    return 'Annonce envoyée à $name';
  }

  @override
  String get assimeShareNote =>
      'Hors de Pokou, le lien ouvre un aperçu limité : photo, titre, prix et quartier. Pour écrire au vendeur, il faut Pokou.';

  @override
  String assimeShareText(String name, String price, String link) {
    return '$name · $price sur Assimé, les petites annonces de Pokou : $link';
  }

  @override
  String get assimeShareNoContact => 'Aucun contact sur Pokou pour l’instant.';

  @override
  String get assimePreviewTitle => 'Aperçu';

  @override
  String assimePublishStep(int step) {
    return 'Publier une annonce · étape $step sur 3';
  }

  @override
  String get assimePreviewWhat => 'Ce que verront les acheteurs.';

  @override
  String get assimePreviewExpiry =>
      'En ligne 30 jours, puis l’annonce expire ; tu peux la renouveler.';

  @override
  String get assimePreviewPledge =>
      'Mon annonce ne contient ni médicament, ni arme, ni contrefaçon, ni animal protégé.';

  @override
  String get assimePreviewBoost => 'Mettre en avant';

  @override
  String get assimePreviewBoostSub =>
      'Dès 600 FCFA pour 3 jours, en tête des résultats. Tu choisis après la publication.';

  @override
  String get assimePublishListing => 'Publier l’annonce';

  @override
  String get assimeSeePreview => 'Voir l’aperçu';

  @override
  String get assimeNegotiable => 'Prix à débattre';

  @override
  String get assimeNegotiableSub => 'Le prix s’affiche avec « à débattre »';

  @override
  String get assimeNegotiableTag => 'à débattre';

  @override
  String get assimeForbiddenTitle =>
      'Les médicaments ne se vendent pas sur Assimé';

  @override
  String get assimeForbiddenBody =>
      'Pour un médicament, passe par Honam : une pharmacie te fait un devis et un coursier te le livre.';

  @override
  String get assimeGoHonam => 'Aller sur Honam';

  @override
  String get assimeAlsoForbidden => 'Aussi interdits sur Assimé';

  @override
  String get assimeForbiddenWeapons => 'Armes et munitions';

  @override
  String get assimeForbiddenCounterfeit => 'Contrefaçons';

  @override
  String get assimeForbiddenAnimals => 'Animaux protégés';

  @override
  String get assimeChangeItem => 'Changer d’article';

  @override
  String assimeReviewsTitle(String name) {
    return 'Avis sur $name';
  }

  @override
  String assimeReviewsCount(int count) {
    return '$count ventes notées';
  }

  @override
  String assimeReviewReplyFrom(String name) {
    return 'Réponse de $name : ';
  }

  @override
  String get assimeReportReview => 'Signaler un avis';

  @override
  String get assimeReviewReported => 'Avis signalé à l’équipe Pokou.';

  @override
  String get assimeSeeReviews => 'Voir les avis';

  @override
  String get assimeNoReviews =>
      'Pas encore d’avis. Seul l’acheteur d’une vente confirmée par le vendeur peut noter.';

  @override
  String get assimeReplyAction => 'Répondre';

  @override
  String get assimeReplyHint => 'Ta réponse, visible de tous';

  @override
  String get assimeContactSeller => 'Contacter le vendeur';

  @override
  String get assimeNoPaymentNotice =>
      'Pokou n’encaisse aucun paiement sur Assimé. Vois l’article avant de payer, dans un lieu public.';

  @override
  String assimeSellerListings(int count) {
    return '$count annonces';
  }

  @override
  String assimeRateInvite(String seller, String price) {
    return '$seller a indiqué que tu as acheté cet article pour $price.';
  }

  @override
  String get assimeMyListings => 'Mes annonces';

  @override
  String assimeMyListingsSub(String name, int count) {
    return '$name · $count annonces';
  }

  @override
  String assimeTabOnline(int count) {
    return 'En ligne · $count';
  }

  @override
  String assimeTabSold(int count) {
    return 'Vendues · $count';
  }

  @override
  String assimeTabExpired(int count) {
    return 'Expirées · $count';
  }

  @override
  String assimeBadgeSponsored(int days) {
    return 'Sponsorisée · $days j';
  }

  @override
  String assimeBadgeExpiresIn(int days) {
    return 'Expire dans $days jours';
  }

  @override
  String get assimeBadgeOnline => 'En ligne';

  @override
  String get assimeBadgeExpired => 'Expirée';

  @override
  String get assimeBadgeSold => 'Vendue';

  @override
  String assimeStatsLine(int views, int favorites, int messages) {
    return '$views vues · $favorites favoris · $messages messages';
  }

  @override
  String get assimeMarkSold => 'Marquer vendue';

  @override
  String get assimeRenew => 'Renouveler';

  @override
  String get assimeRenewed => 'Annonce renouvelée pour 30 jours.';

  @override
  String get assimePromote => 'Mettre en avant';

  @override
  String get assimeStatsPrivate =>
      'Les vues et les favoris ne sont visibles que de toi.';

  @override
  String get assimePublishCta => 'Publier une annonce';

  @override
  String get assimeNoneInTab => 'Rien ici pour l’instant.';

  @override
  String get assimeDeleteTitle => 'Supprimer l’annonce ?';

  @override
  String get assimeDeleteNotSelling => 'Je ne la vends plus';

  @override
  String get assimeDeleteSoldPokou => 'Vendue sur Pokou';

  @override
  String get assimeDeleteSoldPokouSub =>
      'Choisis l’acheteur pour qu’il puisse noter';

  @override
  String get assimeDeleteSoldElsewhere => 'Vendue ailleurs';

  @override
  String get assimeDeleteNote =>
      'Les discussions liées restent dans tes Discussions. Cette action est définitive.';

  @override
  String get assimeDeleteAction => 'Supprimer l’annonce';

  @override
  String get assimeEditTitle => 'Modifier l’annonce';

  @override
  String get assimeSaveChanges => 'Enregistrer les modifications';

  @override
  String get assimeTitleLabel => 'Titre';

  @override
  String get assimeAreaLabel => 'Ville et quartier';

  @override
  String get assimeSavedSearches => 'Recherches enregistrées';

  @override
  String get assimeFavoriteListings => 'Annonces favorites';

  @override
  String assimeAlertFound(int count) {
    return '$count annonces trouvées';
  }

  @override
  String get assimeAlertPaused => 'Alerte coupée';

  @override
  String get assimeWhyPrivacy =>
      'Pokou ne lit jamais tes messages ni tes statuts pour choisir les annonces. Au plus un statut sponsorisé tous les 5 statuts.';

  @override
  String get assimeHideListing => 'Masquer cette annonce';

  @override
  String get assimeHideSeller => 'Ne plus voir les annonces de ce vendeur';

  @override
  String get assimeHidden => 'Annonce masquée.';

  @override
  String get assimeSellerHidden =>
      'Tu ne verras plus les annonces de ce vendeur.';

  @override
  String get assimeProfileTitle => 'Profil';

  @override
  String assimePrivateSince(String date) {
    return 'Particulier · sur Pokou depuis $date';
  }

  @override
  String assimeProSince(String date) {
    return 'Vendeur Pro · sur Pokou depuis $date';
  }

  @override
  String assimeRatedSales(int count) {
    return '$count ventes notées';
  }

  @override
  String get assimeMessage => 'Message';

  @override
  String get assimeReport => 'Signaler';

  @override
  String assimeListingsOf(String name, int count) {
    return 'Annonces de $name · $count';
  }

  @override
  String get assimeBadgeNote =>
      'Le badge montre un nom vérifié par Pokou certifié. Un particulier n’a pas de badge Pro.';

  @override
  String get assimeBoostRunning => 'Mise en avant en cours';

  @override
  String get assimeBoostEnded => 'Mise en avant terminée';

  @override
  String assimeBoostSub(String name, int days) {
    return '$name · $days jours';
  }

  @override
  String assimeBoostDayOf(int day, int total) {
    return 'Jour $day sur $total';
  }

  @override
  String assimeBoostEnds(String date) {
    return 'fin $date';
  }

  @override
  String get assimeViewsResults => 'Vues dans les résultats';

  @override
  String get assimeViewsStatus => 'Vues en statut';

  @override
  String get assimeOpens => '« Voir l’annonce »';

  @override
  String get assimeMessagesReceived => 'Messages reçus';

  @override
  String assimeMessagesBefore(int count) {
    return 'contre $count avant';
  }

  @override
  String get assimeViewsPerDay => 'Vues par jour';

  @override
  String get assimeLegendResults => 'Résultats';

  @override
  String get assimeLegendStatus => 'Statuts';

  @override
  String get assimeBoostNote =>
      'Ces chiffres ne sont visibles que de toi. Pas de renouvellement automatique : tu choisiras à la fin.';

  @override
  String get assimeSeeListing => 'Voir l’annonce';

  @override
  String get assimeBeforeBuying => 'Avant d’acheter';

  @override
  String get assimeTipPublicPlace =>
      'Retrouve le vendeur dans un lieu public, en journée.';

  @override
  String get assimeTipNoAdvance =>
      'Ne paie jamais d’avance : vois l’article d’abord.';

  @override
  String get assimeTipNoCode =>
      'Pokou n’encaisse aucun paiement et ne te demandera jamais ton code secret.';

  @override
  String get assimeNumberHidden => 'Ton numéro n’est pas montré au vendeur.';

  @override
  String get assimeQuickPhotos => 'D’autres photos ?';

  @override
  String get assimeQuickAvailable => 'Toujours disponible ?';

  @override
  String get assimeQuickNegotiable => 'Prix négociable ?';

  @override
  String get assimeSee => 'Voir';

  @override
  String assimePromoteDays(int days) {
    return '$days jours';
  }

  @override
  String get assimePromoteTop =>
      'En tête des résultats de sa catégorie, dans sa ville';

  @override
  String get assimePromoteStatus =>
      'Une place parmi les statuts des acheteurs de sa ville';

  @override
  String get assimePromoteCheaper =>
      'Moins cher par jour · badge payant requis pour les statuts';

  @override
  String get assimePromoteTtc =>
      'Prix TTC. Ton annonce porte la mention « Sponsorisé ». Pas de renouvellement automatique.';

  @override
  String get assimePromoteStart => 'Début';

  @override
  String get assimePromoteStartNow => 'Dès la validation';

  @override
  String get assimePromoteEnd => 'Fin';

  @override
  String get assimePromotePayment => 'Paiement';

  @override
  String get assimePromotePaymentMm => 'Mobile Money';

  @override
  String get assimePromoteModeration =>
      'La place en statut est vérifiée par la modération avant la diffusion. Une catégorie interdite ne peut jamais être mise en avant.';

  @override
  String assimePromotePay(String amount) {
    return 'Payer $amount FCFA';
  }

  @override
  String get assimeAdAssime => 'annonce Assimé';

  @override
  String get assimeWrite => 'Écrire';

  @override
  String get assimeNextHint => 'Passe au statut suivant en touchant à droite.';

  @override
  String get assimeCover => 'Couverture';

  @override
  String get assimeAddPhotoShort => 'Ajouter';

  @override
  String assimePhotosHint(int count) {
    return '$count photos sur 5. La première sert de couverture. D’autres photos pourront être envoyées dans la discussion avec l’acheteur.';
  }

  @override
  String get assimeNumberNeverShown =>
      'Ton numéro n’est jamais affiché : les acheteurs t’écrivent sur Pokou.';

  @override
  String get assimeContinue => 'Continuer';

  @override
  String get assimeStep1Title => 'Photos et catégorie';

  @override
  String get assimeStep2Title => 'Prix, état et lieu';

  @override
  String get assimeToday => 'aujourd’hui';

  @override
  String get assimeYesterday => 'hier';

  @override
  String get assimeNearYou => 'Près de chez toi';

  @override
  String get assimeSoldBadge => 'Vendu';

  @override
  String get courierInviteCardLabel => 'Invitation coursier Honam';

  @override
  String courierInviteCardTitle(String name) {
    return '$name t’invite à livrer pour Honam';
  }

  @override
  String courierInviteCardTitleMine(String name) {
    return 'Tu invites $name à livrer pour Honam';
  }

  @override
  String courierInviteCardCode(String code) {
    return 'code $code';
  }

  @override
  String get courierInviteSeeOffer => 'Voir l’offre';

  @override
  String courierInviteHello(String name) {
    return 'Salut $name !';
  }

  @override
  String get courierInviteHelloAll => 'Salut !';

  @override
  String courierInviteBody(String amount, String code) {
    return 'Je livre pour Honam avec Pokou : $amount par course, près de chez toi, quand tu veux. Rejoins-moi avec mon code $code.';
  }

  @override
  String courierInviteBodyNoPrice(String code) {
    return 'Je livre pour Honam avec Pokou : payé à chaque course, près de chez toi, quand tu veux. Rejoins-moi avec mon code $code.';
  }

  @override
  String courierInviteFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations ne sont pas parties. Réessaie.',
      one: 'Une invitation n’est pas partie. Réessaie.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations envoyées',
      one: 'Invitation envoyée',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSendTo(String name) {
    return 'Envoyer à $name';
  }

  @override
  String courierInviteSendToCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer à $count contacts',
      one: 'Envoyer à 1 contact',
    );
    return '$_temp0';
  }

  @override
  String get courierInviteSearch => 'Rechercher un contact';

  @override
  String get courierInviteOnPokou => 'Sur Pokou';

  @override
  String get courierInviteBySms => 'Pas encore sur Pokou · invitation par SMS';

  @override
  String get courierInviteNoContact =>
      'Aucun contact trouvé. Sans contact coché, ton message part par le partage du téléphone.';

  @override
  String get courierInviteCardAdded =>
      'La carte « Rejoindre Win Pokou » est ajoutée au message.';

  @override
  String courierInviteFriendNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tu reçois $count courses offertes quand ton ami termine sa première livraison. L’invitation part seulement vers les 18 ans et plus, dans une ville où Honam est ouvert.',
      one:
          'Tu reçois 1 course offerte quand ton ami termine sa première livraison. L’invitation part seulement vers les 18 ans et plus, dans une ville où Honam est ouvert.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteCodeApplied(String code) {
    return 'Code $code appliqué';
  }

  @override
  String get courierInviteNeeds =>
      'Il te faut 18 ans ou plus, une pièce d’identité, un smartphone et un compte Mobile Money. Une moto, un vélo, ou tes pieds pour les courses proches.';

  @override
  String get courierInviteTrialCaption =>
      'Dès la validation de ton inscription, sans adhésion ni pack';

  @override
  String get courierInviteSimpleRides => 'Des premières courses simples';

  @override
  String get courierInviteSimpleRidesCaption =>
      'Des commandes de moins de 15 000 FCFA, le temps de prendre tes repères';

  @override
  String courierInviteRecommended(String name) {
    return '$name t’a recommandé';
  }

  @override
  String courierInviteRecommendedCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Il reçoit $count courses offertes quand tu termines ta première livraison',
      one: 'Il reçoit 1 course offerte quand tu termines ta première livraison',
    );
    return '$_temp0';
  }

  @override
  String get officineRegEntryTitle => 'Référencer ma pharmacie';

  @override
  String get officineRegEntrySubtitle =>
      'Recevez les ordonnances des patients proches';

  @override
  String get officineRegEntryPending => 'Dossier en cours de vérification';

  @override
  String get officineRegEntryRejected =>
      'Dossier non retenu : corrigez-le et renvoyez-le';

  @override
  String officineRegStep(int step) {
    return 'Étape $step sur 3';
  }

  @override
  String get officineRegInfoTitle => 'Référencer votre pharmacie';

  @override
  String get officineRegName => 'Nom de la pharmacie';

  @override
  String get officineRegAddress => 'Adresse';

  @override
  String get officineRegLicense => 'N° d’autorisation d’exercice';

  @override
  String get officineRegLicenseHint => 'Tel qu’il figure sur l’arrêté';

  @override
  String get officineRegWallet => 'Compte Mobile Money de réception';

  @override
  String get officineRegWalletHint => 'Numéro mobile money';

  @override
  String get officineRegWalletHelp =>
      'Les patients vous paient sur ce numéro. Il doit être au nom de la pharmacie.';

  @override
  String get officineRegAuthorization => 'Autorisation d’ouverture';

  @override
  String get officineRegAuthorizationHint => 'Photo ou PDF';

  @override
  String get officineRegAuthorizationAdded => 'Ajoutée';

  @override
  String get officineRegMobilePaymentNote =>
      'Honam est réservé aux pharmacies qui acceptent le paiement mobile.';

  @override
  String get officineRegContinue => 'Continuer';

  @override
  String officineRegRejected(String reason) {
    return 'Dossier non retenu : $reason';
  }

  @override
  String get officineRegPlanTitle => 'Choisissez votre formule';

  @override
  String get officineRegPerMonth => 'au mois';

  @override
  String officineRegAmountHt(String amount) {
    return '$amount HT';
  }

  @override
  String officineRegWetriCaption(String ttc, int vat) {
    return '$ttc TTC par mois, TVA de $vat %';
  }

  @override
  String officineRegEpeCaption(String instead, String ttc) {
    return 'au lieu de $instead, soit $ttc TTC par an';
  }

  @override
  String get officineRegBenefitVisible =>
      'Votre pharmacie visible des patients proches';

  @override
  String get officineRegBenefitPrescriptions =>
      'Ordonnances et devis sur téléphone';

  @override
  String get officineRegBenefitCouriers => 'Les coursiers Honam de votre zone';

  @override
  String get officineRegBenefitInvoices => 'Factures pour votre comptabilité';

  @override
  String get officineRegNoPaymentYet =>
      'Aucun paiement avant la vérification de votre pharmacie. Vous payez ensuite sur pokou.app : mobile money ou carte.';

  @override
  String get officineRegSend => 'Envoyer pour vérification';

  @override
  String get officineRegPendingTitle => 'Vérification en cours';

  @override
  String officineRegPendingText(int hours) {
    return 'Le support de Pokou vérifie votre autorisation et votre compte Mobile Money sous $hours h. Vous recevez une notification dès la décision.';
  }

  @override
  String get officineRegStepSent => 'Dossier envoyé';

  @override
  String officineRegToday(String time) {
    return 'Aujourd’hui, $time';
  }

  @override
  String officineRegOn(String date, String time) {
    return 'Le $date à $time';
  }

  @override
  String get officineRegStepReview => 'Vérification par le support';

  @override
  String officineRegDueBy(String date, String time) {
    return 'Au plus tard le $date à $time';
  }

  @override
  String officineRegStepPayment(String plan) {
    return 'Paiement $plan, puis ouverture';
  }

  @override
  String officineRegPaymentAmount(String amount) {
    return '$amount TTC';
  }

  @override
  String get officineRegPrepareNote =>
      'En attendant, préparez votre comptoir : l’affiche QR et la liste de vos livreurs habituels.';

  @override
  String get officineRegDone => 'Terminé';

  @override
  String get officineRegPickPhoto => 'Choisir une photo';

  @override
  String get officineRegPickPdf => 'Choisir un PDF';

  @override
  String get groupPollSendFailed => 'Sondage non envoyé — réessaie.';

  @override
  String groupPollPreview(String question) {
    return '📊 $question';
  }

  @override
  String officineDispatchSubtitle(
    String patient,
    String address,
    String distance,
  ) {
    return 'Commande de $patient · $address · $distance km';
  }

  @override
  String officineDispatchNoAnswer(String name, int minutes) {
    return '$name n’a pas répondu en $minutes min';
  }

  @override
  String officineDispatchNoAnswerMany(int count, int minutes) {
    return '$count coursiers rattachés n’ont pas répondu en $minutes min';
  }

  @override
  String officineDispatchAvailableAround(int count, String area) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disponibles autour de $area',
      one: '1 disponible autour de $area',
      zero: 'Aucun disponible autour de $area',
    );
    return '$_temp0';
  }

  @override
  String officineDispatchAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disponibles dans la zone',
      one: '1 disponible dans la zone',
      zero: 'Aucun disponible dans la zone',
    );
    return '$_temp0';
  }

  @override
  String get officineDispatchCancel => 'Annuler la demande';

  @override
  String get officineDispatchCancelTitle => 'Annuler la demande de coursier ?';

  @override
  String get officineDispatchCancelBody =>
      'La course ne sera plus proposée aux coursiers. Vous pourrez relancer la recherche ou proposer le retrait à la pharmacie.';

  @override
  String get officineDispatchKeep => 'Continuer la recherche';

  @override
  String get officineDispatchCancelledTitle => 'Demande annulée';

  @override
  String get officineDispatchCancelledBody =>
      'La course n’est plus proposée aux coursiers.';

  @override
  String get officineDispatchRelaunch => 'Relancer la recherche';

  @override
  String get officineDispatchRelaunched => 'Recherche relancée';

  @override
  String officineDispatchWiden(String km) {
    return 'Élargir la zone à $km km';
  }

  @override
  String officineDispatchWidened(String km) {
    return 'Zone élargie à $km km';
  }

  @override
  String officineDispatchPickupProposed(String patient) {
    return 'Retrait proposé à $patient. La recherche de coursier est suspendue en attendant sa réponse.';
  }

  @override
  String officineDispatchPickupAccepted(String patient) {
    return '$patient a accepté';
  }

  @override
  String get officineDispatchPickupTitle => 'Retrait à la pharmacie';

  @override
  String officineDispatchPickupBody(String patient) {
    return '$patient vient retirer sa commande au comptoir. Demandez son code de remise à 6 chiffres.';
  }

  @override
  String get officineDispatchPickupCode => 'Code de remise';

  @override
  String get officineDispatchPickupHandOver => 'Remettre la commande';

  @override
  String get officineDispatchPickupDone => 'Commande remise au comptoir';

  @override
  String officineDispatchPickupRefund(String amount) {
    return 'Remboursez la course de $amount sur le numéro qui a payé, sous 2 h.';
  }

  @override
  String get officineDispatchPickupRefundAction => 'Rembourser la course';

  @override
  String officineDispatchChatNotice(String patient) {
    return 'Discussion liée à la course de $patient. Elle se ferme 24 h après la livraison. Les numéros restent masqués.';
  }

  @override
  String get officineDispatchChatClosed =>
      'La discussion s’est fermée 24 h après la livraison.';

  @override
  String get officineDispatchChatRead => 'Lu';

  @override
  String officineDispatchCall(String name) {
    return 'Appeler $name';
  }

  @override
  String officineDispatchDefectNoteDelivered(String courier) {
    return '$courier est prévenu et peut contester sous 48 h. Au 3e défaut confirmé, son compte coursier est suspendu.';
  }

  @override
  String officineDispatchDefectNoteOngoing(String courier) {
    return '$courier est prévenu et peut contester sous 48 h. La commande revient à « prête » pour un autre coursier. Au 3e défaut confirmé, son compte coursier est suspendu.';
  }

  @override
  String get officineAccountNextDuty => 'Prochaine garde';

  @override
  String get officineAccountNextDutyNone => 'À définir';

  @override
  String get officineAccountChooseDate => 'Choisir la date';

  @override
  String get officineAccountClearDuty => 'Effacer la date';

  @override
  String get officineAccountCounterPhones => 'Téléphones du comptoir';

  @override
  String get officineAccountRing => 'Sonnerie à chaque ordonnance';

  @override
  String get officineAccountRingHint => 'Sur ce téléphone';

  @override
  String get officineAccountClose => 'Fermer temporairement';

  @override
  String get officineAccountCloseHint => 'Les patients ne vous voient plus';

  @override
  String get officineAccountCloseTitle =>
      'Fermer temporairement la pharmacie ?';

  @override
  String get officineAccountCloseBody =>
      'Votre pharmacie disparaît de l’annuaire et ne reçoit plus d’ordonnances tant que vous ne la rouvrez pas. Les commandes en cours continuent.';

  @override
  String get officineAccountCloseYes => 'Fermer';

  @override
  String get officineAccountLogout => 'Se déconnecter de ce téléphone';

  @override
  String get officineAccountLogoutTitle => 'Se déconnecter de ce téléphone ?';

  @override
  String get officineAccountLogoutBody =>
      'Ce téléphone n’aura plus accès à l’espace pharmacie. Le titulaire pourra l’ajouter de nouveau.';

  @override
  String get officineAccountInfoTitle => 'Informations de la pharmacie';

  @override
  String get officineAccountAddress => 'Adresse';

  @override
  String get officineAccountPhone => 'Téléphone de la pharmacie';

  @override
  String get officineAccountNameNote =>
      'Le nom de la pharmacie se change avec l’équipe Pokou.';

  @override
  String get officineAccountSave => 'Enregistrer';

  @override
  String get officineAccountSaved => 'Enregistré';

  @override
  String get officineAccountHoursHint => 'Lun.–sam., 8 h–21 h';

  @override
  String get officineAccountWalletTitle =>
      'Changer de compte Mobile Money de réception';

  @override
  String get officineAccountWalletBody =>
      'Le nouveau numéro doit être au nom de la pharmacie. L’équipe Pokou le vérifie ; d’ici là, les patients paient sur le compte Mobile Money actuel.';

  @override
  String officineAccountWalletPending(String phone) {
    return 'Nouveau compte Mobile Money en vérification : $phone';
  }

  @override
  String officineAccountWalletName(String phone) {
    return '$phone · au nom de la pharmacie';
  }

  @override
  String get officineAccountTitulaireOnly =>
      'Seul le pharmacien titulaire peut faire ce changement.';

  @override
  String get officineAccountPhonesNote =>
      'Chaque téléphone du comptoir reçoit les ordonnances et traite les commandes. Les numéros restent masqués.';

  @override
  String get officineAccountAddPhone => 'Ajouter un téléphone';

  @override
  String get officineAccountAddPhoneHint => 'Le numéro d’un compte Pokou';

  @override
  String get officineAccountAdd => 'Ajouter';

  @override
  String get officineAccountRemovePhone => 'Retirer ce téléphone';

  @override
  String get officineAccountThisPhone => 'Ce téléphone';

  @override
  String get officineAccountTitulaire => 'Titulaire';

  @override
  String get officineAccountCollaborator => 'Collaborateur';

  @override
  String get messageReadMore => 'Voir plus';

  @override
  String get callsOngoingSection => 'EN COURS';

  @override
  String callsInCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes dans l’appel',
      one: 'Une personne dans l’appel',
    );
    return '$_temp0';
  }

  @override
  String get callsYouAreIn => 'Tu es dans cet appel';

  @override
  String get tagBusiness => 'Business';

  @override
  String get tagSupplier => 'Fournisseur';

  @override
  String get tagClient => 'Client';

  @override
  String get tagBoss => 'Patron';

  @override
  String get tagFriend => 'Ami';

  @override
  String get msgPinAction => 'Épingler';

  @override
  String get msgPinUnpin => 'Désépingler';

  @override
  String get msgPinDurationTitle => 'Combien de temps épingler ce message ?';

  @override
  String get msgPinDurationHint =>
      'Tout le monde dans la discussion le verra en haut. Tu peux le désépingler à tout moment.';

  @override
  String get msgPin24h => '24 heures';

  @override
  String get msgPin7d => '7 jours';

  @override
  String get msgPin30d => '30 jours';

  @override
  String get msgPinReplaceNote =>
      'Trois messages sont déjà épinglés : le plus ancien sera remplacé.';

  @override
  String get msgPinDone => 'Message épinglé';

  @override
  String get msgPinRemoved => 'Message désépinglé';

  @override
  String get msgPinFailed =>
      'Impossible de modifier l\'épingle. Vérifie ta connexion et réessaie.';

  @override
  String get msgPinForbidden =>
      'Dans ce groupe, seuls les administrateurs peuvent épingler des messages.';

  @override
  String get msgPinBannerLabel => 'Message épinglé';

  @override
  String msgPinCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get msgStarAction => 'Marquer comme important';

  @override
  String get msgStarRemove => 'Retirer des importants';

  @override
  String get msgStarTitle => 'Messages importants';

  @override
  String get msgStarEmpty =>
      'Aucun message important pour l\'instant. Appuie longuement sur un message puis choisis « Marquer comme important » pour le retrouver ici.';

  @override
  String get msgStarOnlyHere => 'Visible uniquement sur ce téléphone.';

  @override
  String get msgStarA11y => 'Important';

  @override
  String msgStarFrom(String author, String conversation) {
    return '$author · $conversation';
  }

  @override
  String get locOffTitle => 'Activer la localisation';

  @override
  String get locOffBody =>
      'La localisation du téléphone est coupée. Active-la pour indiquer ton quartier automatiquement.';

  @override
  String get locDeniedTitle => 'Autoriser la localisation';

  @override
  String get locDeniedBody =>
      'Pokou a besoin de ta position pour trouver ce qui est près de toi. Autorise-la dans les réglages du téléphone.';

  @override
  String get locOpenSettings => 'Ouvrir les réglages';

  @override
  String get locNear => 'Près de toi';

  @override
  String locSaved(String place) {
    return 'Position enregistrée : $place';
  }

  @override
  String get wallpaperTitle => 'Fond d\'écran des discussions';

  @override
  String get wallpaperMenu => 'Fond d\'écran';

  @override
  String wallpaperOnlyFor(String name) {
    return 'Seulement pour « $name »';
  }

  @override
  String get wallpaperAllChatsHint =>
      'S\'applique aux discussions qui n\'ont pas leur propre fond. Ce choix reste sur ce téléphone.';

  @override
  String get wallpaperFamilyUnis => 'Unis';

  @override
  String get wallpaperFamilyMotifs => 'Motifs';

  @override
  String get wallpaperFamilyPaysages => 'Paysages';

  @override
  String get wallpaperFamilyFetes => 'Fêtes';

  @override
  String get wallpaperIntensity => 'Intensité';

  @override
  String get wallpaperUseDefault => 'Utiliser le fond par défaut';

  @override
  String get wallpaperUseDefaultHint =>
      'Celui choisi dans les Réglages pour toutes les discussions';

  @override
  String get wallpaperDefaultBadge => 'par défaut';

  @override
  String get wallpaperSelected => 'sélectionné';

  @override
  String get wallpaperPreviewReceived => 'Tu as vu le nouveau fond ?';

  @override
  String get wallpaperPreviewSent => 'Oui, il est magnifique !';

  @override
  String get wallpaperFeastsEmpty =>
      'Les fonds de fête apparaissent ici quelques jours avant chaque fête.';

  @override
  String get koryTSearch => 'Rechercher';

  @override
  String get koryTSearchHint => 'Rechercher une collecte';

  @override
  String get koryTSearchPrompt =>
      'Tape le nom d’une cagnotte, d’une cotisation ou d’une tontine.';

  @override
  String get koryTSearchInArchives => 'Dans les archives';

  @override
  String get koryTArchives => 'Archives';

  @override
  String get koryTArchivesHint => 'Les collectes terminées que tu as rangées';

  @override
  String get koryTArchivesEmptyTitle => 'Aucune archive';

  @override
  String get koryTArchivesEmptyBody =>
      'Une collecte terminée ou expirée peut se ranger ici depuis ta liste. Elle reste consultable, et tu peux l’en sortir à tout moment.';

  @override
  String get koryTArchive => 'Archiver';

  @override
  String get koryTUnarchive => 'Désarchiver';

  @override
  String get koryTArchivedToast => 'Collecte rangée dans tes archives';

  @override
  String get koryTUnarchivedToast => 'Collecte remise dans ta liste';

  @override
  String get koryTUndo => 'Annuler';

  @override
  String get koryTSectionAll => 'Mes collectes';

  @override
  String get koryTSectionCotisations => 'Mes cotisations';

  @override
  String get koryTSectionTontines => 'Mes tontines';

  @override
  String get koryTSectionOpen => 'Mes collectes en cours';

  @override
  String get koryTSectionClosed => 'Mes collectes clôturées';

  @override
  String get koryTDescCagnotte =>
      'Crée une cagnotte rapide pour organiser des évènements entre proches. C\'est sans frais. Pokou ne touche pas à l\'argent. Chacun verse librement et directement sa participation sur le compte Mobile Money du collecteur.';

  @override
  String get koryTDescCotisation =>
      'Crée une collecte de fonds, avec un montant fixe, une échéance et une périodicité. C\'est sans frais. Pokou ne touche pas à l\'argent. À chaque échéance chacun verse directement sa participation sur le compte Mobile Money du collecteur.';

  @override
  String get koryTDescTontine =>
      'Crée une vraie tontine avec des montants fixes, des tours de collecte, et une périodicité. Des frais Kory Plus s\'appliquent pour chaque participant.';

  @override
  String get koryTPickContacts => 'Choisir dans mes contacts';

  @override
  String get koryTPickGroupMembers => 'Membres du groupe';

  @override
  String get koryTPickSearch => 'Rechercher un nom ou un numéro';

  @override
  String get koryTPickOnPokou => 'Sur Pokou';

  @override
  String get koryTPickBySms => 'Pas encore sur Pokou · invitation par SMS';

  @override
  String get koryTPickAlready => 'Déjà dans la collecte';

  @override
  String koryTPickConfirm(String count) {
    return 'Ajouter · $count';
  }

  @override
  String get koryTPickNoMatch => 'Aucun contact ne correspond à ta recherche.';

  @override
  String get koryTPickEmpty => 'Personne à ajouter pour l’instant.';

  @override
  String get koryTAddGroupMembers => 'Ajouter des membres du groupe';

  @override
  String get koryTAddGroupMembersHint =>
      'Invités comme les autres : la tontine démarre quand chacun a accepté.';

  @override
  String get koryTActSomeone => 'Un membre';

  @override
  String koryTActCreatedCagnotte(String name, String title) {
    return '$name a ouvert la cagnotte « $title »';
  }

  @override
  String koryTActCreatedCotisation(String name, String title) {
    return '$name a ouvert la cotisation « $title »';
  }

  @override
  String koryTActCreatedTontine(String name, String title) {
    return '$name a ouvert la tontine « $title »';
  }

  @override
  String koryTActContribution(String name) {
    return 'Contribution de $name confirmée';
  }

  @override
  String koryTActContributionAmount(String name, String amount) {
    return 'Contribution de $name confirmée : $amount';
  }

  @override
  String koryTActTotal(String total) {
    return 'Total confirmé : $total';
  }

  @override
  String koryTActStarted(String name) {
    return 'La tontine démarre. Tour 1 : $name reçoit.';
  }

  @override
  String koryTActRound(String round, String rounds, String name) {
    return 'Tour $round sur $rounds : $name reçoit.';
  }

  @override
  String koryTActClosed(String title) {
    return '« $title » est clôturée';
  }

  @override
  String koryTActDissolved(String title) {
    return 'La tontine « $title » est dissoute';
  }

  @override
  String koryTActReminder(String name, String title) {
    return '$name a envoyé un rappel pour « $title »';
  }

  @override
  String get koryTActOpen => 'Voir dans Kory';

  @override
  String get koryTActNoMoney =>
      'Compte Mobile Money à compte Mobile Money · Pokou ne touche pas l’argent';

  @override
  String get msgFixViewOncePhoto => 'Photo';

  @override
  String get msgFixViewOnceVideo => 'Vidéo';

  @override
  String get msgFixViewOnceOpened => 'Ouvert';

  @override
  String get msgFixViewOnceUnavailable =>
      'Cette vue unique n\'a pas pu être ouverte. Réessaie avec une connexion.';

  @override
  String get msgFixViewOnceLabel => 'Vue unique';

  @override
  String get msgFixMediaRetry => 'Toucher pour réessayer';

  @override
  String msgFixPollEditableFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Modifiable encore $count min',
      one: 'Modifiable encore 1 min',
    );
    return '$_temp0';
  }

  @override
  String get msgFixPollFinal => 'Réponse définitive';

  @override
  String get msgFixPollSingleChoice => 'Une seule réponse';

  @override
  String get msgFixPollMultipleChoice => 'Plusieurs réponses';

  @override
  String get msgFixPollChoiceRule =>
      'Les votants pourront changer d\'avis pendant 15 minutes.';

  @override
  String get msgFixPollVoteRefused => 'Ton vote n\'a pas pu être enregistré.';

  @override
  String get hnxEmergencyGendarmerie => 'Gendarmerie';

  @override
  String get hnxEmergencyUnique => 'Numéro unique';

  @override
  String get hnxEmergencyOthers => 'Autres services d’urgence';

  @override
  String hnxEmergencyAlternatives(String numbers) {
    return 'Aussi : $numbers';
  }

  @override
  String get hnxEmergencyLowReliability =>
      'Fiabilité faible : ces numéros ne sont pas tous confirmés. Garde aussi les numéros locaux.';

  @override
  String get hnxEmergencyNone => 'Aucun numéro d’urgence connu pour ton pays.';

  @override
  String hnxEmergencyCall(String number) {
    return 'Appeler le $number';
  }

  @override
  String get hnxCourierRestart => 'Recommencer';

  @override
  String get hnxCourierRestartTitle => 'Recommencer la candidature ?';

  @override
  String get hnxCourierRestartBody =>
      'Toutes les étapes saisies seront effacées, ainsi que la candidature déjà envoyée si elle attend encore sa validation. Tu repartiras de l’étape 1.';

  @override
  String get hnxCourierRestartConfirm => 'Tout effacer';

  @override
  String get hnxCourierRestarted =>
      'Candidature effacée : tu repars de l’étape 1.';

  @override
  String get hnxTestPaymentDone =>
      'Mode test : paiement simulé, aucun débit. C’est activé.';

  @override
  String get hnxTestPaymentNote =>
      'Pays de test : le paiement est simulé, sans Mobile Money ni débit.';

  @override
  String get hnxPriceUnset => 'Tarif non encore fixé pour ce pays';

  @override
  String get homeXSearchContacts => 'Contacts';

  @override
  String get homeXSearchGroups => 'Groupes';

  @override
  String get homeXSearchKory => 'Cagnottes Kory';

  @override
  String get homeXSearchPharmacies => 'Pharmacies Honam';

  @override
  String get homeXSearchAds => 'Annonces Assimé';

  @override
  String get homeXOnDuty => 'De garde';

  @override
  String get homeXDiscoverTitle => 'Découvrir Pokou';

  @override
  String get homeXDiscoverSubtitle => 'La vidéo de présentation';

  @override
  String get homeXCertUnavailable =>
      'Pokou certifié n’est pas encore disponible dans ton pays.';

  @override
  String get assXInPersonTitle => 'Vente en main propre';

  @override
  String get assXInPersonInfo =>
      'Sur Assimé, l’acheteur et le vendeur se rencontrent : l’article se remet en main propre. Devant l’acheteur, le vendeur touche « Commande validée et livrée » ; l’acheteur reçoit un code et le lui donne pour clôturer la vente.';

  @override
  String get assXDelivered => 'Commande validée et livrée';

  @override
  String get assXCodeLabel => 'Code donné par l’acheteur';

  @override
  String get assXCloseSale => 'Clôturer la vente';

  @override
  String assXAskCode(String buyer, String minutes) {
    return 'Demande à $buyer le code qu’il vient de recevoir dans Pokou. Il est valable $minutes minutes.';
  }

  @override
  String assXWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Code incorrect : encore $count essais.',
      one: 'Code incorrect : encore 1 essai.',
      zero: 'Code incorrect.',
    );
    return '$_temp0';
  }

  @override
  String get assXNewCode => 'Générer un nouveau code';

  @override
  String get assXCancelHandover => 'Annuler la remise';

  @override
  String assXSaleClosed(String buyer) {
    return 'Vente clôturée. $buyer est invité à te noter.';
  }

  @override
  String get assXOutsideNoCode =>
      'Acheteur hors de Pokou : l’annonce est simplement marquée vendue, sans code.';

  @override
  String get assXCodeTitle => 'Ton code de remise';

  @override
  String assXCodeBody(String seller) {
    return 'Donne ce code à $seller quand tu as l’article en main. Pas avant.';
  }

  @override
  String assXCodeUntil(String time) {
    return 'Valable jusqu’à $time';
  }

  @override
  String get assXCodeExpired =>
      'Ce code n’est plus valable : demande au vendeur d’en générer un nouveau.';

  @override
  String get assXCodeDone =>
      'Vente clôturée. Comment s’est passée la transaction ?';

  @override
  String get assXNoHandover => 'Aucune remise en cours pour cet article.';

  @override
  String get assXShowCode => 'Voir mon code';

  @override
  String assXCodeReady(String seller) {
    return '$seller a validé la remise : ton code est prêt.';
  }

  @override
  String get chatXAttachLocation => 'Position';

  @override
  String get chatXAttachContact => 'Contact';

  @override
  String get chatXChangePhoto => 'Changer la photo';

  @override
  String get chatXDeleteDiscussion => 'Supprimer la discussion';

  @override
  String get chatXDeleteDiscussionAction => 'Supprimer';

  @override
  String chatXDeleteDiscussionTitle(String name) {
    return 'Supprimer la discussion avec $name ?';
  }

  @override
  String get chatXDeleteDiscussionBody =>
      'La discussion et ses messages disparaissent de ton téléphone. L\'autre personne garde les siens.';

  @override
  String get chatXDeleteDiscussionDone => 'Discussion supprimée';

  @override
  String get chatXDeleteDiscussionOffline =>
      'Pas de connexion : la discussion n\'a pas été supprimée.';

  @override
  String get chatXDeleteDiscussionFailed =>
      'Impossible de supprimer la discussion.';

  @override
  String get chatXLearnMore => 'En savoir plus';

  @override
  String get chatXLocationCurrent => 'Ma position actuelle';

  @override
  String get chatXLocationNearYou => 'Près de toi';

  @override
  String get chatXLocationEncrypted =>
      'Ta position part chiffrée de bout en bout : seuls les destinataires la voient.';

  @override
  String get chatXLocationSend => 'Envoyer ma position';

  @override
  String get chatXLocationFailed =>
      'Impossible d\'obtenir ta position pour le moment. Réessaie.';

  @override
  String get chatXMediaEmpty => 'Rien d\'échangé ici pour l\'instant.';

  @override
  String get chatXMediaTabMedia => 'Médias';

  @override
  String get chatXMediaTabDocs => 'Documents';

  @override
  String get chatXMediaTabLinks => 'Liens';

  @override
  String get chatXMore => 'Plus';

  @override
  String get chatXOnPokou => 'Sur Pokou';

  @override
  String get chatXPhoneHidden => 'Numéro masqué';

  @override
  String get chatXPrivacyPhone => 'Mon numéro de téléphone';

  @override
  String get chatXPrivacyPhoneSub => 'Jamais visible dans les groupes';

  @override
  String get chatXPrivacyPhoneBody =>
      'Qui peut voir ton numéro sur ta fiche. Les membres d\'un groupe ne le voient jamais : ils te joignent par le groupe.';

  @override
  String get chatXPrivacyPhoneContacts => 'Visible par mes contacts';

  @override
  String get chatXPrivacyPhoneHidden => 'Masqué';

  @override
  String get chatXPrivacyPhoneHiddenSub =>
      'Sauf pour les contacts que tu autorises';

  @override
  String get chatXPrivacyPhoneAllowed => 'Contacts autorisés';

  @override
  String get chatXSeeMedia => 'Voir les médias';

  @override
  String get chatXShareAction => 'Partager';

  @override
  String get chatXShareContactTitle => 'Partager ce contact ?';

  @override
  String get chatXShareContactBody =>
      'Tu t\'apprêtes à partager le numéro d\'une autre personne. Assure-toi qu\'elle est d\'accord avant de l\'envoyer. Tu es responsable des informations que tu partages sur Pokou.';

  @override
  String get chatXShareContactPick => 'Partager un contact';

  @override
  String get chatXShareContactSearch => 'Rechercher un nom ou un numéro';

  @override
  String get chatXShareContactEmpty => 'Aucun contact';

  @override
  String get chatXShareFromPhoneBook => 'Tout le répertoire du téléphone';

  @override
  String get chatXShareFromPhoneBookRefused =>
      'Accès au répertoire refusé : autorise-le dans les réglages du téléphone.';

  @override
  String get pokoumojiTab => 'Pokoumoji';

  @override
  String get pokoumojiTooMany =>
      'Message trop long : 50 Pokoumoji et 4 000 caractères au plus.';

  @override
  String get pokoumojiSearchHint => 'Rechercher un Pokoumoji';

  @override
  String pokoumojiNoResults(String query) {
    return 'Aucun Pokoumoji pour « $query »';
  }

  @override
  String get pokoumojiRecents => 'Récents';

  @override
  String get pokoumojiRecentsEmpty => 'Tes Pokoumoji récents apparaîtront ici.';

  @override
  String pokoumojiSkinTone(String tone) {
    return 'Carnation $tone';
  }

  @override
  String get pokoumojiBubbles => 'Bulles';

  @override
  String get pokoumojiVariantsHint => 'Appui long : autres variantes';

  @override
  String get statusAudioMute => 'Couper le son';

  @override
  String get statusAudioUnmute => 'Remettre le son';

  @override
  String get statusFilters => 'Filtres';

  @override
  String get statusFilterNone => 'Aucun';

  @override
  String get statusFilterWarm => 'Chaud';

  @override
  String get statusFilterCool => 'Froid';

  @override
  String get statusFilterMono => 'Noir et blanc';

  @override
  String get statusFilterSepia => 'Sépia';

  @override
  String get statusGif => 'GIF';

  @override
  String get statusGifTooLarge =>
      'Ce GIF est trop lourd pour un statut (15 Mo au plus).';

  @override
  String get statusMusic => 'Musique';

  @override
  String get statusMusicRemove => 'Retirer la musique';

  @override
  String statusMusicStart(String time) {
    return 'Début de l’extrait : $time';
  }

  @override
  String get statusMusicClipNote =>
      '30 secondes au plus sont lues pendant le statut.';

  @override
  String get statusMusicTooLarge =>
      'Ce fichier audio est trop lourd (15 Mo au plus).';

  @override
  String get statusMusicUnreadable => 'Ce fichier audio ne peut pas être lu.';

  @override
  String get statusOverlayTextHint => 'Écrire sur le média…';

  @override
  String get statusColorFilter => 'Couleur';

  @override
  String get statusOriginalColor => 'Original';

  @override
  String get babaSemanticLabel => 'BABA, l\'IA de Pokou';

  @override
  String get babaStateAsleep => 'au repos';

  @override
  String get babaStateWaking => 'se réveille';

  @override
  String get babaStateListening => 'à l\'écoute';

  @override
  String get babaStateThinking => 'réfléchit';

  @override
  String get babaStateFallingAsleep => 's\'endort';

  @override
  String get searchScopeAds => 'Annonces';

  @override
  String get searchScopePots => 'Cagnottes';

  @override
  String get searchScopePharmacies => 'Pharmacies';

  @override
  String get searchScopeChannels => 'Chaînes';

  @override
  String get koryTestPaymentNotice =>
      'Paiement de test : aucun débit, l’effet est immédiat.';

  @override
  String get koryXTransactionRefRequired =>
      'Référence de transaction (obligatoire)';

  @override
  String koryXTransactionRefError(int min, int max) {
    return 'Saisis la référence de la transaction ($min à $max caractères) : le collecteur la vérifie avant de confirmer.';
  }

  @override
  String koryWeroSendVia(String id) {
    return 'Envoie ta participation via Wero à $id';
  }

  @override
  String get koryWeroHint =>
      'Depuis l’appli de ta banque. Kory ne fait pas transiter l’argent.';

  @override
  String get koryWeroCopy => 'Copier l’identifiant Wero';

  @override
  String get koryWeroSetupTitle => 'Recevoir aussi via Wero';

  @override
  String get koryWeroSetupNone => 'Non indiqué : mobile money seulement';

  @override
  String get koryWeroIdLabel => 'Numéro de mobile ou e-mail Wero';

  @override
  String get koryWeroIdHelp =>
      'Celui de ton compte Wero (+33… ou adresse e-mail). Les participants le verront pour t’envoyer leur participation.';

  @override
  String get koryWeroRemove => 'Retirer';

  @override
  String get koryWeroSave => 'Enregistrer';

  @override
  String get koryWeroSaved => 'Moyen de réception enregistré';

  @override
  String get koryWeroInvalid =>
      'Identifiant Wero invalide : un numéro (+33…) ou une adresse e-mail.';

  @override
  String get paymentConfirmedOnReturn => 'Paiement confirmé.';

  @override
  String get assimeThreadsTitle => 'Messages Assimé';

  @override
  String get assimeThreadsEmpty =>
      'Aucune discussion pour l’instant. Contacte un vendeur depuis une annonce : vos échanges sur cette annonce se retrouvent ici.';

  @override
  String get assimeThreadYouSell => 'Tu vends';

  @override
  String get assimeThreadYouBuy => 'Tu achètes';

  @override
  String get assimeThreadSoldBadge => 'Vendue';

  @override
  String get assimeThreadUnavailable => 'Annonce retirée';

  @override
  String get assimeThreadCodeUsed => 'Code utilisé : la vente est clôturée.';

  @override
  String get assimeThreadSaleClosed => 'Vente clôturée';

  @override
  String assimeThreadSoldSeller(String buyer, String price) {
    return 'Vente clôturée avec $buyer pour $price. $buyer est invité à te noter.';
  }

  @override
  String get assimeThreadSoldElsewhere => 'Cette annonce a été vendue.';

  @override
  String get assimeThreadPickListing => 'À propos de quelle annonce ?';

  @override
  String get assimeThreadNoListing =>
      'Ce vendeur n’a aucune annonce en ligne pour l’instant.';

  @override
  String get assimeThreadOpenFailed =>
      'Impossible d’ouvrir la discussion pour l’instant.';

  @override
  String get attachEvent => 'Évènement';

  @override
  String get mediaEvent => '📅 Évènement';

  @override
  String get eventComposerTitle => 'Nouvel évènement';

  @override
  String get eventTitleLabel => 'Titre';

  @override
  String get eventTitleHint => 'Anniversaire d\'Awa';

  @override
  String get eventTitleRequired => 'Donne un titre à l\'évènement.';

  @override
  String get eventStartsLabel => 'Début';

  @override
  String get eventEndsLabel => 'Fin';

  @override
  String get eventAddEnd => 'Ajouter une heure de fin';

  @override
  String get eventRemoveEnd => 'Retirer l\'heure de fin';

  @override
  String get eventEndBeforeStart => 'La fin doit venir après le début.';

  @override
  String get eventOnline => 'En ligne';

  @override
  String get eventPlaceLabel => 'Lieu';

  @override
  String get eventPlaceHint => 'Maquis Le Baobab, Lomé';

  @override
  String get eventDescriptionLabel => 'Description (facultatif)';

  @override
  String get eventSend => 'Envoyer l\'évènement';

  @override
  String get eventRsvpYes => 'Je viens';

  @override
  String get eventRsvpMaybe => 'Peut-être';

  @override
  String get eventRsvpNo => 'Non';

  @override
  String get eventRsvpFailed => 'Réponse non envoyée. Réessaie.';

  @override
  String get eventAddToCalendar => 'Ajouter à mon agenda';

  @override
  String get eventRemindMe => 'Me le rappeler';

  @override
  String get eventReminderOn => 'Rappel prévu';

  @override
  String get eventReminderSet => 'Rappel prévu une heure avant.';

  @override
  String get eventReminderCancelled => 'Rappel annulé.';

  @override
  String get eventReminderFailed => 'Impossible de programmer le rappel.';

  @override
  String get eventReminderChannel => 'Rappels d\'évènements';

  @override
  String eventReminderTitle(String title) {
    return 'Bientôt : $title';
  }

  @override
  String get eventPast => 'Évènement passé';

  @override
  String get eventCalendarFailed => 'Impossible d\'ouvrir l\'agenda.';

  @override
  String get eventNeedsEncryption =>
      'Un évènement ne part que chiffré : ce contact doit mettre Pokou à jour.';

  @override
  String get channelToolsMenu => 'Outils de la chaîne';

  @override
  String get channelStatsTitle => 'Statistiques';

  @override
  String get channelStatsFollowers => 'Abonnés';

  @override
  String get channelStats7d => '7 derniers jours';

  @override
  String get channelStats30d => '30 derniers jours';

  @override
  String channelStatsChange(int gained, int lost) {
    return '+$gained arrivées · −$lost départs';
  }

  @override
  String get channelStatsViews => 'Vues';

  @override
  String get channelStatsAverageViews => 'Vues par publication';

  @override
  String get channelStatsReactions => 'Réactions';

  @override
  String get channelStatsPosts => 'Publications';

  @override
  String get channelStatsTopPosts => 'Publications les plus vues';

  @override
  String get channelStatsRecentPosts => 'Vues par publication récente';

  @override
  String get channelStatsNoPosts => 'Aucune publication pour l\'instant.';

  @override
  String get channelStatsAttachment => 'Pièce jointe';

  @override
  String get channelStatsLoadFailed => 'Statistiques indisponibles.';

  @override
  String get channelFollowersTitle => 'Abonnés et admins';

  @override
  String get channelFollowersSearch => 'Rechercher un abonné';

  @override
  String get channelFollowersEmpty => 'Personne ne suit encore la chaîne.';

  @override
  String get channelRoleAdmin => 'Admin';

  @override
  String get channelMakeAdmin => 'Nommer admin';

  @override
  String get channelRemoveAdmin => 'Retirer des admins';

  @override
  String get channelInviteAdmin => 'Inviter un contact comme admin';

  @override
  String get channelInviteAdminSent => 'Invitation envoyée.';

  @override
  String get channelActionFailed => 'L\'action n\'a pas abouti. Réessaie.';

  @override
  String get channelTransfer => 'Céder la chaîne';

  @override
  String get channelTransferHint =>
      'Choisis un admin. Pour céder à quelqu\'un d\'autre, nomme-le admin d\'abord.';

  @override
  String get channelTransferNoAdmin =>
      'Aucun admin pour l\'instant : nomme d\'abord un abonné admin.';

  @override
  String channelTransferTitle(String name) {
    return 'Céder la chaîne à $name ?';
  }

  @override
  String channelTransferBody(String name) {
    return '$name deviendra le créateur. Tu resteras admin, mais tu ne pourras plus gérer les admins ni céder la chaîne.';
  }

  @override
  String get channelTransferConfirm => 'Céder';

  @override
  String get channelTransferDone => 'La chaîne a été cédée.';

  @override
  String get channelAdminInvitationsTitle => 'Invitations à administrer';

  @override
  String channelAdminInvitationBody(String channel) {
    return 'Tu es invité à administrer « $channel ».';
  }

  @override
  String get channelAdminAccept => 'Accepter';

  @override
  String get channelAdminDecline => 'Refuser';

  @override
  String get channelTranslate => 'Traduire';

  @override
  String get channelShowOriginal => 'Voir l\'original';

  @override
  String get channelTranslateFailed =>
      'Traduction indisponible pour l\'instant.';

  @override
  String get comFilter => 'Communautés';

  @override
  String get comNewCommunityHint =>
      'Réunis plusieurs groupes autour d’un même sujet';

  @override
  String get comAnnouncements => 'Annonces';

  @override
  String comMembersAndGroups(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members membres',
      one: '1 membre',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups groupes',
      one: '1 groupe',
      zero: 'aucun groupe',
    );
    return '$_temp0 · Annonces et $_temp1';
  }

  @override
  String comSeeAllGroups(int count) {
    return 'Voir les $count groupes';
  }

  @override
  String get comNoMessageYet => 'Aucun message pour l’instant';

  @override
  String get comYesterday => 'Hier';

  @override
  String get comEmptyTitle => 'Aucune communauté pour l’instant';

  @override
  String get comEmptyBody =>
      'Une communauté réunit plusieurs groupes autour d’un même sujet : ton école, ton quartier, ton association.';

  @override
  String get comCreateCta => 'Créer une communauté';

  @override
  String get comEmptyLinkHint =>
      'Tu as reçu un lien ? Ouvre-le dans la discussion où on te l’a envoyé.';

  @override
  String get comIntroTitle => 'Réunis tes groupes dans une communauté';

  @override
  String get comIntroBody =>
      'Pour une école, un quartier, une association : un seul endroit pour tous, et des groupes par sujet.';

  @override
  String get comIntroAnnounceTitle => 'Une annonce pour tous';

  @override
  String get comIntroAnnounceBody =>
      'Le groupe Annonces envoie tes messages à tous les membres, en une fois.';

  @override
  String get comIntroGroupsTitle => 'Des groupes par sujet';

  @override
  String get comIntroGroupsBody =>
      'Classes, sorties, covoiturage : chacun rejoint ceux qui le concernent.';

  @override
  String get comIntroNumbersTitle => 'Des numéros protégés';

  @override
  String get comIntroNumbersBody =>
      'Un membre ne voit les numéros que dans ses propres groupes. Ailleurs, il voit le nom de profil.';

  @override
  String get comIntroControlTitle => 'Tu gardes la main';

  @override
  String get comIntroControlBody =>
      'Les administrateurs valident les nouveaux membres et les groupes proposés.';

  @override
  String get comStart => 'Commencer';

  @override
  String get comStepName => 'Nom';

  @override
  String get comStepGroups => 'Groupes';

  @override
  String get comStepCheck => 'Vérifier';

  @override
  String get comStepSubtitleName => 'nom et description';

  @override
  String get comStepSubtitleGroups => 'groupes';

  @override
  String get comStepSubtitleCheck => 'vérifier';

  @override
  String comStepOf(int step, int total, String label) {
    return 'Étape $step sur $total · $label';
  }

  @override
  String get comContinue => 'Continuer';

  @override
  String comContinueWithGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groupes',
      one: '1 groupe',
    );
    return 'Continuer avec $_temp0';
  }

  @override
  String get comCreateCommunity => 'Créer la communauté';

  @override
  String get comPhotoTitle => 'Photo de la communauté';

  @override
  String get comPhotoHint =>
      'Facultative. Elle s’affiche en carré, pour la distinguer d’un groupe.';

  @override
  String comNameCounter(int count, int max) {
    return '$count sur $max caractères';
  }

  @override
  String get comDescriptionLabel => 'Description';

  @override
  String get comPublicInfoNote =>
      'Le nom, la photo et la description sont visibles de toute personne qui reçoit le lien d’invitation.';

  @override
  String get comNewGroupHint => 'Il naît directement dans la communauté';

  @override
  String get comYourGroups => 'Tes groupes';

  @override
  String get comYourGroupsShort => 'Tes groupes';

  @override
  String get comOnlyAdminGroups =>
      'Seuls les groupes dont tu es administrateur peuvent être ajoutés.';

  @override
  String comMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get comAnnouncementsCreatedNote =>
      'Le groupe Annonces est créé d’office : tous les membres des groupes ajoutés le reçoivent.';

  @override
  String get comCreatedByYou => 'Communauté · créée par toi';

  @override
  String get comCheckGroups => 'Groupes';

  @override
  String get comCheckMembers => 'Membres';

  @override
  String get comCheckAdmin => 'Administration';

  @override
  String get comCheckWhoAddsGroups => 'Qui ajoute des groupes';

  @override
  String get comCheckNewMembers => 'Nouveaux membres';

  @override
  String comAnnouncementsPlus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groupes',
      one: '1 groupe',
      zero: 'aucun groupe',
    );
    return 'Annonces + $_temp0';
  }

  @override
  String comAnnouncementsPlusShort(int count) {
    return 'Annonces + $count';
  }

  @override
  String comPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
    );
    return '$_temp0';
  }

  @override
  String get comYou => 'Toi';

  @override
  String get comTheAdmins => 'Les administrateurs';

  @override
  String get comAdminsShort => 'Admins';

  @override
  String get comValidatedByAdmin => 'Validés par un admin';

  @override
  String comMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count membres sont prévenus',
      one: 'Le membre est prévenu',
    );
    return '$_temp0 dans leur groupe. Ils reçoivent désormais les annonces et peuvent quitter la communauté à tout moment.';
  }

  @override
  String get comReadyTitle => 'Ta communauté est prête';

  @override
  String comReadyBody(String name, int groups, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups groupes',
      one: '1 groupe',
      zero: 'aucun groupe',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: 'Les $members membres ont été prévenus',
      one: '1 membre',
    );
    return '$name : Annonces et $_temp0. $_temp1.';
  }

  @override
  String get comInviteOthers => 'Inviter d’autres personnes';

  @override
  String get comInviteOthersBody =>
      'Partage le lien : chaque personne voit un aperçu, puis un administrateur valide son entrée.';

  @override
  String get comCopy => 'Copier';

  @override
  String get comShare => 'Partager';

  @override
  String get comSave => 'Enregistrer';

  @override
  String get comQrCode => 'Code QR';

  @override
  String get comLinkCopied => 'Lien copié';

  @override
  String get comOpenCommunity => 'Ouvrir la communauté';

  @override
  String get comWriteFirstAnnouncement => 'Écrire la première annonce';

  @override
  String get comQrSaved => 'Code QR enregistré dans tes photos';

  @override
  String get comResetLink => 'Réinitialiser le lien';

  @override
  String get comResetLinkHint =>
      'L’ancien lien et l’ancien code ne marchent plus';

  @override
  String get comResetLinkConfirm => 'Réinitialiser';

  @override
  String get comInviteLinkTitle => 'Lien d’invitation';

  @override
  String get comNoLink => 'Pas de lien actif pour l’instant.';

  @override
  String get comApproveMembers => 'Approuver les nouveaux membres';

  @override
  String get comApproveMembersHint => 'Un administrateur valide chaque entrée';

  @override
  String get comApproveMembersLinkHint =>
      'Recommandé pour une école ou une association';

  @override
  String get comLinkOutsideNote =>
      'Hors de Pokou, le lien ouvre une page d’aperçu qui invite à installer l’application.';

  @override
  String get comNoLongerMember => 'Tu ne fais plus partie de cette communauté.';

  @override
  String comHeaderSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return 'Communauté · $_temp0';
  }

  @override
  String get comManageTitle => 'Gérer la communauté';

  @override
  String get comInfoTitle => 'Infos de la communauté';

  @override
  String get comDeactivatedNote =>
      'Cette communauté a été désactivée. Ses groupes continuent sans elle ; Annonces reste lisible, en lecture seule.';

  @override
  String get comWelcomeMember =>
      'Bienvenue ! Tu reçois les annonces de la communauté. Rejoins les groupes qui t’intéressent.';

  @override
  String get comOtherGroups => 'Autres groupes';

  @override
  String get comGroupsToJoin => 'Groupes que tu peux rejoindre';

  @override
  String comMembersOnRequest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0 · sur demande';
  }

  @override
  String get comRequested => 'Demandé';

  @override
  String get comAsk => 'Demander';

  @override
  String get comJoin => 'Rejoindre';

  @override
  String get comOnRequestNote =>
      'Les groupes « sur demande » s’ouvrent après l’accord d’un administrateur du groupe.';

  @override
  String get comInvite => 'Inviter';

  @override
  String get comGroup => 'Groupe';

  @override
  String get comMembers => 'Membres';

  @override
  String get comRequests => 'Demandes';

  @override
  String get comGroupRequestSent =>
      'Demande envoyée aux administrateurs du groupe.';

  @override
  String get comCommunityGroup => 'Groupe de la communauté';

  @override
  String comMembersCreatedBy(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0 · créé par $name';
  }

  @override
  String comContactsInGroup(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres de tes contacts',
      one: '1 autre de tes contacts',
    );
    return '$names et $_temp0';
  }

  @override
  String comGroupVisibilityNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return 'Dans ce groupe, ton nom et ton numéro seront visibles de ses $_temp0.';
  }

  @override
  String get comAskToJoin => 'Demander à rejoindre';

  @override
  String get comJoinGroup => 'Rejoindre le groupe';

  @override
  String get comNotNow => 'Pas maintenant';

  @override
  String get comPermissions => 'Autorisations';

  @override
  String get comWhoAddsGroups => 'Qui ajoute des groupes';

  @override
  String get comEveryone => 'Tous';

  @override
  String get comEveryoneShort => 'tous';

  @override
  String get comMembersProposeHint => 'Les membres proposent, un admin valide';

  @override
  String get comOnlyAdminsAddGroups =>
      'Seuls les administrateurs ajoutent des groupes';

  @override
  String get comPrivateReplies => 'Réponses privées aux annonces';

  @override
  String get comPrivateRepliesHint =>
      'Les membres répondent à l’auteur seulement';

  @override
  String get comNamePhotoDescription => 'Nom, photo et description';

  @override
  String get comAdminsOnly => 'Réservé aux administrateurs';

  @override
  String get comGroupsTitle => 'Groupes';

  @override
  String get comMembersAndAdmins => 'Membres et administrateurs';

  @override
  String get comPendingRequests => 'Demandes en attente';

  @override
  String get comLinkActive => 'Actif';

  @override
  String get comLinkInactive => 'Inactif';

  @override
  String get comDeactivate => 'Désactiver la communauté';

  @override
  String get comGroupsKeepSettings =>
      'Chaque groupe garde ses propres administrateurs et réglages, mode preuve compris.';

  @override
  String comNameAndMembers(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$name · $_temp0';
  }

  @override
  String get comAddOneOfYourGroups => 'Ajouter un de tes groupes';

  @override
  String comInCommunity(String groups) {
    return 'Dans la communauté · $groups';
  }

  @override
  String get comFixed => 'Fixe';

  @override
  String get comRemove => 'Retirer';

  @override
  String get comRemoveGroupNote =>
      'Retirer un groupe ne le supprime pas : il redevient un groupe indépendant.';

  @override
  String comAddGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groupes',
      one: '1 groupe',
    );
    return 'Ajouter $_temp0';
  }

  @override
  String comAgoMinutes(int count) {
    return 'il y a $count min';
  }

  @override
  String comAgoHours(int count) {
    return 'il y a $count h';
  }

  @override
  String comAgoDays(int count) {
    return 'il y a $count j';
  }

  @override
  String comProposedBy(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return 'Proposé par $name · $_temp0';
  }

  @override
  String comByCommunityLink(String ago) {
    return 'Par le lien de la communauté · $ago';
  }

  @override
  String get comRefuse => 'Refuser';

  @override
  String get comAccept => 'Accepter';

  @override
  String get comNoRequests => 'Aucune demande en attente.';

  @override
  String get comNewMembers => 'Nouveaux membres';

  @override
  String get comProposedGroups => 'Groupes proposés';

  @override
  String get comRefusedNote =>
      'Ceux dont la demande est refusée n’en sont pas informés en détail : ils voient « Demande non acceptée ».';

  @override
  String get comRequestNotAccepted => 'Demande non acceptée';

  @override
  String comMemberSince(String date) {
    return 'Membre depuis le $date';
  }

  @override
  String comWriteTo(String name) {
    return 'Écrire à $name';
  }

  @override
  String get comSeeProfile => 'Voir le profil';

  @override
  String get comMakeAdmin => 'Nommer administrateur de la communauté';

  @override
  String get comMakeAdminHint =>
      'Il pourra gérer les groupes, les membres et les annonces';

  @override
  String get comDismissAdmin => 'Retirer le rôle d’administrateur';

  @override
  String get comRemoveFromCommunity => 'Retirer de la communauté';

  @override
  String comRemoveFromCommunityHint(String name) {
    return '$name quitte aussi ses groupes de la communauté';
  }

  @override
  String get comMemberMenuNote =>
      'Seuls les administrateurs voient ce menu. La personne retirée voit « Tu ne fais plus partie de cette communauté ».';

  @override
  String get comCreator => 'Créateur';

  @override
  String get comAdmin => 'Admin';

  @override
  String get comAdmins => 'Administrateurs';

  @override
  String get comSearchMember => 'Rechercher un membre';

  @override
  String get comNumbersVisibleNote =>
      'Tu vois les numéros parce que tu es administrateur. Un membre ne les voit que dans ses propres groupes.';

  @override
  String get comDeactivated => 'Communauté désactivée.';

  @override
  String comDeactivateTitle(String name) {
    return 'Désactiver $name ?';
  }

  @override
  String get comDeactivateBody =>
      'Les groupes ne disparaissent pas : seule la communauté qui les relie s’arrête.';

  @override
  String get comWhatChanges => 'Ce qui change';

  @override
  String comDeactivateGroupsStay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count groupes restent',
      one: 'Le groupe reste',
      zero: 'Les groupes restent',
    );
    return '$_temp0, avec leurs membres et leurs messages : ils redeviennent des groupes indépendants.';
  }

  @override
  String get comDeactivateReadOnly =>
      'Annonces passe en lecture seule : chacun garde l’historique.';

  @override
  String get comDeactivateLinkStops =>
      'Le lien d’invitation et le code QR ne marchent plus.';

  @override
  String comDeactivateMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count membres sont prévenus.',
      one: 'Le membre est prévenu.',
    );
    return '$_temp0';
  }

  @override
  String get comDefinitive => 'Je comprends que c’est définitif.';

  @override
  String comCreatedByOn(String name, String date) {
    return 'créée par $name le $date';
  }

  @override
  String comCreatedBy(String name) {
    return 'créée par $name';
  }

  @override
  String get comAnnouncementNotifications => 'Notifications des annonces';

  @override
  String get comNumberPrivacy =>
      'Ton numéro est visible des administrateurs et des membres de tes groupes. Ailleurs dans la communauté, on voit ton nom de profil.';

  @override
  String comLeaveBody(String name, String groups) {
    return 'Tu quittes $name et les groupes où tu es : $groups.';
  }

  @override
  String get comLeaveNote =>
      'Seuls les administrateurs sont prévenus. Tu gardes l’historique de tes discussions.';

  @override
  String get comStay => 'Rester';

  @override
  String get comReport => 'Signaler la communauté';

  @override
  String get comReportBody =>
      'L’équipe Pokou examinera cette communauté. Les administrateurs ne savent pas qui l’a signalée.';

  @override
  String get comReportConfirm => 'Signaler';

  @override
  String get comReported => 'Merci, la communauté a été signalée.';

  @override
  String get comJoinCommunity => 'Rejoindre la communauté';

  @override
  String get comJoinRequestSent =>
      'Demande envoyée : un administrateur doit valider ton entrée.';

  @override
  String get comOnRequest => 'sur demande';

  @override
  String get comInviteNumberNote =>
      'Ton numéro n’est montré qu’aux administrateurs et aux membres des groupes que tu rejoindras.';

  @override
  String get comAnnouncementsAdminsOnly =>
      'Seuls les administrateurs envoient des annonces.';

  @override
  String get comAnnouncementsLongPress =>
      'Appuie longuement sur une annonce pour réagir ou répondre en privé à son auteur.';

  @override
  String get forwardContactNotToGroup =>
      'Une fiche contact ne se transfère pas dans un groupe : son numéro y serait vu de tous les membres.';

  @override
  String proofLowerTierTitle(String name) {
    return '$name a la main';
  }

  @override
  String proofLowerTierBody(String name) {
    return '$name a une offre Pokou certifié supérieure à la tienne : dans votre discussion, c\'est cette offre qui décide du mode preuve. Passe à la même offre pour avoir la main.';
  }

  @override
  String proofUpgradeDifference(String plan, String amount) {
    return '$plan : seulement la différence, $amount TTC';
  }

  @override
  String get proofUpgradeAction => 'Passer à l\'offre supérieure';

  @override
  String get proofUpgradeDecline => 'Laisser la main';

  @override
  String proofLeaveHand(String name) {
    return 'D\'accord : $name garde la main sur le mode preuve.';
  }

  @override
  String get proofProForcedTitle => 'Mode preuve automatique';

  @override
  String get proofProForcedBody =>
      'Discussion avec un Pokou certifié Pro : le mode preuve est activé d\'office et ne peut pas être désactivé tant que l\'un de vous est Pro.';

  @override
  String get proofProForcedNotice =>
      'Mode preuve activé automatiquement : discussion avec un Pokou certifié Pro';

  @override
  String get dmDisappearingTitle => 'Messages éphémères';

  @override
  String get dmDisappearingHint =>
      'Tes nouveaux messages dans cette discussion disparaîtront après la durée choisie.';

  @override
  String dmDisappearingCertifiedWarning(String name) {
    return '$name est Pokou certifié : $name continuera de voir ces messages après leur disparition chez toi.';
  }

  @override
  String get dmDisappearingFailed =>
      'Impossible de modifier les messages éphémères.';

  @override
  String get presenceOnlineNow => 'en ligne';

  @override
  String presenceLastSeenToday(String time) {
    return 'vu aujourd\'hui à $time';
  }

  @override
  String presenceLastSeenOn(String date) {
    return 'vu le $date';
  }

  @override
  String get groupReceiptsReadBy => 'Lu par';

  @override
  String get groupReceiptsDeliveredTo => 'Remis à';

  @override
  String get groupReceiptsRemaining => 'Pas encore remis';

  @override
  String get groupReceiptsLoadFailed =>
      'Impossible de charger les infos du message.';

  @override
  String get storageSaveToGallery => 'Enregistrer dans la galerie';

  @override
  String get storageSaveToGallerySub => 'Photos reçues, automatiquement';

  @override
  String get privacyScreenshots => 'Captures d\'écran';

  @override
  String get privacyScreenshotsSub =>
      'Bloquées sur ta photo de profil et tes statuts';

  @override
  String get aboutCopyright => '© 2026 P & ASSOCIÉS. Tous droits réservés.';

  @override
  String get babaConsentTitle => 'Parler à Baba';

  @override
  String get babaConsentBody =>
      'Baba est une intelligence artificielle. Les messages que tu lui écris sont envoyés à son service d\'IA pour qu\'il te réponde. Il ne lit pas tes autres discussions. Es-tu d\'accord ?';

  @override
  String get babaConsentAccept => 'J\'accepte';

  @override
  String get babaConsentDecline => 'Pas maintenant';

  @override
  String get notifLockedPhone => 'Téléphone verrouillé';

  @override
  String get notifLockedPhoneSub =>
      'Sonne et vibre jusqu\'à ce que tu répondes ou refuses';

  @override
  String get dossierCardCourier => 'Ta candidature Win Pokou';

  @override
  String dossierCardPharmacy(String name) {
    return '$name sur Honam';
  }

  @override
  String dossierCardPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return 'Dossier à reprendre · $_temp0';
  }

  @override
  String get dossierTitleCourier => 'Ton dossier à reprendre';

  @override
  String get dossierTitlePharmacy => 'Votre dossier à reprendre';

  @override
  String get dossierSubCourier => 'Candidature Win Pokou';

  @override
  String dossierSubPharmacy(String name) {
    return 'Référencement de $name';
  }

  @override
  String dossierIntroCourier(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ces $count points',
      one: 'ce point',
    );
    return 'Le support a vérifié ta candidature le $reviewed. Reprends $_temp0 avant le $due pour activer ton mode coursier.';
  }

  @override
  String dossierIntroPharmacy(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ces $count points',
      one: 'ce point',
    );
    return 'Le support a vérifié votre dossier le $reviewed. Reprenez $_temp0 avant le $due pour ouvrir votre pharmacie sur Honam.';
  }

  @override
  String get dossierPieceId => 'Pièce d’identité';

  @override
  String get dossierPieceSelfie => 'Selfie';

  @override
  String get dossierPieceLicense => 'Permis de conduire';

  @override
  String get dossierPieceAuthorization => 'Autorisation d’ouverture';

  @override
  String get dossierPieceOrder => 'Inscription à l’Ordre';

  @override
  String get dossierRefusedF => 'Refusée';

  @override
  String get dossierRefusedM => 'Refusé';

  @override
  String get dossierRequested => 'Demandé';

  @override
  String get dossierReplace => 'Remplacer';

  @override
  String get dossierAdd => 'Ajouter';

  @override
  String dossierSupportFrom(String date) {
    return 'Support Honam · $date';
  }

  @override
  String get dossierAlreadyValidated => 'Déjà validé';

  @override
  String get dossierStart => 'Commencer';

  @override
  String dossierOkNameAddress(String name, String address) {
    return '$name · $address';
  }

  @override
  String get dossierOkLicense => 'N° d’autorisation d’exercice';

  @override
  String dossierOkWallet(String wallet) {
    return 'Compte Mobile Money $wallet';
  }

  @override
  String dossierOkPlan(String plan) {
    return 'Formule $plan';
  }

  @override
  String dossierStepOf(int index, int total) {
    return 'Dossier à reprendre · $index sur $total';
  }

  @override
  String get dossierReplaceTitleCourier => 'Remplacer ta pièce';

  @override
  String get dossierSelfieTitle => 'Reprendre ton selfie';

  @override
  String get dossierLicenseTitle => 'Ton permis de conduire';

  @override
  String dossierBannerRefusedF(String reason) {
    return 'Pièce refusée : $reason';
  }

  @override
  String dossierBannerRefusedM(String reason) {
    return 'Document refusé : $reason';
  }

  @override
  String get dossierReasonIllegible => 'illisible';

  @override
  String get dossierReasonExpiredF => 'expirée';

  @override
  String get dossierReasonExpiredM => 'expiré';

  @override
  String get dossierReasonNameMismatch =>
      'nom différent du titulaire du compte Mobile Money';

  @override
  String get dossierReasonIncompleteF => 'incomplète';

  @override
  String get dossierReasonIncompleteM => 'incomplet';

  @override
  String get dossierReasonOther => 'autre motif';

  @override
  String get dossierSentenceCourierIllegible =>
      'Ta pièce est illisible. Envoie une photo nette.';

  @override
  String get dossierSentenceCourierExpired =>
      'Ta pièce a expiré. Envoie une pièce en cours de validité.';

  @override
  String get dossierSentenceCourierNameMismatch =>
      'Le nom ne correspond pas au titulaire de ton compte Mobile Money.';

  @override
  String get dossierSentenceCourierIncomplete =>
      'La pièce est incomplète : les quatre coins doivent être visibles.';

  @override
  String get dossierSentenceCourierOther =>
      'Le support te précise le motif ci-dessous.';

  @override
  String get dossierSentencePharmacyIllegible =>
      'Document illisible : envoyez une photo nette ou le PDF.';

  @override
  String get dossierSentencePharmacyExpired =>
      'Document expiré : envoyez un document en cours de validité.';

  @override
  String get dossierSentencePharmacyNameMismatch =>
      'Le nom ne correspond pas au titulaire du compte Mobile Money de la pharmacie.';

  @override
  String get dossierSentencePharmacyIncomplete =>
      'Document incomplet : le document entier, cachet et signature compris, doit être visible.';

  @override
  String get dossierSentencePharmacyOther =>
      'Le support vous précise le motif ci-dessous.';

  @override
  String get dossierIdTip1 => 'Pièce en cours de validité';

  @override
  String get dossierIdTip2 => 'Les quatre coins visibles, sans reflet';

  @override
  String get dossierIdTip3 =>
      'Le même nom que le titulaire de ton compte Mobile Money';

  @override
  String get dossierCourierDeleteNote =>
      'La pièce refusée est supprimée. La nouvelle est chiffrée et supprimée 30 jours après la décision.';

  @override
  String get dossierTakePhoto => 'Prendre en photo';

  @override
  String get dossierReadable => 'Lisible';

  @override
  String dossierCapturedReadable(String piece) {
    return '$piece · lisible';
  }

  @override
  String get dossierSelfieTip1 => 'Ton visage entier, de face';

  @override
  String get dossierSelfieTip2 => 'Bonne lumière, sans lunettes ni casque';

  @override
  String get dossierWhyTitle => 'Pourquoi ce document ?';

  @override
  String get dossierPhotoFront => 'Photographier le recto';

  @override
  String get dossierPhotoBack => 'Photographier le verso';

  @override
  String get dossierFrontReadable => 'Recto · lisible';

  @override
  String get dossierBackReadable => 'Verso · lisible';

  @override
  String get dossierValidUntil => 'Valable jusqu’au';

  @override
  String get dossierValidUntilHint => 'La date inscrite sur ton permis';

  @override
  String get dossierLicenseTip1 => 'Permis à ton nom, en cours de validité';

  @override
  String get dossierLicenseTip2 => 'Catégorie A visible';

  @override
  String get dossierNoLicense => 'Pas de permis ? Livrer à vélo ou à pied';

  @override
  String get dossierTransportTitle => 'Livrer à vélo ou à pied ?';

  @override
  String get dossierTransportBody =>
      'Choisis ton moyen de transport. La demande de permis est retirée et les courses proposées s’adaptent.';

  @override
  String get dossierPhotograph => 'Photographier';

  @override
  String get dossierChoosePdf => 'Choisir un PDF';

  @override
  String dossierFileAdded(String name) {
    return '$name · ajouté aujourd’hui';
  }

  @override
  String get dossierAuthTip1 =>
      'Le document entier, cachet et signature visibles';

  @override
  String get dossierAuthTip2 =>
      'Le numéro de l’arrêté identique à celui de votre dossier';

  @override
  String get dossierAuthTip3 =>
      'Une photo à plat, sans reflet, ou le PDF reçu du ministère';

  @override
  String get dossierPharmacyDeleteNote =>
      'Le document refusé est supprimé. Le nouveau sert seulement à la vérification de votre pharmacie.';

  @override
  String get dossierHolder => 'Pharmacien titulaire';

  @override
  String get dossierHolderHint => 'Tel qu’il figure sur l’attestation';

  @override
  String get dossierOrderAccepted =>
      'Document accepté : l’attestation d’inscription au tableau de l’Ordre de l’année en cours, ou la carte professionnelle.';

  @override
  String get dossierReviewTitle => 'Vérifier et renvoyer';

  @override
  String get dossierReviewIntroCourier =>
      'Vérifie tes changements avant de renvoyer ton dossier au support.';

  @override
  String get dossierReviewIntroPharmacy =>
      'Vérifiez vos changements avant de renvoyer le dossier au support.';

  @override
  String dossierToReverify(int count) {
    return 'À revérifier · $count';
  }

  @override
  String get dossierNew => 'Nouveau';

  @override
  String get dossierToProvide => 'À fournir';

  @override
  String get dossierModify => 'Modifier';

  @override
  String get dossierValidatedUnchanged => 'Déjà validé, inchangé';

  @override
  String get dossierCertifyCourier =>
      'Je certifie que ces documents sont les miens et en cours de validité';

  @override
  String get dossierCertifyPharmacy =>
      'Je certifie que ces documents sont authentiques et à jour';

  @override
  String get dossierResendCourier => 'Renvoyer mon dossier';

  @override
  String get dossierResendPharmacy => 'Renvoyer le dossier';

  @override
  String dossierLineLicense(String year) {
    return 'Catégorie A · valable jusqu’en $year';
  }

  @override
  String get dossierSentTitle => 'Dossier renvoyé';

  @override
  String dossierSentIntroCourier(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Le support revérifie seulement les $count documents que tu as changés, sous $hours h.',
      one:
          'Le support revérifie seulement le document que tu as changé, sous $hours h.',
    );
    return '$_temp0';
  }

  @override
  String dossierSentIntroPharmacy(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Le support revérifie seulement les $count documents que vous avez changés, sous $hours h.',
      one:
          'Le support revérifie seulement le document que vous avez changé, sous $hours h.',
    );
    return '$_temp0';
  }

  @override
  String get dossierTlSentCourier => 'Candidature envoyée';

  @override
  String get dossierTlSentPharmacy => 'Dossier envoyé';

  @override
  String get dossierTlResume => 'Dossier à reprendre';

  @override
  String dossierTlResumeSub(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return '$date · $_temp0';
  }

  @override
  String dossierTodayAt(String time) {
    return 'Aujourd’hui, $time';
  }

  @override
  String get dossierTlRecheck => 'Nouvelle vérification';

  @override
  String dossierTlRecheckSub(String date) {
    return 'Au plus tard le $date';
  }

  @override
  String get dossierTlCourierEnd => 'Mode coursier activé';

  @override
  String get dossierTlCourierEndSub => 'Tu passes « Disponible » quand tu veux';

  @override
  String get dossierTlPharmacyEnd => 'Facture de la formule, puis ouverture';

  @override
  String get dossierTlPharmacyEndSub =>
      'Envoyée par votre commercial, après la validation';

  @override
  String get dossierSentNoteCourier =>
      'Tu reçois une notification à la décision. Si un document est encore refusé, tu le verras ici, avec le motif.';

  @override
  String get dossierSentNotePharmacy =>
      'Vous recevez une notification à la décision. Si un document est encore refusé, vous le verrez ici, avec le motif.';

  @override
  String koryXLinkReceivedFrom(String name) {
    return 'Lien reçu de $name';
  }

  @override
  String koryXJoinChatNote(String group) {
    return 'En rejoignant, tu entres aussi dans la discussion « $group ».';
  }

  @override
  String koryFinishJournalNoteGroup(String group) {
    return 'Les participants sont prévenus dans la discussion $group. Le journal garde la date et ton choix.';
  }

  @override
  String koryTActExtended(String title, String date) {
    return '« $title » est prolongée jusqu’au $date';
  }

  @override
  String get koryXNoChatMembersNote =>
      'Sans discussion liée, tu ajoutes toi-même chaque membre, depuis tes contacts ou par son numéro. Ceux qui ne sont pas sur Pokou reçoivent un SMS d’invitation.';

  @override
  String get koryXPickContactsTitle => 'Choisir dans mes contacts';

  @override
  String get koryXPickContactsSub =>
      'Coche les personnes de ton téléphone. Celles sur Pokou sont signalées.';

  @override
  String get koryXNotInContacts => 'Pas dans tes contacts ? Saisis son numéro';

  @override
  String get koryXPlusActivatedBy => 'Kory Plus, activé par chaque membre';

  @override
  String get koryXPlusOnceOpen => 'Une seule fois, pour ouvrir la tontine.';

  @override
  String get koryXPlusToActivate => 'À activer pour rejoindre';

  @override
  String get koryXPlusOncePerMember => 'une seule fois, par chaque membre';

  @override
  String koryXPlusActivatedOf(String count, String total) {
    return '$count membres sur $total l’ont activé';
  }

  @override
  String get koryXPlusActivateTest => 'Activer Kory Plus (test)';

  @override
  String get koryXPlusActive => 'Activé';

  @override
  String koryXPlusStartsWhenAll(String total) {
    return 'La tontine démarre quand les $total ont activé Kory Plus. Sinon, l’activation reste valable pour une autre tontine.';
  }

  @override
  String koryXPlusRemindMembers(String count) {
    return 'Relancer les $count membres';
  }

  @override
  String koryCurYourCurrency(String prefix) {
    return 'Ta devise · d’après ton numéro $prefix';
  }

  @override
  String get koryCurChange => 'Changer';

  @override
  String get koryCurTitle => 'Ta devise';

  @override
  String get koryCurIntro =>
      'Pokou te propose la devise de ton numéro. Change-la si tu paies depuis un autre pays : les moyens de paiement suivent.';

  @override
  String koryCurFromNumber(String prefix) {
    return 'D’après ton numéro $prefix';
  }

  @override
  String get koryCurOthers => 'Autres devises';

  @override
  String get koryCurEur => 'Euro';

  @override
  String get koryCurEurSub => 'Carte, Wero ou virement · relais en Europe';

  @override
  String get koryCurXof => 'Franc CFA (XOF)';

  @override
  String get koryCurXofSub => 'Togo, Côte d’Ivoire, Bénin… · Mobile Money';

  @override
  String get koryCurXaf => 'Franc CFA (XAF)';

  @override
  String get koryCurXafSub => 'Cameroun, Gabon, Congo… · Mobile Money';

  @override
  String get koryCurUsd => 'Dollar américain';

  @override
  String get koryCurGbp => 'Livre sterling';

  @override
  String get koryCurCardOrTransfer => 'Carte ou service de transfert';

  @override
  String get koryCurNote =>
      'La cagnotte compte en franc CFA. Entre l’euro et le franc CFA, le taux est fixe ; pour les autres devises, l’équivalent est indicatif.';

  @override
  String get koryCurValidate => 'Valider';

  @override
  String koryCurAmountToReceive(String name) {
    return 'Montant à recevoir par $name';
  }

  @override
  String koryCurEquivalent(String amount) {
    return '≈ $amount · taux fixe : 1 € = 655,957 FCFA · hors frais';
  }

  @override
  String get koryCurEquivalentOther =>
      'L’équivalent dans ta devise est indicatif : il dépend de ton service de transfert ou de ta banque.';

  @override
  String get koryAccSimplest => 'Le plus simple : verse au relais';

  @override
  String get koryAccOneTransfer => 'un seul transfert';

  @override
  String koryAccRelayEurope(String details) {
    return 'Relais en Europe · $details';
  }

  @override
  String koryAccOrIban(String iban) {
    return 'ou virement à son IBAN · $iban';
  }

  @override
  String koryAccRelayExplain(String relay, String collector) {
    return '$relay regroupe les versements d’Europe et envoie un seul transfert à $collector : les frais ne sont payés qu’une fois.';
  }

  @override
  String koryAccDirectlyTo(String name) {
    return 'Ou directement à $name';
  }

  @override
  String koryAccDirectOnlyTo(String name) {
    return 'Directement à $name';
  }

  @override
  String koryAccDirectIntl(String operator, String amount) {
    return 'Avec un service de transfert international qui livre sur $operator. Indique $amount à recevoir et la référence.';
  }

  @override
  String get koryAccAcceptsAllZone =>
      'Accepte tous les opérateurs de la zone UEMOA';

  @override
  String koryAccNoticeIntl(String name) {
    return 'Pokou ne transfère pas l’argent. Seul le montant reçu, en FCFA, est compté : $name confirme à réception. Les frais de ton service ou de ta banque restent à ta charge.';
  }

  @override
  String get koryAccTitle => 'Comptes de réception';

  @override
  String get koryAccOnePerZone => 'un par zone';

  @override
  String get koryAccWestAfrica => 'Afrique de l’Ouest · Mobile Money';

  @override
  String get koryAccRelayOptional => 'Relais en Europe · facultatif';

  @override
  String get koryAccEuropeDirect => 'Europe · compte du collecteur';

  @override
  String get koryAccVerified => 'vérifié';

  @override
  String get koryAccAccepted => 'a accepté';

  @override
  String get koryAccPending => 'en attente';

  @override
  String get koryAccAdd => 'Ajouter un compte ou un relais';

  @override
  String get koryAccSingleTransfer => 'Un seul transfert groupé vers toi';

  @override
  String get koryAccAddTitle => 'Compte de réception en Europe';

  @override
  String get koryAccMethod => 'Moyen';

  @override
  String get koryAccIdWero => 'Numéro ou e-mail Wero';

  @override
  String get koryAccIdIban => 'IBAN';

  @override
  String get koryAccViaRelay => 'Via un relais';

  @override
  String get koryAccRelayHint =>
      'Un relais regroupe les versements d’Europe et t’envoie un seul transfert. Il doit accepter.';

  @override
  String get koryAccChooseRelay => 'Choisir le relais';

  @override
  String get koryAccSave => 'Ajouter';

  @override
  String get koryAccRemove => 'Retirer ce compte';

  @override
  String get koryAccInvalid => 'Compte invalide : vérifie l’identifiant saisi.';

  @override
  String koryAccRelayInvite(String name) {
    return '$name te propose d’être relais en Europe : tu regroupes les versements puis tu envoies un seul transfert au collecteur.';
  }

  @override
  String get koryAccAccept => 'Accepter';

  @override
  String get koryAccDecline => 'Refuser';

  @override
  String get koryAccRelayRole => 'Relais';

  @override
  String get koryAccCopyIban => 'Copier l’IBAN';

  @override
  String get koryHomeReassure =>
      'Pokou ne touche jamais l’argent : chacun verse depuis son Mobile Money.';

  @override
  String get koryHomeCreateSection => 'Créer';

  @override
  String get koryTileCagnotteHint => 'Chacun donne ce qu’il veut';

  @override
  String get koryTileCotisationHint => 'Même montant à chaque échéance';

  @override
  String get koryTileTontineHint => 'Chacun reçoit à son tour';

  @override
  String get koryTileNoFees => 'Sans frais';

  @override
  String get koryTilePlusTag => 'Kory Plus';

  @override
  String get callsNewCall => 'Nouvel appel';

  @override
  String get callsNewCallAudio => 'Audio';

  @override
  String get callsNewCallHint =>
      'Choisis une personne, ou plusieurs pour un appel de groupe.';

  @override
  String get callsNewCallStart => 'Appeler';

  @override
  String callsNewCallStartGroup(int count) {
    return 'Appeler $count personnes';
  }

  @override
  String get callsUnknownCut => 'Inconnu, appel coupé';

  @override
  String get callsUnknownNote =>
      'Les appels d’inconnus coupés restent dans la liste. Tu peux les rappeler ou les bloquer.';

  @override
  String get callsVideoIncoming => 'Vidéo entrant';

  @override
  String get callsVideoOutgoing => 'Vidéo sortant';

  @override
  String get composerAddText => 'Ajouter du texte';

  @override
  String get composerTextHint => 'Écris ton texte';

  @override
  String get composerTextDone => 'Valider';

  @override
  String get composerAddPhoto => 'Ajouter une photo';

  @override
  String get composerRemovePhoto => 'Retirer cette photo';

  @override
  String composerPhotoN(int number) {
    return 'Photo $number';
  }

  @override
  String get composerHd => 'HD';

  @override
  String get composerHdNote =>
      'Photos compressées pour économiser tes données. « HD » envoie la qualité d’origine.';

  @override
  String get composerHdOnNote =>
      'Qualité d’origine : les photos seront plus lourdes à envoyer.';

  @override
  String composerSendPhotos(int count) {
    return 'Envoyer $count photos';
  }

  @override
  String get proofCardActive => 'Mode preuve actif';

  @override
  String proofCardBody(String who, String date) {
    return 'Activé par $who le $date. Dans une discussion à deux, seule la personne qui l’a activé peut le désactiver.';
  }

  @override
  String get proofExportSubtitle =>
      'Daté, avec les messages supprimés signalés';

  @override
  String get proofChip => 'Mode preuve';

  @override
  String get securityCodeTitle => 'Vérifier le code de sécurité';

  @override
  String get securityCodeUnavailable =>
      'Impossible de calculer le code pour l’instant. Vérifie ta connexion.';

  @override
  String securityCodeNoKeys(String name) {
    return '$name n’a pas encore de clé de chiffrement : il n’y a pas de code à comparer.';
  }

  @override
  String securityCodeBody(String name) {
    return 'Compare ce code avec celui de $name, en personne ou par un autre moyen. S’ils sont identiques, votre discussion est bien chiffrée de bout en bout, sans personne entre vous.';
  }

  @override
  String get securityCodeCopied => 'Code copié';

  @override
  String get securityCodeCopy => 'Copier le code';

  @override
  String get securityCodeEncryption => 'Chiffrement';

  @override
  String get securityCodeEncryptionSub =>
      'Messages et appels chiffrés de bout en bout. Vérifier le code de sécurité.';

  @override
  String get voiceSpeedLabel => 'Vitesse de lecture';

  @override
  String get messageDeletedGeneric => 'Ce message a été supprimé';

  @override
  String get messageDeletedByYou => 'Tu as supprimé ce message';

  @override
  String get statusForwardUnavailable =>
      'Ce statut ne peut pas être transféré.';

  @override
  String get statusSearchTooltip => 'Rechercher un statut';

  @override
  String get statusSearchNone => 'Aucun statut ne correspond à ta recherche.';

  @override
  String get actionClear => 'Effacer';

  @override
  String comAnnouncementsHeader(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$name · $_temp0';
  }

  @override
  String comAnnouncementReach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'aux $count membres',
      one: 'à 1 membre',
    );
    return 'Ton annonce part $_temp0';
  }

  @override
  String get comAnnouncementsSystemNote =>
      'Seuls les administrateurs écrivent ici. Les membres réagissent ou répondent en privé à l’auteur de l’annonce.';

  @override
  String get comJoinedGroupNote =>
      'Tu as rejoint le groupe depuis la communauté.';

  @override
  String get comReplyPrivately => 'Répondre en privé';

  @override
  String get comAdminTag => 'admin';

  @override
  String get captureBlockedTitle => 'Capture d’écran bloquée';

  @override
  String get captureBlockedNote =>
      'Les statuts sont protégés pour respecter la vie privée de leur auteur. La capture donne une image noire.';

  @override
  String get captureBlockedProfile =>
      'Les photos de profil sont protégées. La capture d’écran donne une image noire.';

  @override
  String get statusMediaToolsHint =>
      'Crayon : change la couleur de la photo ou de la vidéo. Texte : écris par-dessus. Musique : choisis un extrait.';

  @override
  String annSoldDiscussionExcerpt(String date, String extrait) {
    return 'Discussion du $date · « $extrait »';
  }

  @override
  String assimeReviewsSubPro(int count) {
    return 'Vendeuse Pro · $count ventes notées';
  }

  @override
  String assimeReviewsSubPrivate(int count) {
    return 'Particulier · $count ventes notées';
  }

  @override
  String get assimeNegotiableCheck => 'Prix négociable';

  @override
  String get assimeAlertsDaily =>
      'Une alerte t’envoie au plus une notification par jour.';

  @override
  String get honamPPhotoSharp => 'Photo nette';

  @override
  String get honamPPhotoBlurry => 'Photo floue';

  @override
  String get honamPPhotoBlurryHelp =>
      'Le texte risque d’être illisible pour la pharmacie. Reprends la photo, bien à plat et bien éclairée.';

  @override
  String offiProposedAttachedHintSec(int seconds) {
    return 'Ils la voient $seconds s avant les autres';
  }

  @override
  String officineDispatchNoAnswerSec(String name, int seconds) {
    return '$name n’a pas répondu en $seconds s';
  }

  @override
  String officineDispatchNoAnswerManySec(int count, int seconds) {
    return '$count coursiers rattachés n’ont pas répondu en $seconds s';
  }

  @override
  String offiInviteYourCouriersBodySec(int seconds) {
    return 'Vos courses leur sont proposées en premier, pendant $seconds s, avant les autres coursiers de la zone. Ils restent libres d’accepter d’autres pharmacies. Ils doivent être coursiers Pokou validés.';
  }

  @override
  String get courierPacksOutside =>
      'L’adhésion et les packs se règlent en dehors de l’application. Ici, tu vois ton adhésion, ton pack et tes courses restantes.';

  @override
  String get courierMembershipOn => 'Active';

  @override
  String get courierMembershipOff => 'Pas encore active';

  @override
  String get courierCurrentPackLine => 'Pack en cours';

  @override
  String get courierNoPack => 'Aucun';

  @override
  String get courierRidesLeftLine => 'Courses restantes';

  @override
  String get courierPacksTitle => 'Les packs';

  @override
  String get courierCurrentPack => 'En cours';

  @override
  String courierPackExhaustedOutside(String gain) {
    return 'Cette course te rapporte $gain. Une fois ton pack renouvelé hors de l’application, tu pourras en accepter de nouvelles.';
  }

  @override
  String get offiInvoiceBySales =>
      'Votre abonnement et votre crédit vous sont facturés par votre commercial Pokou : vous recevez une facture. Aucun paiement ne se fait dans l’application.';

  @override
  String get officineRegPerYear => 'à l’année';

  @override
  String get offiInvoiceBySalesShort =>
      'Facture envoyée par votre commercial Pokou';

  @override
  String get courierLicenceQuestion => 'As-tu le permis de conduire ?';

  @override
  String get courierLicenceA => 'Permis A · moto';

  @override
  String get courierLicenceB => 'Permis B · voiture';

  @override
  String get courierNoLicence => 'Je n’ai pas de permis';

  @override
  String get courierTransportCarTitle => 'Voiture';

  @override
  String get courierLicenceARequired => 'permis A requis';

  @override
  String get courierLicenceBRequired => 'permis B requis';

  @override
  String get courierTransportNote2 =>
      'Ton permis est vérifié à l’étape suivante, avec la pièce d’identité. Les courses proposées tiennent compte de ton moyen de transport. Le mode coursier n’est pas accessible avant 18 ans.';

  @override
  String courierLicenceShot(String licence) {
    return 'Photographier ton permis $licence';
  }

  @override
  String courierLicenceShotHint(String licence) {
    return 'Recto, catégorie $licence visible';
  }

  @override
  String get courierNoLicenceTitle => 'Sans permis';

  @override
  String get courierNoLicenceLead =>
      'Pour livrer à moto ou en voiture, il faut le permis qui correspond : A pour la moto, B pour la voiture. Voici pourquoi on ne fait pas d’exception.';

  @override
  String get courierNoLicenceLawTitle => 'C’est la loi';

  @override
  String get courierNoLicenceLawBody =>
      'Au Togo comme en Côte d’Ivoire, conduire une moto ou une voiture sans permis est interdit. Ta moto peut être saisie.';

  @override
  String get courierNoLicenceInsTitle => 'Ton assurance';

  @override
  String get courierNoLicenceInsBody =>
      'Sans permis, l’assureur peut se retourner contre toi après un accident : tu risquerais de payer les dégâts toi-même.';

  @override
  String get courierNoLicenceWaitTitle => 'Ceux qui t’attendent';

  @override
  String get courierNoLicenceWaitBody =>
      'Des patients attendent leurs médicaments, des clients leurs colis. Chaque course doit arriver sans danger, pour eux comme pour toi.';

  @override
  String get courierNoLicenceNow => 'Tu peux livrer dès maintenant';

  @override
  String get courierNoLicenceLater =>
      'Le jour où tu as ton permis, ajoute-le dans ton profil coursier : après vérification, tu reçois aussi les courses à moto ou en voiture.';

  @override
  String get courierNoLicenceGo => 'Livrer à vélo ou à pied';

  @override
  String get courierHaveLicence => 'J’ai un permis';

  @override
  String courierPackOffered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count courses offertes',
      one: '1 course offerte',
    );
    return '$_temp0';
  }

  @override
  String get courierPackExactTen => 'Le prix exact de 10 % des courses';

  @override
  String get courierCarryNote =>
      'Si Honam ne te propose pas assez de courses, ton crédit restant passe au mois suivant et Honam t’offre un mois de Win Pokou. Si tu refuses 3 courses proposées, ton crédit reste reporté mais l’adhésion du mois est due.';

  @override
  String courierPackSpentSubtitle(String month) {
    return 'Win Pokou · $month';
  }

  @override
  String courierPackSpentBody(int done, String amount) {
    return '$done courses livrées sur $done ce mois-ci, $amount gagnés. Tu reçois de nouvelles courses dès qu’un pack est actif.';
  }

  @override
  String courierPackSpentNote(String month) {
    return 'Ton adhésion Win Pokou de $month est active. Une course en cours n’est jamais coupée.';
  }

  @override
  String get courierPackSpentCardSub =>
      'Tu reçois de nouvelles courses dès qu’un pack est actif';

  @override
  String get honamMyPosition => 'Ma position';

  @override
  String get honamAnotherAddress => 'Une autre adresse';

  @override
  String get honamSortedFromPosition =>
      'Triées par distance depuis ta position';

  @override
  String get honamNearAddress => 'Pharmacies près de cette adresse';

  @override
  String get honamSearchAction => 'Chercher';

  @override
  String get honamRelativeHint =>
      'Pour un proche dans une autre ville ou un autre pays.';

  @override
  String get honamPlaceTitle => 'Adresse ou quartier de ton proche';

  @override
  String get honamPlaceHint => 'Quartier, ville ou pays';

  @override
  String get honamPlaceNone => 'Aucun lieu trouvé';

  @override
  String get honamChange => 'Changer';

  @override
  String get honamSearchTitle => 'Chercher une pharmacie';

  @override
  String get honamSearchSub => 'Recherche manuelle, si un produit manque';

  @override
  String get honamSearchHint => 'Une pharmacie ou un quartier';

  @override
  String get honamFilterNearest => 'Les plus proches';

  @override
  String get honamFilterOnDuty => 'De garde';

  @override
  String honamSearchAround(String place) {
    return 'Autour de $place, du plus proche au plus loin';
  }

  @override
  String get honamSearchStockNote =>
      'Honam ne connaît pas les stocks : la pharmacie confirme la disponibilité dans son devis. La même photo d’ordonnance est envoyée.';

  @override
  String get honamSearchNone => 'Aucune pharmacie trouvée';

  @override
  String get honamPMissingElse => 'Chercher le produit ailleurs';

  @override
  String honamPMissingElseBody(String amount) {
    return 'Tu reçois le reste et la pharmacie te rembourse $amount. Honam t’ouvre la recherche des pharmacies proches qui l’ont.';
  }

  @override
  String get hnxEmergencyScreenTitle => 'Urgences';

  @override
  String get hnxEmergencyScreenSub => 'Numéros des secours du pays';

  @override
  String get hnxEmergencyFootnote =>
      'Les numéros s’affichent selon le pays où tu te trouves. En Côte d’Ivoire par exemple : police 170, pompiers 180, SAMU 185.';

  @override
  String get honamAbroadLink => 'Tu paies depuis l’étranger ?';

  @override
  String get honamAbroadLinkSub =>
      'Avec un service de transfert vers Mobile Money';

  @override
  String get honamAbroadTitle => 'Payer depuis l’étranger';

  @override
  String honamAbroadCurrency(String dial) {
    return 'Ta devise · d’après ton numéro $dial';
  }

  @override
  String get honamAbroadAmount => 'Montant à faire recevoir par la pharmacie';

  @override
  String honamAbroadRate(String amount) {
    return '≈ $amount · taux fixe : 1 € = 655,957 FCFA · hors frais';
  }

  @override
  String get honamAbroadStep1 => 'Ouvre ton appli de transfert';

  @override
  String get honamAbroadStep1Sub =>
      'Un service qui livre sur Mobile Money au Togo, ou l’appli de ton Mobile Money';

  @override
  String get honamAbroadStep2 => 'Envoie à la pharmacie';

  @override
  String honamAbroadStep2Sub(String wallet, String amount) {
    return '$wallet, $amount à recevoir';
  }

  @override
  String get honamAbroadStep3 => 'Indique la référence';

  @override
  String honamAbroadStep3Sub(String reference) {
    return '$reference, puis reviens ici';
  }

  @override
  String get honamAbroadStep3Empty =>
      'Celle du SMS de confirmation, puis reviens ici';

  @override
  String get honamAbroadNote =>
      'Pokou ne transfère pas l’argent. La pharmacie confirme à réception du montant en FCFA, puis prépare la commande. Les frais de ton service restent à ta charge.';

  @override
  String get honamAbroadSent => 'J’ai envoyé le paiement';

  @override
  String get courierPackSpentTitle => 'Pack épuisé';

  @override
  String get assimeMessagesSubtitle => 'Tes échanges sur les annonces';

  @override
  String assimeMessagesBuying(int count) {
    return 'J’achète · $count';
  }

  @override
  String assimeMessagesSelling(int count) {
    return 'Je vends · $count';
  }

  @override
  String get assimeMessagesNote =>
      'Les messages liés à une annonce restent ici, dans Assimé : ils ne se mêlent pas à tes discussions Pokou. Ton numéro n’est jamais montré.';

  @override
  String get assimeMessagesSearchHint => 'Article ou personne';

  @override
  String get assimeMessagesNoMatch =>
      'Aucun échange ne correspond à ta recherche.';

  @override
  String assimeCodeIntro(String seller) {
    return '$seller a validé la remise de l’article. Voici ton code de validation :';
  }

  @override
  String assimeCodeGive(String seller) {
    return 'Donne-le au vendeur seulement quand tu as l’article en main. Il clôt la vente, puis tu pourras noter $seller.';
  }

  @override
  String assimeRateInviteCode(String price, String seller) {
    return 'Vente clôturée avec ton code : tu as acheté cet article $price. Note $seller.';
  }

  @override
  String get assimeHandoverPick =>
      'Tu es face à l’acheteur ? Choisis-le : il reçoit un code de validation à te donner pour clôturer la vente.';

  @override
  String assimeCloseWith(String product, String buyer) {
    return '$product · avec $buyer';
  }

  @override
  String assimeCloseDelivered(String time) {
    return 'Commande validée et livrée · $time';
  }

  @override
  String assimeCloseSent(String buyer) {
    return '$buyer vient de recevoir un code de validation dans votre discussion Assimé.';
  }

  @override
  String assimeCloseAsk(int digits, String buyer) {
    return 'Demande-lui le code à $digits chiffres et saisis-le : la vente se clôt et $buyer est invité à te noter.';
  }

  @override
  String assimeCloseFinalPrice(String price) {
    return 'Prix final : $price, visible seulement de toi et de l’acheteur.';
  }

  @override
  String get assimeCloseSafety =>
      'Remets l’article en main propre, dans un lieu public. Pokou n’encaisse aucun paiement et ne te demandera jamais ton code secret Mobile Money.';

  @override
  String assimeCloseNoCode(String buyer) {
    return '$buyer n’a pas reçu de code ?';
  }

  @override
  String onbStepOf(String step, String total) {
    return 'Étape $step sur $total';
  }

  @override
  String get ageBirthTitle => 'Ta date de naissance';

  @override
  String get ageBirthLabel => 'Ta date de naissance';

  @override
  String get ageBirthHint => 'jj / mm / aaaa';

  @override
  String get ageBirthWhy =>
      'Pokou demande ta date de naissance pour adapter l’application à ton âge.';

  @override
  String get ageBirthPrivacy =>
      'Ta date de naissance ne sera visible par personne. Tu pourras la corriger une seule fois.';

  @override
  String get ageBirthInvalid => 'Cette date de naissance n’est pas valide.';

  @override
  String get ageBirthRequired => 'Indique ta date de naissance pour continuer.';

  @override
  String get ageBirthLocked =>
      'La date de naissance ne se corrige qu’une fois. Écris au support : il la corrige au vu de ta pièce d’identité.';

  @override
  String parTeenNoticeTitle(int age) {
    return 'Tu as $age ans';
  }

  @override
  String get parTeenNoticeBody =>
      'Jusqu’à tes 18 ans, un parent t’accompagne sur Pokou. Il règle avec toi qui peut t’écrire et ce que tu partages. Il ne lit jamais tes messages.';

  @override
  String get parContinueWithParent => 'Continuer avec un parent';

  @override
  String ageReservedTitle(String module) {
    return '$module s’ouvre à tes 18 ans';
  }

  @override
  String get ageReservedKoryIntro =>
      'Cagnottes, cotisations et tontines font circuler de l’argent : elles sont réservées aux 18 ans et plus, comme Assimé, Honam et Pokou certifié.';

  @override
  String ageReservedOtherIntro(String module) {
    return '$module est réservé aux 18 ans et plus.';
  }

  @override
  String get ageReservedCanTeen =>
      'Tu peux déjà discuter, appeler, partager tes statuts et regarder Griot.';

  @override
  String get ageReservedCanChild =>
      'Tu peux déjà discuter et appeler avec les personnes que ton parent a choisies.';

  @override
  String get ageReservedBack => 'Retour aux discussions';

  @override
  String get ageReservedNote =>
      'Ta date de naissance ne s’affiche jamais. Une erreur ? Écris au support : il la corrige au vu de ta pièce d’identité.';

  @override
  String get griotTitle => 'Griot';

  @override
  String get griotSubtitle => 'Nos histoires en vidéo';

  @override
  String get griotHeroKicker => 'Les séries Pokou';

  @override
  String get griotHeroTitle => 'Nos histoires, nos codes, racontés en vidéo';

  @override
  String get griotHeroBody => 'Pour tous les âges.';

  @override
  String get griotAll => 'Tout';

  @override
  String griotEpisodeOf(String series, int number) {
    return '$series · épisode $number';
  }

  @override
  String griotMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get griotEmpty => 'Aucun épisode pour le moment.';

  @override
  String get griotLoadFailed =>
      'Impossible de charger Griot. Réessaie dans un instant.';

  @override
  String get griotHomeTitle => 'Griot · Les séries Pokou';

  @override
  String griotNewEpisode(String series) {
    return 'Nouvel épisode · $series';
  }

  @override
  String get griotPlayError => 'Impossible de lire cette vidéo.';

  @override
  String get griotWatchYoutube => 'Regarder sur YouTube';

  @override
  String get parPairingTitle => 'Avec ton parent';

  @override
  String get parPairingStep => 'Inscription · étape 4 sur 4';

  @override
  String get parPairingIntro =>
      'Montre ce code à ton parent. Il le scanne avec son propre téléphone.';

  @override
  String get parPairingValid => 'Valable 10 minutes';

  @override
  String get parPairingExpired => 'Ce code n’est plus valable';

  @override
  String get parPairingStep1 => 'Ton parent ouvre Pokou';

  @override
  String get parPairingStep1Sub =>
      'Plus, puis Contrôle parental, puis Accompagner un enfant';

  @override
  String get parPairingStep2 => 'Il scanne ce code';

  @override
  String get parPairingStep2Sub => 'Il confirme être ton parent et majeur';

  @override
  String get parPairingStep3 => 'Il choisit un code PIN';

  @override
  String get parPairingStep3Sub => 'Ce code protège tes réglages';

  @override
  String get parPairingScanned => 'Mon parent a scanné';

  @override
  String get parPairingNotYet =>
      'Ton parent n’a pas encore confirmé. Demande-lui de scanner ce code.';

  @override
  String get parPairingNewCode => 'Afficher un nouveau code';

  @override
  String get parPairingInvite => 'Mon parent n’a pas Pokou : l’inviter par SMS';

  @override
  String get parInviteSms =>
      'Je m’inscris sur Pokou et j’ai besoin de toi pour activer mon contrôle parental. Télécharge Pokou : https://pokou.app';

  @override
  String get parMoreRow => 'Contrôle parental';

  @override
  String get parMoreRowSub => 'Accompagner un enfant';

  @override
  String get parHubTitle => 'Contrôle parental';

  @override
  String parHubSubtitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enfants accompagnés',
      one: '1 enfant accompagné',
    );
    return '$name · $_temp0';
  }

  @override
  String get parHubSubtitleNone => 'Aucun enfant accompagné';

  @override
  String get parHubEmpty =>
      'Accompagne un enfant de moins de 18 ans : tu règles qui peut lui écrire et ce qu’il voit, et tu reçois des alertes. Tu ne lis jamais ses messages.';

  @override
  String get parHubAdd => 'Accompagner un enfant';

  @override
  String get parHubPrivacy =>
      'Tu vois ce qui change sur son compte, jamais ses messages ni ses appels : ils restent chiffrés de bout en bout.';

  @override
  String parChildTitle(String name, int age) {
    return '$name · $age ans';
  }

  @override
  String parChildSince(String date) {
    return 'Contrôle actif depuis le $date · jusqu’à ses 18 ans';
  }

  @override
  String parRequestTitle(String name) {
    return '$name demande ton accord';
  }

  @override
  String parRequestBody(String other) {
    return 'Recevoir les messages de $other, qui n’est pas dans ses contacts.';
  }

  @override
  String get parRequestRefuse => 'Refuser';

  @override
  String get parRequestAccept => 'Accepter avec mon PIN';

  @override
  String get parAlerts => 'Alertes';

  @override
  String get parAlertsNone => 'Rien à signaler pour le moment.';

  @override
  String parAlertContact(String name, String detail) {
    return '$name a ajouté $detail';
  }

  @override
  String parAlertGroup(String name, String detail) {
    return '$name a rejoint « $detail »';
  }

  @override
  String parAlertName(String name, String detail) {
    return '$name a changé son nom : $detail';
  }

  @override
  String parAlertPhoto(String name) {
    return '$name a changé sa photo';
  }

  @override
  String get parAlertKindContact => 'nouveau contact';

  @override
  String get parAlertKindGroup => 'nouveau groupe';

  @override
  String get parAlertKindProfile => 'profil';

  @override
  String get parScanTitle => 'Accompagner un enfant';

  @override
  String get parScanSubtitle => 'Contrôle parental';

  @override
  String get parScanIntro =>
      'Scanne le code affiché sur le téléphone de ton enfant.';

  @override
  String get parScanManual => 'Le code ne se lit pas ?';

  @override
  String get parScanManualHint => 'Saisis le code';

  @override
  String get parScanNoCamera =>
      'La caméra n’est pas disponible. Saisis le code affiché sur le téléphone de ton enfant.';

  @override
  String parConfirmTitle(String name) {
    return 'Accompagner $name';
  }

  @override
  String parConfirmAsks(int age) {
    return '$age ans · demande que tu l’accompagnes';
  }

  @override
  String get parConfirmParent => 'Je suis son parent ou son représentant légal';

  @override
  String get parConfirmAdult => 'J’ai plus de 18 ans';

  @override
  String get parConfirmChecks =>
      'Confirme que tu es son parent (ou représentant légal) et majeur.';

  @override
  String get parConfirmPinTitle => 'Ton code PIN parental';

  @override
  String get parPinLabel => 'Code PIN (6 chiffres)';

  @override
  String get parPinAgain => 'Confirme ton code PIN';

  @override
  String parConfirmPinHelp(String name) {
    return 'Il protège les réglages de $name. Pour assouplir un réglage, il faudra ce code ; $name peut toujours en durcir un seul.';
  }

  @override
  String get parPinSix => 'Le code PIN compte 6 chiffres.';

  @override
  String get parPinMismatch => 'Les deux codes PIN ne sont pas identiques.';

  @override
  String get parPinWrong => 'Code PIN parental incorrect.';

  @override
  String get parPinLocked => 'Trop d’essais. Réessaie dans quelques minutes.';

  @override
  String get parParentMustBeAdult => 'Un parent doit avoir 18 ans ou plus.';

  @override
  String parSettingsTitle(String name) {
    return 'Les réglages de $name';
  }

  @override
  String get parSettingsProtected => 'Protégés par ton code PIN';

  @override
  String get parWho => 'Qui peut écrire et appeler';

  @override
  String get parWhoContacts => 'Ses contacts';

  @override
  String get parWhoContactsSub => 'Les autres attendent ton accord';

  @override
  String get parWhoApproved => 'Seulement les contacts que j’approuve';

  @override
  String get parPrivacy => 'Confidentialité';

  @override
  String get parGroups => 'Groupes';

  @override
  String get parGroupsSub => 'Seuls ses contacts l’ajoutent';

  @override
  String get parProfile => 'Photo, statuts et « vu à »';

  @override
  String get parProfileSub => 'Visibles par ses contacts';

  @override
  String get parServices => 'Services';

  @override
  String get parStatuses => 'Statuts';

  @override
  String get parGriot => 'Griot, nos histoires en vidéo';

  @override
  String get parBaba => 'Baba, contenu adapté aux jeunes';

  @override
  String get parClosedNote =>
      'Kory, Assimé, Honam et Pokou certifié restent fermés jusqu’à ses 18 ans.';

  @override
  String get parChildRule =>
      'Avant 13 ans, le compte est géré par le parent : messages et appels seulement, avec les contacts que tu approuves. Kory, Assimé, Honam et Pokou certifié restent fermés jusqu’à ses 18 ans.';

  @override
  String get parActivate => 'Activer le contrôle parental';

  @override
  String get parUnlinkTitle => 'Arrêter l’accompagnement';

  @override
  String get parUnlinkBody =>
      'Le compte de ton enfant restera fermé jusqu’à ce qu’un parent reprenne le contrôle (ou jusqu’à ses 18 ans).';

  @override
  String get parUnlinkConfirm => 'Arrêter';

  @override
  String parPlusBanner(String parent) {
    return 'Contrôle parental · avec $parent';
  }

  @override
  String get parPlusBannerSub => 'Tes messages restent privés';

  @override
  String get parPlusBannerNone => 'Contrôle parental';

  @override
  String get parPlusBannerNoneSub =>
      'Un parent doit t’accompagner : affiche ton code';

  @override
  String get parServicesOpenAt18 =>
      'Kory, Honam, Assimé et les autres services s’ouvrent à tes 18 ans.';

  @override
  String get parNoParentTitle => 'Un parent doit t’accompagner';

  @override
  String get parNoParentBody =>
      'Affiche ton code : tes messages et tes appels s’ouvrent quand il l’a scanné.';

  @override
  String parManagedBy(String parent) {
    return 'Compte géré par $parent';
  }

  @override
  String get parManagedBody =>
      'Seuls les contacts choisis par ton parent t’écrivent et t’appellent.';

  @override
  String get parManagedFooter =>
      'Pas de statuts ni d’autres services avant 13 ans. Griot est sur ton accueil, si ton parent l’autorise. Une nouvelle personne veut t’écrire ? Ta demande part chez ton parent : il accepte ou refuse.';

  @override
  String get parPendingTitle => 'Message en attente';

  @override
  String parPendingTile(String other) {
    return '$other a essayé de t’écrire';
  }

  @override
  String get parPendingBody =>
      'Cette personne a essayé de t’écrire. Avec ton parent, vous avez choisi qui peut le faire : elle pourra t’écrire si ton parent accepte.';

  @override
  String get parRequestScreenTitle => 'Demande de message';

  @override
  String get parRequestUnknown => 'Numéro inconnu';

  @override
  String get parRequestNotContact => 'pas dans tes contacts';

  @override
  String get parAskParent => 'Demander à mon parent';

  @override
  String get parAskParentSent => 'La demande est partie chez ton parent.';

  @override
  String get parBlockReport => 'Bloquer et signaler';

  @override
  String get parRequestAdvice =>
      'Si quelqu’un te met mal à l’aise, bloque-le et parles-en à ton parent ou à un adulte de confiance.';

  @override
  String get parMineTitle => 'Mon contrôle parental';

  @override
  String get parMineIntro =>
      'Ton parent règle ton compte. Il voit ce qui change (nouveau contact, groupe, nom, photo), jamais tes messages.';

  @override
  String get parMineLoosen =>
      'Tu peux fermer un réglage seul. Pour en rouvrir un, ton parent doit le faire avec son code PIN.';

  @override
  String get proofKeptLead => 'Message supprimé, resté visible :';

  @override
  String proofDeletedByAuthorAt(String time) {
    return 'Supprimé par son auteur à $time';
  }

  @override
  String proofReadySubtitlePages(String name, String pages, String size) {
    return '$name · $pages pages · $size Ko';
  }

  @override
  String get proRecentStatus => 'Statut récent';

  @override
  String welcomeBackBadgeActive(String badge) {
    return 'badge $badge actif';
  }

  @override
  String get badgeCertifiedLabel => 'Pokou certifié';

  @override
  String get certPitchIdentity =>
      'Ton identité vérifiée, et la trace de ce qu\'on t\'écrit.';

  @override
  String get certAdvIdentityTitle => 'Une identité vérifiée';

  @override
  String get certAdvIdentityBody =>
      'Pokou vérifie ta pièce d\'identité. Tu montres ensuite ton nom vérifié, ou ton pseudo avec le badge.';

  @override
  String get certOfferFooter =>
      'L\'essai commence par la vérification de ta pièce d\'identité. Le badge s\'affiche quand ton abonnement est activé.';

  @override
  String get certOfferFooterIos =>
      'Après la vérification de ta pièce, tu confirmes l\'essai avec l\'App Store. Résiliable dans les réglages de l\'iPhone, au moins 24 h avant la fin de la période.';

  @override
  String get certAfterTrial => 'Après l\'essai d\'un mois';

  @override
  String certPricePerMonth(String price) {
    return '$price par mois';
  }

  @override
  String certPricePerYear(String price) {
    return '$price par an';
  }

  @override
  String certSubscribeIos(String price) {
    return 'S\'abonner · $price';
  }

  @override
  String get certRestorePurchases => 'Restaurer mes achats';

  @override
  String get certPurchaseFailed => 'L\'achat n\'a pas abouti.';

  @override
  String get certPurchasePending => 'Achat en attente d\'approbation.';

  @override
  String get certStoreUnavailable =>
      'L\'App Store n\'est pas disponible pour le moment.';

  @override
  String get certIdTitle => 'Vérifier ton identité';

  @override
  String get certIdSubtitle => 'Pokou certifié · avant l\'essai';

  @override
  String get certIdIntro =>
      'Choisis ta pièce et photographie-la. Pas de selfie : la pièce suffit.';

  @override
  String get certIdCni => 'CNI';

  @override
  String get certIdPassport => 'Passeport';

  @override
  String get certIdVoter => 'Carte d\'électeur';

  @override
  String get certIdFrontAdd => 'Photographier le recto';

  @override
  String get certIdFrontDone => 'Recto · lisible';

  @override
  String get certIdBackAdd => 'Photographier le verso';

  @override
  String get certIdBackDone => 'Verso · lisible';

  @override
  String get certIdNameLabel => 'Nom lu sur ta pièce';

  @override
  String get certIdNameHint =>
      'Une erreur de lecture ? Reprends la photo du recto.';

  @override
  String get certIdConsent =>
      'J\'accepte que Pokou vérifie ma pièce pour certifier mon identité.';

  @override
  String get certIdPrivacy =>
      'Ta pièce sert seulement à cette vérification. Elle est chiffrée et supprimée 30 jours après la décision ; Pokou ne garde que ton nom vérifié et la date.';

  @override
  String get certIdSend => 'Envoyer ma pièce';

  @override
  String get certIdPendingTitle => 'Vérification en cours';

  @override
  String certIdPendingBody(String hours) {
    return 'Le support vérifie ta pièce sous $hours h. Tu reçois une notification dès la décision, et ton essai d\'un mois commence alors.';
  }

  @override
  String get certIdRejectedTitle => 'Pièce à renvoyer';

  @override
  String certIdRejectedBody(String note) {
    return 'Ta pièce n\'a pas pu être vérifiée : « $note ».';
  }

  @override
  String get certIdResend => 'Envoyer une autre pièce';

  @override
  String get certIdChoose => 'Prendre une photo';

  @override
  String get certIdFromGallery => 'Choisir dans la galerie';

  @override
  String get certDisplayTitle => 'Nom vérifié ou pseudo';

  @override
  String get certDisplaySubtitle => 'Pokou certifié · ce que voient les autres';

  @override
  String certIdVerifiedLine(String name) {
    return 'Identité vérifiée : $name';
  }

  @override
  String get certDisplayWho => 'Ce que voient tes contacts et tes groupes';

  @override
  String get certDisplayName => 'Mon nom vérifié';

  @override
  String get certDisplayNameSub => 'Ton nom, tel qu\'il figure sur ta pièce';

  @override
  String get certDisplayPseudo => 'Mon pseudo';

  @override
  String certDisplayPseudoSub(String name) {
    return '$name · modifiable dans ton profil';
  }

  @override
  String get certDisplayNote =>
      'Avec ton pseudo, chacun sait que ton identité est vérifiée, sans voir ton nom. L\'export daté du mode preuve porte toujours ton nom vérifié. Avec le Pro, le nom commercial et « Géré par » restent affichés.';

  @override
  String get certDisplayShownLabel => 'Affiché';

  @override
  String get certDisplayShownName => 'Nom vérifié';

  @override
  String get certDisplayShownPseudo => 'Identité vérifiée';

  @override
  String get certDisplayRow => 'Nom vérifié ou pseudo';

  @override
  String get certDisplayRowSub => 'Choisis ce que voient les autres';

  @override
  String get certBadgeActiveBodyId =>
      'Tes contacts voient ton badge d\'identité vérifiée.';

  @override
  String get certIdentityVerifiedSub => 'Identité vérifiée · carte d\'identité';

  @override
  String get certActiveUntilLabel => 'Actif jusqu\'au';

  @override
  String get certPauseRow => 'Mettre ma certification en pause';

  @override
  String certPauseRowSub(String date) {
    return 'Réactivable jusqu\'au $date';
  }

  @override
  String get certPauseAppbar => 'Mettre en pause';

  @override
  String get certPauseHeading => 'Mettre ta certification en pause ?';

  @override
  String get certPauseSub =>
      'Tu la réactives quand tu veux, jusqu\'à la fin de ton abonnement.';

  @override
  String get certPauseDuring => 'Pendant la pause, on masque';

  @override
  String get certPauseHideBadge => 'Ton badge d\'identité vérifiée';

  @override
  String get certPauseHideProof =>
      'Le mode preuve des nouveaux messages et l\'export daté';

  @override
  String certPauseWarn(String date) {
    return 'La pause ne prolonge pas ton abonnement : il se termine le $date, en pause ou non.';
  }

  @override
  String get certPauseAction => 'Mettre en pause';

  @override
  String get certHeldAppbarSub => 'En pause';

  @override
  String get certHeldTitle => 'Ta certification est en pause';

  @override
  String certHeldSince(String date) {
    return 'Depuis le $date. Tes contacts ne voient plus ton badge.';
  }

  @override
  String get certHeldUntil => 'Abonnement jusqu\'au';

  @override
  String get certHeldReactivable => 'Réactivable encore';

  @override
  String certHeldDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
      zero: 'moins d\'un jour',
    );
    return '$_temp0';
  }

  @override
  String get certHeldPausedLabel => 'En pause';

  @override
  String certHeldNote(String date) {
    return 'Après le $date, la pause s\'arrête avec ton abonnement. Pokou certifié Pro se met en pause de la même façon : badge Pro et profil Pro masqués.';
  }

  @override
  String get certHeldResume => 'Réactiver ma certification';

  @override
  String get certStoppedTitle => 'Badge arrêté';

  @override
  String certStoppedBody(String due, String since, String days) {
    return 'Ton abonnement n\'a pas été renouvelé le $due. Ton badge est masqué depuis le $since, après $days jours de grâce.';
  }

  @override
  String get certStoppedStopped => 'Ce qui est arrêté';

  @override
  String get certStoppedBadge => 'Le badge d\'identité vérifiée';

  @override
  String get certStoppedNote =>
      'Ton badge s\'affiche de nouveau dès que ton abonnement est renouvelé.';

  @override
  String get certUnderstood => 'Compris';

  @override
  String get certWithBadge => 'Avec ton badge';

  @override
  String get certWithoutBadge => 'Sans badge';

  @override
  String get certWithBadgeShown =>
      'Ton badge s\'affiche, avec ton nom vérifié par ta pièce d\'identité';

  @override
  String get certNoPurchaseHere =>
      'Ton abonnement se gère hors de l\'application.';

  @override
  String get proStepActivateTitle =>
      'Ton abonnement s\'active, ton badge s\'affiche';

  @override
  String get proStepActivateBody => 'Rien à régler avant la validation';

  @override
  String get proStepActivateBadge => 'Activation et badge Pro';

  @override
  String get proNameShownAfterActivation =>
      'Ton nom commercial s\'affiche dès l\'activation';

  @override
  String get proReplacesCertifiedNoDouble =>
      'Ton badge Pokou certifié s\'arrête : le badge Pro le remplace, sans double abonnement.';

  @override
  String get proPendingKeepShort =>
      'En attendant, tu gardes ton badge Pokou certifié, tes discussions et le mode preuve.';

  @override
  String get proofEphemeralStops =>
      'Les messages éphémères s\'arrêtent dans cette discussion.';

  @override
  String get proofEphemeralStopsGroup =>
      'Les messages éphémères s\'arrêtent dans ce groupe.';

  @override
  String get certIdCniLong => 'Carte d\'identité';

  @override
  String certIdVerifiedOn(String document, String date) {
    return '$document · le $date';
  }

  @override
  String get hnxEmergencyMore => 'Autres numéros du pays';

  @override
  String get hnxEmergencyWarning =>
      'Pokou n’est pas un service d’urgence : appelle directement les secours. L’appel part de ton téléphone, sans passer par Pokou.';

  @override
  String get hnxEmergencyByPhone => 'D’après ton numéro';

  @override
  String hnxEmergencyByPosition(String place) {
    return 'Détecté par ta position · $place';
  }

  @override
  String get hnxEmergencyChosen => 'Choisi par toi';

  @override
  String get hnxEmergencyPickCountry => 'Choisis le pays';

  @override
  String get honamCurrencyEur => 'Euro';

  @override
  String get honamCurrencyXof => 'Franc CFA';

  @override
  String get honamPlaceSearching => 'Recherche du lieu…';

  @override
  String courierEarnRange(String min, String max) {
    return '$min à $max';
  }

  @override
  String get courierEarnCaption =>
      'par course selon la distance, versés sur ton compte Mobile Money, quand tu veux, près de chez toi';

  @override
  String get courierOffered => 'Offert';

  @override
  String offiPricePerMonth(String amount) {
    return '$amount par mois';
  }

  @override
  String offiPriceLaunchPerMonth(String amount) {
    return '$amount par mois · offre de lancement';
  }

  @override
  String offiPriceWetriThen(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Pendant $months mois',
      one: 'Pendant 1 mois',
    );
    return '$_temp0, puis $amount par mois';
  }

  @override
  String offiPriceWetriThenFrom(int months, String amount, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Pendant $months mois',
      one: 'Pendant 1 mois',
    );
    return '$_temp0, puis $amount par mois à partir du $date';
  }

  @override
  String offiPriceWetriThenShort(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'pendant $months mois',
      one: 'pendant 1 mois',
    );
    return '$_temp0, puis $amount par mois';
  }

  @override
  String offiPricePerYear(String amount) {
    return '$amount par an';
  }

  @override
  String offiPriceEpeThen(String amount, String after) {
    return '$amount pour les 12 premiers mois, puis $after par an au renouvellement';
  }

  @override
  String offiPriceFirstYear(String amount) {
    return '$amount la 1re année';
  }

  @override
  String offiPriceEpeThenShort(String after) {
    return 'pour les 12 premiers mois, puis $after par an au renouvellement';
  }

  @override
  String get offiPriceLaunchNote =>
      'Offre de lancement réservée aux pharmacies légalement autorisées à exercer, pour une première souscription dans les 90 jours suivant le lancement officiel de Honam. Aucun paiement dans l’application : après la vérification, votre commercial vous envoie la facture.';

  @override
  String get deskNavCommunities => 'Communautés';

  @override
  String get deskNavMedia => 'Médias';

  @override
  String get deskNavStarred => 'Favoris';

  @override
  String get deskYourCommunities => 'Tes communautés';

  @override
  String get deskYouMenu => 'Options du compte';

  @override
  String get deskMenuTheme => 'Thème';

  @override
  String get deskThemeSystem => 'Comme l\'ordinateur';

  @override
  String get deskThemeLight => 'Clair';

  @override
  String get deskThemeDark => 'Sombre';

  @override
  String get deskMenuShortcuts => 'Raccourcis clavier';

  @override
  String get deskMenuLogout => 'Déconnecter cet ordinateur';

  @override
  String get deskCollapseSidebar => 'Réduire la barre latérale';

  @override
  String get deskExpandSidebar => 'Déplier la barre latérale';

  @override
  String get deskNewChat => 'Nouvelle discussion';

  @override
  String get deskChatsMenu => 'Plus d\'options';

  @override
  String get deskSearchHint => 'Demander à Baba ou rechercher';

  @override
  String deskAskBaba(Object query) {
    return 'Demander à Baba : « $query »';
  }

  @override
  String get deskFilterAll => 'Toutes';

  @override
  String get deskFilterUnread => 'Non lues';

  @override
  String get deskFilterFavorites => 'Favoris';

  @override
  String get deskFilterGroups => 'Groupes';

  @override
  String deskNoResults(Object query) {
    return 'Aucune discussion ne correspond à « $query ».';
  }

  @override
  String get deskChatsEmpty => 'Aucune discussion pour l\'instant.';

  @override
  String get deskChatsError => 'Impossible de charger les discussions.';

  @override
  String get deskMissedVoiceCall => 'Appel vocal manqué';

  @override
  String get deskPinned => 'Épinglée';

  @override
  String get deskMuted => 'En sourdine';

  @override
  String get deskChatOptions => 'Options de la discussion';

  @override
  String get deskActionOpen => 'Ouvrir';

  @override
  String get deskActionPin => 'Épingler';

  @override
  String get deskActionUnpin => 'Désépingler';

  @override
  String get deskActionMarkRead => 'Marquer comme lue';

  @override
  String get deskActionMarkUnread => 'Marquer comme non lue';

  @override
  String get deskActionMute => 'Mettre en sourdine';

  @override
  String get deskActionUnmute => 'Réactiver les notifications';

  @override
  String get deskActionFavorite => 'Ajouter aux favoris';

  @override
  String get deskActionUnfavorite => 'Retirer des favoris';

  @override
  String get deskActionArchive => 'Archiver';

  @override
  String get deskEmptyTitle => 'Pokou pour ordinateur';

  @override
  String get deskEmptyBody =>
      'Envoie et reçois des messages sans sortir ton téléphone. Choisis une discussion à gauche pour commencer.';

  @override
  String get deskEncrypted =>
      'Tes messages personnels sont chiffrés de bout en bout';

  @override
  String get deskVoiceCall => 'Appel vocal';

  @override
  String get deskVideoCall => 'Appel vidéo';

  @override
  String get deskSearchInChat => 'Rechercher dans la discussion';

  @override
  String get deskChatMenu => 'Menu de la discussion';

  @override
  String get deskCloseChat => 'Fermer la discussion';

  @override
  String get deskComposerHint => 'Écris un message';

  @override
  String get deskAttach => 'Joindre';

  @override
  String get deskEmoji => 'Emoji';

  @override
  String get deskVoiceNote => 'Message vocal';

  @override
  String get deskSend => 'Envoyer';

  @override
  String get deskAttachPhoto => 'Photos et vidéos';

  @override
  String get deskAttachDocument => 'Document';

  @override
  String get deskAttachContact => 'Contact';

  @override
  String get deskAttachPoll => 'Sondage';

  @override
  String get deskMsgReply => 'Répondre';

  @override
  String get deskMsgCopy => 'Copier';

  @override
  String get deskMsgReact => 'Réagir';

  @override
  String get deskMsgForward => 'Transférer';

  @override
  String get deskMsgStar => 'Marquer comme important';

  @override
  String get deskMsgMenu => 'Options du message';

  @override
  String get deskCopied => 'Copié';

  @override
  String deskReplyingTo(Object name) {
    return 'Réponse à $name';
  }

  @override
  String get deskYouLabel => 'Toi';

  @override
  String get deskDemoBadge => 'DÉMO';

  @override
  String get deskDemoBanner =>
      'Mode démo — données fictives, rien n\'est envoyé.';

  @override
  String get deskNotInDemo => 'Pas disponible en mode démo.';

  @override
  String get deskComingSoon => 'Bientôt sur ordinateur.';

  @override
  String get deskSelectItem => 'Choisis un élément dans la liste.';

  @override
  String get deskMyStatus => 'Mon statut';

  @override
  String get deskStatusAdd => 'Touche pour ajouter un statut';

  @override
  String get deskStatusRecent => 'Récents';

  @override
  String get deskStatusViewed => 'Déjà vus';

  @override
  String get deskStatusOpen => 'Choisis un statut pour l\'afficher ici.';

  @override
  String get deskCallsRecent => 'Récents';

  @override
  String get deskCallIncoming => 'Entrant';

  @override
  String get deskCallOutgoing => 'Sortant';

  @override
  String get deskCallMissed => 'Manqué';

  @override
  String get deskCallsHint =>
      'Les appels depuis l\'ordinateur passent par ton micro et ta caméra.';

  @override
  String get deskMediaPhotos => 'Photos et vidéos';

  @override
  String get deskMediaDocs => 'Documents';

  @override
  String get deskMediaLinks => 'Liens';

  @override
  String deskCommunityGroups(int count) {
    return 'Groupes : $count';
  }

  @override
  String get deskBabaIntro =>
      'Pose une question à Baba : résumer une discussion, traduire, écrire un message…';

  @override
  String get deskBabaHint => 'Demande à Baba';

  @override
  String deskBabaDemoAnswer(Object query) {
    return 'Réponse de démonstration : en vrai, Baba répondrait ici à « $query ».';
  }

  @override
  String get deskNewChatSearch => 'Chercher un contact';

  @override
  String get deskShortcutSend => 'Envoyer le message';

  @override
  String get deskShortcutNewline => 'Aller à la ligne';

  @override
  String get deskShortcutSearch => 'Rechercher';

  @override
  String get deskShortcutNewChat => 'Nouvelle discussion';

  @override
  String get deskShortcutClose => 'Fermer';

  @override
  String get deskKeyEnter => 'Entrée';

  @override
  String get deskKeyShift => 'Maj';

  @override
  String get deskKeyEscape => 'Échap';

  @override
  String get deskLinkTitle => 'Utilise Pokou sur ton ordinateur';

  @override
  String get deskLinkStep1 => 'Ouvre Pokou sur ton téléphone';

  @override
  String get deskLinkStep2 => 'Va dans Réglages > Appareils connectés';

  @override
  String get deskLinkStep3 => 'Touche « Connecter un appareil »';

  @override
  String get deskLinkStep4 => 'Scanne ce code avec ton téléphone';

  @override
  String get deskLinkStayConnected => 'Rester connecté';

  @override
  String get deskLinkStayConnectedHint =>
      'Cet ordinateur reste associé après sa fermeture.';

  @override
  String get deskLinkHelp => 'Besoin d\'aide pour te connecter ?';

  @override
  String get deskLinkHelpBody =>
      'Le code change régulièrement. Ton téléphone doit être connecté à Internet. Tu peux déconnecter cet ordinateur à tout moment depuis ton téléphone, dans Réglages > Appareils connectés.';

  @override
  String deskLinkRefreshIn(int seconds) {
    return 'Nouveau code dans $seconds s';
  }

  @override
  String get deskLinkScanned => 'Code scanné';

  @override
  String get deskLinkAwaiting =>
      'Confirme sur ton téléphone pour connecter cet ordinateur.';

  @override
  String get deskLinkLinked => 'Connecté';

  @override
  String get deskLinkExpired => 'Le code a expiré.';

  @override
  String get deskLinkReload => 'Clique pour recharger le code';

  @override
  String get deskLinkUnavailableTitle => 'Bientôt disponible';

  @override
  String get deskLinkUnavailableBody =>
      'L\'association d\'un ordinateur à ton compte n\'est pas encore ouverte. Pour protéger tes messages chiffrés, Pokou ne te connecte pas ici par SMS : ton téléphone ne pourrait plus les lire.';

  @override
  String get deskLinkRejected => 'La connexion a été refusée sur le téléphone.';

  @override
  String get deskLinkNetwork =>
      'Connexion impossible. Vérifie ta connexion Internet.';

  @override
  String get deskLinkFailed => 'La connexion a échoué.';

  @override
  String get deskLinkSimulateScan => 'Simuler un scan (développement)';

  @override
  String get deskLinkOpenDemo => 'Ouvrir la démo';

  @override
  String get deskLinkQrLabel => 'Code QR pour connecter cet ordinateur';

  @override
  String get linkedDevicesConnect => 'Connecter un appareil';

  @override
  String get linkedDevicesIntro =>
      'Utilise Pokou sur ton ordinateur : ouvre Pokou sur l\'ordinateur, puis scanne le code affiché.';

  @override
  String get linkedDevicesComputers => 'Ordinateurs associés';

  @override
  String get linkedDevicesNone => 'Aucun ordinateur associé.';

  @override
  String get linkedDevicesNotReadyTitle => 'Pas encore disponible';

  @override
  String get linkedDevicesNotReadyBody =>
      'L\'association d\'un ordinateur arrive bientôt. D\'ici là, tes messages restent chiffrés et lisibles sur ce téléphone.';

  @override
  String get linkedDevicesPushRow =>
      'Appareils qui reçoivent les notifications';

  @override
  String linkedDevicesLastActive(Object date) {
    return 'Actif le $date';
  }

  @override
  String get linkedDevicesUnlink => 'Déconnecter';

  @override
  String get linkedDevicesUnlinkTitle => 'Déconnecter cet appareil ?';

  @override
  String linkedDevicesUnlinkBody(Object device) {
    return 'Pokou se fermera sur « $device ». Tu pourras le reconnecter en scannant un nouveau code.';
  }

  @override
  String get linkedDevicesUnlinkFailed =>
      'Impossible de déconnecter cet appareil.';

  @override
  String get linkedDevicesScanTitle => 'Scanner le code';

  @override
  String get linkedDevicesScanIntro =>
      'Vise le code affiché sur l\'écran de ton ordinateur.';

  @override
  String get linkedDevicesScanNoCamera =>
      'Caméra indisponible. Autorise l\'accès à la caméra dans les réglages du téléphone.';

  @override
  String get linkedDevicesNotAPokouCode =>
      'Ce n\'est pas un code de connexion Pokou.';

  @override
  String get linkedDevicesConfirmTitle => 'Connecter cet appareil ?';

  @override
  String linkedDevicesConfirmBody(Object device) {
    return '« $device » pourra lire et envoyer des messages en ton nom. Ne scanne qu\'un code affiché sur TON ordinateur.';
  }

  @override
  String get linkedDevicesConfirm => 'Connecter';

  @override
  String get linkedDevicesLinked => 'Appareil connecté.';

  @override
  String get linkedDevicesExpired =>
      'Ce code a expiré. Recharge-le sur l\'ordinateur.';

  @override
  String get linkedDevicesFailed => 'La connexion a échoué. Réessaie.';

  @override
  String get linkedDevicesDevNote =>
      'Service d\'association factice (développement) : rien n\'est envoyé au serveur.';

  @override
  String get deskLinkProvisioning => 'Connexion de cet ordinateur…';

  @override
  String deskLinkSyncing(int count) {
    return 'Récupération de tes messages : $count';
  }

  @override
  String get deskLinkPhoneTooOld =>
      'Mets à jour Pokou sur ton téléphone pour connecter cet ordinateur.';

  @override
  String get deskLinkTooManyDevices =>
      'Trop d\'appareils connectés. Déconnectes-en un depuis ton téléphone.';

  @override
  String get deskLinkUnlinkedRevoked =>
      'Cet ordinateur a été déconnecté depuis ton téléphone.';

  @override
  String get deskLinkUnlinkedInactive =>
      'Cet ordinateur a été déconnecté après une longue inactivité.';

  @override
  String get linkedDevicesNotPrimary =>
      'Seul ton téléphone principal peut connecter un appareil.';

  @override
  String get linkedDevicesTooMany =>
      'Trop d\'appareils connectés. Déconnectes-en un d\'abord.';

  @override
  String get linkedDevicesMain => 'Téléphone principal';

  @override
  String get foldEmptyTitle => 'Choisis une discussion';

  @override
  String get foldEmptyBody => 'Elle s\'ouvrira ici, à côté de la liste.';

  @override
  String get griotRewind => 'Reculer de 10 secondes';

  @override
  String get griotForward => 'Avancer de 10 secondes';

  @override
  String get griotPlay => 'Lire';

  @override
  String get griotPause => 'Mettre en pause';

  @override
  String get watchTitle => 'Montre';

  @override
  String get watchConnected => 'Pokou est installé sur ta montre';

  @override
  String get watchNotInstalled =>
      'Installe Pokou sur ta montre pour l\'utiliser';

  @override
  String get watchSectionContent => 'Contenu';

  @override
  String get watchShowContent => 'Aperçu du contenu sur la montre';

  @override
  String get watchShowContentNote =>
      'Coupé, la montre ne montre que les noms, les heures et les non-lus. Tu peux toujours répondre.';

  @override
  String get watchSectionReplies => 'Réponses rapides';

  @override
  String get watchRepliesNote =>
      'Proposées sur la montre et sous « Répondre » dans les notifications.';

  @override
  String get watchReplyAdd => 'Ajouter une réponse';

  @override
  String get watchReplyEdit => 'Modifier la réponse';

  @override
  String get watchReplyHint => 'Ta réponse';

  @override
  String get watchRepliesReset => 'Rétablir les réponses de Pokou';

  @override
  String get watchSectionData => 'Données sur la montre';

  @override
  String get watchPurge => 'Effacer les données de la montre';

  @override
  String get watchPurgeConfirm =>
      'Les discussions affichées sur la montre seront effacées. Elles reviendront à la prochaine synchronisation.';

  @override
  String get watchPurgeDone => 'Données de la montre effacées';

  @override
  String get watchPrivacyNote =>
      'La montre n\'a pas de clés : ton téléphone lui transmet les messages déjà déchiffrés, par la liaison sécurisée de la montre. Elle ne fonctionne qu\'avec ton téléphone à portée. Les messages restent sur la montre, protégés par son verrouillage, jusqu\'à ce que tu les effaces.';

  @override
  String get watchReplyOnMyWay => 'J\'arrive';

  @override
  String get watchReplyYes => 'Oui';

  @override
  String get watchReplyNo => 'Non';

  @override
  String get watchReplyLater => 'Je te réponds plus tard';

  @override
  String get watchReplyThanks => 'Merci !';

  @override
  String get watchReplyCallMe => 'Appelle-moi';

  @override
  String get watchMessageLocked => '🔒 Message à ouvrir sur le téléphone';

  @override
  String get watchViewOnce => '👁 Vue unique';

  @override
  String watchRepliesMax(int count) {
    return '$count réponses au plus';
  }

  @override
  String get shareInTitle => 'Envoyer à…';

  @override
  String get shareInMyStatus => 'Mon statut';

  @override
  String get shareInMyStatusSubtitle => 'Publier en statut pendant 24 h';

  @override
  String get shareInGroups => 'Groupes';

  @override
  String get shareInGroupsBlockedByParent =>
      'Les groupes sont désactivés par ton parent.';

  @override
  String get shareInContactNotToGroup =>
      'Une fiche contact ne part pas dans un groupe : son numéro y serait vu de tous les membres.';

  @override
  String get shareInChooseHint => 'Choisis jusqu\'à 5 discussions';

  @override
  String shareInSendTo(String names) {
    return 'Envoyer à $names';
  }

  @override
  String shareInSentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyé à $count discussions.',
      one: 'Envoyé à 1 discussion.',
    );
    return '$_temp0';
  }

  @override
  String shareInPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoi impossible vers $count discussions.',
      one: 'Envoi impossible vers 1 discussion.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooLarge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers dépassent 25 Mo : ils ne seront pas envoyés.',
      one: '1 fichier dépasse 25 Mo : il ne sera pas envoyé.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '30 fichiers au plus : $count fichiers ont été laissés de côté.',
      one: '30 fichiers au plus : 1 fichier a été laissé de côté.',
    );
    return '$_temp0';
  }

  @override
  String get shareInTextTruncated =>
      'Le texte dépassait 4 000 caractères : il a été raccourci.';

  @override
  String get shareInNothingToSend =>
      'Rien à envoyer : chaque fichier dépasse 25 Mo.';

  @override
  String get shareInCaptionHint => 'Ajouter une légende…';

  @override
  String get shareInMessageHint => 'Écris ton message…';

  @override
  String get shareInEncryptionBlocked =>
      'Le chiffrement de bout en bout n\'a pas pu être garanti pour une discussion : rien n\'y a été envoyé.';

  @override
  String shareInFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0';
  }

  @override
  String shareInContactCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fiches contact',
      one: '1 fiche contact',
    );
    return '$_temp0';
  }

  @override
  String get shareInNoContactInCard =>
      'Cette fiche ne contient aucun numéro : rien à envoyer.';

  @override
  String get shareInNoResults => 'Aucune discussion ne correspond.';

  @override
  String get griotSearchHint => 'Titre, série, langue…';

  @override
  String get griotResumeKicker => 'Reprendre';

  @override
  String griotRemainingMinSec(int minutes, int seconds) {
    return 'Encore $minutes min $seconds';
  }

  @override
  String griotRemainingMin(int minutes) {
    return 'Encore $minutes min';
  }

  @override
  String get griotUpNext => 'À regarder ensuite';

  @override
  String get griotNewest => 'Nouveautés';

  @override
  String get griotMyList => 'Ma liste';

  @override
  String get griotSend => 'Envoyer';

  @override
  String get griotShare => 'Partager';

  @override
  String get griotNextEpisode => 'Épisode suivant';

  @override
  String griotNextIn(int seconds) {
    return 'Dans $seconds s';
  }

  @override
  String get griotCancel => 'Annuler';

  @override
  String get griotSameSeries => 'Dans la même série';

  @override
  String get griotSeeSeries => 'Voir la série';

  @override
  String get griotSeen => 'Vu';

  @override
  String griotEpisodeInProgress(String series, int number) {
    return '$series · épisode $number · en cours';
  }

  @override
  String griotEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count épisodes',
      one: '1 épisode',
    );
    return '$_temp0';
  }

  @override
  String griotSeriesLabel(String episodes) {
    return 'Série · $episodes';
  }

  @override
  String griotResumeEpisode(int number) {
    return 'Reprendre l\'épisode $number';
  }

  @override
  String griotStartEpisode(int number) {
    return 'Regarder l\'épisode $number';
  }

  @override
  String get griotSeriesNote =>
      'Dans l\'ordre des épisodes, la lecture enchaîne le suivant. « Vu » et la reprise suivent ton compte.';

  @override
  String get griotSortFilterTitle => 'Trier et filtrer';

  @override
  String get griotClear => 'Effacer';

  @override
  String get griotSortBy => 'Trier par';

  @override
  String get griotSortOrder => 'Ordre des épisodes';

  @override
  String get griotSortRecent => 'Plus récents';

  @override
  String get griotSortPopular => 'Plus regardés';

  @override
  String get griotSortShortest => 'Plus courts';

  @override
  String get griotLanguage => 'Langue';

  @override
  String get griotAllLanguagesShort => 'Toutes';

  @override
  String get griotAllLanguages => 'Toutes les langues';

  @override
  String get griotDuration => 'Durée';

  @override
  String get griotDurationShort => 'Moins de 3 min';

  @override
  String get griotDurationMedium => '3 à 10 min';

  @override
  String get griotDurationLong => 'Plus de 10 min';

  @override
  String griotShowEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Voir $count épisodes',
      one: 'Voir 1 épisode',
      zero: 'Aucun épisode',
    );
    return '$_temp0';
  }

  @override
  String get griotFilter => 'Filtrer';

  @override
  String griotSearchSeries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries',
      one: '1 série',
      zero: 'Aucune série',
    );
    return '$_temp0';
  }

  @override
  String griotSearchSummary(String series, String episodes) {
    return '$series et $episodes';
  }

  @override
  String get griotSearchNote =>
      'La recherche couvre les titres, les séries, les langues et les mots-clés de chaque épisode.';

  @override
  String get griotSearchEmpty => 'Aucun résultat.';

  @override
  String get griotSearchClear => 'Effacer la recherche';

  @override
  String get griotAddedToList => 'Ajouté à Ma liste';

  @override
  String get griotRemovedFromList => 'Retiré de Ma liste';

  @override
  String griotShareText(String title, String series) {
    return '« $title » · $series, sur Griot, les séries Pokou';
  }

  @override
  String get griotActionFailed => 'Action impossible pour le moment. Réessaie.';

  @override
  String griotEpisodeNumber(int number) {
    return 'Épisode $number';
  }

  @override
  String get griotOpenMyList => 'Ouvrir Ma liste';

  @override
  String get griotMyListEmpty =>
      'Ta liste est vide. Touche « Ma liste » pendant la lecture d\'un épisode pour l\'y ajouter.';

  @override
  String get medecinServiceName => 'Honam Médecin';

  @override
  String get medecinHonamDoctors => 'Honam · médecins';

  @override
  String get medecinHomeTitle => 'Honam · Médecins';

  @override
  String get medecinBookTitle => 'Prendre rendez-vous';

  @override
  String get medecinPrescription => 'Ordonnance';

  @override
  String medecinHomeNext(String day, String time) {
    return 'Rendez-vous $day · $time';
  }

  @override
  String get medecinSearchHint => 'Médecin, spécialité ou quartier';

  @override
  String get medecinAroundMe => 'Autour de moi';

  @override
  String get medecinTapSlot => 'Touche un créneau pour le réserver.';

  @override
  String get medecinNoDoctor => 'Aucun médecin trouvé ici pour l\'instant.';

  @override
  String get medecinNoSlotSoon =>
      'Pas de créneau libre dans les 14 prochains jours.';

  @override
  String get medecinNoSlotThatDay => 'Pas de créneau libre ce jour-là.';

  @override
  String medecinSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libres',
      one: '1 libre',
      zero: 'aucun créneau libre',
    );
    return '$_temp0';
  }

  @override
  String medecinDistanceKm(String km) {
    return '$km km';
  }

  @override
  String get medecinLoadFailed =>
      'Impossible de charger. Vérifie ta connexion.';

  @override
  String get medecinActionFailed => 'Ça n\'a pas marché. Réessaie.';

  @override
  String get medecinSlotTaken =>
      'Ce créneau n\'est plus libre. Choisis-en un autre.';

  @override
  String get medecinTooLate =>
      'À moins de 2 h du rendez-vous, appelle le cabinet.';

  @override
  String medecinConsultationPaid(String price) {
    return 'Consultation : $price, payée au cabinet';
  }

  @override
  String get medecinOnlineClosed =>
      'Ce cabinet ne prend pas de rendez-vous en ligne pour l\'instant. Appelle-le directement.';

  @override
  String get medecinMoveChoose => 'Choisis un autre créneau';

  @override
  String get medecinMoveTitle => 'Déplacer le rendez-vous ?';

  @override
  String medecinMoveBody(String when) {
    return 'Nouveau rendez-vous : $when. Le médecin est prévenu.';
  }

  @override
  String get medecinMoved => 'Rendez-vous déplacé. Le médecin est prévenu.';

  @override
  String get medecinConfirmTitle => 'Confirmer';

  @override
  String get medecinConfirmButton => 'Confirmer le rendez-vous';

  @override
  String get medecinForWhom => 'Pour qui ?';

  @override
  String get medecinForMe => 'Moi';

  @override
  String get medecinForRelative => 'Un proche';

  @override
  String get medecinRelativeName => 'Nom de ton proche';

  @override
  String get medecinRelativeNameNeeded => 'Écris le nom de ton proche.';

  @override
  String get medecinCabinetSees =>
      'Le cabinet voit seulement ton nom et ton numéro. Rappel la veille et 2 h avant. Aucun paiement dans Pokou : la consultation se paie au cabinet.';

  @override
  String get medecinConsentTitle => 'Ton accord avant de réserver';

  @override
  String get medecinConsentBody =>
      'Un rendez-vous chez un médecin peut révéler une information sur ta santé. Pokou transmet au cabinet seulement ce qui sert au rendez-vous : ton nom (ou celui de ton proche), ton numéro, le jour et l\'heure. Aucun motif, aucun dossier médical. Les rendez-vous sont effacés après la durée prévue par la politique de confidentialité. Tu peux retirer ton accord à tout moment ; tes rendez-vous déjà pris restent.';

  @override
  String get medecinConsentAccept => 'J\'accepte et je réserve';

  @override
  String get medecinAppointmentTitle => 'Rendez-vous';

  @override
  String get medecinBooked => 'C\'est réservé';

  @override
  String get medecinReminders => 'Rappels';

  @override
  String get medecinRemindersWhen => 'La veille et 2 h avant';

  @override
  String get medecinDirections => 'Itinéraire';

  @override
  String get medecinChangeRule =>
      'Tu peux déplacer ou annuler jusqu\'à 2 h avant, depuis « Mes rendez-vous ».';

  @override
  String get medecinAddToCalendar => 'Ajouter à mon calendrier';

  @override
  String get medecinSeeMyAppointments => 'Voir mes rendez-vous';

  @override
  String medecinCalendarTitle(String doctor) {
    return 'Rendez-vous · $doctor';
  }

  @override
  String get medecinMyAppointments => 'Mes rendez-vous';

  @override
  String get medecinUpcoming => 'À venir';

  @override
  String get medecinPast => 'Passés';

  @override
  String get medecinNoUpcoming => 'Aucun rendez-vous à venir.';

  @override
  String get medecinStatusBooked => 'Réservé';

  @override
  String get medecinStatusCancelledByYou => 'Annulé par toi';

  @override
  String get medecinStatusCancelledByPatient => 'Annulé par le patient';

  @override
  String get medecinStatusCancelledByCabinet => 'Annulé par le cabinet';

  @override
  String get medecinStatusNoShow => 'Absent';

  @override
  String medecinForName(String name) {
    return 'pour $name';
  }

  @override
  String get medecinMove => 'Déplacer';

  @override
  String get medecinCancelAction => 'Annuler';

  @override
  String get medecinKeep => 'Garder';

  @override
  String get medecinCancelTitle => 'Annuler le rendez-vous ?';

  @override
  String get medecinCancelBody =>
      'Le créneau redevient libre et le médecin est prévenu.';

  @override
  String get medecinCancelled => 'Rendez-vous annulé.';

  @override
  String get medecinBookAgain => 'Reprendre';

  @override
  String medecinInProgressTitle(String doctor) {
    return 'Médecin · $doctor';
  }

  @override
  String get medecinTilePharmacy => 'Pharmacie';

  @override
  String get medecinTilePharmacySub => 'Envoyer une ordonnance';

  @override
  String get medecinTileDoctor => 'Médecin';

  @override
  String get medecinTileDoctorSub => 'Prendre un rendez-vous';

  @override
  String get medecinTileDelivery => 'Livraison';

  @override
  String get medecinTileDeliverySub => 'Faire livrer un colis';

  @override
  String get medecinAgendaToday => 'Mon agenda · aujourd\'hui';

  @override
  String get medecinOpen => 'Ouvrir';

  @override
  String get medecinNoNextToday => 'Plus de rendez-vous aujourd\'hui';

  @override
  String medecinNextAt(String time, String name) {
    return 'Prochain : $time · $name';
  }

  @override
  String get medecinPatient => 'Patient';

  @override
  String get medecinLoading => 'Chargement…';

  @override
  String medecinAppointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rendez-vous',
      one: '1 rendez-vous',
      zero: 'aucun rendez-vous',
    );
    return '$_temp0';
  }

  @override
  String medecinFreeSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créneaux libres',
      one: '1 créneau libre',
      zero: 'aucun créneau libre',
    );
    return '$_temp0';
  }

  @override
  String medecinNewOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux sur Pokou',
      one: '1 nouveau sur Pokou',
    );
    return '$_temp0';
  }

  @override
  String get medecinSpaceTitle => 'Espace médecin';

  @override
  String get medecinSpaceSub => 'Pokou certifié Pro · Santé · ton agenda';

  @override
  String get medecinMyAgenda => 'Mon agenda';

  @override
  String medecinSubOffered(String date) {
    return 'Ton agenda est offert jusqu\'au $date.';
  }

  @override
  String medecinSubActive(String date) {
    return 'Abonnement actif jusqu\'au $date.';
  }

  @override
  String get medecinSubLate =>
      'Ton abonnement est en retard : ton commercial Pokou t\'envoie le lien de paiement.';

  @override
  String get medecinOpenAgendaTitle => 'Ouvrir mon agenda';

  @override
  String medecinWithCommercial(String name) {
    return 'Avec $name, ton commercial Pokou';
  }

  @override
  String get medecinOpenAgendaIntro =>
      'Ton commercial Pokou ouvre ton agenda avec toi, au cabinet. L\'espace médecin n\'apparaît que sur les comptes vérifiés.';

  @override
  String get medecinOrdreNumber => 'Numéro d\'inscription à l\'Ordre';

  @override
  String medecinOrdreSeen(String name) {
    return 'Carte de l\'Ordre vue par $name · Pokou certifié Pro · Santé';
  }

  @override
  String get medecinSpecialtyLabel => 'Spécialité';

  @override
  String get medecinCabinetAddress => 'Adresse du cabinet';

  @override
  String get medecinConsultationPrice => 'Prix de la consultation';

  @override
  String get medecinPriceHelp => 'Affiché aux patients, payé au cabinet.';

  @override
  String get medecinHoursTitle => 'Mes horaires';

  @override
  String get medecinDaysAndHours => 'Jours et heures';

  @override
  String get medecinClosed => 'Fermé';

  @override
  String get medecinAddRange => 'Ajouter une plage';

  @override
  String get medecinOnlineBooking => 'Réservation en ligne';

  @override
  String get medecinSlotDuration => 'Durée d\'une consultation';

  @override
  String medecinMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get medecinBookUntil => 'Réserver jusqu\'à';

  @override
  String get medecinCutoffNone => 'L\'heure même';

  @override
  String medecinCutoffHours(int hours) {
    return '$hours h avant';
  }

  @override
  String medecinCutoffMinutes(int minutes) {
    return '$minutes min avant';
  }

  @override
  String get medecinHoursSaved => 'Horaires enregistrés.';

  @override
  String get medecinHoursInvalid =>
      'Vérifie tes horaires : des plages se chevauchent ou sont vides.';

  @override
  String get medecinMonday => 'Lundi';

  @override
  String get medecinTuesday => 'Mardi';

  @override
  String get medecinWednesday => 'Mercredi';

  @override
  String get medecinThursday => 'Jeudi';

  @override
  String get medecinFriday => 'Vendredi';

  @override
  String get medecinSaturday => 'Samedi';

  @override
  String get medecinSunday => 'Dimanche';

  @override
  String get medecinAddAbsence => 'Ajouter une absence';

  @override
  String get medecinAbsenceHelp =>
      'Congés, formation : les créneaux se ferment et les patients déjà réservés sont prévenus.';

  @override
  String get medecinAbsenceLabel => 'Motif de l\'absence (pour toi seul)';

  @override
  String medecinAbsenceCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Absence enregistrée : $count patients prévenus.',
      one: 'Absence enregistrée : 1 patient prévenu.',
    );
    return '$_temp0';
  }

  @override
  String get medecinBlockMoment => 'Bloquer un moment';

  @override
  String get medecinBlockHelp =>
      'Visite à domicile, réunion : ce moment ne se réserve plus en ligne.';

  @override
  String get medecinBlockLabel => 'Ce que tu veux lire dans ton agenda';

  @override
  String get medecinBlockSaved => 'Moment bloqué.';

  @override
  String get medecinBlockConflict =>
      'Un rendez-vous est pris à ce moment : déplace-le ou annule-le d\'abord.';

  @override
  String get medecinFrom => 'Du';

  @override
  String get medecinTo => 'Au';

  @override
  String get medecinUnblockTitle => 'Libérer ce moment ?';

  @override
  String get medecinUnblock => 'Libérer';

  @override
  String get medecinAddAppointment => 'Ajouter un rendez-vous';

  @override
  String get medecinAppointmentAdded => 'Rendez-vous ajouté.';

  @override
  String get medecinPatientName => 'Nom du patient';

  @override
  String get medecinPatientPhoneOptional => 'Numéro (facultatif)';

  @override
  String get medecinPickDate => 'Choisir un jour';

  @override
  String get medecinPreviousWeek => 'Semaine précédente';

  @override
  String get medecinNextWeek => 'Semaine suivante';

  @override
  String get medecinClosedDay => 'Cabinet fermé ce jour-là.';

  @override
  String get medecinFree => 'Libre';

  @override
  String get medecinBookableOnline => 'Réservable en ligne';

  @override
  String get medecinNotBookable => 'Plus réservable en ligne';

  @override
  String get medecinBlocked => 'Bloqué';

  @override
  String get medecinBlockedSub => 'Moment bloqué';

  @override
  String get medecinTakenByPhone => 'Pris par téléphone';

  @override
  String get medecinBookedOnPokou => 'Réservé sur Pokou';

  @override
  String get medecinBookedOnPokouNew => 'Réservé sur Pokou · nouveau';

  @override
  String get medecinBookedFirstVisit => 'Réservé sur Pokou · première visite';

  @override
  String get medecinWrite => 'Écrire';

  @override
  String get medecinWriteSub => 'Dans une discussion Pokou';

  @override
  String get medecinCall => 'Appeler';

  @override
  String get medecinCallSub => 'Par Pokou, sans voir son numéro';

  @override
  String medecinMoveSub(String name) {
    return '$name est prévenu du nouveau créneau';
  }

  @override
  String medecinCancelSub(String name) {
    return '$name est prévenu tout de suite';
  }

  @override
  String get medecinDoctorCancelBody =>
      'Le patient est prévenu tout de suite et peut reprendre un créneau.';

  @override
  String get medecinAbsent => 'Absent';

  @override
  String get medecinAbsentSub => 'À marquer après l\'heure du rendez-vous';

  @override
  String get medecinEachChangeSent =>
      'Chaque changement est envoyé au patient par Pokou. Aucune donnée médicale dans Pokou.';

  @override
  String get medecinPatientWarned => 'C\'est fait : le patient est prévenu.';

  @override
  String medecinWeekOf(String date) {
    return 'Semaine du $date';
  }

  @override
  String get medecinPickAppointment =>
      'Touche un rendez-vous pour le voir ici.';

  @override
  String get medecinMenuAgenda => 'Agenda';

  @override
  String get medecinMenuAppointments => 'Rendez-vous';

  @override
  String get medecinMenuAccount => 'Compte';

  @override
  String get medecinOnlineOpen => 'Réservation en ligne ouverte';

  @override
  String get medecinOnlineClosedShort => 'Réservation en ligne fermée';

  @override
  String medecinUntilCutoff(int hours) {
    return 'Jusqu\'à $hours h avant le créneau';
  }

  @override
  String get medecinLegendPokou => 'Pokou';

  @override
  String get medecinLegendPhone => 'Téléphone';

  @override
  String get medecinSpecGeneralist => 'Médecin généraliste';

  @override
  String get medecinSpecPediatrician => 'Pédiatre';

  @override
  String get medecinSpecGynecologist => 'Gynécologue';

  @override
  String get medecinSpecDentist => 'Dentiste';

  @override
  String get medecinSpecOphthalmologist => 'Ophtalmologue';

  @override
  String get medecinSpecCardiologist => 'Cardiologue';

  @override
  String get medecinSpecDermatologist => 'Dermatologue';

  @override
  String get medecinSpecEnt => 'ORL';

  @override
  String get medecinSpecOther => 'Autre spécialité';

  @override
  String get tindaAcceptParcel => 'J\'accepte ce colis';

  @override
  String get tindaAccepted =>
      'Colis accepté : l\'expéditeur paie le poids exact.';

  @override
  String get tindaActionFailed => 'Ça n\'a pas marché. Réessaie.';

  @override
  String get tindaAddTicket => 'Ajouter mon billet d\'avion';

  @override
  String get tindaAirlineAllows => 'Ma compagnie m\'autorise ces bagages';

  @override
  String get tindaAlertCreated =>
      'Alerte créée : tu es prévenu dès qu\'un voyageur publie ce trajet.';

  @override
  String get tindaAlertPrompt => 'Pas de vol à ta date ? Crée une alerte';

  @override
  String get tindaAlertPromptSub =>
      'Tu es prévenu dès qu\'un voyageur publie ce trajet';

  @override
  String get tindaAll => 'Tous';

  @override
  String tindaAllCount(int n) {
    return 'Tous · $n';
  }

  @override
  String get tindaAlreadyCertified => 'Tu es déjà Pokou certifié';

  @override
  String get tindaArrivalHandover => 'Remise à l\'arrivée';

  @override
  String get tindaArrivalHandoverHint => 'Lomé, Bè · le 20 déc.';

  @override
  String get tindaArriveBefore => 'Arrivée souhaitée avant le';

  @override
  String tindaArriveBeforeShort(String a) {
    return 'Arrivée avant le $a';
  }

  @override
  String get tindaAtHandover => 'À la remise';

  @override
  String tindaAvailableKg(String a) {
    return 'Sur $a disponibles.';
  }

  @override
  String get tindaBackToOffer => 'Revenir à mon offre';

  @override
  String get tindaBadgeActive =>
      'Ton badge Voyageur est actif pour le mois de ton voyage.';

  @override
  String get tindaBadgeActiveFlight =>
      'Pokou certifié Voyageur · actif · vol vérifié';

  @override
  String get tindaBadgeAwaitingPayment =>
      'Ton billet est vérifié. Ton badge s\'active dès que le mois du voyage est réglé.';

  @override
  String get tindaBadgeInactive => 'Pokou certifié Voyageur · pas actif';

  @override
  String get tindaBadgeInactiveSub => 'Il s\'active pour le mois de ton voyage';

  @override
  String get tindaBadgeName => 'Pokou certifié Voyageur';

  @override
  String get tindaBadgeSubtitle => 'Tinda · vente de kilos';

  @override
  String get tindaBadgeTitle => 'Badge Voyageur';

  @override
  String get tindaBeforePublish => 'Avant de publier';

  @override
  String get tindaBoat => 'Bateau';

  @override
  String get tindaBoatDelay => '45 à 60 jours';

  @override
  String get tindaBoatPerM3 => 'Bateau · prix au m³';

  @override
  String get tindaBook => 'Réserver';

  @override
  String tindaBookAbout(String a) {
    return 'Réserver · environ $a';
  }

  @override
  String tindaBookKilosCta(String a, String b) {
    return 'Réserver $a · $b';
  }

  @override
  String get tindaBookKilosSubtitle => 'Chez un voyageur au vol vérifié';

  @override
  String get tindaBookKilosTitle => 'Réserver des kilos';

  @override
  String get tindaBookTitle => 'Réserver';

  @override
  String get tindaBooked => 'C\'est réservé';

  @override
  String tindaBookedAt(String a) {
    return 'Réservé chez $a';
  }

  @override
  String tindaBookedBanner(String a, String b) {
    return 'C\'est réservé · $a chez $b';
  }

  @override
  String tindaBookedWith(String a) {
    return 'Réservé chez $a';
  }

  @override
  String get tindaC1 => 'Tu es responsable de ce que tu transportes';

  @override
  String get tindaC1Sub =>
      'Devant ta compagnie et les douanes, au départ et à l\'arrivée';

  @override
  String get tindaC2 => 'Tu ouvres et vérifies chaque colis';

  @override
  String get tindaC2Sub => 'Refuse tout colis fermé, scellé ou douteux';

  @override
  String get tindaC3 => 'Aucun objet interdit';

  @override
  String get tindaC3Sub =>
      'Argent liquide, armes, drogues, produits inflammables, contrefaçons';

  @override
  String get tindaC4 => 'Tes kilos restent dans ta franchise';

  @override
  String get tindaC4Sub => 'Un excédent de bagage reste à ta charge';

  @override
  String get tindaC5 => 'Tu déclares la marchandise à la douane';

  @override
  String get tindaC5Sub =>
      'Les colis destinés à la vente sont déclarés à l\'arrivée';

  @override
  String get tindaC6 => 'Tu remets chaque colis au bon destinataire';

  @override
  String get tindaC6Sub => 'Contre son code, jamais à quelqu\'un d\'autre';

  @override
  String get tindaC7 => 'Si tu ne pars pas, tu préviens aussitôt';

  @override
  String get tindaC7Sub =>
      'Tes clients sont remboursés, tu règles les frais Pokou';

  @override
  String get tindaCancelTrip => 'Mon voyage n\'a pas lieu';

  @override
  String get tindaCancelTripBody =>
      'Chaque client est remboursé en entier. Tu règles les frais de paiement des remboursements avant ton prochain voyage ; si cela se reproduit, ton badge est suspendu.';

  @override
  String get tindaCard => 'Carte bancaire';

  @override
  String get tindaCardSub => 'Visa, Mastercard';

  @override
  String get tindaCarriers => 'Transporteurs';

  @override
  String get tindaCatClothing => 'Vêtements';

  @override
  String get tindaCatCosmetics => 'Cosmétiques';

  @override
  String get tindaCatElectronics => 'Électronique';

  @override
  String get tindaCatFood => 'Alimentation';

  @override
  String get tindaCatOther => 'Autre';

  @override
  String get tindaCatShoes => 'Chaussures';

  @override
  String get tindaCertifiedActive => 'Ton badge Pokou certifié est actif';

  @override
  String get tindaCertifiedActiveCanBook =>
      'Ton badge Pokou certifié est actif : tu peux réserver';

  @override
  String get tindaCertifiedContinues =>
      'Ton badge Pokou certifié continue comme avant (nom vérifié, mode preuve).';

  @override
  String get tindaCertifiedIdentityOk =>
      'Pokou certifié · actif · identité vérifiée';

  @override
  String get tindaCertifiedInactive => 'Pokou certifié · pas actif';

  @override
  String get tindaCertifiedInactiveSub => 'Ton compte n\'a pas encore le badge';

  @override
  String get tindaChecksRequired => 'Coche les deux cases avant de continuer.';

  @override
  String get tindaChipPaid => 'Payé';

  @override
  String get tindaChipToDeposit => 'À déposer';

  @override
  String get tindaChipToPay => 'À payer';

  @override
  String get tindaClearFilters => 'Effacer les filtres';

  @override
  String get tindaCodeScanned => 'Code scanné';

  @override
  String get tindaCodeValidated => 'Code de remise validé';

  @override
  String get tindaCommission12 => 'Commission Pokou 12 % HT';

  @override
  String get tindaCommissionVat => 'TVA sur la commission';

  @override
  String get tindaCommitmentsAccept =>
      'J\'ai lu ces engagements et je m\'y tiens. Un manquement peut suspendre mon badge Voyageur.';

  @override
  String get tindaCommitmentsIntro =>
      'Ces colis voyagent sous ton nom. Lis tes engagements avant de publier ton offre.';

  @override
  String get tindaCommitmentsSubtitle => 'Tes engagements de voyageur';

  @override
  String get tindaContentAndValue => 'Contenu et valeur';

  @override
  String get tindaContentHint => 'Vêtements, chaussures';

  @override
  String get tindaContentPhoto =>
      'Photo du contenu, colis ouvert (mode preuve)';

  @override
  String get tindaContentPhotoOk => 'Photo prise, gardée en mode preuve';

  @override
  String get tindaContest => 'Contester la pesée';

  @override
  String get tindaContestHint => 'Ce qui ne va pas';

  @override
  String get tindaContestSent =>
      'Contestation envoyée : le support tranche avec la photo datée.';

  @override
  String get tindaContinue => 'Continuer';

  @override
  String get tindaCustomsProvision => 'Provision de douane';

  @override
  String tindaCustomsProvisionBuyer(String a) {
    return '$a l\'a activée sur son offre. Estimée selon la catégorie, elle lui est versée sur la quittance de la douane ; la différence t\'est remboursée ou demandée.';
  }

  @override
  String tindaCustomsProvisionTraveler(String a) {
    return 'Activée sur ton offre : versée par $a, reversée à toi sur la quittance.';
  }

  @override
  String get tindaCustomsReceipt => 'Quittance de douane';

  @override
  String get tindaCustomsSwitchSub =>
      'Pour une marchandise à vendre, l\'expéditeur la verse ; elle t\'est reversée sur la quittance.';

  @override
  String tindaDeclared(String a, String b) {
    return '$a · déclaré $b';
  }

  @override
  String tindaDeliveryAt(String a) {
    return 'Livraison à $a';
  }

  @override
  String tindaDepositBefore(String a, String b) {
    return 'Dépôt avant le $a · $b';
  }

  @override
  String tindaDepositInfo(String a) {
    return 'Au dépôt, $a pèse et photographie ton colis. Tu reçois ensuite le montant exact à payer dans Pokou.';
  }

  @override
  String tindaDepositLine(String a, String b) {
    return 'Dépôts jusqu\'au $a · arrivée vers le $b';
  }

  @override
  String tindaDropBefore(String a) {
    return 'Dépose ton colis avant le $a.';
  }

  @override
  String get tindaEnterRecipientCode => 'Code du destinataire';

  @override
  String tindaEscrowCarrier(String a) {
    return 'Le prestataire de paiement garde l\'argent et le verse à $a au départ. Si le colis ne part pas, tu es remboursé.';
  }

  @override
  String tindaEscrowTraveler(String a) {
    return 'Le prestataire de paiement garde l\'argent jusqu\'au code donné à $a, puis le verse au voyageur.';
  }

  @override
  String get tindaEstimatedWeight => 'Poids estimé';

  @override
  String get tindaFillForm => 'Remplis les champs demandés.';

  @override
  String get tindaFiltersSubtitle => 'Date, poids, transporteur';

  @override
  String get tindaFiltersTitle => 'Trouver un transport';

  @override
  String get tindaFinalPriceHint =>
      'Le prix final dépend de la pesée au dépôt.';

  @override
  String get tindaFlightDate => 'Date du vol';

  @override
  String tindaFlightLine(String a, String b) {
    return 'Vol du $a · $b disponibles';
  }

  @override
  String get tindaFlightNumber => 'Numéro du vol';

  @override
  String get tindaFrom => 'Départ';

  @override
  String get tindaGoodsCategory => 'Catégorie de la marchandise';

  @override
  String get tindaGoodsDeclare =>
      'Marchandise à vendre : je la déclare à l\'arrivée';

  @override
  String get tindaGoodsForSale =>
      'Marchandise à vendre : elle sera déclarée à la douane';

  @override
  String get tindaHandOver => 'Remettre';

  @override
  String tindaHandedTo(String a) {
    return 'Colis remis à $a';
  }

  @override
  String tindaHandoverAt(String a) {
    return 'Remise à $a';
  }

  @override
  String get tindaHandoverPlace => 'Remise des colis';

  @override
  String get tindaHandoverPlaceHint => 'Massy (91)';

  @override
  String get tindaHandoverUntil => 'Jusqu\'au…';

  @override
  String tindaHandoverUntilDate(String a) {
    return 'Jusqu\'au $a';
  }

  @override
  String tindaHeldUntilHandover(String a, String b) {
    return '$a · gardé par le prestataire de paiement jusqu\'à la remise · payé par $b';
  }

  @override
  String get tindaHonamDelivery => 'Livraison Honam à domicile';

  @override
  String get tindaHonamDeliverySub => 'Payée à l\'arrivée, selon la distance';

  @override
  String get tindaHowItWorks => 'Comment ça marche';

  @override
  String get tindaK1Body =>
      'Pour confier un colis à un voyageur, ton identité doit être vérifiée.';

  @override
  String get tindaK1R1 => 'Le voyageur sait qui tu es';

  @override
  String get tindaK1R1Sub => 'Nom vérifié par Pokou, comme le sien';

  @override
  String get tindaK1R2 => 'Ton colis est vérifié devant toi';

  @override
  String get tindaK1R2Sub => 'Ouvert, pesé et photographié à la remise';

  @override
  String get tindaK1R3 => 'Ton argent est protégé';

  @override
  String get tindaK1R3Sub =>
      'Versé au voyageur seulement à la remise à l\'arrivée';

  @override
  String get tindaK1Title => 'Réservé aux comptes certifiés';

  @override
  String tindaK2bStep1(String a) {
    return '$a scanne ton code';
  }

  @override
  String get tindaK2bStep1Sub => 'Ta réservation s\'ouvre sur son téléphone';

  @override
  String get tindaK2bStep2 => 'Il ouvre et pèse ton colis devant toi';

  @override
  String get tindaK2bStep2Sub => 'Photo du contenu, gardée en mode preuve';

  @override
  String get tindaK2bStep3 => 'Tu paies le poids exact dans Pokou';

  @override
  String tindaK2bStep3Sub(String a) {
    return 'Le prestataire de paiement garde l\'argent jusqu\'à $a';
  }

  @override
  String tindaK2bStep4(String a, String b) {
    return '$a donne son code à $b';
  }

  @override
  String tindaK2bStep4Sub(String a) {
    return '$a est payé à ce moment-là';
  }

  @override
  String get tindaK3Body =>
      'Pour transporter des colis contre paiement, il te faut le badge Pokou certifié Voyageur.';

  @override
  String get tindaK3R1 => 'Tes clients savent qui tu es';

  @override
  String get tindaK3R1Sub => 'Nom et vol vérifiés sur ton offre';

  @override
  String get tindaK3R2 => 'Tu vois chaque colis';

  @override
  String get tindaK3R2Sub => 'Ouvert et pesé devant toi avant de l\'accepter';

  @override
  String get tindaK3R3 => 'Tu es payé à la remise';

  @override
  String get tindaK3R3Sub =>
      'Moins 12 % de commission HT et les frais de paiement';

  @override
  String get tindaK3Title => 'Vendre tes kilos';

  @override
  String get tindaK3bBody =>
      'Pour vendre tes kilos, le mois de ton voyage. Sans engagement, sans document d\'entreprise.';

  @override
  String get tindaK3bR1 => 'Nom et vol vérifiés';

  @override
  String get tindaK3bR1Sub => 'Affichés sur ton offre de kilos';

  @override
  String get tindaK3bR2 => 'Tes kilos sur Tinda';

  @override
  String get tindaK3bR2Sub => 'Visibles des acheteurs certifiés';

  @override
  String get tindaK3bR3 => 'Paiement protégé';

  @override
  String get tindaK3bR3Sub => 'Versé à la remise, avec le code';

  @override
  String get tindaK3cBody =>
      'Il s\'ajoute à ton Pokou certifié le mois de ton voyage, puis s\'arrête seul.';

  @override
  String get tindaK3cTitle => 'Ajoute le badge Voyageur';

  @override
  String get tindaK4Info =>
      'Tu es payé quand le destinataire te donne son code, moins 12 % de commission HT (2,10 € minimum par colis), sa TVA et les frais de paiement. Si tu ne pars pas, tes clients sont remboursés et tu règles les frais Pokou avant ton prochain voyage.';

  @override
  String get tindaK7AdTitle => 'Titre de l\'annonce';

  @override
  String get tindaK7Body =>
      'Assimé n\'accepte pas les annonces de kilos ou de place dans un bagage. Sur Tinda, chaque colis est ouvert et pesé devant toi, et tu es payé à la remise.';

  @override
  String get tindaK7Cta => 'Vendre mes kilos sur Tinda';

  @override
  String get tindaK7Edit => 'Modifier mon annonce';

  @override
  String get tindaK7NewAd => 'Nouvelle annonce';

  @override
  String get tindaK7Subtitle => 'Assimé · petites annonces';

  @override
  String get tindaK7Title => 'Les kilos se vendent sur Tinda';

  @override
  String get tindaKgHint => 'kg';

  @override
  String get tindaKilosBetweenTravelers => 'Vente de kilos entre voyageurs';

  @override
  String get tindaKilosSold => 'Tinda · tes kilos vendus';

  @override
  String tindaKilosSummary(String a, String b, String c) {
    return '$a réservés sur $b · $c le kg';
  }

  @override
  String get tindaKilosToBook => 'Kilos à réserver';

  @override
  String get tindaKilosToSell => 'Kilos à vendre';

  @override
  String get tindaLater => 'Plus tard';

  @override
  String get tindaLoadFailed => 'Impossible de charger. Vérifie ta connexion.';

  @override
  String get tindaMobileMoney => 'Compte Mobile Money';

  @override
  String get tindaMobileMoneySub => 'T-Money, Flooz, Orange Money, Wave…';

  @override
  String get tindaMyKilos => 'Mes kilos';

  @override
  String get tindaMyParcels => 'Mes colis';

  @override
  String get tindaNoForbidden => 'Aucun objet interdit';

  @override
  String get tindaNoOffers => 'Aucune offre sur ce trajet pour l\'instant.';

  @override
  String get tindaNoParcels => 'Aucun colis pour l\'instant.';

  @override
  String get tindaNotCarrier =>
      'Pokou met en relation : il n\'est pas transporteur.';

  @override
  String get tindaOnArrival => 'À l\'arrivée';

  @override
  String get tindaOpenEach =>
      'J\'ouvre et je vérifie chaque colis avant de l\'accepter';

  @override
  String tindaPaidBy(String a) {
    return 'Payé par $a';
  }

  @override
  String get tindaPaidToYou => 'Versé à toi';

  @override
  String tindaParcelFor(String a) {
    return 'Colis pour $a';
  }

  @override
  String tindaParcelForName(String a) {
    return 'Colis pour $a';
  }

  @override
  String tindaParcelOf(String a) {
    return 'Colis de $a';
  }

  @override
  String get tindaParcelWeight => 'Poids de ton colis';

  @override
  String get tindaPassengerName => 'Nom sur le billet';

  @override
  String get tindaPassengerNameHint => 'Comme sur ta pièce d\'identité';

  @override
  String tindaPayCta(String a) {
    return 'Payer $a';
  }

  @override
  String get tindaPayFailed => 'Le paiement n\'a pas pu s\'ouvrir. Réessaie.';

  @override
  String get tindaPayTitle => 'Payer le transport';

  @override
  String get tindaPayWith => 'Payer avec';

  @override
  String tindaPayWithAppStore(String a) {
    return 'Le régler avec l\'App Store · $a';
  }

  @override
  String get tindaPaymentFees => 'Frais de paiement';

  @override
  String tindaPayoutInfo(String a) {
    return 'Les frais de paiement dépendent du moyen choisi par $a. Le prestataire de paiement te verse le montant.';
  }

  @override
  String get tindaPerKg => 'par kg';

  @override
  String get tindaPerM3 => 'par m³';

  @override
  String tindaPhotoTaken(String a) {
    return 'Photo prise le $a';
  }

  @override
  String tindaPickupAgency(String a) {
    return 'Retrait à l\'agence de $a';
  }

  @override
  String get tindaPickupShort => 'Retrait à l\'agence';

  @override
  String get tindaPlane => 'Avion';

  @override
  String get tindaPlaneDelay => '7 à 12 jours';

  @override
  String get tindaPlanePerKg => 'Avion · prix au kg';

  @override
  String get tindaPledgeNoForbidden =>
      'Mon colis ne contient aucun objet interdit';

  @override
  String tindaPledgeOpen(String a) {
    return 'Le colis reste ouvert jusqu\'à la remise à $a';
  }

  @override
  String get tindaPlusSub => 'Colis au pays';

  @override
  String get tindaPrice => 'Prix';

  @override
  String tindaPricePerKgHint(String a) {
    return '$a par kg';
  }

  @override
  String tindaPricePerM3Hint(String a) {
    return '$a par m³';
  }

  @override
  String get tindaProAddLine => 'Ajouter';

  @override
  String get tindaProAmountSent => 'Montant envoyé au client.';

  @override
  String get tindaProArrivalAbout => 'Arrivée vers';

  @override
  String get tindaProArrivalAgency => 'Agence à l\'arrivée';

  @override
  String get tindaProCapacity => 'Capacité';

  @override
  String tindaProCardSub(String a) {
    return 'Pokou certifié Pro · Transport · $a';
  }

  @override
  String get tindaProClientMessage => 'Message aux clients (facultatif)';

  @override
  String get tindaProClientMessageHint => 'Vol parti à 23 h 40, arrivée le 29.';

  @override
  String get tindaProCommission => 'Commission Pokou · 8 % par colis payé';

  @override
  String get tindaProCommissionSub =>
      'Hors frais de paiement · prélevée quand le colis part';

  @override
  String get tindaProDeparture => 'Départ';

  @override
  String tindaProDepartureOf(String a) {
    return 'Départ du $a';
  }

  @override
  String get tindaProDepositEnd => 'Fin des dépôts';

  @override
  String get tindaProDepositPoint => 'Point de dépôt';

  @override
  String tindaProDepositedOf(int n, int m) {
    return '$n colis · $m déposés';
  }

  @override
  String get tindaProLine => 'Ligne';

  @override
  String get tindaProLines => 'Lignes desservies';

  @override
  String get tindaProNewDeparture => 'Nouveau départ';

  @override
  String get tindaProNoBooking => 'Aucune réservation.';

  @override
  String get tindaProNoDeparture => 'Aucun départ publié.';

  @override
  String get tindaProNoMoreCalls =>
      'Fini les appels pour savoir où en est le colis : chacun voit l\'étape dans Pokou.';

  @override
  String tindaProNotified(int n) {
    return '$n clients prévenus.';
  }

  @override
  String get tindaProOpenIntro =>
      'Tinda Pro s\'ouvre seulement avec un commercial Pokou, pour les sociétés de transport déclarées. L\'espace n\'apparaît que sur ton compte.';

  @override
  String get tindaProOpenTitle => 'Ouvrir Tinda Pro';

  @override
  String get tindaProOpenedVerified => 'Colis ouvert et contenu vérifié';

  @override
  String tindaProPaidInPokou(String a) {
    return 'Payé par $a dans Pokou';
  }

  @override
  String tindaProParcelCode(String a) {
    return 'Colis $a';
  }

  @override
  String get tindaProParcelPhoto => 'Photo du colis (envoyée au client)';

  @override
  String get tindaProParcelPhotoOk => 'Photo du colis · envoyée au client';

  @override
  String tindaProParcelsCount(int n) {
    return '$n colis';
  }

  @override
  String get tindaProPickParcel => 'Scanne ou choisis un colis pour la pesée.';

  @override
  String get tindaProPublish => 'Publier le départ';

  @override
  String tindaProReservedOf(String a, String b) {
    return '$a réservés sur $b';
  }

  @override
  String get tindaProScan => 'Scanner un colis';

  @override
  String tindaProScannedAt(String a) {
    return 'Scanné au dépôt de $a';
  }

  @override
  String tindaProSendAmount(String a) {
    return 'Envoyer le montant à $a';
  }

  @override
  String get tindaProSpace => 'Espace Tinda Pro';

  @override
  String tindaProStageArrived(String a) {
    return 'Arrivé à $a';
  }

  @override
  String tindaProStageDeparted(String a) {
    return 'Parti de $a';
  }

  @override
  String tindaProStageDepartedSub(String a) {
    return 'Le paiement des colis est versé à $a';
  }

  @override
  String get tindaProStageIntro =>
      'Choisis l\'étape atteinte par le départ. Tous les clients et leurs destinataires sont prévenus en même temps.';

  @override
  String get tindaProStageReady => 'Prêt au retrait à l\'agence';

  @override
  String get tindaProStageReadySub => 'Les destinataires reçoivent leur code';

  @override
  String get tindaProUpdateDeparture => 'Mettre à jour le départ';

  @override
  String get tindaProUpdateStatus => 'Mettre à jour le statut';

  @override
  String get tindaProValidateOpening => 'Valider l\'ouverture';

  @override
  String get tindaProVolume => 'Volume';

  @override
  String get tindaProVolumeHint => 'Prix au m³ du volume mesuré au dépôt.';

  @override
  String get tindaProVolumetric => 'Poids volumétrique (kg, facultatif)';

  @override
  String tindaProWarnClients(int n) {
    return 'Prévenir les $n clients';
  }

  @override
  String get tindaProWeighingNow => 'Pesée en cours';

  @override
  String get tindaProWeightHint =>
      'Poids réel ou volumétrique, le plus élevé des deux.';

  @override
  String get tindaProWithRep => 'Avec ton commercial Pokou';

  @override
  String tindaProWithRepName(String a) {
    return 'Avec $a, ton commercial Pokou';
  }

  @override
  String get tindaPublishKilos => 'Publier mes kilos';

  @override
  String get tindaPublished => 'Tes kilos sont en ligne.';

  @override
  String tindaRate(String a) {
    return 'Noter $a';
  }

  @override
  String tindaReceiptAmount(String a) {
    return 'Montant de la quittance ($a)';
  }

  @override
  String get tindaReceiptSent =>
      'Quittance envoyée : la provision t\'est reversée après vérification.';

  @override
  String get tindaReceived => 'Pour toi';

  @override
  String get tindaRecipient => 'Destinataire';

  @override
  String tindaRecipientAt(String a) {
    return 'Destinataire à $a';
  }

  @override
  String tindaRecipientCode(String a) {
    return 'Code de remise : $a';
  }

  @override
  String get tindaRecipientCodeHint =>
      'Donne-le seulement quand tu as le colis en main.';

  @override
  String tindaRecipientCodeSender(String a) {
    return 'Transmets-le à $a : il le donne à la remise, et seulement là.';
  }

  @override
  String get tindaRecipientFollows =>
      'Le destinataire suit le colis dans Pokou s\'il y a un compte.';

  @override
  String get tindaRecipientName => 'Nom du destinataire';

  @override
  String get tindaRecipientPhone => 'Son numéro (facultatif)';

  @override
  String get tindaRefuseParcel => 'Refuser le colis';

  @override
  String get tindaRefusedAtDeposit => 'Refusé au dépôt';

  @override
  String get tindaRefusedAtHandover => 'Refusé à la remise';

  @override
  String tindaReservedKg(String a) {
    return 'Réservé : $a';
  }

  @override
  String tindaReviews(int n) {
    return '$n avis';
  }

  @override
  String get tindaScanManual => 'Ou tape le code';

  @override
  String get tindaScanNoCamera => 'Caméra indisponible : tape le code.';

  @override
  String get tindaScanParcel => 'Scanner un colis';

  @override
  String get tindaScanSubtitle => 'Le code TND ou TNK du client';

  @override
  String get tindaScanTitle => 'Scanner le code';

  @override
  String get tindaSeeBadge => 'Voir le badge Voyageur';

  @override
  String get tindaSeeCertified => 'Voir Pokou certifié';

  @override
  String get tindaSeeMyParcels => 'Voir mes colis';

  @override
  String get tindaSeeOffers => 'Voir les offres';

  @override
  String get tindaSeePayout => 'Voir';

  @override
  String get tindaSeeTravelers => 'Voir les voyageurs';

  @override
  String get tindaSeenAll => 'J\'ai vu tout le contenu';

  @override
  String get tindaSellMyKilos => 'Vendre mes kilos';

  @override
  String get tindaSellPrompt => 'Tu voyages ? Vends tes kilos';

  @override
  String get tindaSellPromptSub => 'Avec le badge Pokou certifié Voyageur';

  @override
  String get tindaSend => 'Envoyer';

  @override
  String get tindaSendTicket => 'Envoyer mon billet';

  @override
  String get tindaSent => 'Envoyés';

  @override
  String get tindaShowCodeDeposit => 'Montre ce code au dépôt';

  @override
  String tindaShowCodeTraveler(String a) {
    return 'Montre ce code à $a à la remise';
  }

  @override
  String get tindaSortBy => 'Trier par';

  @override
  String get tindaSortDate => 'Date du vol';

  @override
  String get tindaSortPrice => 'Prix au kilo';

  @override
  String get tindaSortRating => 'Note';

  @override
  String get tindaStArrived => 'Arrivé';

  @override
  String get tindaStCancelled => 'Annulé';

  @override
  String get tindaStCleared => 'Dédouané';

  @override
  String get tindaStContested => 'Pesée contestée';

  @override
  String get tindaStDelivered => 'Remis avec le code';

  @override
  String get tindaStDeparted => 'Parti';

  @override
  String get tindaStPaid => 'Payé';

  @override
  String get tindaStReady => 'Prêt au retrait';

  @override
  String get tindaStRefunded => 'Remboursé';

  @override
  String get tindaStRefused => 'Refusé';

  @override
  String get tindaStReserved => 'Réservé';

  @override
  String get tindaStWeighed => 'Déposé et pesé';

  @override
  String get tindaStartVerification => 'Commencer la vérification';

  @override
  String get tindaStepActive => 'Ton badge s\'active';

  @override
  String get tindaStepActiveSub =>
      'Pour le mois du voyage · rien à régler avant la validation';

  @override
  String get tindaStepActiveSubCertified =>
      'Pour le mois du voyage, en plus de Pokou certifié';

  @override
  String get tindaStepId => 'Ta pièce d\'identité';

  @override
  String get tindaStepIdDone => 'Déjà vérifiée : rien à refaire';

  @override
  String get tindaStepIdSub => 'Vérifiée par Pokou, sans selfie';

  @override
  String get tindaStepTicket => 'Ton billet d\'avion';

  @override
  String get tindaStepTicketSub => 'Nom et date du vol vérifiés';

  @override
  String get tindaSubtitle => 'Envoyer un colis au pays';

  @override
  String get tindaSuspended =>
      'Ton badge Voyageur est suspendu. Écris au support.';

  @override
  String get tindaSwap => 'Inverser';

  @override
  String get tindaTagTraveler => 'Voyageur';

  @override
  String get tindaTagVerified => 'Vérifié';

  @override
  String get tindaThanks => 'Merci !';

  @override
  String get tindaTicketHint =>
      'Le nom du billet doit être celui de ta pièce d\'identité. Le badge vaut pour le mois du vol.';

  @override
  String get tindaTicketPending =>
      'Ton billet est en vérification. Tu es prévenu dès que c\'est fait.';

  @override
  String get tindaTicketPhoto => 'Photo ou capture de ton billet';

  @override
  String get tindaTicketPhotoOk => 'Billet ajouté';

  @override
  String tindaTicketRejected(String a) {
    return 'Ton billet n\'a pas pu être vérifié : $a';
  }

  @override
  String get tindaTicketSent =>
      'Billet envoyé : tu es prévenu dès qu\'il est vérifié.';

  @override
  String get tindaTo => 'Arrivée';

  @override
  String tindaToDepositCount(int n) {
    return 'À déposer · $n';
  }

  @override
  String get tindaToPay => 'À payer';

  @override
  String tindaToPayCount(int n) {
    return 'À payer · $n';
  }

  @override
  String tindaTrackInfo(String a) {
    return '$a suit le colis lui aussi et reçoit le code de remise. Chaque étape t\'est notifiée dans Pokou.';
  }

  @override
  String get tindaTravelerSubtitle => 'Tinda · voyageur';

  @override
  String get tindaTravelers => 'Voyageurs';

  @override
  String tindaTravelersTitle(String a, String b) {
    return 'Voyageurs · $a → $b';
  }

  @override
  String tindaTrips(int n) {
    return '$n voyages';
  }

  @override
  String get tindaUnknownCode => 'Code inconnu pour tes départs.';

  @override
  String get tindaUploadFailed =>
      'La photo n\'a pas pu être envoyée. Réessaie.';

  @override
  String get tindaValidate => 'Valider';

  @override
  String get tindaValueCap => '500 € au plus par colis confié à un voyageur.';

  @override
  String get tindaValueCapError =>
      'Plus de 500 € : passe par un transporteur Tinda Pro.';

  @override
  String tindaValueHint(String a) {
    return 'Valeur déclarée ($a)';
  }

  @override
  String get tindaWarned =>
      'Avertissement : un voyage a été annulé. Si cela se reproduit, ton badge Voyageur est suspendu.';

  @override
  String get tindaWeighedAtDeposit => 'Pesé au dépôt';

  @override
  String get tindaWeighedAtHandover =>
      'Une estimation suffit ; le colis est pesé à la remise.';

  @override
  String get tindaWeighedAtHandoverShort => 'Pesé à la remise';

  @override
  String get tindaWeight => 'Poids';

  @override
  String get tindaWhatsLeft => 'Ce qu\'il reste à faire';

  @override
  String get tindaWhoCarries => 'Qui transporte ?';

  @override
  String get tindaWithCode => 'Avec le code de remise';

  @override
  String get tindaWrite => 'Écrire';

  @override
  String tindaWriteTo(String a) {
    return 'Écrire à $a';
  }

  @override
  String get tindaWrongCode => 'Code incorrect.';

  @override
  String get tindaYourFlight => 'Ton vol';

  @override
  String livraisonAbsentInfo(String name) {
    return 'Absente ? $name attend 10 minutes et t\'appelle deux fois, puis rapporte l\'article. L\'aller et le retour restent à ta charge.';
  }

  @override
  String livraisonAbsentRuleAssime(String shop, String buyer) {
    return 'Après 10 minutes et deux appels, tu peux repartir. Tu es payé pour l\'aller et pour le retour, l\'article revient à $shop et $buyer est remboursée du reste.';
  }

  @override
  String get livraisonAbsentRuleColis =>
      'Après 10 minutes et deux appels, tu peux repartir et rapporter le colis : tu es payé pour la course.';

  @override
  String get livraisonAccept => 'Accepter';

  @override
  String get livraisonAck =>
      'Mon colis ne contient rien d\'interdit, et je l\'emballe avant l\'arrivée du coursier.';

  @override
  String livraisonAfterPickup(String km) {
    return '$km km après le retrait';
  }

  @override
  String get livraisonAgreedOnce =>
      'Une seule fois par discussion : l\'acheteuse choisit ensuite de se retrouver ou de faire livrer.';

  @override
  String livraisonAgreedPrice(String price) {
    return 'Prix convenu : $price';
  }

  @override
  String get livraisonAgreedSellerBoth =>
      'L\'acheteuse peut se retrouver avec toi ou faire livrer.';

  @override
  String get livraisonAgreedSellerHand =>
      'Remise en main propre : active Honam Livraison dans ton annonce pour proposer la livraison.';

  @override
  String get livraisonAllGood => 'Tout est conforme';

  @override
  String get livraisonAllRidesCount => 'Toutes courses confondues';

  @override
  String livraisonAlreadyPaid(String payer, String recipient) {
    return 'Déjà payée par $payer : la somme est bloquée et t\'est versée quand $recipient te donne son code.';
  }

  @override
  String get livraisonAnswerIn30 => 'Réponds dans 30 secondes';

  @override
  String get livraisonArrivedTitle => 'Ton article est arrivé';

  @override
  String livraisonArrivesIn(String name, int minutes) {
    return '$name arrive dans $minutes min environ';
  }

  @override
  String livraisonAskCode(String name) {
    return 'Code de livraison donné par $name';
  }

  @override
  String get livraisonAskPickupCode => 'Code de retrait donné par la vendeuse';

  @override
  String get livraisonAssimeOrderTitle => 'Faire livrer l\'article';

  @override
  String get livraisonAssimeRefuseInfo =>
      'Article différent de l\'annonce ? Refuse-le devant le coursier : tu es remboursée, et la boutique paie la course.';

  @override
  String livraisonAssimeSecure(String shop) {
    return 'Paiement sécurisé : l\'argent reste bloqué chez notre prestataire de paiement agréé. $shop et le coursier sont payés quand tu donnes ton code, après avoir vérifié l\'article.';
  }

  @override
  String get livraisonAtHome => 'chez toi';

  @override
  String livraisonAtPickup(String name, String address) {
    return 'Tu es chez $name, à $address. Vérifie avant de partir : une fois le colis récupéré, il est sous ta responsabilité.';
  }

  @override
  String get livraisonBeforeLeaving => 'Avant de partir';

  @override
  String get livraisonCall => 'Appeler';

  @override
  String get livraisonCallDone => 'sans réponse';

  @override
  String livraisonCallN(int n) {
    return 'Appel $n';
  }

  @override
  String livraisonCallName(String name) {
    return 'Appeler $name';
  }

  @override
  String get livraisonCallToDo => 'à passer';

  @override
  String get livraisonCancel => 'Annuler l\'envoi';

  @override
  String get livraisonCancelRequest => 'Annuler la demande';

  @override
  String livraisonCardAssime(String title) {
    return 'Livraison · achat Assimé, $title';
  }

  @override
  String livraisonCardFor(String name) {
    return 'Livraison · colis pour $name';
  }

  @override
  String livraisonCardFrom(String name) {
    return 'Livraison · colis de $name';
  }

  @override
  String get livraisonCheckCourier =>
      'Je vérifie le nom et la photo du coursier dans Pokou.';

  @override
  String get livraisonChipAssime => 'Honam Livraison · achat Assimé';

  @override
  String livraisonChipColis(String size) {
    return 'Honam Livraison · colis $size';
  }

  @override
  String get livraisonChoose => 'Valider';

  @override
  String get livraisonChosen => 'Choisi';

  @override
  String get livraisonCodeOnlyInHand =>
      'Ne demande le code qu\'une fois le colis remis en main propre.';

  @override
  String get livraisonConfirmPosition => 'Confirmer ma position';

  @override
  String get livraisonConfirmPositionBody =>
      'Confirme où tu te trouves pour que le coursier te trouve. Seul lui verra ta position, jusqu\'à la remise.';

  @override
  String get livraisonContentHint => 'Vêtements, livres…';

  @override
  String get livraisonContinue => 'Continuer';

  @override
  String livraisonCourierAtDoor(String name) {
    return '$name est devant chez toi';
  }

  @override
  String get livraisonCourierMayCheck =>
      'Le coursier peut demander à voir le contenu.';

  @override
  String get livraisonCourierMyRides => 'Mes colis et achats en cours';

  @override
  String livraisonCourierPaidOnCode(String amount) {
    return 'Course terminée : $amount te sont dus, versés par le prestataire de paiement.';
  }

  @override
  String livraisonCourierTypesSummary(int colis, int assime, String total) {
    return 'Ordonnances, colis, achats · ce mois : $colis colis, $assime achats, $total';
  }

  @override
  String get livraisonCourierTypesTitle => 'Courses que tu acceptes';

  @override
  String get livraisonCourierVerified => 'coursier vérifié';

  @override
  String livraisonCourseHeld(String amount, String name) {
    return 'Course déjà payée : $amount bloqués pour toi, versés quand $name te donne son code.';
  }

  @override
  String get livraisonCourseLabel => 'Course';

  @override
  String livraisonCourseTier(int from, int to) {
    return 'Course · tranche $from à $to km';
  }

  @override
  String get livraisonCreditRule => '1 crédit par course, 2 au-delà de 10 km.';

  @override
  String livraisonCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count crédits',
      one: '1 crédit',
    );
    return '$_temp0';
  }

  @override
  String get livraisonDeclareAbsent => 'Déclarer l\'absence';

  @override
  String livraisonDeclareAbsentIn(String time) {
    return 'Déclarer l\'absence · dans $time';
  }

  @override
  String get livraisonDeliverIt => 'Faire livrer';

  @override
  String get livraisonDeliveredTitle => 'Colis livré';

  @override
  String livraisonDeliveredTo(String name) {
    return 'Colis livré à $name';
  }

  @override
  String livraisonDeliveryTo(String name) {
    return 'Livraison chez $name';
  }

  @override
  String livraisonDropoffLine(String name) {
    return 'Livraison : $name';
  }

  @override
  String livraisonEarningsByType(int pharmacy, int colis, int assime) {
    return '$pharmacy ordonnances · $colis colis · $assime achats';
  }

  @override
  String get livraisonEndCancelled =>
      'Envoi annulé. Si tu avais payé, tu es remboursé.';

  @override
  String get livraisonEndRefusedDelivery =>
      'L\'article a été refusé : il repart à la boutique, l\'acheteuse est remboursée.';

  @override
  String get livraisonEndRefusedPickup =>
      'Le coursier a refusé le colis au retrait. L\'argent retenu t\'est remboursé.';

  @override
  String get livraisonEndReturned =>
      'Le destinataire était absent : l\'article revient au point de retrait, le reste est remboursé.';

  @override
  String livraisonEtaMinutes(int minutes) {
    return 'arrivée dans $minutes min';
  }

  @override
  String get livraisonForYouTitle => 'Un colis pour toi';

  @override
  String get livraisonForbiddenIntro =>
      'Le coursier peut demander à voir le contenu et refuser un colis. Un refus pour contenu interdit compte comme un signalement.';

  @override
  String get livraisonForbiddenTitle => 'Ce qu\'on ne livre pas';

  @override
  String livraisonFromYou(String km) {
    return 'à $km km de toi';
  }

  @override
  String get livraisonGiveCodeNow => 'Donne maintenant ton code au coursier.';

  @override
  String get livraisonGiveCodeOnlyInHand =>
      'Donne ce code seulement quand le colis est entre tes mains.';

  @override
  String get livraisonGivesCodeInHand =>
      'Il le donne au coursier, colis en main';

  @override
  String get livraisonHandOnly => 'En main propre seulement';

  @override
  String get livraisonHandOnlySub => 'Rencontre dans un lieu public';

  @override
  String get livraisonHandOrDelivery => 'En main propre ou par Honam Livraison';

  @override
  String get livraisonHandOrDeliverySub =>
      'L\'acheteur peut faire livrer, à ses frais';

  @override
  String get livraisonHowWasIt => 'Comment s\'est passée la course ?';

  @override
  String get livraisonIncidentBehaviour => 'Comportement du coursier';

  @override
  String get livraisonIncidentDamaged => 'Colis abîmé';

  @override
  String get livraisonIncidentLate => 'Grand retard';

  @override
  String get livraisonIncidentNotDelivered => 'Colis non remis';

  @override
  String get livraisonIncidentOther => 'Autre';

  @override
  String get livraisonIncidentSent =>
      'Merci : le support de Pokou s\'en occupe.';

  @override
  String livraisonItemLine(String shop) {
    return 'Article, $shop';
  }

  @override
  String get livraisonItemReady => 'Article prêt';

  @override
  String get livraisonKindAssime => 'Achat Assimé';

  @override
  String livraisonKindColis(String size) {
    return 'Colis $size';
  }

  @override
  String livraisonKm(String km) {
    return '$km km';
  }

  @override
  String get livraisonLandmarkHint => 'Repère : portail bleu face au kiosque';

  @override
  String get livraisonLargeLine => 'Grand colis';

  @override
  String get livraisonLocating => 'Recherche de ta position…';

  @override
  String get livraisonMedicineTitle => 'Pas de médicaments';

  @override
  String get livraisonMedicineWarning =>
      'Médicaments : passe par Honam Pharmacie. Honam Livraison ne transporte pas de médicaments.';

  @override
  String get livraisonMeet => 'Se retrouver';

  @override
  String get livraisonMeetInfo =>
      'En main propre, rien ne change : vous vous retrouvez, sans commission.';

  @override
  String get livraisonMonthEarnings => 'Gains du mois';

  @override
  String get livraisonMyPosition => 'Ma position';

  @override
  String get livraisonName => 'Honam Livraison';

  @override
  String get livraisonNewAssimeRide => 'Nouvelle course · achat Assimé';

  @override
  String get livraisonNewColisRide => 'Nouvelle course · colis';

  @override
  String get livraisonNewRide => 'Nouvelle course';

  @override
  String get livraisonNoAnimals => 'Animaux vivants';

  @override
  String livraisonNoAnswerTitle(String name) {
    return '$name ne répond pas';
  }

  @override
  String get livraisonNoCourier =>
      'Personne n\'a accepté en 10 minutes. Réessaie, ou annule sans frais : tu es remboursé.';

  @override
  String get livraisonNoFood => 'Plats et produits frais';

  @override
  String get livraisonNoFoodSub => 'Pas dans ce premier lot';

  @override
  String get livraisonNoGas => 'Gaz et produits inflammables';

  @override
  String get livraisonNoGasSub => 'Bouteilles de gaz, carburant';

  @override
  String get livraisonNoIllegal => 'Tout ce que la loi interdit';

  @override
  String get livraisonNoIllegalSub =>
      'Objets volés, contrefaçons, contenus pour adultes';

  @override
  String get livraisonNoMedicines => 'Médicaments';

  @override
  String get livraisonNoMedicinesSub =>
      'Seulement par Honam Pharmacie, avec une ordonnance';

  @override
  String get livraisonNoPosition =>
      'Position indisponible : autorise la localisation';

  @override
  String get livraisonNoValuables =>
      'Argent liquide, bijoux, papiers officiels';

  @override
  String get livraisonNoValuablesSub =>
      'Pokou n\'assure pas le contenu des colis';

  @override
  String get livraisonNoWeapons => 'Armes, drogues, produits dangereux';

  @override
  String get livraisonNoWeaponsSub => 'Gaz, carburant, produits inflammables';

  @override
  String get livraisonNothingForbidden =>
      'Rien d\'interdit. En cas de doute, demande à voir le contenu.';

  @override
  String livraisonOfferTier(int from, int to, int credits) {
    String _temp0 = intl.Intl.pluralLogic(
      credits,
      locale: localeName,
      other: '$credits crédits',
      one: '1 crédit',
    );
    return 'Tranche $from à $to km · $_temp0 de ton pack';
  }

  @override
  String get livraisonOpenAndCheck =>
      'Ouvre le colis devant lui et vérifie l\'article.';

  @override
  String get livraisonOpenMaps => 'Ouvrir dans les cartes';

  @override
  String get livraisonOtherAddress => 'Choisir une autre adresse';

  @override
  String get livraisonOtherAddressHelp =>
      'Le coursier vient à ta position actuelle ; précise l\'adresse ici.';

  @override
  String livraisonPackLine(String pack, int left, int total) {
    return 'Pack $pack : $left crédits sur $total';
  }

  @override
  String livraisonPackedWithName(String name) {
    return 'Je l\'ai emballé, avec le nom de $name dessus.';
  }

  @override
  String get livraisonPaidChip => 'Livraison payée · voir';

  @override
  String get livraisonPaidHeld => 'Payé : l\'argent est bloqué jusqu\'au code';

  @override
  String get livraisonPaidTitle => 'Livraison payée';

  @override
  String livraisonPaidTo(String name) {
    return 'Versée à $name à la remise du code';
  }

  @override
  String get livraisonPaidToCourierOnCode =>
      'Versé au coursier à la remise du code';

  @override
  String livraisonParcelFor(String name) {
    return 'Colis pour $name';
  }

  @override
  String get livraisonParcelTitle => 'Ton colis';

  @override
  String get livraisonPass => 'Passer';

  @override
  String livraisonPayAmount(String amount) {
    return 'Payer $amount';
  }

  @override
  String get livraisonPayCard => 'Carte bancaire';

  @override
  String get livraisonPayMobileMoney => 'Compte Mobile Money';

  @override
  String get livraisonPayMobileMoneySub => 'Flooz, T-Money, Moov Africa…';

  @override
  String get livraisonPayerMe => 'Moi, maintenant';

  @override
  String livraisonPayerRecipient(String name) {
    return '$name, avant le départ du coursier';
  }

  @override
  String get livraisonPayerRecipientSub => 'Il reçoit une demande de paiement';

  @override
  String get livraisonPickedUp => 'Colis récupéré';

  @override
  String livraisonPickupAt(String name) {
    return 'Retrait chez $name';
  }

  @override
  String get livraisonPickupCode => 'Code de retrait, à donner au coursier';

  @override
  String get livraisonPickupCodeSub =>
      'Il le saisit en prenant l\'article : tu as la preuve qu\'il l\'a reçu.';

  @override
  String get livraisonPickupLandmark => 'Repère de retrait';

  @override
  String get livraisonPickupLandmarkSub => 'Visible du coursier seulement';

  @override
  String livraisonPickupLine(String name) {
    return 'Retrait : $name';
  }

  @override
  String get livraisonPokouContact => 'Autre contact Pokou';

  @override
  String get livraisonPositionConfirmed =>
      'Tu as confirmé l\'adresse de livraison. Seul le coursier voit ta position, jusqu\'à la remise.';

  @override
  String get livraisonPositionRecorded =>
      'Tu es devant chez lui ; ta position est enregistrée.';

  @override
  String get livraisonProblem => 'Un problème avec ce colis ?';

  @override
  String livraisonRatingNote(String name) {
    return 'La note reste anonyme pour $name. Trois défauts de livraison suspendent un coursier, comme pour Honam Pharmacie.';
  }

  @override
  String livraisonReceives(String name) {
    return '$name reçoit';
  }

  @override
  String get livraisonRecipientConfirms => 'Il confirme sa position';

  @override
  String livraisonRecipientHasCode(String name) {
    return '$name a le code de livraison';
  }

  @override
  String livraisonRecipientInfo(String name) {
    return '$name reçoit un message : il confirme où il se trouve et garde le code de livraison. Sans Pokou, il reçoit un SMS.';
  }

  @override
  String get livraisonRecipientName => 'Nom du destinataire';

  @override
  String livraisonRecipientNoAnswer(String name) {
    return '$name ne répond pas';
  }

  @override
  String get livraisonRecipientPhone => 'Numéro du destinataire';

  @override
  String get livraisonRefuseForbidden => 'Contenu interdit';

  @override
  String get livraisonRefuseItem => 'Refuser l\'article';

  @override
  String get livraisonRefuseItemBody =>
      'L\'article repart à la boutique avec le coursier. Tu es remboursée, et la boutique paie la course.';

  @override
  String get livraisonRefuseNotShown => 'Refus de montrer le contenu';

  @override
  String get livraisonRefusePackaging => 'Mal emballé';

  @override
  String get livraisonRefuseParcel => 'Refuser le colis';

  @override
  String get livraisonRefuseParcelBody =>
      'Trop grand, mal emballé, contenu interdit ou refus de montrer le contenu. Le refus ne compte pas comme un défaut pour toi.';

  @override
  String get livraisonRefuseTooBig => 'Trop grand pour la moto';

  @override
  String get livraisonRefuseWithReason => 'Refuser avec un motif';

  @override
  String get livraisonRelayedCallNote =>
      'Appel relayé par Pokou : ton numéro reste masqué. Ta position n\'est plus partagée depuis le retrait.';

  @override
  String get livraisonRemiseHandNote =>
      'En main propre, rien ne change : pas de commission, et l\'acheteur paie en voyant l\'article.';

  @override
  String get livraisonRemiseSaved => 'Remise enregistrée';

  @override
  String get livraisonRemiseSecure =>
      'Avec Honam Livraison, l\'acheteur paie à la commande. L\'argent reste bloqué chez notre prestataire de paiement agréé et t\'est versé dès qu\'il donne son code, moins 10 % de commission Pokou et les frais de paiement.';

  @override
  String get livraisonRemiseSub =>
      'En main propre, ou aussi par Honam Livraison';

  @override
  String get livraisonRemiseTitle => 'Remise de l\'article';

  @override
  String get livraisonReportProblem => 'Signaler un problème';

  @override
  String get livraisonRetry => 'Réessayer';

  @override
  String livraisonReturnBody(String name) {
    return 'Rapporte l\'article chez $name. Tu es payé pour l\'aller et pour le retour.';
  }

  @override
  String get livraisonReturnTitle => 'Retour de l\'article';

  @override
  String get livraisonReturnedButton => 'Article rendu';

  @override
  String get livraisonRidesYouAccept => 'Courses que tu acceptes';

  @override
  String get livraisonSave => 'Enregistrer';

  @override
  String get livraisonSearchingBody =>
      'La course est proposée d\'abord au plus proche, il a 30 secondes pour répondre.';

  @override
  String get livraisonSearchingHead => 'On cherche un coursier';

  @override
  String get livraisonSearchingTitle => 'Recherche en cours';

  @override
  String livraisonSecureNotice(String name) {
    return 'Paiement sécurisé : l\'argent reste bloqué chez notre prestataire de paiement agréé. Le coursier est payé quand $name donne son code ; sinon, tu es remboursé.';
  }

  @override
  String get livraisonSecurePayment => 'Paiement sécurisé';

  @override
  String get livraisonSeeDelivery => 'Voir la livraison';

  @override
  String livraisonSellerHeld(
    String buyer,
    String held,
    String receives,
    String commission,
    String fees,
  ) {
    return '$buyer a payé. $held sont bloqués pour toi : tu reçois $receives dès qu\'elle donne son code (le prix moins 10 % de commission, $commission, et $fees de frais de paiement).';
  }

  @override
  String get livraisonSendRating => 'Envoyer la note';

  @override
  String get livraisonSendTitle => 'Faire livrer un colis';

  @override
  String livraisonSendsYou(String name, String size) {
    return '$name t\'envoie un colis $size';
  }

  @override
  String get livraisonServiceFee => 'Frais de service';

  @override
  String get livraisonSetAgreedPrice => 'Poser le prix convenu';

  @override
  String get livraisonSizeLarge => 'grand';

  @override
  String get livraisonSizeLargeSub => 'Carton qui tient sur la moto';

  @override
  String get livraisonSizeLargeTitle => 'Grand';

  @override
  String livraisonSizeMatches(String size) {
    return 'La taille correspond : colis $size, il tient sur la moto.';
  }

  @override
  String get livraisonSizeMedium => 'moyen';

  @override
  String get livraisonSizeMediumSub => 'Sac ou carton à chaussures';

  @override
  String get livraisonSizeMediumTitle => 'Moyen';

  @override
  String get livraisonSizeSmall => 'petit';

  @override
  String get livraisonSizeSmallSub =>
      'Tient dans une main : enveloppe, téléphone, clés';

  @override
  String get livraisonSizeSmallTitle => 'Petit';

  @override
  String get livraisonStAssigned => 'Coursier en route';

  @override
  String get livraisonStAwaitingPayment => 'À payer';

  @override
  String get livraisonStAwaitingRecipient => 'Position du destinataire';

  @override
  String get livraisonStCancelled => 'Annulé';

  @override
  String get livraisonStDelivered => 'Livré';

  @override
  String get livraisonStPickedUp => 'En route';

  @override
  String get livraisonStRefusedDelivery => 'Article refusé';

  @override
  String get livraisonStRefusedPickup => 'Refusé au retrait';

  @override
  String get livraisonStReturned => 'Revenu au retrait';

  @override
  String get livraisonStReturning => 'Retour en cours';

  @override
  String get livraisonStSearching => 'Recherche d\'un coursier';

  @override
  String livraisonStepOf(int step, int total) {
    return 'Honam Livraison · étape $step sur $total';
  }

  @override
  String get livraisonStepParcel => 'Colis';

  @override
  String get livraisonStepPayment => 'Paiement';

  @override
  String get livraisonStepRoute => 'Trajet';

  @override
  String get livraisonSummaryTitle => 'Récapitulatif';

  @override
  String get livraisonTenMinutes =>
      'Si personne n\'accepte en 10 min, on te propose de réessayer ou d\'annuler, sans frais.';

  @override
  String get livraisonTileDelivery => 'Livraison';

  @override
  String get livraisonTileDeliverySub => 'Faire livrer un colis';

  @override
  String get livraisonTilePharmacy => 'Pharmacie';

  @override
  String get livraisonTilePharmacySub => 'Envoyer une ordonnance';

  @override
  String get livraisonTotal => 'Total';

  @override
  String get livraisonTrackDelivered => 'Livré';

  @override
  String get livraisonTrackOnTheWay => 'En route';

  @override
  String get livraisonTrackPaid => 'Payé';

  @override
  String get livraisonTrackPicked => 'Retiré';

  @override
  String get livraisonTypeAssime => 'Honam Livraison · achats Assimé';

  @override
  String get livraisonTypeAssimeSub =>
      'Payés d\'avance, versés à la remise du code';

  @override
  String get livraisonTypeColis => 'Honam Livraison · colis';

  @override
  String get livraisonTypeColisSub => 'Entre deux personnes, dans ta ville';

  @override
  String get livraisonTypeNumber => 'Saisir un numéro';

  @override
  String get livraisonTypePharmacy => 'Honam Pharmacie';

  @override
  String get livraisonTypePharmacySub =>
      'Ordonnances, toujours proposées en premier';

  @override
  String get livraisonUnderstood => 'J\'ai compris';

  @override
  String get livraisonValidateCode => 'Valider le code';

  @override
  String get livraisonValuablesNote =>
      'Pour un objet de valeur, remets-le toi-même : Pokou organise le transport mais n\'assure pas le contenu.';

  @override
  String livraisonWaitingPositionPokou(String name) {
    return '$name a reçu un message : le prix se fixe dès qu\'il confirme où il se trouve.';
  }

  @override
  String livraisonWaitingPositionSms(String name) {
    return '$name a reçu un SMS avec un lien : le prix se fixe dès qu\'il confirme où il se trouve.';
  }

  @override
  String get livraisonWhatInside => 'Ce qu\'il contient';

  @override
  String get livraisonWherePickup => 'Où récupérer le colis ?';

  @override
  String get livraisonWhichSize => 'Quelle taille ?';

  @override
  String get livraisonWhoPays => 'Qui paie ?';

  @override
  String get livraisonWhoReceives => 'À qui le remettre ?';

  @override
  String get livraisonYourCodeIfOk => 'Ton code, à donner si tout est conforme';

  @override
  String get djembeTitle => 'Djembé';

  @override
  String get djembeSubtitle => 'Spectacles, concerts, festivals';

  @override
  String get djembeFromPosition => 'D\'après ta position';

  @override
  String get djembeChange => 'Changer';

  @override
  String get djembeAllCities => 'Toutes les villes';

  @override
  String get djembeSearchHint => 'Un artiste, un lieu, un spectacle';

  @override
  String get djembeThisWeek => 'Cette semaine';

  @override
  String get djembeCatConcert => 'Concerts';

  @override
  String get djembeCatHumour => 'Humour';

  @override
  String get djembeCatTheatre => 'Théâtre';

  @override
  String get djembeCatFestival => 'Festivals';

  @override
  String get djembeCatOther => 'Autres';

  @override
  String djembeFrom(String amount) {
    return 'Dès $amount';
  }

  @override
  String get djembeFreeBooking => 'Gratuit, sur réservation';

  @override
  String get djembeOrganizersCertified =>
      'Chaque organisateur est un compte Pokou certifié Pro.';

  @override
  String get djembeEmpty => 'Aucun spectacle pour l\'instant';

  @override
  String get djembeEmptyBody => 'Les spectacles de ta ville apparaîtront ici.';

  @override
  String get djembeMyTickets => 'Mes billets';

  @override
  String get djembeYourTickets => 'Tes billets';

  @override
  String get djembeCertifiedPro => 'Pokou certifié Pro';

  @override
  String get djembeTicketCount => 'Nombre de billets';

  @override
  String get djembePriceIsPaid =>
      'Le prix affiché est le prix payé, sans frais en plus.';

  @override
  String djembeBuyCta(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count billets',
      one: '1 billet',
    );
    return '$_temp0 · $amount';
  }

  @override
  String get djembeSoldOut => 'Complet';

  @override
  String get djembeSalesClosed => 'Billetterie fermée';

  @override
  String djembePostponed(String date) {
    return 'Reporté au $date';
  }

  @override
  String get djembeCancelled => 'Spectacle annulé';

  @override
  String djembeRemaining(int count) {
    return '$count places';
  }

  @override
  String get djembePayTitle => 'Payer tes billets';

  @override
  String get djembeToPay => 'À payer';

  @override
  String get djembeForWhom => 'Pour qui ?';

  @override
  String get djembeForMe => 'Pour moi';

  @override
  String get djembeForMeHint => 'Les billets arrivent dans Mes billets';

  @override
  String get djembeGift => 'Offrir à un proche';

  @override
  String get djembeGiftHint => 'Il reçoit les billets dans Pokou, à son nom';

  @override
  String get djembeChooseContact => 'Choisir le proche';

  @override
  String get djembePayWith => 'Payer avec';

  @override
  String get djembeMobileMoney => 'Compte Mobile Money';

  @override
  String get djembeMobileMoneyHint => 'Le compte rattaché à ton profil';

  @override
  String get djembeCard => 'Carte bancaire';

  @override
  String get djembeCardHint => 'Aussi depuis l\'étranger';

  @override
  String get djembeEscrowNote =>
      'Le prestataire de paiement garde l\'argent jusqu\'au spectacle. S\'il est annulé, tu es remboursé en entier.';

  @override
  String djembePayCta(String amount) {
    return 'Payer $amount';
  }

  @override
  String get djembeBookCta => 'Réserver';

  @override
  String get djembeBooked => 'Billets réservés : ils sont dans Mes billets.';

  @override
  String get djembePaymentPending =>
      'Paiement en cours. Tes billets arrivent dès sa confirmation.';

  @override
  String djembeTicketOf(int seq, int count, String category) {
    return 'Billet $seq sur $count · $category';
  }

  @override
  String get djembeCodeChanges => 'Le code change toutes les 30 secondes';

  @override
  String djembeDoors(String date, String time) {
    return '$date · portes à $time';
  }

  @override
  String get djembeScreenshotNote =>
      'Une capture d\'écran ne passe pas à l\'entrée : le code n\'est valable que dans Pokou.';

  @override
  String get djembeGiveTicket => 'Donner ce billet à un contact';

  @override
  String get djembeGiveHint =>
      'Il le reçoit à son nom, gratuitement ; ta revente hors Pokou est interdite';

  @override
  String get djembeGiven => 'Billet donné.';

  @override
  String get djembeReceivedFrom => 'Reçu en cadeau';

  @override
  String get djembeTicketUsed => 'Billet utilisé';

  @override
  String get djembeTicketCancelled => 'Billet annulé : tu es remboursé';

  @override
  String get djembeNoTickets => 'Aucun billet';

  @override
  String get djembeNoTicketsBody =>
      'Tes billets apparaîtront ici, même sans réseau.';

  @override
  String get djembeRequestRefund => 'Demander le remboursement';

  @override
  String get djembeRefundRequested => 'Remboursement demandé.';

  @override
  String get djembeOrganizerSpace => 'Espace organisateur · Djembé';

  @override
  String get djembeOrganizerOpened =>
      'Pokou certifié Pro · espace ouvert par ton commercial';

  @override
  String djembeSold(int count) {
    return '$count billets vendus';
  }

  @override
  String djembeOutOf(int count) {
    return 'sur $count';
  }

  @override
  String get djembeSales => 'Ventes';

  @override
  String get djembeCommission => 'Commission Pokou 8 %';

  @override
  String get djembePaymentFees => 'Frais de paiement';

  @override
  String get djembePaidAfter => 'Versé après le spectacle';

  @override
  String get djembePayoutNote =>
      'Le prestataire de paiement te verse le montant 48 h après le spectacle. Si tu l\'annules, chaque acheteur est remboursé en entier, et tu dois quand même les 8 % et les frais des remboursements.';

  @override
  String djembeFirstYear(String date) {
    return 'Jusqu\'au $date : seulement la commission. Ensuite, Pokou certifié Pro les mois où ta billetterie est ouverte.';
  }

  @override
  String djembeOwed(String amount) {
    return 'Tu dois $amount après une annulation : pas de nouvelle billetterie avant règlement.';
  }

  @override
  String get djembeCreateShow => 'Créer un spectacle';

  @override
  String get djembeShare => 'Partager';

  @override
  String get djembeControlEntries => 'Contrôler les entrées';

  @override
  String get djembeCancelShow => 'Annuler le spectacle';

  @override
  String get djembeCancelReason => 'Pourquoi annules-tu ?';

  @override
  String get djembeConfirm => 'Confirmer';

  @override
  String get djembeNoShowsYet => 'Aucun spectacle : créez le premier.';

  @override
  String get djembeFieldTitle => 'Titre du spectacle';

  @override
  String get djembeFieldArtist => 'Artiste';

  @override
  String get djembeFieldVenue => 'Lieu';

  @override
  String get djembeFieldCity => 'Ville';

  @override
  String get djembeFieldDate => 'Date et heure';

  @override
  String get djembeFieldType => 'Genre';

  @override
  String get djembeFieldCategory => 'Catégorie (Standard, VIP…)';

  @override
  String get djembeFieldPrice => 'Prix en FCFA (0 = gratuit)';

  @override
  String get djembeFieldCapacity => 'Places';

  @override
  String get djembeAddCategory => 'Ajouter une catégorie';

  @override
  String get djembeOpenBoxOffice => 'Ouvrir la billetterie';

  @override
  String get djembeFillAll =>
      'Remplis le titre, le lieu, la ville, la date et au moins une catégorie.';

  @override
  String get djembeFreeCommission =>
      'Gratuit sur réservation : sans commission.';

  @override
  String get djembeControlTitle => 'Contrôle des entrées';

  @override
  String get djembeGateDefault => 'Porte 1';

  @override
  String get djembeAimCode => 'Vise le code du billet';

  @override
  String get djembeValid => 'Billet valide';

  @override
  String get djembeAlreadyUsed => 'Billet déjà utilisé';

  @override
  String djembeAlreadyUsedAt(String time, String gate) {
    return 'Refusé, entré à $time par $gate';
  }

  @override
  String get djembeInvalid => 'Code refusé';

  @override
  String get djembeInvalidHint =>
      'Capture d\'écran, autre spectacle ou billet donné entre-temps.';

  @override
  String get djembeEntries => 'Entrées';

  @override
  String djembeEntriesCount(int entered, int total) {
    return '$entered sur $total';
  }

  @override
  String get djembeOfflineNote =>
      'Marche aussi sans réseau : la liste des billets se charge avant l\'ouverture des portes.';

  @override
  String get djembeLoadList => 'Charger la liste des billets';

  @override
  String get djembeListNotYet =>
      'La liste se charge à partir de 24 h avant le spectacle.';

  @override
  String djembePendingSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées à envoyer',
      one: '1 entrée à envoyer',
    );
    return '$_temp0';
  }

  @override
  String get djembeSyncNow => 'Envoyer';

  @override
  String djembeEntryValidated(String time) {
    return '$time · entrée validée';
  }

  @override
  String djembeEntryRefused(String time) {
    return '$time · refusé';
  }

  @override
  String get djembeTypeCode => 'Saisir le code';

  @override
  String get djembeOrganizerEntry => 'Espace organisateur';

  @override
  String get djembeOrganizerEntryHint =>
      'Ventes, versement et contrôle des entrées';

  @override
  String get djembeNoContacts => 'Aucun contact Pokou dans ton carnet.';

  @override
  String get groceryTitle => 'Grocery';

  @override
  String get grocerySubtitle => 'Tes courses, livrées par Win Pokou';

  @override
  String get groceryStep1 => 'Envoie ta liste au magasin';

  @override
  String get groceryStep1b => 'Écrite, en photo ou en message vocal';

  @override
  String get groceryStep2 => 'Il te répond avec le montant';

  @override
  String get groceryStep2b => 'Et ce qui manque, ou un équivalent';

  @override
  String get groceryStep3 => 'Tu paies dans Pokou';

  @override
  String get groceryStep3b => 'Compte Mobile Money ou carte';

  @override
  String get groceryStep4 => 'Un coursier Win Pokou livre';

  @override
  String get groceryStep4b => 'Chez toi, ou chez un proche';

  @override
  String get groceryStores => 'Magasins partenaires';

  @override
  String groceryStoresIn(String city) {
    return 'Magasins partenaires à $city';
  }

  @override
  String groceryRespondsIn(String area, int minutes) {
    return '$area · répond en $minutes min';
  }

  @override
  String get groceryMyList => 'Ma liste';

  @override
  String get groceryNoCatalog =>
      'Pas de catalogue : c\'est le magasin qui te dit ce qu\'il a et à quel prix. Pokou ne touche pas à tes courses, il s\'occupe de la livraison.';

  @override
  String get groceryNoStores => 'Aucun magasin partenaire ici pour l\'instant';

  @override
  String get groceryMyOrders => 'Mes courses';

  @override
  String get groceryNoOrders => 'Aucune commande';

  @override
  String get groceryYourList => 'Ta liste';

  @override
  String groceryFor(String name) {
    return 'Pour $name';
  }

  @override
  String get groceryListHint => 'Riz parfumé 5 kg\nHuile végétale 1 L × 2…';

  @override
  String get groceryPhoto => 'Photo de ma liste';

  @override
  String get groceryVoice => 'Message vocal';

  @override
  String get groceryVoiceStop => 'Arrêter l\'enregistrement';

  @override
  String get groceryAttached => 'jointe';

  @override
  String get groceryDeliverTo => 'Livrer à';

  @override
  String get groceryMyPosition => 'Ma position';

  @override
  String get groceryOtherAddress => 'Une autre adresse';

  @override
  String get groceryRelative => 'Un proche';

  @override
  String get groceryRecipientName => 'Nom du proche';

  @override
  String get groceryRecipientPhone => 'Son numéro';

  @override
  String get groceryAddress => 'Adresse ou repère';

  @override
  String get grocerySlot => 'Créneau';

  @override
  String get grocerySlotHint => 'Aujourd\'hui, 17 h à 18 h';

  @override
  String get groceryEquivalent => 'Accepter un équivalent';

  @override
  String get groceryEquivalentHint =>
      'Si un produit manque, le magasin en propose un autre';

  @override
  String grocerySendTo(String store) {
    return 'Envoyer à $store';
  }

  @override
  String get grocerySent => 'Liste envoyée : le magasin te répond ici.';

  @override
  String get groceryWaitingAnswer => 'Le magasin prépare sa réponse';

  @override
  String groceryAnswerFrom(String store) {
    return 'Réponse de $store';
  }

  @override
  String groceryAnswerValid(String time) {
    return 'Reçue à $time · valable 1 h';
  }

  @override
  String get groceryStepSent => 'Envoyée';

  @override
  String get groceryStepAnswer => 'Réponse';

  @override
  String get groceryStepPaid => 'Payée';

  @override
  String get groceryStepReady => 'Prête';

  @override
  String get groceryStepOnWay => 'En route';

  @override
  String get groceryStepDelivered => 'Livrée';

  @override
  String get groceryEquivalentTag => 'Équivalent';

  @override
  String get groceryMissingTag => 'Plus en rayon';

  @override
  String get groceryItemOk => 'Disponible';

  @override
  String groceryGroceries(String kg) {
    return 'Courses · $kg kg';
  }

  @override
  String groceryGroceriesStore(String store) {
    return 'Courses · $store';
  }

  @override
  String get groceryCourse => 'Course Win Pokou';

  @override
  String get groceryCourseHeavy => 'Course, panier de plus de 10 kg';

  @override
  String get groceryHeavy => 'Panier de plus de 10 kg';

  @override
  String get groceryVeryHeavy => 'Panier de plus de 25 kg (voiture)';

  @override
  String get groceryServiceFee => 'Frais de service';

  @override
  String get groceryTotal => 'Total à payer';

  @override
  String get groceryEscrowNote =>
      'Tu paies dans Pokou ; le prestataire de paiement garde l\'argent jusqu\'à la livraison.';

  @override
  String get groceryRefuse => 'Refuser';

  @override
  String get groceryExpired => 'La réponse a expiré : renvoie ta liste.';

  @override
  String get groceryPayTitle => 'Payer tes courses';

  @override
  String get groceryPaymentPending =>
      'Paiement en cours. Le magasin prépare dès sa confirmation.';

  @override
  String groceryDeliveredTo(String name, String address) {
    return 'Livré à $name · $address';
  }

  @override
  String get groceryCodeHolder => 'le destinataire reçoit le code';

  @override
  String get groceryPayEscrow =>
      'Le prestataire de paiement garde l\'argent. Quand le destinataire donne son code, il paie le coursier et le magasin. Si la livraison n\'a pas lieu, tu es remboursé.';

  @override
  String groceryTrackTitle(String store) {
    return 'Courses de $store';
  }

  @override
  String groceryCourierOnWay(String name) {
    return '$name s\'occupe de tes courses';
  }

  @override
  String get groceryDeliveryCode => 'Code de livraison';

  @override
  String get groceryCodeNote =>
      'Le destinataire le donne au coursier quand les courses sont entre ses mains.';

  @override
  String groceryPaidNote(String amount) {
    return 'Tu as payé $amount dans Pokou. Le prestataire garde l\'argent : il paie le magasin et le coursier quand le destinataire donne son code.';
  }

  @override
  String get groceryFailed => 'Livraison ratée : tu es remboursé en entier.';

  @override
  String get groceryCancelledStore => 'Commande annulée.';

  @override
  String get groceryStoreSpace => 'Listes et livraisons · espace magasin';

  @override
  String get groceryStoreOpened =>
      'Partenaire Pokou · espace ouvert par ton commercial';

  @override
  String get groceryStoreEntry => 'Espace magasin';

  @override
  String get groceryStoreEntryHint =>
      'Listes des clients, livraisons et versements';

  @override
  String get groceryNewLists => 'Nouvelles listes';

  @override
  String get groceryNothingNew => 'Rien pour l\'instant.';

  @override
  String get groceryTagNew => 'Nouvelle';

  @override
  String get groceryToDeliver => 'À livrer';

  @override
  String get groceryCourierComing => 'Coursier en route';

  @override
  String get groceryMarkReady => 'Prête';

  @override
  String groceryDeliveredAt(String time) {
    return 'Livrée à $time · code donné';
  }

  @override
  String get groceryPayouts => 'Versements';

  @override
  String get groceryTonightPayout => 'Versement de ce soir';

  @override
  String groceryOrdersDelivered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commandes livrées',
      one: '1 commande livrée',
    );
    return '$_temp0';
  }

  @override
  String get groceryNothingToPay =>
      'Tu n\'as rien à payer : le prestataire verse la course au coursier, et tes ventes arrivent en un versement par jour.';

  @override
  String get groceryAnswerWithAmount => 'Répondre avec le montant';

  @override
  String get groceryItemName => 'Produit';

  @override
  String get groceryItemDetail => 'Quantité';

  @override
  String get groceryItemPrice => 'Prix';

  @override
  String get groceryAddItem => 'Ajouter un produit';

  @override
  String get groceryWeight => 'Poids du panier (kg)';

  @override
  String get groceryNote => 'Un mot pour le client';

  @override
  String get grocerySendAnswer => 'Envoyer la réponse';

  @override
  String get groceryAnswerIncomplete =>
      'Indique au moins un prix et le poids du panier.';

  @override
  String get groceryAnswerNote =>
      'Pokou ajoute la course, le supplément de panier lourd et 200 FCFA de frais de service. Ta réponse est valable 1 h.';

  @override
  String get groceryPaidTonight => 'Versé ce soir à 20 h';

  @override
  String groceryOnAccount(String account) {
    return 'Sur ton compte $account';
  }

  @override
  String grocerySalesDelivered(int count) {
    return 'Ventes livrées · $count commandes';
  }

  @override
  String groceryPokouFee(int count) {
    return 'Forfait Pokou · $count × 200 FCFA';
  }

  @override
  String get groceryPaid => 'Versé';

  @override
  String get groceryDayOrders => 'Commandes de la journée';

  @override
  String get groceryPayoutNote =>
      'Chaque soir, le prestataire de paiement te verse les commandes livrées dans la journée. Les courses sont payées aux coursiers à part. Le forfait Pokou et les frais sont déjà retirés : aucune facture à régler.';

  @override
  String get groceryRidesTitle => 'Courses Grocery';

  @override
  String get groceryNoRides => 'Aucune course Grocery pour l\'instant';

  @override
  String get groceryMyRides => 'Mes courses Grocery';

  @override
  String groceryCourierCard(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count courses Grocery',
      one: '1 course Grocery',
      zero: 'Courses Grocery',
    );
    return '$_temp0';
  }

  @override
  String get groceryNewRide => 'Nouvelle course · réponds dans 30 secondes';

  @override
  String groceryRideCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count crédits',
      one: '1 crédit',
    );
    return '$_temp0';
  }

  @override
  String groceryRideTag(String kg) {
    return 'Grocery · courses de $kg kg';
  }

  @override
  String groceryPickupAt(String store) {
    return 'Retrait : $store';
  }

  @override
  String groceryDeliverAt(String name, String address) {
    return 'Livraison : $name, $address';
  }

  @override
  String get groceryHeavyNote =>
      'Plus de 10 kg : moto avec coffre ou voiture, avec un supplément ; plus de 25 kg : voiture seulement. Le prestataire te verse la course dès que le destinataire donne son code.';

  @override
  String get groceryPass => 'Passer';

  @override
  String get groceryAccept => 'Accepter';

  @override
  String get groceryPickedUp => 'J\'ai les courses';

  @override
  String get groceryEnterCode => 'Code du destinataire';

  @override
  String get groceryDeliver => 'Valider la remise';

  @override
  String get groceryFail => 'Livraison impossible';

  @override
  String get pharmaTabletBrand => 'Honam Pharmacie';

  @override
  String get pharmaTabletCouriers => 'Coursiers';

  @override
  String get pharmaTabletOpenTitle => 'Pharmacie ouverte';

  @override
  String get pharmaTabletOpenBody => 'Les patients proches vous voient';

  @override
  String get pharmaTabletHiddenTitle => 'Pharmacie non visible';

  @override
  String get pharmaTabletSelect => 'Choisissez une commande';

  @override
  String get pharmaTabletSelectBody =>
      'Son détail s\'affiche ici, à côté de la liste.';

  @override
  String tindaRateStar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étoiles',
      one: '1 étoile',
    );
    return '$_temp0';
  }

  @override
  String get mapsItinerary => 'Itinéraire';

  @override
  String get mapsCall => 'Appeler';

  @override
  String get mapsMessage => 'Message';

  @override
  String mapsDistance(String distance) {
    return '$distance km';
  }

  @override
  String mapsDistanceDuration(String distance, int minutes) {
    return '$distance km · $minutes min';
  }

  @override
  String get mapsAsTheCrowFlies => 'à vol d\'oiseau';

  @override
  String get mapsNextPickup => 'prochaine étape : le retrait';

  @override
  String get mapsNextDropoff => 'prochaine étape : la remise';

  @override
  String get mapsCourier => 'Coursier';

  @override
  String get mapsPickup => 'Point de retrait';

  @override
  String get mapsDropoff => 'Point de remise';

  @override
  String get mapsDirectionsFailed => 'Impossible d\'ouvrir Google Maps';

  @override
  String get mapsPlaceSearchTitle => 'Chercher une adresse';

  @override
  String get mapsPlaceSearchHint => 'Quartier, rue, repère…';

  @override
  String get mapsPlaceNone =>
      'Aucun lieu trouvé. Essaie un quartier ou un repère.';

  @override
  String get mapsPlaceFailed =>
      'Ce lieu est introuvable pour le moment. Réessaie.';

  @override
  String get mapsSearchAddress => 'Chercher l\'adresse';

  @override
  String get mapsCourierComesToAddress =>
      'Le coursier viendra à cette adresse.';
}
