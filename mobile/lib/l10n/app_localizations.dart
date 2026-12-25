import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L
/// returned by `L.of(context)`.
///
/// Applications need to include `L.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L.localizationsDelegates,
///   supportedLocales: L.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L.supportedLocales
/// property.
abstract class L {
  L(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L of(BuildContext context) {
    return Localizations.of<L>(context, L)!;
  }

  static const LocalizationsDelegate<L> delegate = _LDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ru'),
  ];

  /// Nom de l'application — jamais traduit, c'est une marque.
  ///
  /// In fr, this message translates to:
  /// **'Pokou'**
  String get appName;

  /// No description provided for @actionCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get actionCancel;

  /// No description provided for @actionConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get actionConfirm;

  /// No description provided for @actionSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get actionSave;

  /// No description provided for @actionDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get actionDelete;

  /// No description provided for @actionRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get actionRetry;

  /// No description provided for @actionContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get actionContinue;

  /// No description provided for @actionClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get actionClose;

  /// No description provided for @actionShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get actionShare;

  /// No description provided for @actionSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get actionSearch;

  /// No description provided for @actionAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get actionAdd;

  /// No description provided for @actionRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get actionRemove;

  /// No description provided for @actionSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get actionSend;

  /// No description provided for @actionJoin.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre'**
  String get actionJoin;

  /// No description provided for @actionCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer'**
  String get actionCreate;

  /// No description provided for @navChats.
  ///
  /// In fr, this message translates to:
  /// **'Discussions'**
  String get navChats;

  /// No description provided for @navStatus.
  ///
  /// In fr, this message translates to:
  /// **'Statuts'**
  String get navStatus;

  /// No description provided for @navCalls.
  ///
  /// In fr, this message translates to:
  /// **'Appels'**
  String get navCalls;

  /// No description provided for @navMarket.
  ///
  /// In fr, this message translates to:
  /// **'Marché'**
  String get navMarket;

  /// No description provided for @chatsEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune discussion'**
  String get chatsEmptyTitle;

  /// No description provided for @chatsEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Tes discussions apparaîtront ici.'**
  String get chatsEmptyBody;

  /// No description provided for @chatsSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get chatsSearchHint;

  /// No description provided for @chatsTyping.
  ///
  /// In fr, this message translates to:
  /// **'écrit…'**
  String get chatsTyping;

  /// En groupe, on nomme qui écrit ; en 1:1 c'est inutile.
  ///
  /// In fr, this message translates to:
  /// **'{name} écrit…'**
  String chatsTypingNamed(String name);

  /// No description provided for @chatsUnknownContact.
  ///
  /// In fr, this message translates to:
  /// **'pas dans tes contacts'**
  String get chatsUnknownContact;

  /// No description provided for @chatsNoMessageYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message pour l\'instant'**
  String get chatsNoMessageYet;

  /// No description provided for @chatsYouPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Toi : {message}'**
  String chatsYouPrefix(String message);

  /// No description provided for @chatsGroupCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun groupe} =1{1 groupe} other{{count} groupes}}'**
  String chatsGroupCount(int count);

  /// No description provided for @newChatTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle discussion'**
  String get newChatTitle;

  /// No description provided for @newChatSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un contact'**
  String get newChatSearchHint;

  /// No description provided for @newChatNewGroup.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau groupe'**
  String get newChatNewGroup;

  /// No description provided for @newChatNewCommunity.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle communauté'**
  String get newChatNewCommunity;

  /// No description provided for @newChatJoinByLink.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre par lien'**
  String get newChatJoinByLink;

  /// No description provided for @newChatOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Sur Pokou Messenger'**
  String get newChatOnPokou;

  /// No description provided for @newChatInvite.
  ///
  /// In fr, this message translates to:
  /// **'Inviter sur Pokou Messenger'**
  String get newChatInvite;

  /// No description provided for @newChatNoMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucun contact ne correspond.'**
  String get newChatNoMatch;

  /// No description provided for @newChatNoRegisteredContact.
  ///
  /// In fr, this message translates to:
  /// **'Aucun de tes contacts n\'utilise encore Pokou.'**
  String get newChatNoRegisteredContact;

  /// No description provided for @conversationSayHello.
  ///
  /// In fr, this message translates to:
  /// **'Dites bonjour à {name}.'**
  String conversationSayHello(String name);

  /// No description provided for @conversationMessageHint.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get conversationMessageHint;

  /// No description provided for @conversationEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get conversationEdit;

  /// No description provided for @conversationForward.
  ///
  /// In fr, this message translates to:
  /// **'Transférer'**
  String get conversationForward;

  /// No description provided for @conversationReply.
  ///
  /// In fr, this message translates to:
  /// **'Répondre'**
  String get conversationReply;

  /// No description provided for @conversationEditWindowOver.
  ///
  /// In fr, this message translates to:
  /// **'Ce message ne peut plus être modifié.'**
  String get conversationEditWindowOver;

  /// No description provided for @mediaPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo'**
  String get mediaPhoto;

  /// No description provided for @mediaVideo.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo'**
  String get mediaVideo;

  /// No description provided for @mediaVoice.
  ///
  /// In fr, this message translates to:
  /// **'Message vocal'**
  String get mediaVoice;

  /// No description provided for @mediaDocument.
  ///
  /// In fr, this message translates to:
  /// **'Document'**
  String get mediaDocument;

  /// No description provided for @mediaLocation.
  ///
  /// In fr, this message translates to:
  /// **'Position'**
  String get mediaLocation;

  /// No description provided for @offlineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne'**
  String get offlineTitle;

  /// No description provided for @offlineBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu verras ce qui est déjà sur ce téléphone. Le reste arrivera au retour du réseau.'**
  String get offlineBody;

  /// No description provided for @offlineNothingCached.
  ///
  /// In fr, this message translates to:
  /// **'Rien n\'est encore enregistré sur cet appareil.'**
  String get offlineNothingCached;

  /// No description provided for @offlineSending.
  ///
  /// In fr, this message translates to:
  /// **'En attente d\'envoi'**
  String get offlineSending;

  /// No description provided for @errorNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Connexion impossible. Vérifie ton réseau.'**
  String get errorNetwork;

  /// No description provided for @twoStepTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérification en deux étapes'**
  String get twoStepTitle;

  /// No description provided for @twoStepBody.
  ///
  /// In fr, this message translates to:
  /// **'Ton compte est protégé par la vérification en deux étapes. Saisis ton code PIN pour te reconnecter.'**
  String get twoStepBody;

  /// No description provided for @twoStepHint.
  ///
  /// In fr, this message translates to:
  /// **'Code du compte'**
  String get twoStepHint;

  /// No description provided for @errorGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Quelque chose n\'a pas fonctionné.'**
  String get errorGeneric;

  /// No description provided for @profileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileLanguage.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get profileLanguage;

  /// No description provided for @profileLanguageSystem.
  ///
  /// In fr, this message translates to:
  /// **'Langue du téléphone'**
  String get profileLanguageSystem;

  /// No description provided for @profileLanguageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisis la langue de l\'application'**
  String get profileLanguageSubtitle;

  /// No description provided for @languageFrench.
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageEnglish.
  ///
  /// In fr, this message translates to:
  /// **'Anglais'**
  String get languageEnglish;

  /// No description provided for @languageSpanish.
  ///
  /// In fr, this message translates to:
  /// **'Espagnol'**
  String get languageSpanish;

  /// No description provided for @languageRussian.
  ///
  /// In fr, this message translates to:
  /// **'Russe'**
  String get languageRussian;

  /// No description provided for @languageArabic.
  ///
  /// In fr, this message translates to:
  /// **'Arabe'**
  String get languageArabic;

  /// No description provided for @languageItalian.
  ///
  /// In fr, this message translates to:
  /// **'Italien'**
  String get languageItalian;

  /// No description provided for @sparkTitle.
  ///
  /// In fr, this message translates to:
  /// **'Spark'**
  String get sparkTitle;

  /// No description provided for @sparkSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Le rendez-vous d\'aujourd\'hui'**
  String get sparkSubtitle;

  /// No description provided for @sparkTabDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir'**
  String get sparkTabDiscover;

  /// No description provided for @sparkTabMatches.
  ///
  /// In fr, this message translates to:
  /// **'Matchs'**
  String get sparkTabMatches;

  /// No description provided for @sparkTabDates.
  ///
  /// In fr, this message translates to:
  /// **'Sorties'**
  String get sparkTabDates;

  /// No description provided for @sparkTabMe.
  ///
  /// In fr, this message translates to:
  /// **'Moi'**
  String get sparkTabMe;

  /// No description provided for @sparkAddPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo'**
  String get sparkAddPhoto;

  /// No description provided for @sparkNoPhotoWarning.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute une photo — sans elle, presque personne ne like'**
  String get sparkNoPhotoWarning;

  /// No description provided for @sparkPhotoCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 photo} other{{count} photos}}'**
  String sparkPhotoCount(int count);

  /// No description provided for @sparkLike.
  ///
  /// In fr, this message translates to:
  /// **'Liker'**
  String get sparkLike;

  /// No description provided for @sparkPass.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get sparkPass;

  /// No description provided for @sparkAgeRestricted.
  ///
  /// In fr, this message translates to:
  /// **'Spark est réservé aux 18 ans et plus.'**
  String get sparkAgeRestricted;

  /// No description provided for @navProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @authWelcome.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue sur Pokou'**
  String get authWelcome;

  /// No description provided for @authSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau ou déjà inscrit, c’est le même chemin : tu reçois un code par SMS.'**
  String get authSubtitle;

  /// No description provided for @authPhoneHint.
  ///
  /// In fr, this message translates to:
  /// **'Ton numéro de mobile'**
  String get authPhoneHint;

  /// No description provided for @authPrivacyNote.
  ///
  /// In fr, this message translates to:
  /// **'Connexion sécurisée. Ton numéro sert uniquement à vérifier ton identité.'**
  String get authPrivacyNote;

  /// No description provided for @authVerifyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérification'**
  String get authVerifyTitle;

  /// No description provided for @authCodeSentTo.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé par SMS au {phone}'**
  String authCodeSentTo(String phone);

  /// No description provided for @authChangeNumber.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le numéro'**
  String get authChangeNumber;

  /// No description provided for @authResendIn.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code dans {time}'**
  String authResendIn(String time);

  /// No description provided for @authResendSms.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer par SMS'**
  String get authResendSms;

  /// No description provided for @authResendWhatsapp.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer via WhatsApp'**
  String get authResendWhatsapp;

  /// No description provided for @authCodeSentSms.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau code envoyé par SMS.'**
  String get authCodeSentSms;

  /// No description provided for @authCodeSentWhatsapp.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau code envoyé sur WhatsApp.'**
  String get authCodeSentWhatsapp;

  /// No description provided for @otpCallByPhone.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir le code par appel'**
  String get otpCallByPhone;

  /// No description provided for @otpCallByPhoneIn.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir le code par appel (dans {time})'**
  String otpCallByPhoneIn(String time);

  /// No description provided for @otpCallSent.
  ///
  /// In fr, this message translates to:
  /// **'Tu vas recevoir un appel qui te dira le code.'**
  String get otpCallSent;

  /// No description provided for @chatsPin.
  ///
  /// In fr, this message translates to:
  /// **'Épingler'**
  String get chatsPin;

  /// No description provided for @chatsUnpin.
  ///
  /// In fr, this message translates to:
  /// **'Désépingler'**
  String get chatsUnpin;

  /// No description provided for @chatsArchive.
  ///
  /// In fr, this message translates to:
  /// **'Archiver'**
  String get chatsArchive;

  /// No description provided for @chatsUnarchive.
  ///
  /// In fr, this message translates to:
  /// **'Désarchiver'**
  String get chatsUnarchive;

  /// No description provided for @chatsMute.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en sourdine'**
  String get chatsMute;

  /// No description provided for @chatsUnmute.
  ///
  /// In fr, this message translates to:
  /// **'Réactiver le son'**
  String get chatsUnmute;

  /// No description provided for @chatsTag.
  ///
  /// In fr, this message translates to:
  /// **'Étiqueter'**
  String get chatsTag;

  /// No description provided for @chatsTagNamed.
  ///
  /// In fr, this message translates to:
  /// **'Étiqueter {name}'**
  String chatsTagNamed(String name);

  /// No description provided for @chatsBlock.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer'**
  String get chatsBlock;

  /// No description provided for @chatsBlockTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer {name} ?'**
  String chatsBlockTitle(String name);

  /// No description provided for @chatsBlockBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne ne pourra plus t\'écrire ni t\'appeler. Elle ne sera pas prévenue.'**
  String get chatsBlockBody;

  /// No description provided for @chatsPinLimit.
  ///
  /// In fr, this message translates to:
  /// **'Trois discussions épinglées au maximum.'**
  String get chatsPinLimit;

  /// No description provided for @chatsMute8h.
  ///
  /// In fr, this message translates to:
  /// **'8 heures'**
  String get chatsMute8h;

  /// No description provided for @chatsMute1w.
  ///
  /// In fr, this message translates to:
  /// **'1 semaine'**
  String get chatsMute1w;

  /// No description provided for @chatsMuteAlways.
  ///
  /// In fr, this message translates to:
  /// **'Toujours'**
  String get chatsMuteAlways;

  /// No description provided for @chatsAddContact.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à mes contacts'**
  String get chatsAddContact;

  /// No description provided for @chatsActionFailed.
  ///
  /// In fr, this message translates to:
  /// **'Action impossible pour le moment.'**
  String get chatsActionFailed;

  /// No description provided for @chatsNoResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucun résultat.'**
  String get chatsNoResult;

  /// No description provided for @chatsConnectFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion impossible.'**
  String get chatsConnectFailed;

  /// No description provided for @navModules.
  ///
  /// In fr, this message translates to:
  /// **'Modules'**
  String get navModules;

  /// No description provided for @navBroadcasts.
  ///
  /// In fr, this message translates to:
  /// **'Listes de diffusion'**
  String get navBroadcasts;

  /// No description provided for @navYou.
  ///
  /// In fr, this message translates to:
  /// **'Toi'**
  String get navYou;

  /// No description provided for @convProductFallback.
  ///
  /// In fr, this message translates to:
  /// **'Produit'**
  String get convProductFallback;

  /// No description provided for @convOrderUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Commande mise à jour'**
  String get convOrderUpdated;

  /// No description provided for @convReactionFailed.
  ///
  /// In fr, this message translates to:
  /// **'Réaction impossible.'**
  String get convReactionFailed;

  /// No description provided for @convPermissionDenied.
  ///
  /// In fr, this message translates to:
  /// **'Permission refusée.'**
  String get convPermissionDenied;

  /// No description provided for @convAttachDocument.
  ///
  /// In fr, this message translates to:
  /// **'Document'**
  String get convAttachDocument;

  /// No description provided for @convAttachGallery.
  ///
  /// In fr, this message translates to:
  /// **'Photo (galerie)'**
  String get convAttachGallery;

  /// No description provided for @convAttachVideo.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo (galerie)'**
  String get convAttachVideo;

  /// No description provided for @convAttachCamera.
  ///
  /// In fr, this message translates to:
  /// **'Appareil photo'**
  String get convAttachCamera;

  /// No description provided for @convEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le message'**
  String get convEditTitle;

  /// No description provided for @convEditHint.
  ///
  /// In fr, this message translates to:
  /// **'Ton message'**
  String get convEditHint;

  /// No description provided for @convForwarded.
  ///
  /// In fr, this message translates to:
  /// **'Message transféré à {name}.'**
  String convForwarded(String name);

  /// No description provided for @convForwardFailed.
  ///
  /// In fr, this message translates to:
  /// **'Transfert impossible.'**
  String get convForwardFailed;

  /// No description provided for @convRecordVoice.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer une note vocale'**
  String get convRecordVoice;

  /// No description provided for @mediaVoiceNote.
  ///
  /// In fr, this message translates to:
  /// **'Note vocale'**
  String get mediaVoiceNote;

  /// No description provided for @mediaMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get mediaMessage;

  /// No description provided for @newChatInviteAction.
  ///
  /// In fr, this message translates to:
  /// **'Inviter'**
  String get newChatInviteAction;

  /// No description provided for @profileGallery.
  ///
  /// In fr, this message translates to:
  /// **'Galerie'**
  String get profileGallery;

  /// No description provided for @profileCamera.
  ///
  /// In fr, this message translates to:
  /// **'Appareil photo'**
  String get profileCamera;

  /// No description provided for @profileEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get profileEdit;

  /// No description provided for @profileFullName.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet'**
  String get profileFullName;

  /// No description provided for @profileAbout.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get profileAbout;

  /// No description provided for @profileUpdateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour impossible.'**
  String get profileUpdateFailed;

  /// No description provided for @profileVerifiedPhone.
  ///
  /// In fr, this message translates to:
  /// **'Identité vérifiée par téléphone'**
  String get profileVerifiedPhone;

  /// No description provided for @profilePrivacySecurity.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité & Sécurité'**
  String get profilePrivacySecurity;

  /// No description provided for @profileShieldMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode Bouclier'**
  String get profileShieldMode;

  /// No description provided for @profileShieldOn.
  ///
  /// In fr, this message translates to:
  /// **'Mode Bouclier activé'**
  String get profileShieldOn;

  /// No description provided for @profileShieldOff.
  ///
  /// In fr, this message translates to:
  /// **'Mode Bouclier désactivé'**
  String get profileShieldOff;

  /// No description provided for @profileConnection.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get profileConnection;

  /// No description provided for @profileEncryptedTls.
  ///
  /// In fr, this message translates to:
  /// **'Chiffrée (TLS)'**
  String get profileEncryptedTls;

  /// No description provided for @profileStatusVisibility.
  ///
  /// In fr, this message translates to:
  /// **'Visibilité des statuts'**
  String get profileStatusVisibility;

  /// No description provided for @commonEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Activé'**
  String get commonEnabled;

  /// No description provided for @commonDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Désactivé'**
  String get commonDisabled;

  /// No description provided for @commonLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement…'**
  String get commonLoading;

  /// No description provided for @profileDevices.
  ///
  /// In fr, this message translates to:
  /// **'Appareils connectés'**
  String get profileDevices;

  /// No description provided for @profileNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get profileNotifications;

  /// No description provided for @profileStorage.
  ///
  /// In fr, this message translates to:
  /// **'Stockage et données'**
  String get profileStorage;

  /// No description provided for @profileDataSaver.
  ///
  /// In fr, this message translates to:
  /// **'Économie de données'**
  String get profileDataSaver;

  /// No description provided for @profileSystemPrefs.
  ///
  /// In fr, this message translates to:
  /// **'Préférences système'**
  String get profileSystemPrefs;

  /// No description provided for @profileSignOut.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get profileSignOut;

  /// No description provided for @modulesActivated.
  ///
  /// In fr, this message translates to:
  /// **'{name} est activé.'**
  String modulesActivated(String name);

  /// No description provided for @modulesUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Modules indisponibles'**
  String get modulesUnavailable;

  /// No description provided for @modulesCheckNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie ta connexion et réessaie.'**
  String get modulesCheckNetwork;

  /// No description provided for @modulesEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rien à ajouter pour l\'instant'**
  String get modulesEmptyTitle;

  /// No description provided for @modulesEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'De nouveaux modules arriveront ici. Tu n\'as rien à faire en attendant.'**
  String get modulesEmptyBody;

  /// No description provided for @modulesMine.
  ///
  /// In fr, this message translates to:
  /// **'Mes apps'**
  String get modulesMine;

  /// No description provided for @modulesRecommended.
  ///
  /// In fr, this message translates to:
  /// **'Recommandés'**
  String get modulesRecommended;

  /// No description provided for @modulesRecommendedBy.
  ///
  /// In fr, this message translates to:
  /// **'Choisis par notre équipe'**
  String get modulesRecommendedBy;

  /// No description provided for @modulesPopular.
  ///
  /// In fr, this message translates to:
  /// **'Populaires'**
  String get modulesPopular;

  /// No description provided for @modulesPopularSub.
  ///
  /// In fr, this message translates to:
  /// **'Les plus activés en ce moment'**
  String get modulesPopularSub;

  /// No description provided for @modulesEnable.
  ///
  /// In fr, this message translates to:
  /// **'Activer'**
  String get modulesEnable;

  /// No description provided for @modulesDisable.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver'**
  String get modulesDisable;

  /// No description provided for @modulesEnableFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'activation n\'a pas pu aboutir.'**
  String get modulesEnableFailed;

  /// No description provided for @modulesComingSoon.
  ///
  /// In fr, this message translates to:
  /// **'{name} arrive bientôt. Mets l\'application à jour pour en profiter dès sa sortie.'**
  String modulesComingSoon(String name);

  /// No description provided for @modulesUserCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 personne l\'utilise} other{{count} personnes l\'utilisent}}'**
  String modulesUserCount(int count);

  /// No description provided for @sparkEnableLocation.
  ///
  /// In fr, this message translates to:
  /// **'Active la localisation sur ton téléphone.'**
  String get sparkEnableLocation;

  /// No description provided for @sparkLocationNeeded.
  ///
  /// In fr, this message translates to:
  /// **'Sans position, Spark ne peut pas savoir qui est autour de toi.'**
  String get sparkLocationNeeded;

  /// No description provided for @sparkLocationFailed.
  ///
  /// In fr, this message translates to:
  /// **'La position n\'a pas pu être relevée.'**
  String get sparkLocationFailed;

  /// No description provided for @sparkFeedUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Flux indisponible'**
  String get sparkFeedUnavailable;

  /// No description provided for @sparkPickIntentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ta carte du moment'**
  String get sparkPickIntentTitle;

  /// No description provided for @sparkPickIntentBody.
  ///
  /// In fr, this message translates to:
  /// **'Dis ce que tu cherches aujourd\'hui pour voir qui cherche la même chose.'**
  String get sparkPickIntentBody;

  /// No description provided for @sparkLocationStale.
  ///
  /// In fr, this message translates to:
  /// **'Ta position n\'est pas à jour'**
  String get sparkLocationStale;

  /// No description provided for @sparkLocationStaleBody.
  ///
  /// In fr, this message translates to:
  /// **'Spark ne montre que des gens à moins de 5 km. Sans position fraîche, il ne peut rien afficher.'**
  String get sparkLocationStaleBody;

  /// No description provided for @sparkShareLocation.
  ///
  /// In fr, this message translates to:
  /// **'Partager ma position'**
  String get sparkShareLocation;

  /// No description provided for @sparkQuotaTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu as vu tes profils du jour'**
  String get sparkQuotaTitle;

  /// No description provided for @sparkQuotaBody.
  ///
  /// In fr, this message translates to:
  /// **'Reviens demain, ou prends Spark+ pour voir sans compter.'**
  String get sparkQuotaBody;

  /// No description provided for @sparkNobodyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Personne pour l\'instant'**
  String get sparkNobodyTitle;

  /// No description provided for @sparkNobodyBody.
  ///
  /// In fr, this message translates to:
  /// **'Peu de monde cherche la même chose que toi, ici et maintenant. Réessaie plus tard — ou change de carte.'**
  String get sparkNobodyBody;

  /// No description provided for @sparkPickCard.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ta carte'**
  String get sparkPickCard;

  /// No description provided for @sparkTodayLooking.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tu cherches aujourd\'hui'**
  String get sparkTodayLooking;

  /// No description provided for @sparkCardExpired.
  ///
  /// In fr, this message translates to:
  /// **'Ta carte a expiré'**
  String get sparkCardExpired;

  /// No description provided for @sparkHoursLeft.
  ///
  /// In fr, this message translates to:
  /// **'Encore {hours} h'**
  String sparkHoursLeft(int hours);

  /// No description provided for @sparkMinutesLeft.
  ///
  /// In fr, this message translates to:
  /// **'Encore {minutes} min'**
  String sparkMinutesLeft(int minutes);

  /// No description provided for @sparkIntentSheetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui, je cherche'**
  String get sparkIntentSheetTitle;

  /// No description provided for @sparkIntentSheetBody.
  ///
  /// In fr, this message translates to:
  /// **'Ta carte expire dans 24 h. Tu ne verras que des gens qui ont choisi la même chose.'**
  String get sparkIntentSheetBody;

  /// No description provided for @sparkLikesExhausted.
  ///
  /// In fr, this message translates to:
  /// **'Tes likes du jour sont épuisés. Prends un pack dans « Moi ».'**
  String get sparkLikesExhausted;

  /// No description provided for @sparkMatchesUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Matchs indisponibles'**
  String get sparkMatchesUnavailable;

  /// No description provided for @sparkNoMatchTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun match pour l\'instant'**
  String get sparkNoMatchTitle;

  /// No description provided for @sparkNoMatchBody.
  ///
  /// In fr, this message translates to:
  /// **'Quand vous vous likez tous les deux, une salle de dix minutes s\'ouvre. C\'est là que ça se joue.'**
  String get sparkNoMatchBody;

  /// No description provided for @sparkOpenRooms.
  ///
  /// In fr, this message translates to:
  /// **'Salles ouvertes'**
  String get sparkOpenRooms;

  /// No description provided for @sparkRoomsClose.
  ///
  /// In fr, this message translates to:
  /// **'Elles se referment toutes seules'**
  String get sparkRoomsClose;

  /// No description provided for @sparkMyMatches.
  ///
  /// In fr, this message translates to:
  /// **'Mes matchs'**
  String get sparkMyMatches;

  /// No description provided for @sparkNext.
  ///
  /// In fr, this message translates to:
  /// **'Suite'**
  String get sparkNext;

  /// No description provided for @sparkPhotoFailed.
  ///
  /// In fr, this message translates to:
  /// **'La photo n\'a pas pu être ajoutée.'**
  String get sparkPhotoFailed;

  /// No description provided for @sparkGoFaster.
  ///
  /// In fr, this message translates to:
  /// **'Aller plus vite'**
  String get sparkGoFaster;

  /// No description provided for @sparkNoExpiry.
  ///
  /// In fr, this message translates to:
  /// **'Sans expiration'**
  String get sparkNoExpiry;

  /// No description provided for @sparkPlusActive.
  ///
  /// In fr, this message translates to:
  /// **'Actif — prolonge ton abonnement'**
  String get sparkPlusActive;

  /// No description provided for @sparkPlusPitch.
  ///
  /// In fr, this message translates to:
  /// **'Profils illimités, un mois'**
  String get sparkPlusPitch;

  /// No description provided for @sparkBoost.
  ///
  /// In fr, this message translates to:
  /// **'Top Profil'**
  String get sparkBoost;

  /// No description provided for @sparkBoostPitch.
  ///
  /// In fr, this message translates to:
  /// **'En tête du flux pendant une heure'**
  String get sparkBoostPitch;

  /// No description provided for @sparkAroundMe.
  ///
  /// In fr, this message translates to:
  /// **'Autour de moi'**
  String get sparkAroundMe;

  /// No description provided for @sparkSafety.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get sparkSafety;

  /// No description provided for @sparkSafetyPitch.
  ///
  /// In fr, this message translates to:
  /// **'Alerte discrète et cercle de confiance'**
  String get sparkSafetyPitch;

  /// No description provided for @sparkWingman.
  ///
  /// In fr, this message translates to:
  /// **'Avis de mes potes'**
  String get sparkWingman;

  /// No description provided for @sparkWingmanPitch.
  ///
  /// In fr, this message translates to:
  /// **'Les profils sur lesquels on te demande un avis'**
  String get sparkWingmanPitch;

  /// No description provided for @sparkUploading.
  ///
  /// In fr, this message translates to:
  /// **'Envoi…'**
  String get sparkUploading;

  /// No description provided for @sparkKarma.
  ///
  /// In fr, this message translates to:
  /// **'Street Cred'**
  String get sparkKarma;

  /// No description provided for @sparkCanInvite.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux inviter'**
  String get sparkCanInvite;

  /// No description provided for @sparkCannotInvite.
  ///
  /// In fr, this message translates to:
  /// **'Trop bas pour inviter. Honore tes rendez-vous.'**
  String get sparkCannotInvite;

  /// No description provided for @sparkLikersCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Une personne t\'a liké} other{{count} personnes t\'ont liké}}'**
  String sparkLikersCount(int count);

  /// No description provided for @sparkSeeWho.
  ///
  /// In fr, this message translates to:
  /// **'Voir qui'**
  String get sparkSeeWho;

  /// No description provided for @sparkFindInDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Retrouve-les dans Découvrir.'**
  String get sparkFindInDiscover;

  /// No description provided for @sparkPaymentPendingLikers.
  ///
  /// In fr, this message translates to:
  /// **'La liste s\'ouvrira dès la confirmation du paiement.'**
  String get sparkPaymentPendingLikers;

  /// No description provided for @sparkPaymentPendingLikes.
  ///
  /// In fr, this message translates to:
  /// **'Tes likes arriveront dès la confirmation du paiement.'**
  String get sparkPaymentPendingLikes;

  /// No description provided for @sparkPaymentPendingPlus.
  ///
  /// In fr, this message translates to:
  /// **'Spark+ s\'activera dès la confirmation du paiement.'**
  String get sparkPaymentPendingPlus;

  /// No description provided for @sparkPaymentPendingBoost.
  ///
  /// In fr, this message translates to:
  /// **'Ton profil remontera dès la confirmation du paiement.'**
  String get sparkPaymentPendingBoost;

  /// No description provided for @sparkBirthDateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ta date de naissance'**
  String get sparkBirthDateLabel;

  /// No description provided for @sparkNameAndBirthNeeded.
  ///
  /// In fr, this message translates to:
  /// **'Un prénom et une date de naissance, au minimum.'**
  String get sparkNameAndBirthNeeded;

  /// No description provided for @sparkProfileFailed.
  ///
  /// In fr, this message translates to:
  /// **'La fiche n\'a pas pu être créée.'**
  String get sparkProfileFailed;

  /// No description provided for @sparkCreateProfile.
  ///
  /// In fr, this message translates to:
  /// **'Crée ta fiche'**
  String get sparkCreateProfile;

  /// No description provided for @sparkStep1Title.
  ///
  /// In fr, this message translates to:
  /// **'Tu dis ce que tu cherches, aujourd\'hui'**
  String get sparkStep1Title;

  /// No description provided for @sparkStep1Body.
  ///
  /// In fr, this message translates to:
  /// **'Ta carte expire en 24 h. Tu ne vois que des gens qui cherchent la même chose, à moins de 5 km.'**
  String get sparkStep1Body;

  /// No description provided for @sparkStep2Title.
  ///
  /// In fr, this message translates to:
  /// **'Dix minutes de vocal avant d\'écrire'**
  String get sparkStep2Title;

  /// No description provided for @sparkStep2Body.
  ///
  /// In fr, this message translates to:
  /// **'Après un match, une salle s\'ouvre : vocaux et stickers seulement. Les faux profils ne passent pas cette étape.'**
  String get sparkStep2Body;

  /// No description provided for @sparkStep3Title.
  ///
  /// In fr, this message translates to:
  /// **'Tes proches savent où tu es'**
  String get sparkStep3Title;

  /// No description provided for @sparkStep3Body.
  ///
  /// In fr, this message translates to:
  /// **'Un geste discret prévient ton cercle avec ta position. On te demande aussi si tout va bien pendant le rendez-vous.'**
  String get sparkStep3Body;

  /// No description provided for @sparkSeparateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ta fiche est séparée de Pokou'**
  String get sparkSeparateTitle;

  /// No description provided for @sparkSeparateBody.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom et ton numéro Pokou ne sont jamais montrés ici. Choisis ce que tu veux afficher.'**
  String get sparkSeparateBody;

  /// No description provided for @sparkDisplayName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom affiché'**
  String get sparkDisplayName;

  /// No description provided for @sparkNameExample.
  ///
  /// In fr, this message translates to:
  /// **'Ex : Ama'**
  String get sparkNameExample;

  /// No description provided for @sparkBirthDate.
  ///
  /// In fr, this message translates to:
  /// **'Date de naissance'**
  String get sparkBirthDate;

  /// No description provided for @sparkBirthDateLocked.
  ///
  /// In fr, this message translates to:
  /// **'Elle ne pourra plus être modifiée ensuite.'**
  String get sparkBirthDateLocked;

  /// No description provided for @sparkChoose.
  ///
  /// In fr, this message translates to:
  /// **'Choisir'**
  String get sparkChoose;

  /// No description provided for @sparkYouAre.
  ///
  /// In fr, this message translates to:
  /// **'Tu es'**
  String get sparkYouAre;

  /// No description provided for @sparkWoman.
  ///
  /// In fr, this message translates to:
  /// **'Une femme'**
  String get sparkWoman;

  /// No description provided for @sparkMan.
  ///
  /// In fr, this message translates to:
  /// **'Un homme'**
  String get sparkMan;

  /// No description provided for @sparkOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get sparkOther;

  /// No description provided for @sparkBioLabel.
  ///
  /// In fr, this message translates to:
  /// **'Deux mots sur toi (facultatif)'**
  String get sparkBioLabel;

  /// No description provided for @sparkBioHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce qu\'il faut savoir avant de te rencontrer'**
  String get sparkBioHint;

  /// No description provided for @sparkCreateAction.
  ///
  /// In fr, this message translates to:
  /// **'Créer ma fiche'**
  String get sparkCreateAction;

  /// No description provided for @truthSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Une question payée, une réponse libre'**
  String get truthSubtitle;

  /// No description provided for @truthAsk.
  ///
  /// In fr, this message translates to:
  /// **'Poser une question'**
  String get truthAsk;

  /// No description provided for @truthForMe.
  ///
  /// In fr, this message translates to:
  /// **'Pour moi'**
  String get truthForMe;

  /// No description provided for @truthMine.
  ///
  /// In fr, this message translates to:
  /// **'Mes questions'**
  String get truthMine;

  /// No description provided for @truthUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Questions indisponibles'**
  String get truthUnavailable;

  /// No description provided for @truthEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune question pour le moment'**
  String get truthEmptyTitle;

  /// No description provided for @truthEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Quand quelqu\'un paiera pour te poser une question, elle apparaîtra ici. Tu resteras libre de refuser.'**
  String get truthEmptyBody;

  /// No description provided for @truthYourAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Ta réponse'**
  String get truthYourAnswer;

  /// No description provided for @truthAnswerPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Elle ne va qu\'à la personne qui a payé. Pokou ne la republie nulle part.'**
  String get truthAnswerPrivacy;

  /// No description provided for @truthWhatToSay.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tu veux dire'**
  String get truthWhatToSay;

  /// No description provided for @truthSendAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer ma réponse'**
  String get truthSendAnswer;

  /// No description provided for @truthAskedAnon.
  ///
  /// In fr, this message translates to:
  /// **'Demandé anonymement'**
  String get truthAskedAnon;

  /// No description provided for @truthDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get truthDecline;

  /// No description provided for @truthAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Répondre'**
  String get truthAnswer;

  /// No description provided for @truthDeclineFree.
  ///
  /// In fr, this message translates to:
  /// **'Refuser ne te coûte rien. Tu n\'es payé qu\'en répondant.'**
  String get truthDeclineFree;

  /// No description provided for @truthHistoryUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Historique indisponible'**
  String get truthHistoryUnavailable;

  /// No description provided for @truthNothingAsked.
  ///
  /// In fr, this message translates to:
  /// **'Tu n\'as encore rien demandé'**
  String get truthNothingAsked;

  /// No description provided for @truthNothingAskedBody.
  ///
  /// In fr, this message translates to:
  /// **'Pose une question à quelqu\'un : il verra le montant et la question, jamais ton nom.'**
  String get truthNothingAskedBody;

  /// No description provided for @truthAnswered.
  ///
  /// In fr, this message translates to:
  /// **'Répondu'**
  String get truthAnswered;

  /// No description provided for @truthDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Refusé'**
  String get truthDeclined;

  /// No description provided for @truthPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get truthPending;

  /// No description provided for @truthToSomeone.
  ///
  /// In fr, this message translates to:
  /// **'À {name}'**
  String truthToSomeone(String name);

  /// No description provided for @truthSomeone.
  ///
  /// In fr, this message translates to:
  /// **'quelqu\'un'**
  String get truthSomeone;

  /// No description provided for @truthPreferredNot.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne a préféré ne pas répondre.'**
  String get truthPreferredNot;

  /// No description provided for @truthAwaitingAnswer.
  ///
  /// In fr, this message translates to:
  /// **'En attente d\'une réponse.'**
  String get truthAwaitingAnswer;

  /// No description provided for @truthToWhom.
  ///
  /// In fr, this message translates to:
  /// **'À qui ?'**
  String get truthToWhom;

  /// No description provided for @truthQuestionTo.
  ///
  /// In fr, this message translates to:
  /// **'Une question à {name}'**
  String truthQuestionTo(String name);

  /// No description provided for @truthAnonTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom n\'est pas montré'**
  String get truthAnonTitle;

  /// No description provided for @truthAnonBody.
  ///
  /// In fr, this message translates to:
  /// **'La personne voit le montant et la question, jamais qui les a envoyés.'**
  String get truthAnonBody;

  /// No description provided for @truthFreeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Elle reste libre de refuser'**
  String get truthFreeTitle;

  /// No description provided for @truthFreeBody.
  ///
  /// In fr, this message translates to:
  /// **'Refuser ne lui rapporte rien : elle n\'est payée qu\'en répondant.'**
  String get truthFreeBody;

  /// No description provided for @truthPrivateTitle.
  ///
  /// In fr, this message translates to:
  /// **'La réponse ne va qu\'à toi'**
  String get truthPrivateTitle;

  /// No description provided for @truthPrivateBody.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne la republie nulle part, et elle expire au bout de sept jours sans réponse.'**
  String get truthPrivateBody;

  /// No description provided for @truthYourQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Ta question'**
  String get truthYourQuestion;

  /// No description provided for @truthQuestionHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tu aimerais vraiment savoir'**
  String get truthQuestionHint;

  /// No description provided for @truthHowMuch.
  ///
  /// In fr, this message translates to:
  /// **'Combien tu proposes'**
  String get truthHowMuch;

  /// No description provided for @truthAskForAmount.
  ///
  /// In fr, this message translates to:
  /// **'Poser la question — {amount} FCFA'**
  String truthAskForAmount(int amount);

  /// No description provided for @truthWriteFirst.
  ///
  /// In fr, this message translates to:
  /// **'Écris d\'abord ta question.'**
  String get truthWriteFirst;

  /// No description provided for @truthPaymentPending.
  ///
  /// In fr, this message translates to:
  /// **'Ta question partira dès la confirmation du paiement.'**
  String get truthPaymentPending;

  /// No description provided for @hypeFinished.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get hypeFinished;

  /// No description provided for @hypeSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Un objectif, toute la salle'**
  String get hypeSubtitle;

  /// No description provided for @hypeLaunch.
  ///
  /// In fr, this message translates to:
  /// **'Lancer un objectif'**
  String get hypeLaunch;

  /// No description provided for @hypeOngoing.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get hypeOngoing;

  /// No description provided for @hypeMine.
  ///
  /// In fr, this message translates to:
  /// **'Les miens'**
  String get hypeMine;

  /// No description provided for @hypeNoneTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun objectif en cours'**
  String get hypeNoneTitle;

  /// No description provided for @hypeNoneBody.
  ///
  /// In fr, this message translates to:
  /// **'Quand un créateur lance un objectif, il apparaît ici jusqu\'à ce que le palier tombe.'**
  String get hypeNoneBody;

  /// No description provided for @hypeMineEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Rien pour le moment'**
  String get hypeMineEmpty;

  /// No description provided for @hypeMineEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Tes objectifs et ceux que tu as soutenus apparaîtront ici.'**
  String get hypeMineEmptyBody;

  /// No description provided for @hypeUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Objectifs indisponibles'**
  String get hypeUnavailable;

  /// No description provided for @hypeCreator.
  ///
  /// In fr, this message translates to:
  /// **'Créateur'**
  String get hypeCreator;

  /// No description provided for @hypeTierReached.
  ///
  /// In fr, this message translates to:
  /// **'Palier atteint'**
  String get hypeTierReached;

  /// No description provided for @hypeGoal.
  ///
  /// In fr, this message translates to:
  /// **'Objectif'**
  String get hypeGoal;

  /// No description provided for @hypeNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Objectif introuvable'**
  String get hypeNotFound;

  /// No description provided for @hypeMaybeRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Il a peut-être été retiré.'**
  String get hypeMaybeRemoved;

  /// No description provided for @hypeUnlocked.
  ///
  /// In fr, this message translates to:
  /// **'Le palier est tombé. La promesse est débloquée.'**
  String get hypeUnlocked;

  /// No description provided for @hypeContribute.
  ///
  /// In fr, this message translates to:
  /// **'Faire avancer la barre'**
  String get hypeContribute;

  /// No description provided for @hypePushers.
  ///
  /// In fr, this message translates to:
  /// **'Ceux qui poussent'**
  String get hypePushers;

  /// No description provided for @hypeBeFirst.
  ///
  /// In fr, this message translates to:
  /// **'Personne encore. Sois le premier.'**
  String get hypeBeFirst;

  /// No description provided for @hypeContributor.
  ///
  /// In fr, this message translates to:
  /// **'Contributeur'**
  String get hypeContributor;

  /// No description provided for @commonDueToYou.
  ///
  /// In fr, this message translates to:
  /// **'Te revient : {amount} FCFA'**
  String commonDueToYou(int amount);

  /// No description provided for @commonManualPayout.
  ///
  /// In fr, this message translates to:
  /// **'Le versement se fait par l\'équipe Pokou, sur demande.'**
  String get commonManualPayout;

  /// No description provided for @hypeStepTogetherTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tout le monde pousse ensemble'**
  String get hypeStepTogetherTitle;

  /// No description provided for @hypeStepTogetherBody.
  ///
  /// In fr, this message translates to:
  /// **'Chaque participation fait monter la barre, et tout le monde voit le palier tomber en même temps.'**
  String get hypeStepTogetherBody;

  /// No description provided for @hypeStepPromiseTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tu promets'**
  String get hypeStepPromiseTitle;

  /// No description provided for @hypeStepPromiseBody.
  ///
  /// In fr, this message translates to:
  /// **'Visible avant que quiconque ne paie. C\'est ton engagement si l\'objectif est atteint.'**
  String get hypeStepPromiseBody;

  /// No description provided for @hypeStepOneTitle.
  ///
  /// In fr, this message translates to:
  /// **'Un seul objectif à la fois'**
  String get hypeStepOneTitle;

  /// No description provided for @hypeStepOneBody.
  ///
  /// In fr, this message translates to:
  /// **'Deux objectifs simultanés mettraient tes contributeurs en concurrence avec eux-mêmes.'**
  String get hypeStepOneBody;

  /// No description provided for @commonTitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get commonTitle;

  /// No description provided for @hypeTitleExample.
  ///
  /// In fr, this message translates to:
  /// **'Ex : 100 000 et je chante'**
  String get hypeTitleExample;

  /// No description provided for @hypePromiseLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tu débloques si l\'objectif tombe'**
  String get hypePromiseLabel;

  /// No description provided for @hypePromiseHint.
  ///
  /// In fr, this message translates to:
  /// **'Sois précis : c\'est ce que tes contributeurs achètent.'**
  String get hypePromiseHint;

  /// No description provided for @hypeGoalAmount.
  ///
  /// In fr, this message translates to:
  /// **'Objectif en FCFA'**
  String get hypeGoalAmount;

  /// No description provided for @commonDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée'**
  String get commonDuration;

  /// No description provided for @hypeLaunchAction.
  ///
  /// In fr, this message translates to:
  /// **'Lancer'**
  String get hypeLaunchAction;

  /// No description provided for @hypeFieldsNeeded.
  ///
  /// In fr, this message translates to:
  /// **'Titre, promesse et objectif sont nécessaires.'**
  String get hypeFieldsNeeded;

  /// No description provided for @hypeAlreadyRunning.
  ///
  /// In fr, this message translates to:
  /// **'Tu as déjà un objectif en cours.'**
  String get hypeAlreadyRunning;

  /// No description provided for @hypeContributeNote.
  ///
  /// In fr, this message translates to:
  /// **'Ta participation fait avancer la barre et débloque un contenu. Elle n\'est pas remboursable.'**
  String get hypeContributeNote;

  /// No description provided for @commonAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant'**
  String get commonAmount;

  /// No description provided for @hypeJoinForAmount.
  ///
  /// In fr, this message translates to:
  /// **'Participer — {amount} FCFA'**
  String hypeJoinForAmount(int amount);

  /// No description provided for @hypePaymentPending.
  ///
  /// In fr, this message translates to:
  /// **'La barre avancera dès la confirmation du paiement.'**
  String get hypePaymentPending;

  /// No description provided for @ceremonyWedding.
  ///
  /// In fr, this message translates to:
  /// **'Mariage'**
  String get ceremonyWedding;

  /// No description provided for @ceremonyBaptism.
  ///
  /// In fr, this message translates to:
  /// **'Baptême'**
  String get ceremonyBaptism;

  /// No description provided for @ceremonyFuneral.
  ///
  /// In fr, this message translates to:
  /// **'Deuil'**
  String get ceremonyFuneral;

  /// No description provided for @ceremonyOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get ceremonyOther;

  /// No description provided for @ceremonyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes'**
  String get ceremonyTitle;

  /// No description provided for @ceremonySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Les cotisations, sans les relances'**
  String get ceremonySubtitle;

  /// No description provided for @ceremonyNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle cagnotte'**
  String get ceremonyNew;

  /// No description provided for @ceremonyUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes indisponibles'**
  String get ceremonyUnavailable;

  /// No description provided for @ceremonyNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune cagnotte'**
  String get ceremonyNone;

  /// No description provided for @ceremonyNoneBody.
  ///
  /// In fr, this message translates to:
  /// **'Mariage, baptême, deuil : crée la cagnotte, invite, et chacun contribue comme il peut.'**
  String get ceremonyNoneBody;

  /// No description provided for @ceremonyGoalHint.
  ///
  /// In fr, this message translates to:
  /// **'Objectif indicatif : {amount} FCFA'**
  String ceremonyGoalHint(int amount);

  /// No description provided for @ceremonyOne.
  ///
  /// In fr, this message translates to:
  /// **'Cagnotte'**
  String get ceremonyOne;

  /// No description provided for @ceremonyNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Cagnotte introuvable'**
  String get ceremonyNotFound;

  /// No description provided for @ceremonyMaybeClosed.
  ///
  /// In fr, this message translates to:
  /// **'Elle a peut-être été clôturée.'**
  String get ceremonyMaybeClosed;

  /// No description provided for @ceremonyJoin.
  ///
  /// In fr, this message translates to:
  /// **'Participer'**
  String get ceremonyJoin;

  /// No description provided for @ceremonyClose.
  ///
  /// In fr, this message translates to:
  /// **'Clôturer la cagnotte'**
  String get ceremonyClose;

  /// No description provided for @ceremonyContributions.
  ///
  /// In fr, this message translates to:
  /// **'Participations'**
  String get ceremonyContributions;

  /// No description provided for @ceremonyNobodyYet.
  ///
  /// In fr, this message translates to:
  /// **'Personne n\'a encore participé.'**
  String get ceremonyNobodyYet;

  /// No description provided for @ceremonyAnonGift.
  ///
  /// In fr, this message translates to:
  /// **'Participation anonyme'**
  String get ceremonyAnonGift;

  /// No description provided for @ceremonyContributor.
  ///
  /// In fr, this message translates to:
  /// **'Contributeur'**
  String get ceremonyContributor;

  /// No description provided for @ceremonyCollected.
  ///
  /// In fr, this message translates to:
  /// **'collectés'**
  String get ceremonyCollected;

  /// No description provided for @ceremonyYouOrganize.
  ///
  /// In fr, this message translates to:
  /// **'tu organises'**
  String get ceremonyYouOrganize;

  /// No description provided for @ceremonyNewSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu suis les participations. Pokou n\'envoie aucune relance à ceux qui n\'ont pas donné.'**
  String get ceremonyNewSubtitle;

  /// No description provided for @ceremonyOccasion.
  ///
  /// In fr, this message translates to:
  /// **'Occasion'**
  String get ceremonyOccasion;

  /// No description provided for @ceremonyTitleExample.
  ///
  /// In fr, this message translates to:
  /// **'Ex : Mariage de Kossi et Ama'**
  String get ceremonyTitleExample;

  /// No description provided for @ceremonyFewWords.
  ///
  /// In fr, this message translates to:
  /// **'Quelques mots (facultatif)'**
  String get ceremonyFewWords;

  /// No description provided for @ceremonyFewWordsHint.
  ///
  /// In fr, this message translates to:
  /// **'La date, le lieu, à quoi servira l\'argent.'**
  String get ceremonyFewWordsHint;

  /// No description provided for @ceremonyGoalOptional.
  ///
  /// In fr, this message translates to:
  /// **'Objectif en FCFA (facultatif)'**
  String get ceremonyGoalOptional;

  /// No description provided for @ceremonyGoalNote.
  ///
  /// In fr, this message translates to:
  /// **'Indicatif : la cagnotte continue d\'accepter au-delà.'**
  String get ceremonyGoalNote;

  /// No description provided for @ceremonyCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer la cagnotte'**
  String get ceremonyCreate;

  /// No description provided for @ceremonyNeedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Donne un titre à la cagnotte.'**
  String get ceremonyNeedTitle;

  /// No description provided for @ceremonyJoinTo.
  ///
  /// In fr, this message translates to:
  /// **'Participer — {title}'**
  String ceremonyJoinTo(String title);

  /// No description provided for @ceremonyOtherAmount.
  ///
  /// In fr, this message translates to:
  /// **'Ou un autre montant'**
  String get ceremonyOtherAmount;

  /// No description provided for @ceremonyWordOptional.
  ///
  /// In fr, this message translates to:
  /// **'Un mot (facultatif)'**
  String get ceremonyWordOptional;

  /// No description provided for @ceremonyWordHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tu veux leur dire'**
  String get ceremonyWordHint;

  /// No description provided for @ceremonyAnonToggle.
  ///
  /// In fr, this message translates to:
  /// **'Participer anonymement'**
  String get ceremonyAnonToggle;

  /// No description provided for @ceremonyAnonNote.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom sera masqué. Le montant reste dans le total.'**
  String get ceremonyAnonNote;

  /// No description provided for @ceremonyJoinAmount.
  ///
  /// In fr, this message translates to:
  /// **'Participer — {amount} FCFA'**
  String ceremonyJoinAmount(int amount);

  /// No description provided for @ceremonyMinimum.
  ///
  /// In fr, this message translates to:
  /// **'Le minimum est de 100 FCFA.'**
  String get ceremonyMinimum;

  /// No description provided for @ceremonyPaymentPending.
  ///
  /// In fr, this message translates to:
  /// **'Ta participation apparaîtra dès la confirmation du paiement.'**
  String get ceremonyPaymentPending;

  /// No description provided for @vipSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Tes abonnés, ton espace'**
  String get vipSubtitle;

  /// No description provided for @vipDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir'**
  String get vipDiscover;

  /// No description provided for @vipMySubs.
  ///
  /// In fr, this message translates to:
  /// **'Mes abonnements'**
  String get vipMySubs;

  /// No description provided for @vipMyRoom.
  ///
  /// In fr, this message translates to:
  /// **'Mon salon'**
  String get vipMyRoom;

  /// No description provided for @vipNoRoomOpen.
  ///
  /// In fr, this message translates to:
  /// **'Aucun salon ouvert'**
  String get vipNoRoomOpen;

  /// No description provided for @vipNoRoomOpenBody.
  ///
  /// In fr, this message translates to:
  /// **'Les salons que des créateurs ouvrent apparaîtront ici.'**
  String get vipNoRoomOpenBody;

  /// No description provided for @vipNoSub.
  ///
  /// In fr, this message translates to:
  /// **'Aucun abonnement'**
  String get vipNoSub;

  /// No description provided for @vipNoSubBody.
  ///
  /// In fr, this message translates to:
  /// **'Abonne-toi à un salon pour retrouver ici tout ce que son créateur publie.'**
  String get vipNoSubBody;

  /// No description provided for @vipUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Salons indisponibles'**
  String get vipUnavailable;

  /// No description provided for @vipCreator.
  ///
  /// In fr, this message translates to:
  /// **'Créateur'**
  String get vipCreator;

  /// No description provided for @vipUntil.
  ///
  /// In fr, this message translates to:
  /// **'Jusqu\'au {date}'**
  String vipUntil(String date);

  /// No description provided for @vipPaymentPending.
  ///
  /// In fr, this message translates to:
  /// **'Le salon s\'ouvrira dès la confirmation du paiement.'**
  String get vipPaymentPending;

  /// No description provided for @vipRoom.
  ///
  /// In fr, this message translates to:
  /// **'Salon'**
  String get vipRoom;

  /// No description provided for @vipNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Salon introuvable'**
  String get vipNotFound;

  /// No description provided for @vipMaybeClosed.
  ///
  /// In fr, this message translates to:
  /// **'Il a peut-être été fermé.'**
  String get vipMaybeClosed;

  /// No description provided for @vipStepAllTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tout ce qui est publié ici'**
  String get vipStepAllTitle;

  /// No description provided for @vipStepAllBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu vois immédiatement les publications déjà en ligne, et celles qui suivront.'**
  String get vipStepAllBody;

  /// No description provided for @vipStepDaysTitle.
  ///
  /// In fr, this message translates to:
  /// **'Trente jours'**
  String get vipStepDaysTitle;

  /// No description provided for @vipStepDaysBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'accès s\'arrête tout seul au terme. Rien ne continue sans que tu le décides.'**
  String get vipStepDaysBody;

  /// No description provided for @vipStepNoRenewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune reconduction automatique'**
  String get vipStepNoRenewTitle;

  /// No description provided for @vipStepNoRenewBody.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne conserve pas ton moyen de paiement. Pour continuer, tu repaies, une fois.'**
  String get vipStepNoRenewBody;

  /// No description provided for @vipSubscribeFor.
  ///
  /// In fr, this message translates to:
  /// **'S\'abonner — {amount} FCFA'**
  String vipSubscribeFor(int amount);

  /// No description provided for @vipLockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contenu réservé aux abonnés'**
  String get vipLockedTitle;

  /// No description provided for @vipLockedBody.
  ///
  /// In fr, this message translates to:
  /// **'Le reste du salon s\'ouvre dès la confirmation du paiement.'**
  String get vipLockedBody;

  /// No description provided for @vipNothingYet.
  ///
  /// In fr, this message translates to:
  /// **'Rien encore'**
  String get vipNothingYet;

  /// No description provided for @vipNothingYetBody.
  ///
  /// In fr, this message translates to:
  /// **'Ce salon n\'a pas encore de publication.'**
  String get vipNothingYetBody;

  /// No description provided for @vipPosts.
  ///
  /// In fr, this message translates to:
  /// **'Publications'**
  String get vipPosts;

  /// No description provided for @vipRoomUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Salon indisponible'**
  String get vipRoomUnavailable;

  /// No description provided for @vipOpenYourRoom.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre ton salon'**
  String get vipOpenYourRoom;

  /// No description provided for @vipOpenYourRoomBody.
  ///
  /// In fr, this message translates to:
  /// **'Tes abonnés paient une fois pour trente jours et voient tout ce que tu publies ici. Tu fixes le prix.'**
  String get vipOpenYourRoomBody;

  /// No description provided for @vipOpenAction.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir mon salon'**
  String get vipOpenAction;

  /// No description provided for @vipPublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get vipPublish;

  /// No description provided for @vipSeeMyRoom.
  ///
  /// In fr, this message translates to:
  /// **'Voir mon salon'**
  String get vipSeeMyRoom;

  /// No description provided for @vipOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvert'**
  String get vipOpen;

  /// No description provided for @vipClosed.
  ///
  /// In fr, this message translates to:
  /// **'Fermé'**
  String get vipClosed;

  /// No description provided for @vipEarnings.
  ///
  /// In fr, this message translates to:
  /// **'Tes revenus'**
  String get vipEarnings;

  /// No description provided for @vipCollected.
  ///
  /// In fr, this message translates to:
  /// **'{amount} FCFA collectés'**
  String vipCollected(int amount);

  /// No description provided for @vipDueNote.
  ///
  /// In fr, this message translates to:
  /// **'Montant qui te revient. Le versement se fait par l\'équipe Pokou, sur demande.'**
  String get vipDueNote;

  /// No description provided for @vipEditRoom.
  ///
  /// In fr, this message translates to:
  /// **'Modifier mon salon'**
  String get vipEditRoom;

  /// No description provided for @vipPriceNote.
  ///
  /// In fr, this message translates to:
  /// **'Un nouveau prix ne s\'applique qu\'aux abonnements suivants : chacun a payé le sien d\'avance.'**
  String get vipPriceNote;

  /// No description provided for @vipRoomName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du salon'**
  String get vipRoomName;

  /// No description provided for @vipRoomNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : Les coulisses'**
  String get vipRoomNameHint;

  /// No description provided for @vipPitchLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tes abonnés y trouveront'**
  String get vipPitchLabel;

  /// No description provided for @vipPitchNote.
  ///
  /// In fr, this message translates to:
  /// **'Visible avant de payer — c\'est ce qui donne envie de s\'abonner.'**
  String get vipPitchNote;

  /// No description provided for @vipPitchHint.
  ///
  /// In fr, this message translates to:
  /// **'Des photos, des annonces, des messages vocaux…'**
  String get vipPitchHint;

  /// No description provided for @vipMonthlyPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix mensuel en FCFA'**
  String get vipMonthlyPrice;

  /// No description provided for @vipAcceptNew.
  ///
  /// In fr, this message translates to:
  /// **'Accepter de nouveaux abonnés'**
  String get vipAcceptNew;

  /// No description provided for @vipAcceptNewNote.
  ///
  /// In fr, this message translates to:
  /// **'Tes abonnés actuels gardent leur accès jusqu\'au terme.'**
  String get vipAcceptNewNote;

  /// No description provided for @vipFieldsNeeded.
  ///
  /// In fr, this message translates to:
  /// **'Nom, description et prix sont nécessaires.'**
  String get vipFieldsNeeded;

  /// No description provided for @vipPublishTitle.
  ///
  /// In fr, this message translates to:
  /// **'Publier dans mon salon'**
  String get vipPublishTitle;

  /// No description provided for @vipPublishNote.
  ///
  /// In fr, this message translates to:
  /// **'Visible uniquement par tes abonnés en cours.'**
  String get vipPublishNote;

  /// No description provided for @vipYourMessage.
  ///
  /// In fr, this message translates to:
  /// **'Ton message'**
  String get vipYourMessage;

  /// No description provided for @vipShareHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tu veux partager'**
  String get vipShareHint;

  /// No description provided for @vipEarningsSummary.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 abonnement} other{{count} abonnements}} • {amount} FCFA collectés'**
  String vipEarningsSummary(int count, int amount);

  /// No description provided for @datesUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Sorties indisponibles'**
  String get datesUnavailable;

  /// No description provided for @datesNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune sortie prévue'**
  String get datesNone;

  /// No description provided for @datesNoneBody.
  ///
  /// In fr, this message translates to:
  /// **'Une fois la salle passée, propose un endroit. Tu paies d\'avance, et l\'argent n\'est versé qu\'une fois que vous confirmez tous les deux.'**
  String get datesNoneBody;

  /// No description provided for @datesNotNow.
  ///
  /// In fr, this message translates to:
  /// **'Ce n\'est pas le moment pour ce geste.'**
  String get datesNotNow;

  /// No description provided for @datesCancelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la sortie ?'**
  String get datesCancelTitle;

  /// No description provided for @datesCancelFree.
  ///
  /// In fr, this message translates to:
  /// **'Tu es à plus de 24 h : tu seras intégralement remboursé.'**
  String get datesCancelFree;

  /// No description provided for @datesCancelLate.
  ///
  /// In fr, this message translates to:
  /// **'Il reste moins de 24 h. L\'établissement a déjà réservé, ton paiement lui reste acquis.'**
  String get datesCancelLate;

  /// No description provided for @datesKeep.
  ///
  /// In fr, this message translates to:
  /// **'Garder'**
  String get datesKeep;

  /// No description provided for @datesCancelAction.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la sortie'**
  String get datesCancelAction;

  /// No description provided for @datesAwaitingPayment.
  ///
  /// In fr, this message translates to:
  /// **'En attente de paiement'**
  String get datesAwaitingPayment;

  /// No description provided for @datesPaidToConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Payé — à confirmer'**
  String get datesPaidToConfirm;

  /// No description provided for @datesDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get datesDone;

  /// No description provided for @datesRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Remboursé'**
  String get datesRefunded;

  /// No description provided for @datesNoShow.
  ///
  /// In fr, this message translates to:
  /// **'Lapin signalé'**
  String get datesNoShow;

  /// No description provided for @datesCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get datesCancelled;

  /// No description provided for @datesOne.
  ///
  /// In fr, this message translates to:
  /// **'Sortie'**
  String get datesOne;

  /// No description provided for @datesWithPeer.
  ///
  /// In fr, this message translates to:
  /// **'{venue} • avec {name}'**
  String datesWithPeer(String venue, String name);

  /// No description provided for @datesYourMatch.
  ///
  /// In fr, this message translates to:
  /// **'ton match'**
  String get datesYourMatch;

  /// No description provided for @datesWentWell.
  ///
  /// In fr, this message translates to:
  /// **'Ça s\'est bien passé'**
  String get datesWentWell;

  /// No description provided for @datesYouConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Tu as confirmé. On attend la confirmation de l\'autre.'**
  String get datesYouConfirmed;

  /// No description provided for @datesNoShowAction.
  ///
  /// In fr, this message translates to:
  /// **'Il n\'est pas venu'**
  String get datesNoShowAction;

  /// No description provided for @datesVoucher.
  ///
  /// In fr, this message translates to:
  /// **'Ton bon, à donner sur place'**
  String get datesVoucher;

  /// No description provided for @datesPickBoth.
  ///
  /// In fr, this message translates to:
  /// **'Choisis une formule et un moment.'**
  String get datesPickBoth;

  /// No description provided for @datesVoucherPending.
  ///
  /// In fr, this message translates to:
  /// **'Ton bon sera émis dès la confirmation du paiement.'**
  String get datesVoucherPending;

  /// No description provided for @datesBookingFailed.
  ///
  /// In fr, this message translates to:
  /// **'La réservation n\'a pas abouti.'**
  String get datesBookingFailed;

  /// No description provided for @datesWhereTo.
  ///
  /// In fr, this message translates to:
  /// **'Où allez-vous ?'**
  String get datesWhereTo;

  /// No description provided for @datesStepPayTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu paies d\'avance, rien n\'est versé'**
  String get datesStepPayTitle;

  /// No description provided for @datesStepPayBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'argent est bloqué. Il ne part chez l\'établissement que si vous confirmez tous les deux.'**
  String get datesStepPayBody;

  /// No description provided for @datesStepCancelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annulation libre à plus de 24 h'**
  String get datesStepCancelTitle;

  /// No description provided for @datesStepCancelBody.
  ///
  /// In fr, this message translates to:
  /// **'Remboursement intégral. En deçà, l\'établissement a déjà réservé et garde ton paiement.'**
  String get datesStepCancelBody;

  /// No description provided for @datesStepNoShowTitle.
  ///
  /// In fr, this message translates to:
  /// **'Si l\'autre ne vient pas'**
  String get datesStepNoShowTitle;

  /// No description provided for @datesStepNoShowBody.
  ///
  /// In fr, this message translates to:
  /// **'La moitié te revient. L\'application ne prend rien sur un rendez-vous manqué.'**
  String get datesStepNoShowBody;

  /// No description provided for @datesThePackage.
  ///
  /// In fr, this message translates to:
  /// **'La formule'**
  String get datesThePackage;

  /// No description provided for @datesPacksUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Les formules ne sont pas disponibles pour le moment.'**
  String get datesPacksUnavailable;

  /// No description provided for @datesNoPackNearby.
  ///
  /// In fr, this message translates to:
  /// **'Aucune formule n\'est proposée près de chez toi pour l\'instant.'**
  String get datesNoPackNearby;

  /// No description provided for @datesWhen.
  ///
  /// In fr, this message translates to:
  /// **'Quand ?'**
  String get datesWhen;

  /// No description provided for @datesPickWhen.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la date et l\'heure'**
  String get datesPickWhen;

  /// No description provided for @datesBook.
  ///
  /// In fr, this message translates to:
  /// **'Réserver'**
  String get datesBook;

  /// No description provided for @datesBookAmount.
  ///
  /// In fr, this message translates to:
  /// **'Réserver — {amount} FCFA'**
  String datesBookAmount(int amount);

  /// No description provided for @roomNeedMic.
  ///
  /// In fr, this message translates to:
  /// **'Sans micro, il n\'y a que les stickers — la salle est vocale.'**
  String get roomNeedMic;

  /// No description provided for @roomVoiceFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le vocal n\'est pas parti.'**
  String get roomVoiceFailed;

  /// No description provided for @roomBothYes.
  ///
  /// In fr, this message translates to:
  /// **'C\'est parti. Tu peux maintenant proposer une sortie.'**
  String get roomBothYes;

  /// No description provided for @roomWaitingOther.
  ///
  /// In fr, this message translates to:
  /// **'C\'est noté. On attend sa réponse avant la fin du compte à rebours.'**
  String get roomWaitingOther;

  /// No description provided for @roomExtendPending.
  ///
  /// In fr, this message translates to:
  /// **'Dix minutes de plus dès la confirmation du paiement.'**
  String get roomExtendPending;

  /// No description provided for @roomTitle.
  ///
  /// In fr, this message translates to:
  /// **'Salle d\'entrée'**
  String get roomTitle;

  /// No description provided for @roomNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Salle introuvable'**
  String get roomNotFound;

  /// No description provided for @roomMaybeClosed.
  ///
  /// In fr, this message translates to:
  /// **'Elle s\'est peut-être refermée.'**
  String get roomMaybeClosed;

  /// No description provided for @roomVoiceOnly.
  ///
  /// In fr, this message translates to:
  /// **'Vocaux et stickers seulement'**
  String get roomVoiceOnly;

  /// No description provided for @roomTimeUp.
  ///
  /// In fr, this message translates to:
  /// **'Le temps est écoulé.'**
  String get roomTimeUp;

  /// No description provided for @roomTimeLeft.
  ///
  /// In fr, this message translates to:
  /// **'Il reste {clock} pour décider ensemble'**
  String roomTimeLeft(String clock);

  /// No description provided for @roomSaySomething.
  ///
  /// In fr, this message translates to:
  /// **'Dites quelque chose'**
  String get roomSaySomething;

  /// No description provided for @roomNoTextBody.
  ///
  /// In fr, this message translates to:
  /// **'Pas de texte ici : un vocal ou un sticker. C\'est ce qui fait la différence entre une vraie personne et un message recopié.'**
  String get roomNoTextBody;

  /// No description provided for @roomVoice.
  ///
  /// In fr, this message translates to:
  /// **'Vocal'**
  String get roomVoice;

  /// No description provided for @roomWaitingReply.
  ///
  /// In fr, this message translates to:
  /// **'En attente de sa réponse'**
  String get roomWaitingReply;

  /// No description provided for @roomExtendFor.
  ///
  /// In fr, this message translates to:
  /// **'Dix minutes de plus — {amount} FCFA'**
  String roomExtendFor(int amount);

  /// No description provided for @roomBothSaidYes.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez tous les deux dit oui.'**
  String get roomBothSaidYes;

  /// No description provided for @roomSaved.
  ///
  /// In fr, this message translates to:
  /// **'Le match est sauvé. Tu peux proposer une sortie.'**
  String get roomSaved;

  /// No description provided for @roomClosedNoAnswer.
  ///
  /// In fr, this message translates to:
  /// **'La salle s\'est refermée sans réponse.'**
  String get roomClosedNoAnswer;

  /// No description provided for @roomSuggestDate.
  ///
  /// In fr, this message translates to:
  /// **'Proposer une sortie'**
  String get roomSuggestDate;

  /// No description provided for @safetyCheckin.
  ///
  /// In fr, this message translates to:
  /// **'Tout va bien ?'**
  String get safetyCheckin;

  /// No description provided for @safetyCheckinBody.
  ///
  /// In fr, this message translates to:
  /// **'Sans réponse de ta part dans les cinq minutes, ton cercle de sécurité sera prévenu avec ta position.'**
  String get safetyCheckinBody;

  /// No description provided for @safetyAllGood.
  ///
  /// In fr, this message translates to:
  /// **'Oui, tout va bien'**
  String get safetyAllGood;

  /// No description provided for @safetyCircleAlerted.
  ///
  /// In fr, this message translates to:
  /// **'Ton cercle a été prévenu.'**
  String get safetyCircleAlerted;

  /// No description provided for @safetyNoCircle.
  ///
  /// In fr, this message translates to:
  /// **'Alerte enregistrée. Ajoute des proches pour qu\'ils soient prévenus la prochaine fois.'**
  String get safetyNoCircle;

  /// No description provided for @safetyWhoToAlert.
  ///
  /// In fr, this message translates to:
  /// **'Qui prévenir ?'**
  String get safetyWhoToAlert;

  /// No description provided for @safetyWhoToAlertBody.
  ///
  /// In fr, this message translates to:
  /// **'Ces personnes recevront ta position en direct si tu déclenches une alerte.'**
  String get safetyWhoToAlertBody;

  /// No description provided for @safetyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get safetyTitle;

  /// No description provided for @safetySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Qui est prévenu si ça tourne mal'**
  String get safetySubtitle;

  /// No description provided for @safetyQuietAlert.
  ///
  /// In fr, this message translates to:
  /// **'Alerte discrète'**
  String get safetyQuietAlert;

  /// No description provided for @safetyQuietAlertBody.
  ///
  /// In fr, this message translates to:
  /// **'Prévient ton cercle avec ta position. Rien ne s\'affiche à l\'écran de ton téléphone.'**
  String get safetyQuietAlertBody;

  /// No description provided for @safetyTrigger.
  ///
  /// In fr, this message translates to:
  /// **'Déclencher une alerte'**
  String get safetyTrigger;

  /// No description provided for @safetyMyCircle.
  ///
  /// In fr, this message translates to:
  /// **'Mon cercle'**
  String get safetyMyCircle;

  /// No description provided for @safetyThreeEnough.
  ///
  /// In fr, this message translates to:
  /// **'Trois personnes suffisent'**
  String get safetyThreeEnough;

  /// No description provided for @safetyNobodyYet.
  ///
  /// In fr, this message translates to:
  /// **'Personne pour l\'instant. Sans cercle, une alerte est enregistrée mais ne prévient personne.'**
  String get safetyNobodyYet;

  /// No description provided for @safetyAddSomeone.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter quelqu\'un'**
  String get safetyAddSomeone;

  /// No description provided for @wingmanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avis de potes'**
  String get wingmanTitle;

  /// No description provided for @wingmanAnon.
  ///
  /// In fr, this message translates to:
  /// **'Ton avis reste anonyme'**
  String get wingmanAnon;

  /// No description provided for @wingmanUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Demandes indisponibles'**
  String get wingmanUnavailable;

  /// No description provided for @wingmanNothing.
  ///
  /// In fr, this message translates to:
  /// **'Rien à valider'**
  String get wingmanNothing;

  /// No description provided for @wingmanNothingBody.
  ///
  /// In fr, this message translates to:
  /// **'Quand un ami te demandera ce que tu penses d\'un profil, il apparaîtra ici.'**
  String get wingmanNothingBody;

  /// No description provided for @wingmanAsksYou.
  ///
  /// In fr, this message translates to:
  /// **'{name} demande ton avis'**
  String wingmanAsksYou(String name);

  /// No description provided for @wingmanMeh.
  ///
  /// In fr, this message translates to:
  /// **'Bof'**
  String get wingmanMeh;

  /// No description provided for @wingmanWorthIt.
  ///
  /// In fr, this message translates to:
  /// **'Ça vaut le coup'**
  String get wingmanWorthIt;

  /// No description provided for @wingmanPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Ton ami verra seulement si le groupe valide, jamais qui a répondu quoi.'**
  String get wingmanPrivacy;

  /// No description provided for @marketLocationOff.
  ///
  /// In fr, this message translates to:
  /// **'Service de localisation désactivé.'**
  String get marketLocationOff;

  /// No description provided for @marketGpsDenied.
  ///
  /// In fr, this message translates to:
  /// **'Permission GPS refusée.'**
  String get marketGpsDenied;

  /// No description provided for @marketGpsApplied.
  ///
  /// In fr, this message translates to:
  /// **'Localisation GPS appliquée.'**
  String get marketGpsApplied;

  /// No description provided for @marketGpsFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de récupérer ta position.'**
  String get marketGpsFailed;

  /// No description provided for @marketYourArea.
  ///
  /// In fr, this message translates to:
  /// **'Ta zone'**
  String get marketYourArea;

  /// No description provided for @marketCityOrArea.
  ///
  /// In fr, this message translates to:
  /// **'Ville et quartier'**
  String get marketCityOrArea;

  /// No description provided for @marketLocationCleared.
  ///
  /// In fr, this message translates to:
  /// **'Localisation désactivée.'**
  String get marketLocationCleared;

  /// No description provided for @marketUseGps.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser ma position GPS'**
  String get marketUseGps;

  /// No description provided for @marketApply.
  ///
  /// In fr, this message translates to:
  /// **'Appliquer'**
  String get marketApply;

  /// No description provided for @marketRemoveProduct.
  ///
  /// In fr, this message translates to:
  /// **'Retirer « {name} » ?'**
  String marketRemoveProduct(String name);

  /// No description provided for @marketProductUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Produit indisponible.'**
  String get marketProductUnavailable;

  /// No description provided for @marketPaymentUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Paiement Mobile Money indisponible.'**
  String get marketPaymentUnavailable;

  /// No description provided for @marketCheckoutUnreachable.
  ///
  /// In fr, this message translates to:
  /// **'Checkout Mobile Money inaccessible.'**
  String get marketCheckoutUnreachable;

  /// No description provided for @marketBoostDone.
  ///
  /// In fr, this message translates to:
  /// **'Paiement effectué : annonce sponsorisée.'**
  String get marketBoostDone;

  /// No description provided for @marketBoostPending.
  ///
  /// In fr, this message translates to:
  /// **'Paiement du boost en attente.'**
  String get marketBoostPending;

  /// No description provided for @marketBoostFailed.
  ///
  /// In fr, this message translates to:
  /// **'Boost impossible pour le moment.'**
  String get marketBoostFailed;

  /// No description provided for @marketTitle.
  ///
  /// In fr, this message translates to:
  /// **'Assimé'**
  String get marketTitle;

  /// No description provided for @marketBecomeSeller.
  ///
  /// In fr, this message translates to:
  /// **'Devenir vendeur vérifié'**
  String get marketBecomeSeller;

  /// No description provided for @marketAddProduct.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un produit'**
  String get marketAddProduct;

  /// No description provided for @marketAroundYou.
  ///
  /// In fr, this message translates to:
  /// **'Près de chez toi'**
  String get marketAroundYou;

  /// No description provided for @marketMyGps.
  ///
  /// In fr, this message translates to:
  /// **'Ma position GPS'**
  String get marketMyGps;

  /// No description provided for @marketPickArea.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une zone'**
  String get marketPickArea;

  /// No description provided for @marketNearYou.
  ///
  /// In fr, this message translates to:
  /// **'Près de chez toi'**
  String get marketNearYou;

  /// No description provided for @marketUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Marketplace indisponible.'**
  String get marketUnavailable;

  /// No description provided for @marketNoProduct.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit publié.'**
  String get marketNoProduct;

  /// No description provided for @marketNoMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit ne correspond à cette recherche.'**
  String get marketNoMatch;

  /// No description provided for @marketAllShown.
  ///
  /// In fr, this message translates to:
  /// **'Tous les produits sont affichés'**
  String get marketAllShown;

  /// No description provided for @marketMyCatalogue.
  ///
  /// In fr, this message translates to:
  /// **'Mon catalogue'**
  String get marketMyCatalogue;

  /// No description provided for @marketSwipeCatalogue.
  ///
  /// In fr, this message translates to:
  /// **'Glisse pour voir toutes tes annonces'**
  String get marketSwipeCatalogue;

  /// No description provided for @marketCatalogueEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Tu n\'as pas encore d\'annonce'**
  String get marketCatalogueEmpty;

  /// No description provided for @marketCatalogueEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Publie ta première annonce pour commencer à vendre !'**
  String get marketCatalogueEmptyBody;

  /// No description provided for @marketBoosted.
  ///
  /// In fr, this message translates to:
  /// **'Sponsorisé'**
  String get marketBoosted;

  /// No description provided for @vitrineSeeProduct.
  ///
  /// In fr, this message translates to:
  /// **'Voir l\'article'**
  String get vitrineSeeProduct;

  /// No description provided for @vitrineHint.
  ///
  /// In fr, this message translates to:
  /// **'Touche l\'article pour l\'ouvrir'**
  String get vitrineHint;

  /// No description provided for @vitrineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vitrine du Marché'**
  String get vitrineTitle;

  /// No description provided for @versesMorning.
  ///
  /// In fr, this message translates to:
  /// **'Verset du matin'**
  String get versesMorning;

  /// No description provided for @versesEvening.
  ///
  /// In fr, this message translates to:
  /// **'Verset du soir'**
  String get versesEvening;

  /// No description provided for @versesChannel.
  ///
  /// In fr, this message translates to:
  /// **'Versets du jour'**
  String get versesChannel;

  /// No description provided for @versesChannelDesc.
  ///
  /// In fr, this message translates to:
  /// **'Les versets de 6 h et de 18 h'**
  String get versesChannelDesc;

  /// No description provided for @versesSchedule.
  ///
  /// In fr, this message translates to:
  /// **'Chaque jour à 6 h et à 18 h'**
  String get versesSchedule;

  /// No description provided for @versesThisMorning.
  ///
  /// In fr, this message translates to:
  /// **'Ce matin'**
  String get versesThisMorning;

  /// No description provided for @versesThisEvening.
  ///
  /// In fr, this message translates to:
  /// **'Ce soir'**
  String get versesThisEvening;

  /// No description provided for @versesBibleTitle.
  ///
  /// In fr, this message translates to:
  /// **'Versets bibliques'**
  String get versesBibleTitle;

  /// No description provided for @versesQuranTitle.
  ///
  /// In fr, this message translates to:
  /// **'Versets coraniques'**
  String get versesQuranTitle;

  /// No description provided for @versesShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get versesShare;

  /// No description provided for @versesOfflineHint.
  ///
  /// In fr, this message translates to:
  /// **'Les versets arrivent même sans connexion : ils sont déjà sur ton téléphone.'**
  String get versesOfflineHint;

  /// No description provided for @marketBoosted48h.
  ///
  /// In fr, this message translates to:
  /// **'Sponsorisé'**
  String get marketBoosted48h;

  /// No description provided for @marketBoost.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en avant'**
  String get marketBoost;

  /// No description provided for @marketRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get marketRemove;

  /// No description provided for @marketGpsSaved.
  ///
  /// In fr, this message translates to:
  /// **'Position GPS enregistrée.'**
  String get marketGpsSaved;

  /// No description provided for @marketNameAndPrice.
  ///
  /// In fr, this message translates to:
  /// **'Un nom et un prix sont nécessaires.'**
  String get marketNameAndPrice;

  /// No description provided for @marketEditProduct.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le produit'**
  String get marketEditProduct;

  /// No description provided for @marketMainPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo principale'**
  String get marketMainPhoto;

  /// No description provided for @marketOtherPhotos.
  ///
  /// In fr, this message translates to:
  /// **'Autres photos'**
  String get marketOtherPhotos;

  /// No description provided for @marketDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get marketDescription;

  /// No description provided for @marketCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Devise'**
  String get marketCurrency;

  /// No description provided for @marketCategory.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get marketCategory;

  /// No description provided for @marketPickCategory.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une catégorie'**
  String get marketPickCategory;

  /// No description provided for @marketSpecifyCategory.
  ///
  /// In fr, this message translates to:
  /// **'Préciser la catégorie'**
  String get marketSpecifyCategory;

  /// No description provided for @marketGpsCoords.
  ///
  /// In fr, this message translates to:
  /// **'Coordonnées GPS : {lat}, {lon}'**
  String marketGpsCoords(String lat, String lon);

  /// No description provided for @marketUploadingPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Envoi de la photo…'**
  String get marketUploadingPhoto;

  /// No description provided for @marketAddPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo'**
  String get marketAddPhoto;

  /// No description provided for @groupEditName.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le nom'**
  String get groupEditName;

  /// No description provided for @groupAddPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo'**
  String get groupAddPhoto;

  /// No description provided for @groupChangePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Changer la photo'**
  String get groupChangePhoto;

  /// No description provided for @groupRemovePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la photo'**
  String get groupRemovePhoto;

  /// No description provided for @groupNoLink.
  ///
  /// In fr, this message translates to:
  /// **'Aucun lien actif'**
  String get groupNoLink;

  /// No description provided for @groupLinkActive.
  ///
  /// In fr, this message translates to:
  /// **'Un lien est actif'**
  String get groupLinkActive;

  /// No description provided for @groupCreator.
  ///
  /// In fr, this message translates to:
  /// **'Créateur'**
  String get groupCreator;

  /// No description provided for @groupAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Administrateur'**
  String get groupAdmin;

  /// No description provided for @groupAddMembers.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter des participants'**
  String get groupAddMembers;

  /// No description provided for @groupLeave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter le groupe'**
  String get groupLeave;

  /// No description provided for @groupName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du groupe'**
  String get groupName;

  /// No description provided for @groupCopyLink.
  ///
  /// In fr, this message translates to:
  /// **'Copier le lien'**
  String get groupCopyLink;

  /// No description provided for @groupRegenLink.
  ///
  /// In fr, this message translates to:
  /// **'Régénérer le lien'**
  String get groupRegenLink;

  /// No description provided for @groupDisableLink.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver le lien'**
  String get groupDisableLink;

  /// No description provided for @groupLinkCopied.
  ///
  /// In fr, this message translates to:
  /// **'Lien copié.'**
  String get groupLinkCopied;

  /// No description provided for @groupLinkDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Lien désactivé.'**
  String get groupLinkDisabled;

  /// No description provided for @groupAllContactsIn.
  ///
  /// In fr, this message translates to:
  /// **'Tous tes contacts Pokou sont déjà dans ce groupe.'**
  String get groupAllContactsIn;

  /// No description provided for @groupAddToGroup.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter au groupe'**
  String get groupAddToGroup;

  /// No description provided for @groupMembersAdded.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Participant ajouté.} other{{count} participants ajoutés.}}'**
  String groupMembersAdded(int count);

  /// No description provided for @groupLeaveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter le groupe ?'**
  String get groupLeaveTitle;

  /// No description provided for @groupLeaveBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne recevras plus les messages de « {name} ». Tes messages restent chez les autres membres, et les administrateurs sont prévenus.'**
  String groupLeaveBody(String name);

  /// No description provided for @groupLeaveAction.
  ///
  /// In fr, this message translates to:
  /// **'Quitter'**
  String get groupLeaveAction;

  /// No description provided for @groupNoMessage.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message. Lance la discussion.'**
  String get groupNoMessage;

  /// No description provided for @groupNotEncryptedNotice.
  ///
  /// In fr, this message translates to:
  /// **'Chiffré de bout en bout : seuls les membres peuvent lire ces messages.'**
  String get groupNotEncryptedNotice;

  /// No description provided for @botLabel.
  ///
  /// In fr, this message translates to:
  /// **'Bot'**
  String get botLabel;

  /// No description provided for @botConversationNotice.
  ///
  /// In fr, this message translates to:
  /// **'Tu écris au bot d\'une entreprise. Ces messages ne sont pas chiffrés de bout en bout : l\'entreprise lit ce que tu lui envoies.'**
  String get botConversationNotice;

  /// No description provided for @groupAdminsOnly.
  ///
  /// In fr, this message translates to:
  /// **'Réservé aux administrateurs'**
  String get groupAdminsOnly;

  /// No description provided for @groupCallOngoing.
  ///
  /// In fr, this message translates to:
  /// **'Appel en cours'**
  String get groupCallOngoing;

  /// No description provided for @communityEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la communauté'**
  String get communityEdit;

  /// No description provided for @commonName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get commonName;

  /// No description provided for @communityEditFailed.
  ///
  /// In fr, this message translates to:
  /// **'Modification impossible.'**
  String get communityEditFailed;

  /// No description provided for @communityAddGroup.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un groupe'**
  String get communityAddGroup;

  /// No description provided for @communityNewGroup.
  ///
  /// In fr, this message translates to:
  /// **'Créer un nouveau groupe'**
  String get communityNewGroup;

  /// No description provided for @communityAttachGroup.
  ///
  /// In fr, this message translates to:
  /// **'Rattacher un groupe existant'**
  String get communityAttachGroup;

  /// No description provided for @communityDetachTitle.
  ///
  /// In fr, this message translates to:
  /// **'Détacher « {name} » ?'**
  String communityDetachTitle(String name);

  /// No description provided for @communityDetachBody.
  ///
  /// In fr, this message translates to:
  /// **'Le groupe quitte la communauté mais continue d\'exister : sa conversation et ses participants ne changent pas.'**
  String get communityDetachBody;

  /// No description provided for @communityDetach.
  ///
  /// In fr, this message translates to:
  /// **'Détacher'**
  String get communityDetach;

  /// No description provided for @communityDetachFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de détacher ce groupe.'**
  String get communityDetachFailed;

  /// No description provided for @communityLinkNote.
  ///
  /// In fr, this message translates to:
  /// **'Qui a ce lien rejoint la communauté et son groupe Annonces — pas les autres groupes, qui restent à rejoindre un par un.'**
  String get communityLinkNote;

  /// No description provided for @communityActionFailed.
  ///
  /// In fr, this message translates to:
  /// **'Action impossible.'**
  String get communityActionFailed;

  /// No description provided for @communityLeaveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter la communauté ?'**
  String get communityLeaveTitle;

  /// No description provided for @communityLeaveBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne recevras plus ses annonces. Les groupes que tu as rejoints restent les tiens.'**
  String get communityLeaveBody;

  /// No description provided for @communityLeave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter la communauté'**
  String get communityLeave;

  /// No description provided for @communityLeaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de quitter la communauté.'**
  String get communityLeaveFailed;

  /// No description provided for @communityOne.
  ///
  /// In fr, this message translates to:
  /// **'Communauté'**
  String get communityOne;

  /// No description provided for @communityUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Communauté indisponible — vérifie ta connexion.'**
  String get communityUnavailable;

  /// No description provided for @communityGroups.
  ///
  /// In fr, this message translates to:
  /// **'GROUPES'**
  String get communityGroups;

  /// No description provided for @communityAnnouncements.
  ///
  /// In fr, this message translates to:
  /// **'Annonces · réservé aux administrateurs'**
  String get communityAnnouncements;

  /// No description provided for @communityOnlyAdminGroups.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les groupes que tu administres peuvent rejoindre une communauté.'**
  String get communityOnlyAdminGroups;

  /// No description provided for @channelPostsUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Publications indisponibles.'**
  String get channelPostsUnavailable;

  /// No description provided for @channelReactionFailed.
  ///
  /// In fr, this message translates to:
  /// **'Réaction non enregistrée.'**
  String get channelReactionFailed;

  /// No description provided for @channelPostFailed.
  ///
  /// In fr, this message translates to:
  /// **'Publication impossible.'**
  String get channelPostFailed;

  /// No description provided for @channelEditPost.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la publication'**
  String get channelEditPost;

  /// No description provided for @channelEditTooOld.
  ///
  /// In fr, this message translates to:
  /// **'Modification impossible — publication trop ancienne.'**
  String get channelEditTooOld;

  /// No description provided for @channelDeletePost.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la publication ?'**
  String get channelDeletePost;

  /// No description provided for @channelDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'Elle disparaîtra pour tous les abonnés.'**
  String get channelDeleteBody;

  /// No description provided for @channelDeleteFailed.
  ///
  /// In fr, this message translates to:
  /// **'Suppression impossible.'**
  String get channelDeleteFailed;

  /// No description provided for @channelLinkCopied.
  ///
  /// In fr, this message translates to:
  /// **'Lien de la chaîne copié.'**
  String get channelLinkCopied;

  /// No description provided for @channelLinkUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Lien indisponible.'**
  String get channelLinkUnavailable;

  /// No description provided for @channelEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la chaîne'**
  String get channelEdit;

  /// No description provided for @channelPublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get channelPublish;

  /// No description provided for @channelFollowers.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 abonné} other{{count} abonnés}}'**
  String channelFollowers(int count);

  /// No description provided for @channelFollowing.
  ///
  /// In fr, this message translates to:
  /// **'Abonné'**
  String get channelFollowing;

  /// No description provided for @channelEdited.
  ///
  /// In fr, this message translates to:
  /// **'· modifié'**
  String get channelEdited;

  /// No description provided for @channelImageFailed.
  ///
  /// In fr, this message translates to:
  /// **'Image non envoyée.'**
  String get channelImageFailed;

  /// No description provided for @channelNewPost.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle publication'**
  String get channelNewPost;

  /// No description provided for @channelPostHint.
  ///
  /// In fr, this message translates to:
  /// **'Ton annonce…'**
  String get channelPostHint;

  /// No description provided for @pollAnswerN.
  ///
  /// In fr, this message translates to:
  /// **'Réponse {index}'**
  String pollAnswerN(int index);

  /// No description provided for @pollAddAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une réponse'**
  String get pollAddAnswer;

  /// No description provided for @pollMultiple.
  ///
  /// In fr, this message translates to:
  /// **'Plusieurs réponses possibles'**
  String get pollMultiple;

  /// No description provided for @pollAddImage.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une image'**
  String get pollAddImage;

  /// No description provided for @pollRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le sondage'**
  String get pollRemove;

  /// No description provided for @pollOne.
  ///
  /// In fr, this message translates to:
  /// **'Sondage'**
  String get pollOne;

  /// No description provided for @pollQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Ta question'**
  String get pollQuestion;

  /// No description provided for @commonSending.
  ///
  /// In fr, this message translates to:
  /// **'Envoi…'**
  String get commonSending;

  /// No description provided for @channelPosts.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 publication} other{{count} publications}}'**
  String channelPosts(int count);

  /// No description provided for @lockChooseCode.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un code'**
  String get lockChooseCode;

  /// No description provided for @lockCodeRule.
  ///
  /// In fr, this message translates to:
  /// **'4 à 8 chiffres. Le code ne quitte jamais ce téléphone et ne peut pas être retrouvé — en cas d\'oubli, le verrou se lève en vérifiant ton numéro de téléphone.'**
  String get lockCodeRule;

  /// No description provided for @lockCode.
  ///
  /// In fr, this message translates to:
  /// **'Code'**
  String get lockCode;

  /// No description provided for @lockConfirmCode.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le code'**
  String get lockConfirmCode;

  /// No description provided for @lockTooShort.
  ///
  /// In fr, this message translates to:
  /// **'Le code doit faire au moins 4 chiffres.'**
  String get lockTooShort;

  /// No description provided for @lockMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les deux codes ne correspondent pas.'**
  String get lockMismatch;

  /// No description provided for @lockCurrentCode.
  ///
  /// In fr, this message translates to:
  /// **'Code actuel'**
  String get lockCurrentCode;

  /// No description provided for @lockValidate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get lockValidate;

  /// No description provided for @lockEnabledToast.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillage activé.'**
  String get lockEnabledToast;

  /// No description provided for @lockSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'enregistrer le code.'**
  String get lockSaveFailed;

  /// No description provided for @lockEnterCurrent.
  ///
  /// In fr, this message translates to:
  /// **'Saisir le code actuel'**
  String get lockEnterCurrent;

  /// No description provided for @lockWrongCode.
  ///
  /// In fr, this message translates to:
  /// **'Code incorrect.'**
  String get lockWrongCode;

  /// No description provided for @lockCodeChanged.
  ///
  /// In fr, this message translates to:
  /// **'Code modifié.'**
  String get lockCodeChanged;

  /// No description provided for @lockEnterToDisable.
  ///
  /// In fr, this message translates to:
  /// **'Saisir le code pour désactiver'**
  String get lockEnterToDisable;

  /// No description provided for @lockDisabledToast.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillage désactivé.'**
  String get lockDisabledToast;

  /// No description provided for @lockTitle.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillage de l\'application'**
  String get lockTitle;

  /// No description provided for @lockByCode.
  ///
  /// In fr, this message translates to:
  /// **'Verrouiller par code'**
  String get lockByCode;

  /// No description provided for @lockOn.
  ///
  /// In fr, this message translates to:
  /// **'Activé'**
  String get lockOn;

  /// No description provided for @lockOff.
  ///
  /// In fr, this message translates to:
  /// **'Désactivé'**
  String get lockOff;

  /// No description provided for @lockChangeCode.
  ///
  /// In fr, this message translates to:
  /// **'Changer le code'**
  String get lockChangeCode;

  /// No description provided for @lockFootnoteKeystore.
  ///
  /// In fr, this message translates to:
  /// **'Pokou demande le code à chaque retour au premier plan. Le code est gardé dans le coffre sécurisé du système (Keystore), pas envoyé au serveur : il protège l\'écran, pas les données de l\'appareil lui-même.'**
  String get lockFootnoteKeystore;

  /// No description provided for @lockFootnoteBiometrics.
  ///
  /// In fr, this message translates to:
  /// **'L\'empreinte digitale n\'est pas encore proposée — elle demande un changement de configuration Android (FlutterFragmentActivity et la permission USE_BIOMETRIC).'**
  String get lockFootnoteBiometrics;

  /// No description provided for @lockScreenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pokou est verrouillé'**
  String get lockScreenTitle;

  /// No description provided for @lockEnterToContinue.
  ///
  /// In fr, this message translates to:
  /// **'Saisis ton code pour continuer.'**
  String get lockEnterToContinue;

  /// No description provided for @lockUnlock.
  ///
  /// In fr, this message translates to:
  /// **'Déverrouiller'**
  String get lockUnlock;

  /// No description provided for @lockForgotQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Code oublié ?'**
  String get lockForgotQuestion;

  /// No description provided for @lockSendFailed.
  ///
  /// In fr, this message translates to:
  /// **'Envoi impossible — vérifie ta connexion.'**
  String get lockSendFailed;

  /// No description provided for @lockRemovedToast.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillage retiré. Tu peux choisir un nouveau code dans Profil.'**
  String get lockRemovedToast;

  /// No description provided for @lockVerifyFailed.
  ///
  /// In fr, this message translates to:
  /// **'Vérification impossible — vérifie ta connexion.'**
  String get lockVerifyFailed;

  /// No description provided for @lockLogoutQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter ?'**
  String get lockLogoutQuestion;

  /// No description provided for @lockLogoutBody.
  ///
  /// In fr, this message translates to:
  /// **'À utiliser si tu n\'as plus accès à ce numéro. Tes discussions restent sur le serveur, mais il faudra un numéro joignable pour te reconnecter.'**
  String get lockLogoutBody;

  /// No description provided for @lockLogout.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get lockLogout;

  /// No description provided for @lockForgotTitle.
  ///
  /// In fr, this message translates to:
  /// **'Code oublié'**
  String get lockForgotTitle;

  /// No description provided for @lockNoPhoneOnDevice.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de retrouver ton numéro sur ce téléphone.'**
  String get lockNoPhoneOnDevice;

  /// No description provided for @lockEnterSentCode.
  ///
  /// In fr, this message translates to:
  /// **'Saisis le code envoyé au {phone} par SMS et WhatsApp.'**
  String lockEnterSentCode(String phone);

  /// No description provided for @lockForgotExplain.
  ///
  /// In fr, this message translates to:
  /// **'Le code de verrouillage n\'est stocké que sur ce téléphone et ne peut pas être retrouvé. Pour lever le verrou, vérifie ton numéro {phone}.'**
  String lockForgotExplain(String phone);

  /// No description provided for @lockLift.
  ///
  /// In fr, this message translates to:
  /// **'Lever le verrouillage'**
  String get lockLift;

  /// No description provided for @lockSendCode.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer un code'**
  String get lockSendCode;

  /// No description provided for @lockResendCode.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code'**
  String get lockResendCode;

  /// No description provided for @lockNoAccessToNumber.
  ///
  /// In fr, this message translates to:
  /// **'Je n\'ai plus accès à ce numéro'**
  String get lockNoAccessToNumber;

  /// No description provided for @notifInApp.
  ///
  /// In fr, this message translates to:
  /// **'Dans l\'application'**
  String get notifInApp;

  /// No description provided for @notifMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get notifMessages;

  /// No description provided for @notifMessagesSub.
  ///
  /// In fr, this message translates to:
  /// **'Conversations individuelles'**
  String get notifMessagesSub;

  /// No description provided for @notifMessagesSemantic.
  ///
  /// In fr, this message translates to:
  /// **'Notifications de messages'**
  String get notifMessagesSemantic;

  /// No description provided for @notifGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get notifGroups;

  /// No description provided for @notifGroupsSub.
  ///
  /// In fr, this message translates to:
  /// **'Conversations de groupe'**
  String get notifGroupsSub;

  /// No description provided for @notifGroupsSemantic.
  ///
  /// In fr, this message translates to:
  /// **'Notifications de groupes'**
  String get notifGroupsSemantic;

  /// No description provided for @notifCallsSub.
  ///
  /// In fr, this message translates to:
  /// **'Appels audio et vidéo entrants'**
  String get notifCallsSub;

  /// No description provided for @notifCallsSemantic.
  ///
  /// In fr, this message translates to:
  /// **'Notifications d\'appels'**
  String get notifCallsSemantic;

  /// No description provided for @notifSound.
  ///
  /// In fr, this message translates to:
  /// **'Son et vibration'**
  String get notifSound;

  /// No description provided for @notifSoundSemantic.
  ///
  /// In fr, this message translates to:
  /// **'Son des notifications'**
  String get notifSoundSemantic;

  /// No description provided for @notifCallsFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Couper les appels ici ne supprime que la bannière affichée quand Pokou est ouvert : un appel entrant continue de sonner en plein écran, sinon tu manquerais des appels sans le savoir.'**
  String get notifCallsFootnote;

  /// No description provided for @notifSystem.
  ///
  /// In fr, this message translates to:
  /// **'Système'**
  String get notifSystem;

  /// No description provided for @notifWebEnable.
  ///
  /// In fr, this message translates to:
  /// **'Activer les notifications Web'**
  String get notifWebEnable;

  /// No description provided for @notifWebEnableSub.
  ///
  /// In fr, this message translates to:
  /// **'Autoriser ce navigateur à recevoir les notifications Pokou.'**
  String get notifWebEnableSub;

  /// No description provided for @notifWebEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Notifications du navigateur activées.'**
  String get notifWebEnabled;

  /// No description provided for @notifWebEnableFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'activer les notifications. Vérifie les réglages de ce site dans le navigateur.'**
  String get notifWebEnableFailed;

  /// No description provided for @notifAndroidSettings.
  ///
  /// In fr, this message translates to:
  /// **'Réglages Android'**
  String get notifAndroidSettings;

  /// No description provided for @notifAndroidSettingsSub.
  ///
  /// In fr, this message translates to:
  /// **'Autorisation, canaux, son par canal'**
  String get notifAndroidSettingsSub;

  /// No description provided for @notifSystemFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Quand Pokou est fermé, c\'est Android qui affiche les notifications reçues, sans passer par l\'application : seuls les réglages système ci-dessus peuvent les modifier.'**
  String get notifSystemFootnote;

  /// No description provided for @devicesRemoveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer cet appareil ?'**
  String get devicesRemoveTitle;

  /// No description provided for @devicesRemoveCurrentBody.
  ///
  /// In fr, this message translates to:
  /// **'Ce téléphone ne recevra plus de notifications tant que tu n\'ouvriras pas Pokou à nouveau.'**
  String get devicesRemoveCurrentBody;

  /// No description provided for @devicesRemoveOtherBody.
  ///
  /// In fr, this message translates to:
  /// **'Cet appareil ne recevra plus de notifications. Il reste connecté jusqu\'à sa prochaine déconnexion.'**
  String get devicesRemoveOtherBody;

  /// No description provided for @devicesRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get devicesRemove;

  /// No description provided for @devicesRemoveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de retirer cet appareil.'**
  String get devicesRemoveFailed;

  /// No description provided for @devicesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Appareils connectés'**
  String get devicesTitle;

  /// No description provided for @devicesUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Liste indisponible — vérifie ta connexion, puis tire pour rafraîchir.'**
  String get devicesUnavailable;

  /// No description provided for @devicesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun appareil enregistré pour les notifications. Elles s\'activent à la première ouverture de Pokou sur un appareil.'**
  String get devicesEmpty;

  /// No description provided for @devicesThisDevice.
  ///
  /// In fr, this message translates to:
  /// **' · cet appareil'**
  String get devicesThisDevice;

  /// No description provided for @devicesLastSeen.
  ///
  /// In fr, this message translates to:
  /// **'Actif le {date} · …{hint}'**
  String devicesLastSeen(String date, String hint);

  /// No description provided for @devicesFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Un appareil apparaît ici dès qu\'il s\'enregistre pour les notifications push. Le retirer coupe ses notifications ; cela ne ferme pas sa session, qui expire d\'elle-même.'**
  String get devicesFootnote;

  /// No description provided for @devicesBrowser.
  ///
  /// In fr, this message translates to:
  /// **'Navigateur'**
  String get devicesBrowser;

  /// No description provided for @devicesTodayAt.
  ///
  /// In fr, this message translates to:
  /// **'aujourd\'hui à {time}'**
  String devicesTodayAt(String time);

  /// No description provided for @storageNoCachedMedia.
  ///
  /// In fr, this message translates to:
  /// **'Aucun média en cache.'**
  String get storageNoCachedMedia;

  /// No description provided for @storageFilesCleared.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 fichier supprimé du cache.} other{{count} fichiers supprimés du cache.}}'**
  String storageFilesCleared(int count);

  /// No description provided for @storageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Stockage et données'**
  String get storageTitle;

  /// No description provided for @storageCachedMedia.
  ///
  /// In fr, this message translates to:
  /// **'Médias en cache'**
  String get storageCachedMedia;

  /// No description provided for @storageMediaLabel.
  ///
  /// In fr, this message translates to:
  /// **'Photos, vidéos et notes vocales'**
  String get storageMediaLabel;

  /// No description provided for @storageComputing.
  ///
  /// In fr, this message translates to:
  /// **'Calcul en cours…'**
  String get storageComputing;

  /// No description provided for @storageNoFile.
  ///
  /// In fr, this message translates to:
  /// **'Aucun fichier'**
  String get storageNoFile;

  /// No description provided for @storageFileCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 fichier} other{{count} fichiers}} · {size}'**
  String storageFileCount(int count, String size);

  /// No description provided for @storageClearCache.
  ///
  /// In fr, this message translates to:
  /// **'Vider le cache'**
  String get storageClearCache;

  /// No description provided for @storageClearFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Les fichiers vidés sont retéléchargés à la demande quand tu rouvres la discussion : rien n\'est perdu, seulement libéré.'**
  String get storageClearFootnote;

  /// No description provided for @storageMobileData.
  ///
  /// In fr, this message translates to:
  /// **'En données mobiles'**
  String get storageMobileData;

  /// No description provided for @storageDataSaver.
  ///
  /// In fr, this message translates to:
  /// **'Économie de données'**
  String get storageDataSaver;

  /// No description provided for @storageDataSaverSub.
  ///
  /// In fr, this message translates to:
  /// **'Ne pas télécharger les médias automatiquement'**
  String get storageDataSaverSub;

  /// No description provided for @storageDataSaverFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Activée, les photos et vidéos reçues attendent que tu les touches pour se télécharger, et les photos que tu envoies sont compressées davantage.'**
  String get storageDataSaverFootnote;

  /// No description provided for @profileAvatarFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de mettre à jour la photo de profil.'**
  String get profileAvatarFailed;

  /// No description provided for @profileChooseMonitor.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un moniteur'**
  String get profileChooseMonitor;

  /// No description provided for @profileBabaMessaging.
  ///
  /// In fr, this message translates to:
  /// **'Messagerie Baba'**
  String get profileBabaMessaging;

  /// No description provided for @profileMonitorAlerts.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Alertes de 1 moniteur} other{Alertes de {count} moniteurs}}'**
  String profileMonitorAlerts(int count);

  /// No description provided for @profileBabaAssistant.
  ///
  /// In fr, this message translates to:
  /// **'Assistant Baba'**
  String get profileBabaAssistant;

  /// No description provided for @profileShieldModeBody.
  ///
  /// In fr, this message translates to:
  /// **'Met en attente les appels et met en veilleuse les discussions non prioritaires pendant que tu es concentré. Tes contacts étiquetés Business, Client, Fournisseur ou Boss passent toujours.'**
  String get profileShieldModeBody;

  /// No description provided for @contactConnectFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion impossible.'**
  String get contactConnectFailed;

  /// No description provided for @contactCallFailed.
  ///
  /// In fr, this message translates to:
  /// **'Appel impossible pour l\'instant.'**
  String get contactCallFailed;

  /// No description provided for @contactBlockTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer {name} ?'**
  String contactBlockTitle(String name);

  /// No description provided for @contactBlockBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne ne pourra plus t\'écrire ni t\'appeler. Elle n\'en sera pas informée.'**
  String get contactBlockBody;

  /// No description provided for @contactActionFailed.
  ///
  /// In fr, this message translates to:
  /// **'Action impossible pour le moment.'**
  String get contactActionFailed;

  /// No description provided for @contactSavedToast.
  ///
  /// In fr, this message translates to:
  /// **'Contact enregistré'**
  String get contactSavedToast;

  /// No description provided for @contactCall.
  ///
  /// In fr, this message translates to:
  /// **'Appel'**
  String get contactCall;

  /// No description provided for @contactSharedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Éléments échangés'**
  String get contactSharedTitle;

  /// No description provided for @contactSharedMedia.
  ///
  /// In fr, this message translates to:
  /// **'Médias'**
  String get contactSharedMedia;

  /// No description provided for @contactSharedDocuments.
  ///
  /// In fr, this message translates to:
  /// **'Documents'**
  String get contactSharedDocuments;

  /// No description provided for @contactSharedLinks.
  ///
  /// In fr, this message translates to:
  /// **'Liens'**
  String get contactSharedLinks;

  /// No description provided for @contactNoMedia.
  ///
  /// In fr, this message translates to:
  /// **'Aucune photo ni vidéo échangée.'**
  String get contactNoMedia;

  /// No description provided for @contactNoDocuments.
  ///
  /// In fr, this message translates to:
  /// **'Aucun document échangé.'**
  String get contactNoDocuments;

  /// No description provided for @contactNoLinks.
  ///
  /// In fr, this message translates to:
  /// **'Aucun lien échangé.'**
  String get contactNoLinks;

  /// No description provided for @contactCommonGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes en commun ({count})'**
  String contactCommonGroups(int count);

  /// No description provided for @contactCatalog.
  ///
  /// In fr, this message translates to:
  /// **'Catalogue ({count})'**
  String contactCatalog(int count);

  /// No description provided for @contactUnblockName.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer {name}'**
  String contactUnblockName(String name);

  /// No description provided for @contactBlockName.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer {name}'**
  String contactBlockName(String name);

  /// No description provided for @contactUnblockHint.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne peut à nouveau t\'écrire et t\'appeler.'**
  String get contactUnblockHint;

  /// No description provided for @contactBlockHint.
  ///
  /// In fr, this message translates to:
  /// **'Elle ne pourra plus t\'écrire ni t\'appeler, sans en être informée.'**
  String get contactBlockHint;

  /// No description provided for @adNeedTitleBody.
  ///
  /// In fr, this message translates to:
  /// **'Donne un titre et un message à ta publicité.'**
  String get adNeedTitleBody;

  /// No description provided for @adSendFailed.
  ///
  /// In fr, this message translates to:
  /// **'La demande n\'a pas pu être envoyée.'**
  String get adSendFailed;

  /// No description provided for @adCreateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer une publicité'**
  String get adCreateTitle;

  /// No description provided for @adWhoSeesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Qui la verra'**
  String get adWhoSeesTitle;

  /// No description provided for @adWhoSeesBody.
  ///
  /// In fr, this message translates to:
  /// **'Tous les utilisateurs de Pokou dans Assimé, ou entre deux statuts — à toi de choisir.'**
  String get adWhoSeesBody;

  /// No description provided for @adReviewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Une relecture avant diffusion'**
  String get adReviewTitle;

  /// No description provided for @adReviewBody.
  ///
  /// In fr, this message translates to:
  /// **'Notre équipe lit chaque campagne avant qu\'elle ne parte. Compte quelques heures.'**
  String get adReviewBody;

  /// No description provided for @adCountdownTitle.
  ///
  /// In fr, this message translates to:
  /// **'Le décompte part de la validation'**
  String get adCountdownTitle;

  /// No description provided for @adCountdownBody.
  ///
  /// In fr, this message translates to:
  /// **'Tes jours de diffusion commencent une fois la campagne acceptée, pas au paiement.'**
  String get adCountdownBody;

  /// No description provided for @adRefundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refusée ? Tu es remboursé'**
  String get adRefundTitle;

  /// No description provided for @adRefundBody.
  ///
  /// In fr, this message translates to:
  /// **'Si la campagne ne peut pas être diffusée, contacte-nous : la somme t\'est rendue.'**
  String get adRefundBody;

  /// No description provided for @adTitleHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex : Ciment CIMTOGO en promotion'**
  String get adTitleHint;

  /// No description provided for @adBodyHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tu proposes, et comment te joindre.'**
  String get adBodyHint;

  /// No description provided for @adMediaLabel.
  ///
  /// In fr, this message translates to:
  /// **'Photo ou vidéo (facultatif)'**
  String get adMediaLabel;

  /// No description provided for @adMediaHint.
  ///
  /// In fr, this message translates to:
  /// **'Une vidéo de 30 secondes au maximum. Sans image, seul le texte est diffusé.'**
  String get adMediaHint;

  /// No description provided for @adVideo30s.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo 30 s'**
  String get adVideo30s;

  /// No description provided for @adPlacement.
  ///
  /// In fr, this message translates to:
  /// **'Emplacement'**
  String get adPlacement;

  /// No description provided for @adPlacementMarket.
  ///
  /// In fr, this message translates to:
  /// **'Onglet Marché'**
  String get adPlacementMarket;

  /// No description provided for @adPlacementStatus.
  ///
  /// In fr, this message translates to:
  /// **'Entre les statuts'**
  String get adPlacementStatus;

  /// No description provided for @adDuration.
  ///
  /// In fr, this message translates to:
  /// **'Durée'**
  String get adDuration;

  /// No description provided for @adOneWeek.
  ///
  /// In fr, this message translates to:
  /// **'1 semaine'**
  String get adOneWeek;

  /// No description provided for @adTwoWeeks.
  ///
  /// In fr, this message translates to:
  /// **'2 semaines'**
  String get adTwoWeeks;

  /// No description provided for @adOneMonth.
  ///
  /// In fr, this message translates to:
  /// **'1 mois'**
  String get adOneMonth;

  /// No description provided for @adPayCaption.
  ///
  /// In fr, this message translates to:
  /// **'Paiement Mobile Money'**
  String get adPayCaption;

  /// No description provided for @adPayAction.
  ///
  /// In fr, this message translates to:
  /// **'Payer et envoyer'**
  String get adPayAction;

  /// No description provided for @productInterestedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour, je suis intéressé par ton annonce « {name} » à {price} {currency}. Est-elle toujours disponible ?'**
  String productInterestedMessage(String name, String price, String currency);

  /// No description provided for @productWriteFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'écrire au vendeur pour l\'instant.'**
  String get productWriteFailed;

  /// No description provided for @productCallFirstWrite.
  ///
  /// In fr, this message translates to:
  /// **'Appel impossible — écris-lui d\'abord.'**
  String get productCallFirstWrite;

  /// No description provided for @productRateSeller.
  ///
  /// In fr, this message translates to:
  /// **'Noter ce vendeur'**
  String get productRateSeller;

  /// No description provided for @productEditReview.
  ///
  /// In fr, this message translates to:
  /// **'Modifier mon avis'**
  String get productEditReview;

  /// No description provided for @productReviewScope.
  ///
  /// In fr, this message translates to:
  /// **'L\'avis porte sur le VENDEUR, pas sur un produit : c\'est la confiance dans la personne qui compte, et elle reste même si l\'article quitte le catalogue.'**
  String get productReviewScope;

  /// No description provided for @productReviewHint.
  ///
  /// In fr, this message translates to:
  /// **'Ton commentaire (facultatif)'**
  String get productReviewHint;

  /// No description provided for @productDeleteReview.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon avis'**
  String get productDeleteReview;

  /// No description provided for @productReviewFailed.
  ///
  /// In fr, this message translates to:
  /// **'Avis non enregistré.'**
  String get productReviewFailed;

  /// No description provided for @productTitle.
  ///
  /// In fr, this message translates to:
  /// **'Produit'**
  String get productTitle;

  /// No description provided for @productOpening.
  ///
  /// In fr, this message translates to:
  /// **'Ouverture…'**
  String get productOpening;

  /// No description provided for @productDiscuss.
  ///
  /// In fr, this message translates to:
  /// **'Discuter'**
  String get productDiscuss;

  /// No description provided for @productCallAction.
  ///
  /// In fr, this message translates to:
  /// **'Appeler'**
  String get productCallAction;

  /// No description provided for @productReviews.
  ///
  /// In fr, this message translates to:
  /// **'Avis'**
  String get productReviews;

  /// No description provided for @productNoReviewYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore d\'avis'**
  String get productNoReviewYet;

  /// No description provided for @productRatingSummary.
  ///
  /// In fr, this message translates to:
  /// **'{rating} ★ · {reviews, plural, =1{1 avis} other{{reviews} avis}}'**
  String productRatingSummary(String rating, int reviews);

  /// No description provided for @productCountSuffix.
  ///
  /// In fr, this message translates to:
  /// **' · {count, plural, =1{1 produit} other{{count} produits}}'**
  String productCountSuffix(int count);

  /// No description provided for @productCertified.
  ///
  /// In fr, this message translates to:
  /// **'Compte vérifié par l\'équipe Pokou.'**
  String get productCertified;

  /// No description provided for @productReviewMine.
  ///
  /// In fr, this message translates to:
  /// **'Toi'**
  String get productReviewMine;

  /// No description provided for @verifNeedDocument.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute une photo de ta pièce d\'identité.'**
  String get verifNeedDocument;

  /// No description provided for @verifTitle.
  ///
  /// In fr, this message translates to:
  /// **'Devenir vendeur vérifié'**
  String get verifTitle;

  /// No description provided for @verifBadgeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Un badge bleu sur tes annonces'**
  String get verifBadgeTitle;

  /// No description provided for @verifBadgeBody.
  ///
  /// In fr, this message translates to:
  /// **'Les acheteurs voient que ton identité a été vérifiée par notre équipe.'**
  String get verifBadgeBody;

  /// No description provided for @verifWhyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi ça change tout'**
  String get verifWhyTitle;

  /// No description provided for @verifWhyBody.
  ///
  /// In fr, this message translates to:
  /// **'Un acheteur envoie plus facilement de l\'argent Mobile Money à quelqu\'un dont l\'identité est confirmée qu\'à un inconnu.'**
  String get verifWhyBody;

  /// No description provided for @verifNeedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce qu\'il faut fournir'**
  String get verifNeedTitle;

  /// No description provided for @verifNeedBody.
  ///
  /// In fr, this message translates to:
  /// **'Une photo nette de ta carte d\'identité, passeport ou permis. Le nom doit être lisible.'**
  String get verifNeedBody;

  /// No description provided for @verifUseTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce que nous en faisons'**
  String get verifUseTitle;

  /// No description provided for @verifUseBody.
  ///
  /// In fr, this message translates to:
  /// **'Elle est lue par notre équipe pour la seule vérification, n\'apparaît jamais sur ton profil, et n\'est montrée à aucun acheteur.'**
  String get verifUseBody;

  /// No description provided for @verifOneYearTitle.
  ///
  /// In fr, this message translates to:
  /// **'Valable un an'**
  String get verifOneYearTitle;

  /// No description provided for @verifOneYearBody.
  ///
  /// In fr, this message translates to:
  /// **'Le badge dure douze mois. Compte quelques jours pour l\'examen du dossier.'**
  String get verifOneYearBody;

  /// No description provided for @verifDocumentLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ta pièce d\'identité'**
  String get verifDocumentLabel;

  /// No description provided for @verifPayCaption.
  ///
  /// In fr, this message translates to:
  /// **'Paiement Mobile Money · 1 an'**
  String get verifPayCaption;

  /// No description provided for @verifChoosePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une photo'**
  String get verifChoosePhoto;

  /// No description provided for @verifChange.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get verifChange;

  /// No description provided for @marketRemoveBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'annonce disparaît d\'Assimé. Tes discussions à son sujet restent lisibles, et les acheteurs qui l\'ont déjà reçue gardent leur historique.'**
  String get marketRemoveBody;

  /// No description provided for @marketRemoveFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'annonce n\'a pas pu être retirée.'**
  String get marketRemoveFailed;

  /// No description provided for @marketImageFailed.
  ///
  /// In fr, this message translates to:
  /// **'Image non envoyée — réessaie.'**
  String get marketImageFailed;

  /// No description provided for @marketMainPhotoHint.
  ///
  /// In fr, this message translates to:
  /// **'C\'est elle qui illustre le produit dans la liste.'**
  String get marketMainPhotoHint;

  /// No description provided for @marketName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get marketName;

  /// No description provided for @marketPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix'**
  String get marketPrice;

  /// No description provided for @marketNoReviewYet.
  ///
  /// In fr, this message translates to:
  /// **'pas encore d\'avis'**
  String get marketNoReviewYet;

  /// No description provided for @marketSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une annonce'**
  String get marketSearchHint;

  /// No description provided for @callLogEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun appel pour l\'instant.'**
  String get callLogEmpty;

  /// No description provided for @callLogUnknownUser.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur'**
  String get callLogUnknownUser;

  /// No description provided for @callStatusMissed.
  ///
  /// In fr, this message translates to:
  /// **'Manqué'**
  String get callStatusMissed;

  /// No description provided for @callStatusNoAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Sans réponse'**
  String get callStatusNoAnswer;

  /// No description provided for @callStatusDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Refusé'**
  String get callStatusDeclined;

  /// No description provided for @callStatusReceived.
  ///
  /// In fr, this message translates to:
  /// **'Reçu'**
  String get callStatusReceived;

  /// No description provided for @callStatusEnded.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get callStatusEnded;

  /// No description provided for @callStatusOngoing.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get callStatusOngoing;

  /// No description provided for @callStatusOutgoing.
  ///
  /// In fr, this message translates to:
  /// **'Appelé'**
  String get callStatusOutgoing;

  /// No description provided for @callVideoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Appel vidéo'**
  String get callVideoTitle;

  /// No description provided for @callAudioTitle.
  ///
  /// In fr, this message translates to:
  /// **'Appel audio'**
  String get callAudioTitle;

  /// No description provided for @callRedialQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Rappeler {name} ?'**
  String callRedialQuestion(String name);

  /// No description provided for @callJoinFailed.
  ///
  /// In fr, this message translates to:
  /// **'Connexion à l\'appel impossible.'**
  String get callJoinFailed;

  /// No description provided for @callNobodyToAdd.
  ///
  /// In fr, this message translates to:
  /// **'Personne d\'autre à ajouter.'**
  String get callNobodyToAdd;

  /// No description provided for @callAddToCall.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à l\'appel'**
  String get callAddToCall;

  /// No description provided for @callAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get callAdd;

  /// No description provided for @callAddFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ajouter ce participant.'**
  String get callAddFailed;

  /// No description provided for @callReactionFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'envoyer cette réaction.'**
  String get callReactionFailed;

  /// No description provided for @callLeaveConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter l\'appel ?'**
  String get callLeaveConfirmTitle;

  /// No description provided for @callLeaveConfirmBody.
  ///
  /// In fr, this message translates to:
  /// **'Les autres participants peuvent encore parler. Pour revenir à l\'appel, tu peux fermer cet écran sans raccrocher.'**
  String get callLeaveConfirmBody;

  /// No description provided for @callYou.
  ///
  /// In fr, this message translates to:
  /// **'Toi'**
  String get callYou;

  /// No description provided for @callContact.
  ///
  /// In fr, this message translates to:
  /// **'Contact'**
  String get callContact;

  /// No description provided for @callConnecting.
  ///
  /// In fr, this message translates to:
  /// **'Connexion à l\'appel…'**
  String get callConnecting;

  /// No description provided for @callPreparing.
  ///
  /// In fr, this message translates to:
  /// **'L\'appel est en cours de préparation'**
  String get callPreparing;

  /// No description provided for @callWaiting.
  ///
  /// In fr, this message translates to:
  /// **'En attente…'**
  String get callWaiting;

  /// No description provided for @callJoinImpossible.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de rejoindre l\'appel.'**
  String get callJoinImpossible;

  /// No description provided for @callEncryptedJoinFailed.
  ///
  /// In fr, this message translates to:
  /// **'Cet appel chiffré n\'a pas pu être ouvert sur ce téléphone. L\'appelant en est averti.'**
  String get callEncryptedJoinFailed;

  /// No description provided for @callIncoming.
  ///
  /// In fr, this message translates to:
  /// **'Appel entrant'**
  String get callIncoming;

  /// No description provided for @callIncomingFrom.
  ///
  /// In fr, this message translates to:
  /// **'{name} t\'appelle'**
  String callIncomingFrom(String name);

  /// No description provided for @callIncomingGroup.
  ///
  /// In fr, this message translates to:
  /// **'Appel de groupe entrant'**
  String get callIncomingGroup;

  /// No description provided for @streakSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Un jour manqué, quelques minutes pour le rattraper'**
  String get streakSubtitle;

  /// No description provided for @streakUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Chaînes indisponibles'**
  String get streakUnavailable;

  /// No description provided for @streakCheckConnection.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie ta connexion et réessaie.'**
  String get streakCheckConnection;

  /// No description provided for @streakEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune chaîne pour le moment'**
  String get streakEmptyTitle;

  /// No description provided for @streakEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Échange un message chaque jour avec la même personne : la chaîne démarre au premier aller-retour.'**
  String get streakEmptyBody;

  /// No description provided for @streakToRescue.
  ///
  /// In fr, this message translates to:
  /// **'À sauver maintenant'**
  String get streakToRescue;

  /// No description provided for @streakToRescueSub.
  ///
  /// In fr, this message translates to:
  /// **'Passé le délai, la chaîne repart de zéro'**
  String get streakToRescueSub;

  /// No description provided for @streakMine.
  ///
  /// In fr, this message translates to:
  /// **'Mes chaînes'**
  String get streakMine;

  /// No description provided for @streakRunning.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get streakRunning;

  /// No description provided for @streakRecord.
  ///
  /// In fr, this message translates to:
  /// **'Record : {days, plural, =1{1 jour} other{{days} jours}}'**
  String streakRecord(int days);

  /// No description provided for @streakLongest.
  ///
  /// In fr, this message translates to:
  /// **'Ta plus longue chaîne'**
  String get streakLongest;

  /// No description provided for @streakRestorePending.
  ///
  /// In fr, this message translates to:
  /// **'Ta chaîne repartira dès la confirmation du paiement.'**
  String get streakRestorePending;

  /// No description provided for @streakDeadlinePassed.
  ///
  /// In fr, this message translates to:
  /// **'Le délai est peut-être passé.'**
  String get streakDeadlinePassed;

  /// No description provided for @streakBroken.
  ///
  /// In fr, this message translates to:
  /// **'{days, plural, =1{Chaîne de 1 jour rompue} other{Chaîne de {days} jours rompue}}'**
  String streakBroken(int days);

  /// No description provided for @streakExpired.
  ///
  /// In fr, this message translates to:
  /// **'Le délai est passé. La chaîne repart de zéro.'**
  String get streakExpired;

  /// No description provided for @streakCountdown.
  ///
  /// In fr, this message translates to:
  /// **'Encore {time} pour la sauver'**
  String streakCountdown(String time);

  /// No description provided for @streakRescueAction.
  ///
  /// In fr, this message translates to:
  /// **'Sauver la chaîne — {amount} FCFA'**
  String streakRescueAction(int amount);

  /// No description provided for @leagueSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ta ligue monte avec ce que tu reçois'**
  String get leagueSubtitle;

  /// No description provided for @leagueUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Classement indisponible'**
  String get leagueUnavailable;

  /// No description provided for @leagueRanking.
  ///
  /// In fr, this message translates to:
  /// **'Classement'**
  String get leagueRanking;

  /// No description provided for @leagueProtectPending.
  ///
  /// In fr, this message translates to:
  /// **'Ta protection sera active dès la confirmation du paiement.'**
  String get leagueProtectPending;

  /// No description provided for @leaguePaymentFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement n\'a pas pu être lancé.'**
  String get leaguePaymentFailed;

  /// No description provided for @leagueAtTop.
  ///
  /// In fr, this message translates to:
  /// **'Tu es au sommet du classement.'**
  String get leagueAtTop;

  /// No description provided for @leaguePointsNeeded.
  ///
  /// In fr, this message translates to:
  /// **'Encore {points} points pour {label}.'**
  String leaguePointsNeeded(int points, String label);

  /// No description provided for @leagueProtected.
  ///
  /// In fr, this message translates to:
  /// **'Tes points sont protégés. Rien ne baisse cette semaine.'**
  String get leagueProtected;

  /// No description provided for @leagueDecayNow.
  ///
  /// In fr, this message translates to:
  /// **'Tes points baissent au prochain passage.'**
  String get leagueDecayNow;

  /// No description provided for @leagueDecayIn.
  ///
  /// In fr, this message translates to:
  /// **'{days, plural, =1{Tes points baissent dans 1 jour sans activité.} other{Tes points baissent dans {days} jours sans activité.}}'**
  String leagueDecayIn(int days);

  /// No description provided for @leagueProtectAction.
  ///
  /// In fr, this message translates to:
  /// **'Protéger mes points — 500 FCFA'**
  String get leagueProtectAction;

  /// No description provided for @leagueNobodyRanked.
  ///
  /// In fr, this message translates to:
  /// **'Personne n\'est encore classé. Sois le premier.'**
  String get leagueNobodyRanked;

  /// No description provided for @leagueMyRank.
  ///
  /// In fr, this message translates to:
  /// **'Tu es {rank}ᵉ avec {points} points.'**
  String leagueMyRank(int rank, int points);

  /// No description provided for @reactWith.
  ///
  /// In fr, this message translates to:
  /// **'Réagir avec…'**
  String get reactWith;

  /// No description provided for @reactPickEmoji.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un émoji sur le clavier'**
  String get reactPickEmoji;

  /// No description provided for @reactAction.
  ///
  /// In fr, this message translates to:
  /// **'Réagir'**
  String get reactAction;

  /// No description provided for @mediaPoll.
  ///
  /// In fr, this message translates to:
  /// **'Sondage'**
  String get mediaPoll;

  /// No description provided for @mediaContact.
  ///
  /// In fr, this message translates to:
  /// **'Contact'**
  String get mediaContact;

  /// No description provided for @mediaSharedContact.
  ///
  /// In fr, this message translates to:
  /// **'Contact partagé'**
  String get mediaSharedContact;

  /// No description provided for @convEdited.
  ///
  /// In fr, this message translates to:
  /// **'· modifié'**
  String get convEdited;

  /// No description provided for @convFallbackName.
  ///
  /// In fr, this message translates to:
  /// **'Conversation'**
  String get convFallbackName;

  /// No description provided for @convSomeone.
  ///
  /// In fr, this message translates to:
  /// **'Quelqu\'un'**
  String get convSomeone;

  /// No description provided for @contactsTagFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de mettre à jour l\'étiquette.'**
  String get contactsTagFailed;

  /// No description provided for @contactsTag.
  ///
  /// In fr, this message translates to:
  /// **'Étiqueter'**
  String get contactsTag;

  /// No description provided for @contactsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contacts'**
  String get contactsTitle;

  /// No description provided for @contactsTyping.
  ///
  /// In fr, this message translates to:
  /// **'écrit…'**
  String get contactsTyping;

  /// No description provided for @contactsTypingNamed.
  ///
  /// In fr, this message translates to:
  /// **'{name} écrit…'**
  String contactsTypingNamed(String name);

  /// No description provided for @contactsPreviewMine.
  ///
  /// In fr, this message translates to:
  /// **'Toi : {preview}'**
  String contactsPreviewMine(String preview);

  /// No description provided for @contactsPreviewSender.
  ///
  /// In fr, this message translates to:
  /// **'{name} : {preview}'**
  String contactsPreviewSender(String name, String preview);

  /// No description provided for @contactsNotInContacts.
  ///
  /// In fr, this message translates to:
  /// **'{preview} · pas dans tes contacts'**
  String contactsNotInContacts(String preview);

  /// No description provided for @contactsAssistantSub.
  ///
  /// In fr, this message translates to:
  /// **'Pose-moi une question sur Pokou.'**
  String get contactsAssistantSub;

  /// No description provided for @addContactTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un contact'**
  String get addContactTitle;

  /// No description provided for @addContactName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get addContactName;

  /// No description provided for @addContactAction.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get addContactAction;

  /// No description provided for @addContactFirstName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get addContactFirstName;

  /// No description provided for @addContactLastName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get addContactLastName;

  /// No description provided for @addContactPhone.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get addContactPhone;

  /// No description provided for @addContactPhoneLocked.
  ///
  /// In fr, this message translates to:
  /// **'Le numéro de cette discussion. Il ne peut pas être modifié.'**
  String get addContactPhoneLocked;

  /// No description provided for @addContactSaveToPhone.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer aussi sur ce téléphone'**
  String get addContactSaveToPhone;

  /// No description provided for @addContactSaveToPhoneHint.
  ///
  /// In fr, this message translates to:
  /// **'Le contact apparaîtra dans l\'application Contacts de ton téléphone.'**
  String get addContactSaveToPhoneHint;

  /// No description provided for @addContactNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Indique au moins un prénom ou un nom.'**
  String get addContactNameRequired;

  /// No description provided for @addContactInvalidPhone.
  ///
  /// In fr, this message translates to:
  /// **'Ce numéro ne semble pas valide.'**
  String get addContactInvalidPhone;

  /// No description provided for @addContactPhoneDenied.
  ///
  /// In fr, this message translates to:
  /// **'Contact enregistré sur Pokou, mais pas sur ton téléphone : Pokou n\'a pas accès à tes contacts. Tu peux l\'autoriser dans les réglages.'**
  String get addContactPhoneDenied;

  /// No description provided for @addContactPhoneFailed.
  ///
  /// In fr, this message translates to:
  /// **'Contact enregistré sur Pokou, mais ton téléphone n\'a pas pu l\'ajouter à ses contacts.'**
  String get addContactPhoneFailed;

  /// No description provided for @addContactOpenSettings.
  ///
  /// In fr, this message translates to:
  /// **'Réglages'**
  String get addContactOpenSettings;

  /// No description provided for @addContactPhoneHidden.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne a masqué son numéro : tu ne peux pas l\'enregistrer dans tes contacts. Tu peux quand même lui répondre.'**
  String get addContactPhoneHidden;

  /// No description provided for @joinLinkTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre par lien'**
  String get joinLinkTitle;

  /// No description provided for @joinLinkBody.
  ///
  /// In fr, this message translates to:
  /// **'Colle le lien qu\'on t\'a envoyé. Groupe ou communauté, on reconnaît lequel.'**
  String get joinLinkBody;

  /// No description provided for @joinLinkContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get joinLinkContinue;

  /// No description provided for @joinLinkUnreadable.
  ///
  /// In fr, this message translates to:
  /// **'Lien d\'invitation illisible.'**
  String get joinLinkUnreadable;

  /// No description provided for @joinAlreadyMember.
  ///
  /// In fr, this message translates to:
  /// **'Tu es déjà dans « {name} ».'**
  String joinAlreadyMember(String name);

  /// No description provided for @joinGroupQuestion.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 participant} other{{count} participants}}. Rejoindre ce groupe ?'**
  String joinGroupQuestion(int count);

  /// No description provided for @joinAction.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre'**
  String get joinAction;

  /// No description provided for @joinGroupFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de rejoindre ce groupe.'**
  String get joinGroupFailed;

  /// No description provided for @joinCommunityCounts.
  ///
  /// In fr, this message translates to:
  /// **'{members, plural, =1{1 membre} other{{members} membres}} · {groups, plural, =1{1 groupe} other{{groups} groupes}}.'**
  String joinCommunityCounts(int members, int groups);

  /// No description provided for @joinCommunityBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu recevras ses annonces. Les autres groupes restent à rejoindre un par un.'**
  String get joinCommunityBody;

  /// No description provided for @joinCommunityFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de rejoindre cette communauté.'**
  String get joinCommunityFailed;

  /// No description provided for @newChatOwnNumber.
  ///
  /// In fr, this message translates to:
  /// **'C\'est ton propre numéro.'**
  String get newChatOwnNumber;

  /// No description provided for @phoneLookupFailed.
  ///
  /// In fr, this message translates to:
  /// **'Numéro invalide ou vérification impossible.'**
  String get phoneLookupFailed;

  /// No description provided for @phoneNotOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Ce numéro n\'utilise pas encore Pokou.'**
  String get phoneNotOnPokou;

  /// No description provided for @phoneInviteWhatsApp.
  ///
  /// In fr, this message translates to:
  /// **'Inviter par WhatsApp'**
  String get phoneInviteWhatsApp;

  /// No description provided for @phoneInviteText.
  ///
  /// In fr, this message translates to:
  /// **'Salut ! Je t\'invite à essayer Pokou, une messagerie privée — télécharge l\'app et ajoute-moi.'**
  String get phoneInviteText;

  /// No description provided for @contactCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Carte de visite'**
  String get contactCardTitle;

  /// No description provided for @viewOnceSeen.
  ///
  /// In fr, this message translates to:
  /// **'Consultée'**
  String get viewOnceSeen;

  /// No description provided for @viewOnceTapToSee.
  ///
  /// In fr, this message translates to:
  /// **'Vue unique — toucher pour voir'**
  String get viewOnceTapToSee;

  /// No description provided for @audioPlayFailed.
  ///
  /// In fr, this message translates to:
  /// **'Lecture impossible'**
  String get audioPlayFailed;

  /// No description provided for @mediaPhotoSize.
  ///
  /// In fr, this message translates to:
  /// **'Photo · {size}'**
  String mediaPhotoSize(Object size);

  /// No description provided for @mediaTapToDownload.
  ///
  /// In fr, this message translates to:
  /// **'Toucher pour télécharger'**
  String get mediaTapToDownload;

  /// No description provided for @mediaVideoUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo indisponible'**
  String get mediaVideoUnavailable;

  /// No description provided for @mediaOpenDocFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir ce document.'**
  String get mediaOpenDocFailed;

  /// No description provided for @mediaOpenRetry.
  ///
  /// In fr, this message translates to:
  /// **'Échec de l\'ouverture — toucher pour réessayer'**
  String get mediaOpenRetry;

  /// No description provided for @dayToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get dayToday;

  /// No description provided for @dayYesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get dayYesterday;

  /// No description provided for @weekdayMonday.
  ///
  /// In fr, this message translates to:
  /// **'lundi'**
  String get weekdayMonday;

  /// No description provided for @weekdayTuesday.
  ///
  /// In fr, this message translates to:
  /// **'mardi'**
  String get weekdayTuesday;

  /// No description provided for @weekdayWednesday.
  ///
  /// In fr, this message translates to:
  /// **'mercredi'**
  String get weekdayWednesday;

  /// No description provided for @weekdayThursday.
  ///
  /// In fr, this message translates to:
  /// **'jeudi'**
  String get weekdayThursday;

  /// No description provided for @weekdayFriday.
  ///
  /// In fr, this message translates to:
  /// **'vendredi'**
  String get weekdayFriday;

  /// No description provided for @weekdaySaturday.
  ///
  /// In fr, this message translates to:
  /// **'samedi'**
  String get weekdaySaturday;

  /// No description provided for @weekdaySunday.
  ///
  /// In fr, this message translates to:
  /// **'dimanche'**
  String get weekdaySunday;

  /// No description provided for @liveHoursLeft.
  ///
  /// In fr, this message translates to:
  /// **'{hours, plural, =1{1 h restante} other{{hours} h restantes}}'**
  String liveHoursLeft(int hours);

  /// No description provided for @liveMinutesLeft.
  ///
  /// In fr, this message translates to:
  /// **'{minutes, plural, =1{1 min restante} other{{minutes} min restantes}}'**
  String liveMinutesLeft(int minutes);

  /// No description provided for @liveAlmostOver.
  ///
  /// In fr, this message translates to:
  /// **'bientôt terminé'**
  String get liveAlmostOver;

  /// No description provided for @liveLocation.
  ///
  /// In fr, this message translates to:
  /// **'En direct · {remaining}'**
  String liveLocation(String remaining);

  /// No description provided for @openInMaps.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir dans Maps'**
  String get openInMaps;

  /// No description provided for @composerEditPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la photo'**
  String get composerEditPhoto;

  /// No description provided for @composerEditorFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'éditeur n\'a pas pu s\'ouvrir.'**
  String get composerEditorFailed;

  /// No description provided for @composerCropRotate.
  ///
  /// In fr, this message translates to:
  /// **'Rogner ou pivoter'**
  String get composerCropRotate;

  /// No description provided for @composerCaptionHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une légende…'**
  String get composerCaptionHint;

  /// No description provided for @composerTo.
  ///
  /// In fr, this message translates to:
  /// **'à {name}'**
  String composerTo(String name);

  /// No description provided for @composerSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get composerSend;

  /// No description provided for @convOfflineNotCached.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne — cette conversation n\'est pas encore en mémoire.'**
  String get convOfflineNotCached;

  /// No description provided for @convLoadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger la conversation.'**
  String get convLoadFailed;

  /// No description provided for @convEmptyEdit.
  ///
  /// In fr, this message translates to:
  /// **'Un message vide ne peut pas remplacer un texte.'**
  String get convEmptyEdit;

  /// No description provided for @convEditFailed.
  ///
  /// In fr, this message translates to:
  /// **'Modification impossible — vérifie ta connexion.'**
  String get convEditFailed;

  /// No description provided for @convOrderUpdateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de mettre à jour la commande.'**
  String get convOrderUpdateFailed;

  /// No description provided for @convDeleteFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de supprimer le message.'**
  String get convDeleteFailed;

  /// No description provided for @convForwardFailedMsg.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de transférer le message.'**
  String get convForwardFailedMsg;

  /// No description provided for @convOfflineAttachment.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne — les pièces jointes exigent une connexion.'**
  String get convOfflineAttachment;

  /// No description provided for @convAttachmentFailed.
  ///
  /// In fr, this message translates to:
  /// **'Pièce jointe non envoyée — réessaie.'**
  String get convAttachmentFailed;

  /// No description provided for @groupOfflineNotCached.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne — ce groupe n\'est pas encore en mémoire.'**
  String get groupOfflineNotCached;

  /// No description provided for @groupLoadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger le groupe.'**
  String get groupLoadFailed;

  /// No description provided for @groupRenameFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de renommer le groupe.'**
  String get groupRenameFailed;

  /// No description provided for @groupPhotoFailed.
  ///
  /// In fr, this message translates to:
  /// **'Photo du groupe non enregistrée.'**
  String get groupPhotoFailed;

  /// No description provided for @groupClearPhotoFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de retirer la photo.'**
  String get groupClearPhotoFailed;

  /// No description provided for @groupRoleFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de changer ce rôle.'**
  String get groupRoleFailed;

  /// No description provided for @groupInviteCreateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de créer le lien d\'invitation.'**
  String get groupInviteCreateFailed;

  /// No description provided for @groupInviteRevokeFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de désactiver le lien.'**
  String get groupInviteRevokeFailed;

  /// No description provided for @groupLeaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de quitter le groupe.'**
  String get groupLeaveFailed;

  /// No description provided for @groupRemoveMemberFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de retirer ce membre.'**
  String get groupRemoveMemberFailed;

  /// No description provided for @apiNetworkSilent.
  ///
  /// In fr, this message translates to:
  /// **'Le réseau ne répond pas'**
  String get apiNetworkSilent;

  /// No description provided for @apiError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur ({code})'**
  String apiError(int code);

  /// No description provided for @orderProductDiscussed.
  ///
  /// In fr, this message translates to:
  /// **'Article discuté'**
  String get orderProductDiscussed;

  /// No description provided for @orderValidate.
  ///
  /// In fr, this message translates to:
  /// **'Valider la commande'**
  String get orderValidate;

  /// No description provided for @orderMarkShipped.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme expédié'**
  String get orderMarkShipped;

  /// No description provided for @orderMarkDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme livré'**
  String get orderMarkDelivered;

  /// No description provided for @orderBuyerWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Cet acheteur attend ta réponse.'**
  String get orderBuyerWaiting;

  /// No description provided for @orderNextStep.
  ///
  /// In fr, this message translates to:
  /// **'Étape suivante de la commande.'**
  String get orderNextStep;

  /// No description provided for @msgNotSentRetry.
  ///
  /// In fr, this message translates to:
  /// **'Non envoyé · Réessayer'**
  String get msgNotSentRetry;

  /// No description provided for @msgPendingSend.
  ///
  /// In fr, this message translates to:
  /// **'En attente d\'envoi'**
  String get msgPendingSend;

  /// No description provided for @convSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher dans {name}…'**
  String convSearchHint(String name);

  /// No description provided for @convSearchPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Tape un mot pour retrouver un message de cette discussion.'**
  String get convSearchPrompt;

  /// No description provided for @convSearchEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message trouvé.'**
  String get convSearchEmpty;

  /// No description provided for @commonUnknownName.
  ///
  /// In fr, this message translates to:
  /// **'Inconnu'**
  String get commonUnknownName;

  /// No description provided for @groupInviteLink.
  ///
  /// In fr, this message translates to:
  /// **'Lien d\'invitation'**
  String get groupInviteLink;

  /// No description provided for @groupDemoteAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Retirer l\'administration'**
  String get groupDemoteAdmin;

  /// No description provided for @groupPromoteAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Nommer administrateur'**
  String get groupPromoteAdmin;

  /// No description provided for @groupInviteLinkBody.
  ///
  /// In fr, this message translates to:
  /// **'Toute personne qui ouvre ce lien rejoint le groupe directement, sans autre étape. Régénère-le pour invalider celui déjà partagé.'**
  String get groupInviteLinkBody;

  /// No description provided for @groupNewLinkCreated.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau lien créé — l\'ancien ne fonctionne plus.'**
  String get groupNewLinkCreated;

  /// No description provided for @groupAddFailed.
  ///
  /// In fr, this message translates to:
  /// **'Ajout impossible.'**
  String get groupAddFailed;

  /// No description provided for @groupCreateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Création du groupe impossible.'**
  String get groupCreateFailed;

  /// No description provided for @groupNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau groupe'**
  String get groupNewTitle;

  /// No description provided for @groupCreateAction.
  ///
  /// In fr, this message translates to:
  /// **'Créer'**
  String get groupCreateAction;

  /// No description provided for @groupNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom du groupe'**
  String get groupNameHint;

  /// No description provided for @groupPickParticipants.
  ///
  /// In fr, this message translates to:
  /// **'Choisis les participants'**
  String get groupPickParticipants;

  /// No description provided for @groupSelectedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 participant sélectionné} other{{count} participants sélectionnés}}'**
  String groupSelectedCount(int count);

  /// No description provided for @pushIncomingVideoCall.
  ///
  /// In fr, this message translates to:
  /// **'Appel vidéo entrant'**
  String get pushIncomingVideoCall;

  /// No description provided for @pushIncomingAudioCall.
  ///
  /// In fr, this message translates to:
  /// **'Appel audio entrant'**
  String get pushIncomingAudioCall;

  /// No description provided for @pushAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Répondre'**
  String get pushAnswer;

  /// No description provided for @pushDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get pushDecline;

  /// No description provided for @pushMessagesChannel.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get pushMessagesChannel;

  /// No description provided for @pushMessagesChannelDesc.
  ///
  /// In fr, this message translates to:
  /// **'Notifications pour les nouveaux messages Pokou'**
  String get pushMessagesChannelDesc;

  /// No description provided for @pushCallsChannel.
  ///
  /// In fr, this message translates to:
  /// **'Appels'**
  String get pushCallsChannel;

  /// No description provided for @pushCallsChannelDesc.
  ///
  /// In fr, this message translates to:
  /// **'Notifications pour les appels entrants Pokou'**
  String get pushCallsChannelDesc;

  /// No description provided for @pushGroupFallback.
  ///
  /// In fr, this message translates to:
  /// **'Groupe'**
  String get pushGroupFallback;

  /// No description provided for @notifNewMessage.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau message'**
  String get notifNewMessage;

  /// No description provided for @notifPhoto.
  ///
  /// In fr, this message translates to:
  /// **'📷 Photo'**
  String get notifPhoto;

  /// No description provided for @notifVideo.
  ///
  /// In fr, this message translates to:
  /// **'🎥 Vidéo'**
  String get notifVideo;

  /// No description provided for @notifVoice.
  ///
  /// In fr, this message translates to:
  /// **'🎤 Message vocal'**
  String get notifVoice;

  /// No description provided for @notifDocument.
  ///
  /// In fr, this message translates to:
  /// **'📄 Document'**
  String get notifDocument;

  /// No description provided for @notifSticker.
  ///
  /// In fr, this message translates to:
  /// **'Autocollant'**
  String get notifSticker;

  /// No description provided for @notifLocation.
  ///
  /// In fr, this message translates to:
  /// **'📍 Position'**
  String get notifLocation;

  /// No description provided for @notifContact.
  ///
  /// In fr, this message translates to:
  /// **'👤 Contact'**
  String get notifContact;

  /// No description provided for @notifPoll.
  ///
  /// In fr, this message translates to:
  /// **'📊 Sondage'**
  String get notifPoll;

  /// No description provided for @notifMe.
  ///
  /// In fr, this message translates to:
  /// **'Moi'**
  String get notifMe;

  /// No description provided for @notifReply.
  ///
  /// In fr, this message translates to:
  /// **'Répondre'**
  String get notifReply;

  /// No description provided for @notifReplyHint.
  ///
  /// In fr, this message translates to:
  /// **'Ton message'**
  String get notifReplyHint;

  /// No description provided for @notifMarkRead.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme lu'**
  String get notifMarkRead;

  /// No description provided for @notifReplyQueued.
  ///
  /// In fr, this message translates to:
  /// **'envoi à l\'ouverture de Pokou'**
  String get notifReplyQueued;

  /// No description provided for @notifReplyFailed.
  ///
  /// In fr, this message translates to:
  /// **'Réponse non envoyée — ouvre Pokou pour réessayer'**
  String get notifReplyFailed;

  /// Résumé du groupe de notifications de message.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 message} other{{count} messages}} · {conversations, plural, =1{1 conversation} other{{conversations} conversations}}'**
  String notifSummary(int count, int conversations);

  /// No description provided for @audienceContacts.
  ///
  /// In fr, this message translates to:
  /// **'Mes contacts'**
  String get audienceContacts;

  /// No description provided for @audienceNobody.
  ///
  /// In fr, this message translates to:
  /// **'Personne'**
  String get audienceNobody;

  /// No description provided for @audienceExcept.
  ///
  /// In fr, this message translates to:
  /// **'Mes contacts sauf…'**
  String get audienceExcept;

  /// No description provided for @audienceOnly.
  ///
  /// In fr, this message translates to:
  /// **'Seulement avec…'**
  String get audienceOnly;

  /// No description provided for @audienceContactsDesc.
  ///
  /// In fr, this message translates to:
  /// **'Tous les contacts enregistrés sur ton téléphone'**
  String get audienceContactsDesc;

  /// No description provided for @audienceNobodyDesc.
  ///
  /// In fr, this message translates to:
  /// **'Tes statuts ne seront visibles que par toi'**
  String get audienceNobodyDesc;

  /// No description provided for @audienceExceptDesc.
  ///
  /// In fr, this message translates to:
  /// **'Tes contacts, à l\'exception de ceux que tu choisis'**
  String get audienceExceptDesc;

  /// No description provided for @audienceOnlyDesc.
  ///
  /// In fr, this message translates to:
  /// **'Seules les personnes que tu choisis'**
  String get audienceOnlyDesc;

  /// No description provided for @statusViewerFallback.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateur'**
  String get statusViewerFallback;

  /// No description provided for @statusPrivacySaved.
  ///
  /// In fr, this message translates to:
  /// **'Visibilité enregistrée.'**
  String get statusPrivacySaved;

  /// No description provided for @statusPrivacySaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement impossible — vérifie ta connexion.'**
  String get statusPrivacySaveFailed;

  /// No description provided for @statusPrivacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Qui voit mes statuts'**
  String get statusPrivacyTitle;

  /// No description provided for @statusExcludePeople.
  ///
  /// In fr, this message translates to:
  /// **'Personnes à exclure'**
  String get statusExcludePeople;

  /// No description provided for @statusAllowedPeople.
  ///
  /// In fr, this message translates to:
  /// **'Personnes autorisées'**
  String get statusAllowedPeople;

  /// No description provided for @statusNoContactToOffer.
  ///
  /// In fr, this message translates to:
  /// **'Aucun contact Pokou à proposer pour le moment.'**
  String get statusNoContactToOffer;

  /// No description provided for @statusExceptFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Ces personnes ne verront pas tes statuts, même si elles sont dans tes contacts.'**
  String get statusExceptFootnote;

  /// No description provided for @statusOnlyFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Seules ces personnes verront tes statuts. Elles n\'ont pas besoin de t\'avoir en contact.'**
  String get statusOnlyFootnote;

  /// No description provided for @status24hFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Un statut disparaît de toute façon au bout de 24 heures, pour tout le monde.'**
  String get status24hFootnote;

  /// No description provided for @statusGallery.
  ///
  /// In fr, this message translates to:
  /// **'Galerie'**
  String get statusGallery;

  /// No description provided for @statusCamera.
  ///
  /// In fr, this message translates to:
  /// **'Appareil photo'**
  String get statusCamera;

  /// No description provided for @statusNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau statut'**
  String get statusNewTitle;

  /// No description provided for @statusText.
  ///
  /// In fr, this message translates to:
  /// **'Texte'**
  String get statusText;

  /// No description provided for @statusTypeHint.
  ///
  /// In fr, this message translates to:
  /// **'Tape ton statut…'**
  String get statusTypeHint;

  /// No description provided for @statusPublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier'**
  String get statusPublish;

  /// No description provided for @statusFeedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Statuts'**
  String get statusFeedTitle;

  /// No description provided for @statusFeedUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Statuts indisponibles — réessayer'**
  String get statusFeedUnavailable;

  /// No description provided for @statusSection.
  ///
  /// In fr, this message translates to:
  /// **'Statuts'**
  String get statusSection;

  /// No description provided for @statusMine.
  ///
  /// In fr, this message translates to:
  /// **'Moi'**
  String get statusMine;

  /// No description provided for @channelsSection.
  ///
  /// In fr, this message translates to:
  /// **'Chaînes'**
  String get channelsSection;

  /// No description provided for @bcastNeedName.
  ///
  /// In fr, this message translates to:
  /// **'Donne un nom à cette liste.'**
  String get bcastNeedName;

  /// No description provided for @bcastNeedRecipient.
  ///
  /// In fr, this message translates to:
  /// **'Choisis au moins un destinataire.'**
  String get bcastNeedRecipient;

  /// No description provided for @bcastSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement impossible.'**
  String get bcastSaveFailed;

  /// No description provided for @bcastNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle diffusion'**
  String get bcastNewTitle;

  /// No description provided for @bcastEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la liste'**
  String get bcastEditTitle;

  /// No description provided for @bcastNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la liste (visible par toi seul)'**
  String get bcastNameHint;

  /// No description provided for @bcastNoRecipient.
  ///
  /// In fr, this message translates to:
  /// **'Aucun destinataire'**
  String get bcastNoRecipient;

  /// No description provided for @bcastRecipientCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 destinataire} other{{count} destinataires}}'**
  String bcastRecipientCount(int count);

  /// No description provided for @bcastContactsUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Contacts indisponibles.'**
  String get bcastContactsUnavailable;

  /// No description provided for @bcastNobodyOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Aucun de tes contacts n\'est encore sur Pokou.'**
  String get bcastNobodyOnPokou;

  /// No description provided for @bcastNewList.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle liste'**
  String get bcastNewList;

  /// No description provided for @bcastListsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Listes de diffusion'**
  String get bcastListsTitle;

  /// No description provided for @bcastListsUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Listes indisponibles.'**
  String get bcastListsUnavailable;

  /// No description provided for @bcastDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer « {name} » ?'**
  String bcastDeleteTitle(String name);

  /// No description provided for @bcastDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'Les messages déjà envoyés restent chez leurs destinataires. Seule la liste disparaît.'**
  String get bcastDeleteBody;

  /// No description provided for @bcastEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annonce une fois, à plusieurs'**
  String get bcastEmptyTitle;

  /// No description provided for @bcastEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Chaque destinataire reçoit le message dans sa discussion privée. Il ne voit pas les autres, et ne répond qu\'à toi — contrairement à un groupe, où tout le monde se voit.'**
  String get bcastEmptyBody;

  /// No description provided for @bcastSentTo.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Envoyé à 1 destinataire.} other{Envoyé à {count} destinataires.}}'**
  String bcastSentTo(int count);

  /// No description provided for @bcastSentPartly.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé à {sent} sur {total} — {skipped} ne reçoit plus tes messages.'**
  String bcastSentPartly(int sent, int total, int skipped);

  /// No description provided for @bcastSendFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'envoi a échoué.'**
  String get bcastSendFailed;

  /// No description provided for @bcastEditRecipients.
  ///
  /// In fr, this message translates to:
  /// **'Modifier les destinataires'**
  String get bcastEditRecipients;

  /// No description provided for @bcastHistoryUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Historique indisponible.'**
  String get bcastHistoryUnavailable;

  /// No description provided for @bcastNothingSent.
  ///
  /// In fr, this message translates to:
  /// **'Rien n\'a encore été diffusé.'**
  String get bcastNothingSent;

  /// No description provided for @bcastMessageHint.
  ///
  /// In fr, this message translates to:
  /// **'Message à diffuser'**
  String get bcastMessageHint;

  /// No description provided for @bcastPrivacyNotice.
  ///
  /// In fr, this message translates to:
  /// **'Chaque destinataire reçoit ce message en privé. Il ne voit pas les autres, et sa réponse t\'arrive dans ta discussion avec lui.'**
  String get bcastPrivacyNotice;

  /// No description provided for @channelNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Le nom de la chaîne est obligatoire.'**
  String get channelNameRequired;

  /// No description provided for @channelSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'enregistrer la chaîne.'**
  String get channelSaveFailed;

  /// No description provided for @channelEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la chaîne'**
  String get channelEditTitle;

  /// No description provided for @channelNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle chaîne'**
  String get channelNewTitle;

  /// No description provided for @channelAddImage.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une image'**
  String get channelAddImage;

  /// No description provided for @channelChangeImage.
  ///
  /// In fr, this message translates to:
  /// **'Changer l\'image'**
  String get channelChangeImage;

  /// No description provided for @channelRemoveImage.
  ///
  /// In fr, this message translates to:
  /// **'Retirer l\'image'**
  String get channelRemoveImage;

  /// No description provided for @channelNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la chaîne'**
  String get channelNameLabel;

  /// No description provided for @channelNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. Actualités de mon entreprise'**
  String get channelNameHint;

  /// No description provided for @channelDescriptionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get channelDescriptionLabel;

  /// No description provided for @channelDescriptionHint.
  ///
  /// In fr, this message translates to:
  /// **'Présente ta chaîne'**
  String get channelDescriptionHint;

  /// No description provided for @channelSaveChanges.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer les modifications'**
  String get channelSaveChanges;

  /// No description provided for @channelCreateAction.
  ///
  /// In fr, this message translates to:
  /// **'Créer la chaîne'**
  String get channelCreateAction;

  /// No description provided for @channelLinkCopiedClipboard.
  ///
  /// In fr, this message translates to:
  /// **'Lien copié dans le presse-papiers.'**
  String get channelLinkCopiedClipboard;

  /// No description provided for @channelLinkUnavailableShort.
  ///
  /// In fr, this message translates to:
  /// **'Lien indisponible.'**
  String get channelLinkUnavailableShort;

  /// No description provided for @channelSearchTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une chaîne'**
  String get channelSearchTooltip;

  /// No description provided for @channelCreateTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Créer une chaîne'**
  String get channelCreateTooltip;

  /// No description provided for @channelEmptyHint.
  ///
  /// In fr, this message translates to:
  /// **'Crée une chaîne pour partager tes actualités.'**
  String get channelEmptyHint;

  /// No description provided for @channelGenerateLink.
  ///
  /// In fr, this message translates to:
  /// **'Générer un lien'**
  String get channelGenerateLink;

  /// No description provided for @channelEditTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get channelEditTooltip;

  /// No description provided for @channelSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une chaîne…'**
  String get channelSearchHint;

  /// No description provided for @channelSearchPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Cherche par nom ou par description. Les chaînes certifiées apparaissent en premier.'**
  String get channelSearchPrompt;

  /// No description provided for @channelSearchEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune chaîne trouvée.'**
  String get channelSearchEmpty;

  /// No description provided for @channelNothingPublishedAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Rien de publié pour l\'instant — touche + pour ta première publication.'**
  String get channelNothingPublishedAdmin;

  /// No description provided for @channelNothingPublished.
  ///
  /// In fr, this message translates to:
  /// **'Cette chaîne n\'a encore rien publié.'**
  String get channelNothingPublished;

  /// No description provided for @channelFollow.
  ///
  /// In fr, this message translates to:
  /// **'S\'abonner'**
  String get channelFollow;

  /// No description provided for @channelFallbackName.
  ///
  /// In fr, this message translates to:
  /// **'Chaîne'**
  String get channelFallbackName;

  /// No description provided for @communityNewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle communauté'**
  String get communityNewTitle;

  /// No description provided for @communityNewBody.
  ///
  /// In fr, this message translates to:
  /// **'Une communauté regroupe plusieurs groupes autour des mêmes personnes. Un groupe « Annonces » est créé avec elle : toi seul y écris, tous ses membres y lisent.'**
  String get communityNewBody;

  /// No description provided for @communityNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la communauté'**
  String get communityNameHint;

  /// No description provided for @communityDescriptionHint.
  ///
  /// In fr, this message translates to:
  /// **'Description (facultatif)'**
  String get communityDescriptionHint;

  /// No description provided for @communityCreateAction.
  ///
  /// In fr, this message translates to:
  /// **'Créer'**
  String get communityCreateAction;

  /// No description provided for @communityCreateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Création impossible.'**
  String get communityCreateFailed;

  /// No description provided for @communityNoGroupToAttach.
  ///
  /// In fr, this message translates to:
  /// **'Tu n\'as pas d\'autre groupe à rattacher. Seuls les groupes que tu administres peuvent rejoindre une communauté.'**
  String get communityNoGroupToAttach;

  /// No description provided for @communityAddGroupFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ajouter ce groupe.'**
  String get communityAddGroupFailed;

  /// No description provided for @communityLinkFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de créer le lien.'**
  String get communityLinkFailed;

  /// No description provided for @communityCreateLink.
  ///
  /// In fr, this message translates to:
  /// **'Créer un lien'**
  String get communityCreateLink;

  /// No description provided for @sparkOpenRoomsSub.
  ///
  /// In fr, this message translates to:
  /// **'Elles se referment toutes seules'**
  String get sparkOpenRoomsSub;

  /// No description provided for @sparkMore.
  ///
  /// In fr, this message translates to:
  /// **'Suite'**
  String get sparkMore;

  /// No description provided for @sparkRoomOpen.
  ///
  /// In fr, this message translates to:
  /// **'Salle ouverte — {time}'**
  String sparkRoomOpen(String time);

  /// No description provided for @sparkBothYes.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez dit oui tous les deux'**
  String get sparkBothYes;

  /// No description provided for @sparkMatchSaved.
  ///
  /// In fr, this message translates to:
  /// **'Match sauvé'**
  String get sparkMatchSaved;

  /// No description provided for @sparkRoomClosed.
  ///
  /// In fr, this message translates to:
  /// **'Salle fermée'**
  String get sparkRoomClosed;

  /// No description provided for @sparkMatch.
  ///
  /// In fr, this message translates to:
  /// **'Match'**
  String get sparkMatch;

  /// No description provided for @sparkUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Spark est indisponible'**
  String get sparkUnavailable;

  /// No description provided for @sparkTodaysDate.
  ///
  /// In fr, this message translates to:
  /// **'Le rendez-vous d\'aujourd\'hui'**
  String get sparkTodaysDate;

  /// No description provided for @sparkTabOutings.
  ///
  /// In fr, this message translates to:
  /// **'Sorties'**
  String get sparkTabOutings;

  /// No description provided for @sparkPersonAge.
  ///
  /// In fr, this message translates to:
  /// **'{name}, {age}'**
  String sparkPersonAge(String name, int age);

  /// No description provided for @aiSuggestSummary.
  ///
  /// In fr, this message translates to:
  /// **'Résumé'**
  String get aiSuggestSummary;

  /// No description provided for @aiSuggestSummarySub.
  ///
  /// In fr, this message translates to:
  /// **'Vue d\'ensemble rapide'**
  String get aiSuggestSummarySub;

  /// No description provided for @aiSuggestSummaryPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Fais-moi un résumé de la situation actuelle.'**
  String get aiSuggestSummaryPrompt;

  /// No description provided for @aiSuggestTrend.
  ///
  /// In fr, this message translates to:
  /// **'Tendance'**
  String get aiSuggestTrend;

  /// No description provided for @aiSuggestTrendSub.
  ///
  /// In fr, this message translates to:
  /// **'Analyser une évolution'**
  String get aiSuggestTrendSub;

  /// No description provided for @aiSuggestTrendPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Quelle est la tendance sur les 7 derniers jours ?'**
  String get aiSuggestTrendPrompt;

  /// No description provided for @aiSuggestAlerts.
  ///
  /// In fr, this message translates to:
  /// **'Alertes'**
  String get aiSuggestAlerts;

  /// No description provided for @aiSuggestAlertsSub.
  ///
  /// In fr, this message translates to:
  /// **'Derniers signaux'**
  String get aiSuggestAlertsSub;

  /// No description provided for @aiSuggestAlertsPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Y a-t-il des alertes récentes à connaître ?'**
  String get aiSuggestAlertsPrompt;

  /// No description provided for @aiSuggestAdvice.
  ///
  /// In fr, this message translates to:
  /// **'Conseil'**
  String get aiSuggestAdvice;

  /// No description provided for @aiSuggestAdviceSub.
  ///
  /// In fr, this message translates to:
  /// **'Demander une idée'**
  String get aiSuggestAdviceSub;

  /// No description provided for @aiSuggestAdvicePrompt.
  ///
  /// In fr, this message translates to:
  /// **'Donne-moi un conseil pour organiser ma journée.'**
  String get aiSuggestAdvicePrompt;

  /// No description provided for @aiSuggestWrite.
  ///
  /// In fr, this message translates to:
  /// **'Rédiger'**
  String get aiSuggestWrite;

  /// No description provided for @aiSuggestWriteSub.
  ///
  /// In fr, this message translates to:
  /// **'Écrire un texte'**
  String get aiSuggestWriteSub;

  /// No description provided for @aiSuggestWritePrompt.
  ///
  /// In fr, this message translates to:
  /// **'Aide-moi à rédiger un message.'**
  String get aiSuggestWritePrompt;

  /// No description provided for @aiSuggestQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Question'**
  String get aiSuggestQuestion;

  /// No description provided for @aiSuggestQuestionSub.
  ///
  /// In fr, this message translates to:
  /// **'N\'importe quoi'**
  String get aiSuggestQuestionSub;

  /// No description provided for @aiSuggestQuestionPrompt.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai une question à te poser.'**
  String get aiSuggestQuestionPrompt;

  /// No description provided for @aiMessageHint.
  ///
  /// In fr, this message translates to:
  /// **'Message…'**
  String get aiMessageHint;

  /// No description provided for @aiHowCanIHelp.
  ///
  /// In fr, this message translates to:
  /// **'Comment puis-je t\'aider ?'**
  String get aiHowCanIHelp;

  /// No description provided for @aiAskAnything.
  ///
  /// In fr, this message translates to:
  /// **'Pose-moi n\'importe quelle question.'**
  String get aiAskAnything;

  /// No description provided for @aiAskAboutData.
  ///
  /// In fr, this message translates to:
  /// **'Pose une question sur tes données connectées.'**
  String get aiAskAboutData;

  /// No description provided for @aiThinking.
  ///
  /// In fr, this message translates to:
  /// **'Baba réfléchit'**
  String get aiThinking;

  /// No description provided for @aiHelloIm.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour, je suis {name}'**
  String aiHelloIm(String name);

  /// No description provided for @aiPartner.
  ///
  /// In fr, this message translates to:
  /// **'Ton partenaire numérique'**
  String get aiPartner;

  /// No description provided for @aiGreetMorning.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour'**
  String get aiGreetMorning;

  /// No description provided for @aiGreetAfternoon.
  ///
  /// In fr, this message translates to:
  /// **'Bon après-midi'**
  String get aiGreetAfternoon;

  /// No description provided for @aiGreetEvening.
  ///
  /// In fr, this message translates to:
  /// **'Bonsoir'**
  String get aiGreetEvening;

  /// No description provided for @aiNewChat.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle discussion'**
  String get aiNewChat;

  /// No description provided for @aiCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get aiCopy;

  /// No description provided for @aiCopied.
  ///
  /// In fr, this message translates to:
  /// **'Copié'**
  String get aiCopied;

  /// No description provided for @aiGenerated.
  ///
  /// In fr, this message translates to:
  /// **'Généré par l\'IA'**
  String get aiGenerated;

  /// No description provided for @aiVoiceListening.
  ///
  /// In fr, this message translates to:
  /// **'Je t\'écoute…'**
  String get aiVoiceListening;

  /// No description provided for @aiVoiceTranscribing.
  ///
  /// In fr, this message translates to:
  /// **'Transcription…'**
  String get aiVoiceTranscribing;

  /// No description provided for @aiVoiceFailed.
  ///
  /// In fr, this message translates to:
  /// **'Je n\'ai pas pu t\'entendre. Réessaie.'**
  String get aiVoiceFailed;

  /// No description provided for @aiVoiceSpeak.
  ///
  /// In fr, this message translates to:
  /// **'Parler à l\'assistant'**
  String get aiVoiceSpeak;

  /// No description provided for @aiVoiceRestart.
  ///
  /// In fr, this message translates to:
  /// **'Recommencer'**
  String get aiVoiceRestart;

  /// No description provided for @aiVoiceSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get aiVoiceSend;

  /// No description provided for @aiVoiceStop.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get aiVoiceStop;

  /// No description provided for @aiSendFailed.
  ///
  /// In fr, this message translates to:
  /// **'Message non envoyé — réessaie.'**
  String get aiSendFailed;

  /// No description provided for @digestTitle.
  ///
  /// In fr, this message translates to:
  /// **'Récap du jour'**
  String get digestTitle;

  /// No description provided for @digestUnread.
  ///
  /// In fr, this message translates to:
  /// **'Messages non lus :'**
  String get digestUnread;

  /// No description provided for @digestMissedCalls.
  ///
  /// In fr, this message translates to:
  /// **'Appels manqués :'**
  String get digestMissedCalls;

  /// No description provided for @digestVideoSuffix.
  ///
  /// In fr, this message translates to:
  /// **' (vidéo)'**
  String get digestVideoSuffix;

  /// No description provided for @digestShieldDeferred.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 message mis en attente par le Mode Bouclier.} other{{count} messages mis en attente par le Mode Bouclier.}}'**
  String digestShieldDeferred(int count);

  /// No description provided for @digestMonitorSignals.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 signal de tes moniteurs à consulter.} other{{count} signaux de tes moniteurs à consulter.}}'**
  String digestMonitorSignals(int count);

  /// No description provided for @digestNothing.
  ///
  /// In fr, this message translates to:
  /// **'Rien à signaler aujourd\'hui — bonne soirée !'**
  String get digestNothing;

  /// No description provided for @shieldUnknownNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro inconnu'**
  String get shieldUnknownNumber;

  /// No description provided for @shieldFlushSummary.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 message mis en attente pendant ta réunion.} other{{count} messages mis en attente pendant ta réunion.}}'**
  String shieldFlushSummary(int count);

  /// No description provided for @shieldPendingMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages en attente'**
  String get shieldPendingMessages;

  /// No description provided for @shieldHandleSemantic.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 message mis en attente par le Mode Bouclier — glisser vers le bas pour l\'afficher} other{{count} messages mis en attente par le Mode Bouclier — glisser vers le bas pour les afficher}}'**
  String shieldHandleSemantic(int count);

  /// No description provided for @shieldCallFrom.
  ///
  /// In fr, this message translates to:
  /// **'Appel de {name}'**
  String shieldCallFrom(Object name);

  /// No description provided for @shieldCallHeld.
  ///
  /// In fr, this message translates to:
  /// **'En attente — Mode Bouclier'**
  String get shieldCallHeld;

  /// No description provided for @statusViewersUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Liste des vues indisponible.'**
  String get statusViewersUnavailable;

  /// No description provided for @statusRewrapPending.
  ///
  /// In fr, this message translates to:
  /// **'Ce statut a été publié avant ton changement de téléphone. Il s\'affichera dès que {name} ouvrira Pokou.'**
  String statusRewrapPending(String name);

  /// No description provided for @statusRewrapUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Ce statut n\'est plus disponible sur ce téléphone.'**
  String get statusRewrapUnavailable;

  /// No description provided for @statusSeenBy.
  ///
  /// In fr, this message translates to:
  /// **'Vu par {count}'**
  String statusSeenBy(int count);

  /// No description provided for @statusNobodySeen.
  ///
  /// In fr, this message translates to:
  /// **'Personne ne l\'a encore vu.'**
  String get statusNobodySeen;

  /// No description provided for @statusDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce statut ?'**
  String get statusDeleteTitle;

  /// No description provided for @statusDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'Il disparaîtra pour tous ceux qui peuvent le voir.'**
  String get statusDeleteBody;

  /// No description provided for @statusDeleteFailed.
  ///
  /// In fr, this message translates to:
  /// **'Suppression impossible — vérifie ta connexion.'**
  String get statusDeleteFailed;

  /// No description provided for @statusPublishFailed.
  ///
  /// In fr, this message translates to:
  /// **'Publication impossible — vérifie ta connexion et réessaie.'**
  String get statusPublishFailed;

  /// No description provided for @modulesSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute ce qui te sert, laisse le reste'**
  String get modulesSubtitle;

  /// No description provided for @modulePaymentFailed.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement n\'a pas pu être lancé.'**
  String get modulePaymentFailed;

  /// No description provided for @deeplinkFollowedChannel.
  ///
  /// In fr, this message translates to:
  /// **'Abonné à la chaîne « {name} »'**
  String deeplinkFollowedChannel(String name);

  /// No description provided for @deeplinkOpenFailed.
  ///
  /// In fr, this message translates to:
  /// **'Ce lien d\'invitation n\'a pas pu être ouvert pour l\'instant.'**
  String get deeplinkOpenFailed;

  /// No description provided for @cropTitle.
  ///
  /// In fr, this message translates to:
  /// **'Recadrer'**
  String get cropTitle;

  /// No description provided for @cropHint.
  ///
  /// In fr, this message translates to:
  /// **'Pince pour zoomer, glisse pour cadrer'**
  String get cropHint;

  /// No description provided for @cropConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get cropConfirm;

  /// No description provided for @inviteJoinMe.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins-moi sur Pokou Messenger'**
  String get inviteJoinMe;

  /// No description provided for @inviteJoinMeNamed.
  ///
  /// In fr, this message translates to:
  /// **'{name}, rejoins-moi sur Pokou Messenger'**
  String inviteJoinMeNamed(String name);

  /// No description provided for @otpNoCodeReceived.
  ///
  /// In fr, this message translates to:
  /// **'Tu n\'as pas reçu de code ?'**
  String get otpNoCodeReceived;

  /// No description provided for @countryDialCode.
  ///
  /// In fr, this message translates to:
  /// **'Indicatif du pays'**
  String get countryDialCode;

  /// No description provided for @countrySearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Pays ou indicatif (ex. Bénin, 229)'**
  String get countrySearchHint;

  /// No description provided for @countryNoneFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun pays trouvé.'**
  String get countryNoneFound;

  /// No description provided for @presenceSomeone.
  ///
  /// In fr, this message translates to:
  /// **'Quelqu\'un'**
  String get presenceSomeone;

  /// No description provided for @atTime.
  ///
  /// In fr, this message translates to:
  /// **'à {time}'**
  String atTime(String time);

  /// No description provided for @dateAtTime.
  ///
  /// In fr, this message translates to:
  /// **'{date} à {time}'**
  String dateAtTime(String date, String time);

  /// No description provided for @truthAskedTo.
  ///
  /// In fr, this message translates to:
  /// **'À {name}'**
  String truthAskedTo(String name);

  /// No description provided for @devicesNoPushHere.
  ///
  /// In fr, this message translates to:
  /// **'Cet appareil ne reçoit pas les notifications.'**
  String get devicesNoPushHere;

  /// No description provided for @devicesNoPushHereBody.
  ///
  /// In fr, this message translates to:
  /// **'Il n\'a pas pu s\'enregistrer auprès du service de notifications. Touche pour réessayer.'**
  String get devicesNoPushHereBody;

  /// No description provided for @devicesRetryDone.
  ///
  /// In fr, this message translates to:
  /// **'Cet appareil reçoit désormais les notifications.'**
  String get devicesRetryDone;

  /// No description provided for @devicesRetryFailed.
  ///
  /// In fr, this message translates to:
  /// **'Toujours pas d\'enregistrement possible — réessaie plus tard.'**
  String get devicesRetryFailed;

  /// No description provided for @chatsProfileMissing.
  ///
  /// In fr, this message translates to:
  /// **'Profil indisponible — vérifie ta connexion, puis réessaie.'**
  String get chatsProfileMissing;

  /// No description provided for @recSlideToCancel.
  ///
  /// In fr, this message translates to:
  /// **'Glisse pour annuler'**
  String get recSlideToCancel;

  /// No description provided for @recReleaseToCancel.
  ///
  /// In fr, this message translates to:
  /// **'Relâcher pour annuler'**
  String get recReleaseToCancel;

  /// No description provided for @recLocked.
  ///
  /// In fr, this message translates to:
  /// **'Verrouillé'**
  String get recLocked;

  /// No description provided for @recSlideUpToLock.
  ///
  /// In fr, this message translates to:
  /// **'Glisser vers le haut pour verrouiller'**
  String get recSlideUpToLock;

  /// No description provided for @recDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer l\'enregistrement'**
  String get recDelete;

  /// No description provided for @recHoldToRecord.
  ///
  /// In fr, this message translates to:
  /// **'Maintenir pour enregistrer'**
  String get recHoldToRecord;

  /// No description provided for @composerViewOnce.
  ///
  /// In fr, this message translates to:
  /// **'Vue unique'**
  String get composerViewOnce;

  /// No description provided for @composerViewOnceOn.
  ///
  /// In fr, this message translates to:
  /// **'Vue unique activée — la photo disparaîtra après avoir été ouverte.'**
  String get composerViewOnceOn;

  /// No description provided for @composerViewOnceOff.
  ///
  /// In fr, this message translates to:
  /// **'Vue unique désactivée.'**
  String get composerViewOnceOff;

  /// No description provided for @channelSuggestedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Des chaînes à suivre'**
  String get channelSuggestedTitle;

  /// No description provided for @channelSuggestedBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu n\'en suis aucune pour l\'instant. En voici quelques-unes.'**
  String get channelSuggestedBody;

  /// No description provided for @channelSuggestedNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune chaîne à proposer pour le moment.'**
  String get channelSuggestedNone;

  /// No description provided for @channelFollowed.
  ///
  /// In fr, this message translates to:
  /// **'Abonné à « {name} »'**
  String channelFollowed(String name);

  /// No description provided for @channelFollowFailed.
  ///
  /// In fr, this message translates to:
  /// **'Abonnement impossible — vérifie ta connexion.'**
  String get channelFollowFailed;

  /// No description provided for @certifyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Chaîne certifiée'**
  String get certifyTitle;

  /// No description provided for @certifyWhyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Un badge, et la tête des suggestions'**
  String get certifyWhyTitle;

  /// No description provided for @certifyWhyBody.
  ///
  /// In fr, this message translates to:
  /// **'Les chaînes certifiées apparaissent en premier à qui cherche quoi suivre, et le badge se voit sur chacune de tes publications.'**
  String get certifyWhyBody;

  /// No description provided for @certifyReviewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Un examen, pas un achat'**
  String get certifyReviewTitle;

  /// No description provided for @certifyReviewBody.
  ///
  /// In fr, this message translates to:
  /// **'Notre équipe lit ta chaîne avant d\'accorder le badge. Un badge qui s\'achète sans regard ne vaudrait rien — c\'est ce qui fait sa valeur.'**
  String get certifyReviewBody;

  /// No description provided for @certifyRefundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refusée ? Tu es remboursé'**
  String get certifyRefundTitle;

  /// No description provided for @certifyRefundBody.
  ///
  /// In fr, this message translates to:
  /// **'Si le badge ne peut pas être accordé, contacte-nous : la somme t\'est rendue.'**
  String get certifyRefundBody;

  /// No description provided for @certifyRenewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Un abonnement, pas un acquis'**
  String get certifyRenewTitle;

  /// No description provided for @certifyRenewBody.
  ///
  /// In fr, this message translates to:
  /// **'Le badge dure le temps de la formule choisie. Renouveler avant l\'échéance prolonge sans rien perdre.'**
  String get certifyRenewBody;

  /// No description provided for @certifyPlanMonthly.
  ///
  /// In fr, this message translates to:
  /// **'Mensuel — 3 000 FCFA'**
  String get certifyPlanMonthly;

  /// No description provided for @certifyPlanAnnual.
  ///
  /// In fr, this message translates to:
  /// **'Annuel — 30 000 FCFA (deux mois offerts)'**
  String get certifyPlanAnnual;

  /// No description provided for @certifyAction.
  ///
  /// In fr, this message translates to:
  /// **'Payer et envoyer la demande'**
  String get certifyAction;

  /// No description provided for @certifyPending.
  ///
  /// In fr, this message translates to:
  /// **'Ta demande part à l\'équipe dès la confirmation du paiement.'**
  String get certifyPending;

  /// No description provided for @certifyFailed.
  ///
  /// In fr, this message translates to:
  /// **'Demande impossible — réessaie.'**
  String get certifyFailed;

  /// No description provided for @certifyAlready.
  ///
  /// In fr, this message translates to:
  /// **'Cette chaîne est certifiée'**
  String get certifyAlready;

  /// No description provided for @certifyTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Faire certifier cette chaîne'**
  String get certifyTooltip;

  /// No description provided for @chatsStartTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commence une discussion'**
  String get chatsStartTitle;

  /// No description provided for @chatsStartBody.
  ///
  /// In fr, this message translates to:
  /// **'Tes contacts sont déjà sur Pokou. Touche un nom pour lui écrire.'**
  String get chatsStartBody;

  /// No description provided for @chatsSeeAllContacts.
  ///
  /// In fr, this message translates to:
  /// **'Voir tous mes contacts'**
  String get chatsSeeAllContacts;

  /// No description provided for @chatsNoNetworkTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tes proches ne sont pas encore sur Pokou'**
  String get chatsNoNetworkTitle;

  /// No description provided for @chatsNoNetworkBody.
  ///
  /// In fr, this message translates to:
  /// **'Invite quelqu\'un, ou suis une chaîne en attendant qu\'on te réponde.'**
  String get chatsNoNetworkBody;

  /// No description provided for @chatsInviteContacts.
  ///
  /// In fr, this message translates to:
  /// **'Inviter des contacts'**
  String get chatsInviteContacts;

  /// No description provided for @chatsDiscoverChannels.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir des chaînes'**
  String get chatsDiscoverChannels;

  /// No description provided for @e2eeEncrypted.
  ///
  /// In fr, this message translates to:
  /// **'Chiffré de bout en bout'**
  String get e2eeEncrypted;

  /// No description provided for @e2eeNotEncrypted.
  ///
  /// In fr, this message translates to:
  /// **'Non chiffré'**
  String get e2eeNotEncrypted;

  /// No description provided for @e2eeNotEncryptedBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne doit mettre Pokou à jour pour le chiffrement.'**
  String get e2eeNotEncryptedBody;

  /// No description provided for @e2eeIdentityChangedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Les informations de sécurité de ce contact ont changé'**
  String get e2eeIdentityChangedTitle;

  /// No description provided for @e2eeIdentityChangedBody.
  ///
  /// In fr, this message translates to:
  /// **'La clé de sécurité de {name} a changé (nouveau téléphone ou réinstallation). En cas de doute, vérifie avec {name}.'**
  String e2eeIdentityChangedBody(String name);

  /// No description provided for @e2eeIdentityAccept.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai vérifié, continuer'**
  String get e2eeIdentityAccept;

  /// No description provided for @e2eeBlockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Message non envoyé'**
  String get e2eeBlockedTitle;

  /// No description provided for @e2eeBlockedLookup.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de récupérer la clé de chiffrement. Le message n\'a pas été envoyé — Pokou ne l\'enverra jamais en clair à ton insu.'**
  String get e2eeBlockedLookup;

  /// No description provided for @e2eeBlockedInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La clé reçue est inexploitable. Le message n\'a pas été envoyé, par précaution.'**
  String get e2eeBlockedInvalid;

  /// No description provided for @e2eeBlockedIdentity.
  ///
  /// In fr, this message translates to:
  /// **'La clé de ce contact a changé. Vérifie son identité avant d\'envoyer.'**
  String get e2eeBlockedIdentity;

  /// No description provided for @e2eeBlockedCrypto.
  ///
  /// In fr, this message translates to:
  /// **'Le chiffrement a échoué. Le message n\'a pas été envoyé.'**
  String get e2eeBlockedCrypto;

  /// No description provided for @e2eeRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get e2eeRetry;

  /// No description provided for @profileTheme.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get profileTheme;

  /// No description provided for @themeSystem.
  ///
  /// In fr, this message translates to:
  /// **'Comme le téléphone'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get themeDark;

  /// No description provided for @themeHint.
  ///
  /// In fr, this message translates to:
  /// **'Le mode sombre repose les yeux le soir et économise la batterie sur les écrans OLED.'**
  String get themeHint;

  /// No description provided for @a11yBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get a11yBack;

  /// No description provided for @a11yRefresh.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get a11yRefresh;

  /// No description provided for @a11yMoreOptions.
  ///
  /// In fr, this message translates to:
  /// **'Plus d\'options'**
  String get a11yMoreOptions;

  /// No description provided for @a11yVoiceCall.
  ///
  /// In fr, this message translates to:
  /// **'Appel audio'**
  String get a11yVoiceCall;

  /// No description provided for @a11yVideoCall.
  ///
  /// In fr, this message translates to:
  /// **'Appel vidéo'**
  String get a11yVideoCall;

  /// No description provided for @a11yAttach.
  ///
  /// In fr, this message translates to:
  /// **'Joindre un fichier'**
  String get a11yAttach;

  /// No description provided for @a11yRate.
  ///
  /// In fr, this message translates to:
  /// **'Noter'**
  String get a11yRate;

  /// No description provided for @a11yAudioLevel.
  ///
  /// In fr, this message translates to:
  /// **'Niveau sonore'**
  String get a11yAudioLevel;

  /// No description provided for @marketCreateAd.
  ///
  /// In fr, this message translates to:
  /// **'Créer une publicité'**
  String get marketCreateAd;

  /// No description provided for @adSponsored.
  ///
  /// In fr, this message translates to:
  /// **'Sponsorisé'**
  String get adSponsored;

  /// No description provided for @adYours.
  ///
  /// In fr, this message translates to:
  /// **'Ta publicité'**
  String get adYours;

  /// No description provided for @adContact.
  ///
  /// In fr, this message translates to:
  /// **'Contacter'**
  String get adContact;

  /// No description provided for @adContactFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de contacter l\'annonceur.'**
  String get adContactFailed;

  /// No description provided for @mediaSaveToPhone.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer sur le téléphone'**
  String get mediaSaveToPhone;

  /// No description provided for @mediaUndecryptable.
  ///
  /// In fr, this message translates to:
  /// **'Pièce jointe chiffrée illisible sur ce téléphone.'**
  String get mediaUndecryptable;

  /// No description provided for @mediaSaved.
  ///
  /// In fr, this message translates to:
  /// **'Enregistré dans ta galerie'**
  String get mediaSaved;

  /// No description provided for @mediaExported.
  ///
  /// In fr, this message translates to:
  /// **'Choisis où l\'enregistrer'**
  String get mediaExported;

  /// No description provided for @mediaSavePermission.
  ///
  /// In fr, this message translates to:
  /// **'Pokou a besoin d\'accéder à tes photos pour enregistrer ce fichier.'**
  String get mediaSavePermission;

  /// No description provided for @mediaSaveNoSpace.
  ///
  /// In fr, this message translates to:
  /// **'Pas assez d\'espace sur le téléphone.'**
  String get mediaSaveNoSpace;

  /// No description provided for @mediaSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrement impossible.'**
  String get mediaSaveFailed;

  /// No description provided for @composerEmoji.
  ///
  /// In fr, this message translates to:
  /// **'Emojis'**
  String get composerEmoji;

  /// No description provided for @convAttachGif.
  ///
  /// In fr, this message translates to:
  /// **'GIF'**
  String get convAttachGif;

  /// No description provided for @stickerTabEmoji.
  ///
  /// In fr, this message translates to:
  /// **'Emoji'**
  String get stickerTabEmoji;

  /// No description provided for @stickerTabStickers.
  ///
  /// In fr, this message translates to:
  /// **'Stickers'**
  String get stickerTabStickers;

  /// No description provided for @stickerSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un sticker'**
  String get stickerSearchHint;

  /// No description provided for @stickerRecents.
  ///
  /// In fr, this message translates to:
  /// **'Récents'**
  String get stickerRecents;

  /// No description provided for @stickerFavorites.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get stickerFavorites;

  /// No description provided for @stickerNoResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucun sticker trouvé'**
  String get stickerNoResult;

  /// No description provided for @stickerEmptyPanel.
  ///
  /// In fr, this message translates to:
  /// **'Aucun sticker pour l\'instant'**
  String get stickerEmptyPanel;

  /// No description provided for @stickerBrowsePacks.
  ///
  /// In fr, this message translates to:
  /// **'Parcourir les packs'**
  String get stickerBrowsePacks;

  /// No description provided for @stickerManagePacks.
  ///
  /// In fr, this message translates to:
  /// **'Gérer les packs'**
  String get stickerManagePacks;

  /// No description provided for @stickerPacksTitle.
  ///
  /// In fr, this message translates to:
  /// **'Packs de stickers'**
  String get stickerPacksTitle;

  /// No description provided for @stickerPackAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get stickerPackAdd;

  /// No description provided for @stickerPackAdded.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté'**
  String get stickerPackAdded;

  /// No description provided for @stickerPackRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get stickerPackRemove;

  /// No description provided for @stickerPackDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le pack'**
  String get stickerPackDelete;

  /// No description provided for @stickerPackDeleteConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce pack et tous ses stickers ?'**
  String get stickerPackDeleteConfirm;

  /// No description provided for @stickerMyPackName.
  ///
  /// In fr, this message translates to:
  /// **'Mes stickers'**
  String get stickerMyPackName;

  /// No description provided for @stickerCreateFromPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Créer depuis une photo'**
  String get stickerCreateFromPhoto;

  /// No description provided for @stickerCreated.
  ///
  /// In fr, this message translates to:
  /// **'Sticker ajouté à tes stickers'**
  String get stickerCreated;

  /// No description provided for @stickerLimitReached.
  ///
  /// In fr, this message translates to:
  /// **'Ton pack personnel est plein'**
  String get stickerLimitReached;

  /// No description provided for @stickerSendFailed.
  ///
  /// In fr, this message translates to:
  /// **'Sticker non envoyé — réessaie'**
  String get stickerSendFailed;

  /// No description provided for @stickerLabel.
  ///
  /// In fr, this message translates to:
  /// **'Sticker'**
  String get stickerLabel;

  /// No description provided for @stickerFavoriteAdded.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté aux favoris'**
  String get stickerFavoriteAdded;

  /// No description provided for @stickerFavoriteRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Retiré des favoris'**
  String get stickerFavoriteRemoved;

  /// No description provided for @stickerStoreEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun pack disponible pour l\'instant'**
  String get stickerStoreEmpty;

  /// No description provided for @stickerSaveToMine.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à mes stickers'**
  String get stickerSaveToMine;

  /// No description provided for @stickerSaved.
  ///
  /// In fr, this message translates to:
  /// **'Sticker ajouté à tes stickers'**
  String get stickerSaved;

  /// No description provided for @navBaba.
  ///
  /// In fr, this message translates to:
  /// **'Baba'**
  String get navBaba;

  /// No description provided for @appBarOnline.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get appBarOnline;

  /// No description provided for @appBarOffline.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne'**
  String get appBarOffline;

  /// No description provided for @marketNegotiate.
  ///
  /// In fr, this message translates to:
  /// **'Négocier'**
  String get marketNegotiate;

  /// No description provided for @callsCallBack.
  ///
  /// In fr, this message translates to:
  /// **'Rappeler'**
  String get callsCallBack;

  /// No description provided for @callsFilterMissed.
  ///
  /// In fr, this message translates to:
  /// **'Manqués'**
  String get callsFilterMissed;

  /// No description provided for @callsFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get callsFilterAll;

  /// No description provided for @chatsFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get chatsFilterAll;

  /// No description provided for @chatsFilterUnread.
  ///
  /// In fr, this message translates to:
  /// **'Non lues'**
  String get chatsFilterUnread;

  /// No description provided for @chatsFilterGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get chatsFilterGroups;

  /// No description provided for @chatsSearchOrAsk.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher ou demander à Baba…'**
  String get chatsSearchOrAsk;

  /// No description provided for @convEncryptedHint.
  ///
  /// In fr, this message translates to:
  /// **'Message chiffré…'**
  String get convEncryptedHint;

  /// No description provided for @chatsArchivedSection.
  ///
  /// In fr, this message translates to:
  /// **'Discussions archivées'**
  String get chatsArchivedSection;

  /// No description provided for @statusMineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon statut'**
  String get statusMineTitle;

  /// No description provided for @statusMineBody.
  ///
  /// In fr, this message translates to:
  /// **'Touche pour ajouter un statut'**
  String get statusMineBody;

  /// No description provided for @statusMineVisibility.
  ///
  /// In fr, this message translates to:
  /// **'Visible par : Mes contacts'**
  String get statusMineVisibility;

  /// No description provided for @callLeaveConference.
  ///
  /// In fr, this message translates to:
  /// **'Quitter la conférence'**
  String get callLeaveConference;

  /// No description provided for @callQualityExcellent.
  ///
  /// In fr, this message translates to:
  /// **'Excellent'**
  String get callQualityExcellent;

  /// No description provided for @callQualityGood.
  ///
  /// In fr, this message translates to:
  /// **'Correct'**
  String get callQualityGood;

  /// No description provided for @callQualityPoor.
  ///
  /// In fr, this message translates to:
  /// **'Faible'**
  String get callQualityPoor;

  /// No description provided for @callYouShort.
  ///
  /// In fr, this message translates to:
  /// **'Toi'**
  String get callYouShort;

  /// No description provided for @callMutedShort.
  ///
  /// In fr, this message translates to:
  /// **'Coupé'**
  String get callMutedShort;

  /// No description provided for @callMuteLabel.
  ///
  /// In fr, this message translates to:
  /// **'Micro'**
  String get callMuteLabel;

  /// No description provided for @callCameraLabel.
  ///
  /// In fr, this message translates to:
  /// **'Caméra'**
  String get callCameraLabel;

  /// No description provided for @callSpeakerLabel.
  ///
  /// In fr, this message translates to:
  /// **'Haut-parleur'**
  String get callSpeakerLabel;

  /// No description provided for @callFlipCamera.
  ///
  /// In fr, this message translates to:
  /// **'Retourner la caméra'**
  String get callFlipCamera;

  /// No description provided for @callFlipCameraFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de changer de caméra.'**
  String get callFlipCameraFailed;

  /// No description provided for @callNoAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Pas de réponse.'**
  String get callNoAnswer;

  /// No description provided for @callOngoingBanner.
  ///
  /// In fr, this message translates to:
  /// **'Appel en cours · {duration} — toucher pour revenir'**
  String callOngoingBanner(String duration);

  /// No description provided for @callOngoingBannerRinging.
  ///
  /// In fr, this message translates to:
  /// **'Appel en cours — toucher pour revenir'**
  String get callOngoingBannerRinging;

  /// No description provided for @callHangUp.
  ///
  /// In fr, this message translates to:
  /// **'Raccrocher'**
  String get callHangUp;

  /// No description provided for @callInviteLabel.
  ///
  /// In fr, this message translates to:
  /// **'Inviter'**
  String get callInviteLabel;

  /// No description provided for @e2eeReassurance.
  ///
  /// In fr, this message translates to:
  /// **'Chiffré de bout en bout : personne d’autre, pas même Pokou, ne peut lire ces messages.'**
  String get e2eeReassurance;

  /// No description provided for @chatsEncryptionFooter.
  ///
  /// In fr, this message translates to:
  /// **'Tes discussions sont chiffrées de bout en bout.'**
  String get chatsEncryptionFooter;

  /// No description provided for @callsRecentSection.
  ///
  /// In fr, this message translates to:
  /// **'RÉCENTS'**
  String get callsRecentSection;

  /// No description provided for @callsGroupChip.
  ///
  /// In fr, this message translates to:
  /// **'Groupe'**
  String get callsGroupChip;

  /// No description provided for @callGroupNotEncrypted.
  ///
  /// In fr, this message translates to:
  /// **'Appel de groupe standard — non chiffré de bout en bout'**
  String get callGroupNotEncrypted;

  /// No description provided for @marketCatalogueSeeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir'**
  String get marketCatalogueSeeAll;

  /// No description provided for @marketCatalogueOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir mon catalogue'**
  String get marketCatalogueOpen;

  /// No description provided for @marketCatalogueTotal.
  ///
  /// In fr, this message translates to:
  /// **'Annonces'**
  String get marketCatalogueTotal;

  /// No description provided for @marketCatalogueOnline.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get marketCatalogueOnline;

  /// No description provided for @marketCatalogueBoostedLabel.
  ///
  /// In fr, this message translates to:
  /// **'Boostées'**
  String get marketCatalogueBoostedLabel;

  /// No description provided for @marketCatalogueWithdrawn.
  ///
  /// In fr, this message translates to:
  /// **'Retirées'**
  String get marketCatalogueWithdrawn;

  /// No description provided for @marketFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get marketFilterAll;

  /// No description provided for @marketCertifiedSellers.
  ///
  /// In fr, this message translates to:
  /// **'Vendeurs certifiés'**
  String get marketCertifiedSellers;

  /// No description provided for @marketCatalogueNoneInFilter.
  ///
  /// In fr, this message translates to:
  /// **'Aucune annonce dans ce filtre.'**
  String get marketCatalogueNoneInFilter;

  /// No description provided for @marketStatusModerated.
  ///
  /// In fr, this message translates to:
  /// **'Retirée du marché'**
  String get marketStatusModerated;

  /// No description provided for @marketStatusModeratedBody.
  ///
  /// In fr, this message translates to:
  /// **'Elle n\'est plus visible par les acheteurs. Écris au support si tu penses que c\'est une erreur.'**
  String get marketStatusModeratedBody;

  /// No description provided for @callsFilterDirect.
  ///
  /// In fr, this message translates to:
  /// **'En tête-à-tête'**
  String get callsFilterDirect;

  /// No description provided for @profileMyAccount.
  ///
  /// In fr, this message translates to:
  /// **'Mon compte'**
  String get profileMyAccount;

  /// No description provided for @profileVerifyAccount.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier mon compte'**
  String get profileVerifyAccount;

  /// No description provided for @profileVerifyAccountBody.
  ///
  /// In fr, this message translates to:
  /// **'Obtiens le badge vendeur vérifié d\'Assimé'**
  String get profileVerifyAccountBody;

  /// No description provided for @profileCertificationPending.
  ///
  /// In fr, this message translates to:
  /// **'Certification en cours'**
  String get profileCertificationPending;

  /// No description provided for @profileCertificationPendingBody.
  ///
  /// In fr, this message translates to:
  /// **'Ta demande est en cours d\'examen.'**
  String get profileCertificationPendingBody;

  /// No description provided for @profileCertificationActive.
  ///
  /// In fr, this message translates to:
  /// **'Compte certifié'**
  String get profileCertificationActive;

  /// No description provided for @profileCertificationActiveBody.
  ///
  /// In fr, this message translates to:
  /// **'Le badge de certification apparaît à côté de votre nom.'**
  String get profileCertificationActiveBody;

  /// No description provided for @profileSellerCertified.
  ///
  /// In fr, this message translates to:
  /// **'Vendeur vérifié'**
  String get profileSellerCertified;

  /// No description provided for @profileSellerCertifiedUntil.
  ///
  /// In fr, this message translates to:
  /// **'Badge vendeur actif jusqu\'au {date}.'**
  String profileSellerCertifiedUntil(String date);

  /// No description provided for @verifPlanLabel.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ta formule'**
  String get verifPlanLabel;

  /// No description provided for @callEventAudio.
  ///
  /// In fr, this message translates to:
  /// **'Appel audio'**
  String get callEventAudio;

  /// No description provided for @callEventVideo.
  ///
  /// In fr, this message translates to:
  /// **'Appel vidéo'**
  String get callEventVideo;

  /// No description provided for @callEventGroup.
  ///
  /// In fr, this message translates to:
  /// **'Appel de groupe'**
  String get callEventGroup;

  /// No description provided for @callEventMissed.
  ///
  /// In fr, this message translates to:
  /// **'Appel manqué'**
  String get callEventMissed;

  /// No description provided for @callEventNoAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Sans réponse'**
  String get callEventNoAnswer;

  /// No description provided for @callEventDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Refusé'**
  String get callEventDeclined;

  /// No description provided for @callEventYouDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Tu as refusé'**
  String get callEventYouDeclined;

  /// No description provided for @callEventEnded.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get callEventEnded;

  /// No description provided for @callEventSeconds.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 s} other{{count} s}}'**
  String callEventSeconds(num count);

  /// No description provided for @callEventMinutes.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 min} other{{count} min}}'**
  String callEventMinutes(num count);

  /// No description provided for @callEventHours.
  ///
  /// In fr, this message translates to:
  /// **'{hours} h {minutes}'**
  String callEventHours(Object hours, Object minutes);

  /// No description provided for @callEventParticipants.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 participant} other{{count} participants}}'**
  String callEventParticipants(num count);

  /// No description provided for @mediaCall.
  ///
  /// In fr, this message translates to:
  /// **'Appel'**
  String get mediaCall;

  /// No description provided for @mediaSticker.
  ///
  /// In fr, this message translates to:
  /// **'Sticker'**
  String get mediaSticker;

  /// No description provided for @identityVerifiedAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte certifié'**
  String get identityVerifiedAccount;

  /// No description provided for @privacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité'**
  String get privacyTitle;

  /// No description provided for @privacyIntro.
  ///
  /// In fr, this message translates to:
  /// **'Ces réglages sont appliqués par le serveur : ce que tu masques n\'est pas envoyé aux autres, pas seulement caché dans l\'application.'**
  String get privacyIntro;

  /// No description provided for @privacySectionWhoSees.
  ///
  /// In fr, this message translates to:
  /// **'Qui peut voir mes informations'**
  String get privacySectionWhoSees;

  /// No description provided for @privacySectionMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get privacySectionMessages;

  /// No description provided for @privacySectionGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get privacySectionGroups;

  /// No description provided for @privacyLastSeen.
  ///
  /// In fr, this message translates to:
  /// **'Dernière activité'**
  String get privacyLastSeen;

  /// No description provided for @privacyLastSeenBody.
  ///
  /// In fr, this message translates to:
  /// **'À quelle heure tu étais connecté pour la dernière fois.'**
  String get privacyLastSeenBody;

  /// No description provided for @privacyOnline.
  ///
  /// In fr, this message translates to:
  /// **'Présence en ligne'**
  String get privacyOnline;

  /// No description provided for @privacyOnlineBody.
  ///
  /// In fr, this message translates to:
  /// **'Le point vert qui dit que tu es joignable maintenant. Indépendant de la dernière activité.'**
  String get privacyOnlineBody;

  /// No description provided for @privacyProfilePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo de profil'**
  String get privacyProfilePhoto;

  /// No description provided for @privacyProfilePhotoBody.
  ///
  /// In fr, this message translates to:
  /// **'Ta photo, partout où elle apparaît.'**
  String get privacyProfilePhotoBody;

  /// No description provided for @privacyProfileInfo.
  ///
  /// In fr, this message translates to:
  /// **'Informations du profil'**
  String get privacyProfileInfo;

  /// No description provided for @privacyProfileInfoBody.
  ///
  /// In fr, this message translates to:
  /// **'Ta description et ce que tu as renseigné sur toi.'**
  String get privacyProfileInfoBody;

  /// No description provided for @privacyReadReceipts.
  ///
  /// In fr, this message translates to:
  /// **'Confirmations de lecture'**
  String get privacyReadReceipts;

  /// No description provided for @privacyReadReceiptsBody.
  ///
  /// In fr, this message translates to:
  /// **'Les désactiver te prive aussi de celles des autres. Les accusés de réception (une coche) restent visibles.'**
  String get privacyReadReceiptsBody;

  /// No description provided for @privacyGroupInvites.
  ///
  /// In fr, this message translates to:
  /// **'Qui peut m\'inviter dans un groupe'**
  String get privacyGroupInvites;

  /// No description provided for @privacyGroupInvitesBody.
  ///
  /// In fr, this message translates to:
  /// **'Les autres t’envoient une invitation : tu gardes le dernier mot sur chacune.'**
  String get privacyGroupInvitesBody;

  /// No description provided for @privacyGroupMembership.
  ///
  /// In fr, this message translates to:
  /// **'Visibilité de mon appartenance aux groupes'**
  String get privacyGroupMembership;

  /// No description provided for @privacyGroupMembershipBody.
  ///
  /// In fr, this message translates to:
  /// **'Qui peut voir dans quels groupes tu es. Les membres d\'un groupe continuent de se connaître entre eux.'**
  String get privacyGroupMembershipBody;

  /// No description provided for @privacyEveryone.
  ///
  /// In fr, this message translates to:
  /// **'Tout le monde'**
  String get privacyEveryone;

  /// No description provided for @privacyMyContacts.
  ///
  /// In fr, this message translates to:
  /// **'Mes contacts'**
  String get privacyMyContacts;

  /// No description provided for @privacyNobody.
  ///
  /// In fr, this message translates to:
  /// **'Personne'**
  String get privacyNobody;

  /// No description provided for @privacySaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Réglage non enregistré — réessaie.'**
  String get privacySaveFailed;

  /// No description provided for @privacyUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Réglages de confidentialité indisponibles.'**
  String get privacyUnavailable;

  /// No description provided for @privacyStatusesNote.
  ///
  /// In fr, this message translates to:
  /// **'La confidentialité des statuts se règle depuis l\'onglet Statuts, où tu peux aussi exclure des personnes précises.'**
  String get privacyStatusesNote;

  /// No description provided for @groupInvitesSent.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune invitation envoyée} =1{Invitation envoyée} other{{count} invitations envoyées}}'**
  String groupInvitesSent(num count);

  /// No description provided for @groupInvitationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Invitation à un groupe'**
  String get groupInvitationTitle;

  /// No description provided for @groupInvitationFrom.
  ///
  /// In fr, this message translates to:
  /// **'{name} t\'invite'**
  String groupInvitationFrom(Object name);

  /// No description provided for @groupInvitationMembers.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 membre} other{{count} membres}}'**
  String groupInvitationMembers(num count);

  /// No description provided for @groupInvitationAccept.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre'**
  String get groupInvitationAccept;

  /// No description provided for @groupInvitationReject.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get groupInvitationReject;

  /// No description provided for @groupInvitationExpires.
  ///
  /// In fr, this message translates to:
  /// **'Expire dans {hours} h'**
  String groupInvitationExpires(Object hours);

  /// No description provided for @groupInvitationExpiresSoon.
  ///
  /// In fr, this message translates to:
  /// **'Expire bientôt'**
  String get groupInvitationExpiresSoon;

  /// No description provided for @groupInvitationsHeader.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 invitation} other{{count} invitations}}'**
  String groupInvitationsHeader(num count);

  /// No description provided for @groupInvitationFailed.
  ///
  /// In fr, this message translates to:
  /// **'Action impossible — l\'invitation n\'est peut-être plus valable.'**
  String get groupInvitationFailed;

  /// No description provided for @mediaStatePreparing.
  ///
  /// In fr, this message translates to:
  /// **'Préparation…'**
  String get mediaStatePreparing;

  /// No description provided for @mediaStateSending.
  ///
  /// In fr, this message translates to:
  /// **'Envoi…'**
  String get mediaStateSending;

  /// No description provided for @mediaStateSendingPercent.
  ///
  /// In fr, this message translates to:
  /// **'Envoi · {percent} %'**
  String mediaStateSendingPercent(Object percent);

  /// No description provided for @mediaStateWaitingNetwork.
  ///
  /// In fr, this message translates to:
  /// **'En attente de connexion'**
  String get mediaStateWaitingNetwork;

  /// No description provided for @mediaStateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Envoi impossible'**
  String get mediaStateFailed;

  /// No description provided for @mediaStateFileGone.
  ///
  /// In fr, this message translates to:
  /// **'Fichier introuvable sur cet appareil'**
  String get mediaStateFileGone;

  /// No description provided for @channelPrivateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Chaîne privée'**
  String get channelPrivateLabel;

  /// No description provided for @channelPrivateBody.
  ///
  /// In fr, this message translates to:
  /// **'Introuvable par la recherche. Seules les personnes à qui tu donnes le lien peuvent la rejoindre et lire ses publications. Ce choix ne pourra pas être modifié ensuite.'**
  String get channelPrivateBody;

  /// No description provided for @channelPrivateBadge.
  ///
  /// In fr, this message translates to:
  /// **'Privée'**
  String get channelPrivateBadge;

  /// No description provided for @mahizuConnectTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connecte ton compte Mahizu'**
  String get mahizuConnectTitle;

  /// No description provided for @mahizuConnectBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'assistant est un service Mahizu, distinct de Pokou. Pour l\'utiliser, rattache ton compte Mahizu : un code sera envoyé au {phone}.'**
  String mahizuConnectBody(String phone);

  /// No description provided for @mahizuSendCode.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir le code'**
  String get mahizuSendCode;

  /// No description provided for @mahizuCodeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code reçu'**
  String get mahizuCodeLabel;

  /// No description provided for @mahizuPinLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code de ton compte Mahizu'**
  String get mahizuPinLabel;

  /// No description provided for @mahizuConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Connecter'**
  String get mahizuConfirm;

  /// No description provided for @mahizuRestart.
  ///
  /// In fr, this message translates to:
  /// **'Recommencer'**
  String get mahizuRestart;

  /// No description provided for @navHome.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get navHome;

  /// No description provided for @navKory.
  ///
  /// In fr, this message translates to:
  /// **'Kory'**
  String get navKory;

  /// No description provided for @navMore.
  ///
  /// In fr, this message translates to:
  /// **'Plus'**
  String get navMore;

  /// No description provided for @homeGreeting.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {name}'**
  String homeGreeting(String name);

  /// No description provided for @homeSeeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir'**
  String get homeSeeAll;

  /// No description provided for @homeNoChats.
  ///
  /// In fr, this message translates to:
  /// **'Aucune discussion pour l\'instant'**
  String get homeNoChats;

  /// No description provided for @homeKoryEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune cagnotte en cours'**
  String get homeKoryEmpty;

  /// No description provided for @homeSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une discussion'**
  String get homeSearchHint;

  /// No description provided for @moreCertifiedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié'**
  String get moreCertifiedTitle;

  /// No description provided for @moreCertifiedSub.
  ///
  /// In fr, this message translates to:
  /// **'Nom vérifié et mode preuve · essai d’un mois'**
  String get moreCertifiedSub;

  /// No description provided for @accountEmailTitle.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get accountEmailTitle;

  /// No description provided for @accountEmailSub.
  ///
  /// In fr, this message translates to:
  /// **'Facultative · pour te joindre en cas de besoin'**
  String get accountEmailSub;

  /// No description provided for @accountEmailAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get accountEmailAdd;

  /// No description provided for @accountEmailHint.
  ///
  /// In fr, this message translates to:
  /// **'ton.adresse@exemple.com'**
  String get accountEmailHint;

  /// No description provided for @accountEmailSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get accountEmailSave;

  /// No description provided for @accountEmailRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer l’adresse'**
  String get accountEmailRemove;

  /// No description provided for @accountEmailSaved.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail enregistrée.'**
  String get accountEmailSaved;

  /// No description provided for @accountEmailRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail retirée.'**
  String get accountEmailRemoved;

  /// No description provided for @moreCertifiedBody.
  ///
  /// In fr, this message translates to:
  /// **'Identité vérifiée et mode preuve : bientôt disponible.'**
  String get moreCertifiedBody;

  /// No description provided for @moreSectionServices.
  ///
  /// In fr, this message translates to:
  /// **'Services'**
  String get moreSectionServices;

  /// No description provided for @moreSectionSettings.
  ///
  /// In fr, this message translates to:
  /// **'Réglages'**
  String get moreSectionSettings;

  /// No description provided for @moreAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte et sécurité'**
  String get moreAccount;

  /// No description provided for @moreEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get moreEdit;

  /// No description provided for @koryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Kory'**
  String get koryTitle;

  /// No description provided for @korySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes & tontines'**
  String get korySubtitle;

  /// No description provided for @koryMyPots.
  ///
  /// In fr, this message translates to:
  /// **'Mes cagnottes'**
  String get koryMyPots;

  /// No description provided for @koryMonthTotal.
  ///
  /// In fr, this message translates to:
  /// **'Mes contributions confirmées ce mois-ci'**
  String get koryMonthTotal;

  /// No description provided for @koryNoMoney.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne touche pas l\'argent : il va directement de ton compte Mobile Money à celui du collecteur.'**
  String get koryNoMoney;

  /// No description provided for @koryCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer une cagnotte'**
  String get koryCreate;

  /// No description provided for @koryJoin.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre'**
  String get koryJoin;

  /// No description provided for @koryJournalTab.
  ///
  /// In fr, this message translates to:
  /// **'Journal'**
  String get koryJournalTab;

  /// No description provided for @koryJoinTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre avec un code'**
  String get koryJoinTitle;

  /// No description provided for @koryJoinHint.
  ///
  /// In fr, this message translates to:
  /// **'Code de la cagnotte'**
  String get koryJoinHint;

  /// No description provided for @koryJoinUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Code inconnu ou cagnotte clôturée.'**
  String get koryJoinUnknown;

  /// No description provided for @koryNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune cagnotte en cours'**
  String get koryNone;

  /// No description provided for @koryNoneBody.
  ///
  /// In fr, this message translates to:
  /// **'Crée une cagnotte pour un mariage, un baptême ou une cotisation, ou rejoins-en une avec son code.'**
  String get koryNoneBody;

  /// No description provided for @koryUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Kory est indisponible'**
  String get koryUnavailable;

  /// No description provided for @koryKindCagnotte.
  ///
  /// In fr, this message translates to:
  /// **'Cagnotte'**
  String get koryKindCagnotte;

  /// No description provided for @koryKindCotisation.
  ///
  /// In fr, this message translates to:
  /// **'Cotisation'**
  String get koryKindCotisation;

  /// No description provided for @koryTotalConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Total confirmé'**
  String get koryTotalConfirmed;

  /// No description provided for @koryGoal.
  ///
  /// In fr, this message translates to:
  /// **'Objectif : {amount}'**
  String koryGoal(String amount);

  /// No description provided for @koryDue.
  ///
  /// In fr, this message translates to:
  /// **'Échéance : {date}'**
  String koryDue(String date);

  /// No description provided for @koryMyShare.
  ///
  /// In fr, this message translates to:
  /// **'Ma part confirmée : {amount}'**
  String koryMyShare(String amount);

  /// No description provided for @koryToReview.
  ///
  /// In fr, this message translates to:
  /// **'À confirmer : {count}'**
  String koryToReview(String count);

  /// No description provided for @koryClosed.
  ///
  /// In fr, this message translates to:
  /// **'Clôturée'**
  String get koryClosed;

  /// No description provided for @koryOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouverte'**
  String get koryOpen;

  /// No description provided for @koryCollector.
  ///
  /// In fr, this message translates to:
  /// **'Collecteur : {name}'**
  String koryCollector(String name);

  /// No description provided for @koryPayTo.
  ///
  /// In fr, this message translates to:
  /// **'Envoie ta contribution depuis ton compte Mobile Money au {phone}, puis déclare-la ici.'**
  String koryPayTo(String phone);

  /// No description provided for @koryPerMember.
  ///
  /// In fr, this message translates to:
  /// **'{amount} par membre, {period}'**
  String koryPerMember(String amount, String period);

  /// No description provided for @koryDeclare.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai contribué'**
  String get koryDeclare;

  /// No description provided for @koryDeclareTitle.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer ma contribution'**
  String get koryDeclareTitle;

  /// No description provided for @koryAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant (FCFA)'**
  String get koryAmount;

  /// No description provided for @koryWalletRef.
  ///
  /// In fr, this message translates to:
  /// **'Référence de la transaction (facultatif)'**
  String get koryWalletRef;

  /// No description provided for @koryWalletRefHelp.
  ///
  /// In fr, this message translates to:
  /// **'Elle figure dans le SMS de ton opérateur. Seuls toi et le collecteur la voyez.'**
  String get koryWalletRefHelp;

  /// No description provided for @koryNote.
  ///
  /// In fr, this message translates to:
  /// **'Message (facultatif)'**
  String get koryNote;

  /// No description provided for @koryPeriodLabel.
  ///
  /// In fr, this message translates to:
  /// **'Période couverte (ex. 2026-11)'**
  String get koryPeriodLabel;

  /// No description provided for @koryJournal.
  ///
  /// In fr, this message translates to:
  /// **'Journal des contributions'**
  String get koryJournal;

  /// No description provided for @koryJournalEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune contribution déclarée pour l\'instant.'**
  String get koryJournalEmpty;

  /// No description provided for @koryStatusDeclared.
  ///
  /// In fr, this message translates to:
  /// **'En attente du collecteur'**
  String get koryStatusDeclared;

  /// No description provided for @koryStatusConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Confirmée'**
  String get koryStatusConfirmed;

  /// No description provided for @koryStatusRejected.
  ///
  /// In fr, this message translates to:
  /// **'Contestée'**
  String get koryStatusRejected;

  /// No description provided for @koryConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Reçu'**
  String get koryConfirm;

  /// No description provided for @koryReject.
  ///
  /// In fr, this message translates to:
  /// **'Pas reçu'**
  String get koryReject;

  /// No description provided for @koryCloseAction.
  ///
  /// In fr, this message translates to:
  /// **'Clôturer'**
  String get koryCloseAction;

  /// No description provided for @koryCloseConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Clôturer la cagnotte ? Plus personne ne pourra déclarer de contribution.'**
  String get koryCloseConfirm;

  /// No description provided for @koryShareCode.
  ///
  /// In fr, this message translates to:
  /// **'Code : {code}'**
  String koryShareCode(String code);

  /// No description provided for @koryShareText.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins la cagnotte « {title} » sur Pokou avec le code {code}.'**
  String koryShareText(String title, String code);

  /// No description provided for @koryCreateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle collecte'**
  String get koryCreateTitle;

  /// No description provided for @koryFieldTitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get koryFieldTitle;

  /// No description provided for @koryFieldDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description (facultatif)'**
  String get koryFieldDescription;

  /// No description provided for @koryFieldGoal.
  ///
  /// In fr, this message translates to:
  /// **'Objectif en FCFA (facultatif)'**
  String get koryFieldGoal;

  /// No description provided for @koryFieldPerMember.
  ///
  /// In fr, this message translates to:
  /// **'Montant par membre (FCFA)'**
  String get koryFieldPerMember;

  /// No description provided for @koryPeriodMonthly.
  ///
  /// In fr, this message translates to:
  /// **'chaque mois'**
  String get koryPeriodMonthly;

  /// No description provided for @koryPeriodWeekly.
  ///
  /// In fr, this message translates to:
  /// **'chaque semaine'**
  String get koryPeriodWeekly;

  /// No description provided for @koryFieldDue.
  ///
  /// In fr, this message translates to:
  /// **'Échéance (facultatif)'**
  String get koryFieldDue;

  /// No description provided for @koryNeedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Donne un titre (3 caractères au moins).'**
  String get koryNeedTitle;

  /// No description provided for @koryNeedAmount.
  ///
  /// In fr, this message translates to:
  /// **'Indique un montant d\'au moins 100 FCFA.'**
  String get koryNeedAmount;

  /// No description provided for @koryCollectorIsYou.
  ///
  /// In fr, this message translates to:
  /// **'Tu es le collecteur : les contributions arrivent sur ton compte Mobile Money, et c\'est toi qui les confirmes.'**
  String get koryCollectorIsYou;

  /// No description provided for @koryYou.
  ///
  /// In fr, this message translates to:
  /// **'Toi'**
  String get koryYou;

  /// No description provided for @koryTontinePlus.
  ///
  /// In fr, this message translates to:
  /// **'Tontine en rotation : bientôt avec Kory Plus'**
  String get koryTontinePlus;

  /// No description provided for @koryDeclared.
  ///
  /// In fr, this message translates to:
  /// **'Contribution déclarée. Le collecteur va la confirmer.'**
  String get koryDeclared;

  /// No description provided for @koryCopyPhone.
  ///
  /// In fr, this message translates to:
  /// **'Copier le numéro'**
  String get koryCopyPhone;

  /// No description provided for @koryCopied.
  ///
  /// In fr, this message translates to:
  /// **'Copié'**
  String get koryCopied;

  /// No description provided for @koryActionFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'opération n\'a pas abouti. Réessaie.'**
  String get koryActionFailed;

  /// No description provided for @welcomePromise.
  ///
  /// In fr, this message translates to:
  /// **'Plus qu\'une messagerie, une communauté.'**
  String get welcomePromise;

  /// No description provided for @welcomeSignature.
  ///
  /// In fr, this message translates to:
  /// **'Ensemble, plus forts.'**
  String get welcomeSignature;

  /// No description provided for @welcomeServiceChats.
  ///
  /// In fr, this message translates to:
  /// **'Discussions, groupes et appels'**
  String get welcomeServiceChats;

  /// No description provided for @welcomeServiceKory.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes & tontines'**
  String get welcomeServiceKory;

  /// No description provided for @legalPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité'**
  String get legalPrivacy;

  /// No description provided for @legalTerms.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d\'utilisation'**
  String get legalTerms;

  /// No description provided for @legalSales.
  ///
  /// In fr, this message translates to:
  /// **'Conditions générales de vente'**
  String get legalSales;

  /// No description provided for @legalUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Document indisponible pour l\'instant.'**
  String get legalUnavailable;

  /// No description provided for @onbStep.
  ///
  /// In fr, this message translates to:
  /// **'Étape {step} sur 3'**
  String onbStep(String step);

  /// No description provided for @onbProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton profil'**
  String get onbProfileTitle;

  /// No description provided for @onbProfileBody.
  ///
  /// In fr, this message translates to:
  /// **'Ton prénom ou un surnom, 25 caractères au plus. La photo est facultative.'**
  String get onbProfileBody;

  /// No description provided for @onbDisplayName.
  ///
  /// In fr, this message translates to:
  /// **'Nom affiché'**
  String get onbDisplayName;

  /// No description provided for @onbNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Indique un nom (2 caractères au moins).'**
  String get onbNameRequired;

  /// No description provided for @onbPhotoLater.
  ///
  /// In fr, this message translates to:
  /// **'Tu pourras ajouter une photo plus tard, depuis ton profil.'**
  String get onbPhotoLater;

  /// No description provided for @onbContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get onbContinue;

  /// No description provided for @onbTermsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avant de commencer'**
  String get onbTermsTitle;

  /// No description provided for @onbAcceptTerms.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai lu et j\'accepte les conditions d\'utilisation et la politique de confidentialité.'**
  String get onbAcceptTerms;

  /// No description provided for @onbAge.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai l\'âge requis pour utiliser Pokou.'**
  String get onbAge;

  /// No description provided for @onbOptional.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif'**
  String get onbOptional;

  /// No description provided for @onbAnalytics.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques d\'utilisation'**
  String get onbAnalytics;

  /// No description provided for @onbMarketing.
  ///
  /// In fr, this message translates to:
  /// **'Nouveautés de Pokou'**
  String get onbMarketing;

  /// No description provided for @onbFinish.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get onbFinish;

  /// No description provided for @onbFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'enregistrement n\'a pas abouti. Réessaie.'**
  String get onbFailed;

  /// No description provided for @moreConsents.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques et communications'**
  String get moreConsents;

  /// No description provided for @navHonam.
  ///
  /// In fr, this message translates to:
  /// **'Honam'**
  String get navHonam;

  /// No description provided for @honamSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacies & livraison'**
  String get honamSubtitle;

  /// No description provided for @honamIntro.
  ///
  /// In fr, this message translates to:
  /// **'Une pharmacie proche t\'envoie un devis. Tu la paies depuis ton compte Mobile Money, puis un coursier te la livre.'**
  String get honamIntro;

  /// No description provided for @honamSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer une ordonnance'**
  String get honamSend;

  /// No description provided for @honamPhotograph.
  ///
  /// In fr, this message translates to:
  /// **'Photographier l\'ordonnance'**
  String get honamPhotograph;

  /// No description provided for @honamFromGallery.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une photo'**
  String get honamFromGallery;

  /// No description provided for @honamUrgent.
  ///
  /// In fr, this message translates to:
  /// **'Urgence'**
  String get honamUrgent;

  /// No description provided for @honamNotEmergency.
  ///
  /// In fr, this message translates to:
  /// **'Pokou n\'est pas un service d\'urgence.'**
  String get honamNotEmergency;

  /// No description provided for @honamNearby.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacies proches'**
  String get honamNearby;

  /// No description provided for @honamOnDuty.
  ///
  /// In fr, this message translates to:
  /// **'De garde'**
  String get honamOnDuty;

  /// No description provided for @honamNoPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Aucune pharmacie partenaire pour l\'instant.'**
  String get honamNoPharmacy;

  /// No description provided for @honamCurrentOrder.
  ///
  /// In fr, this message translates to:
  /// **'Commande en cours'**
  String get honamCurrentOrder;

  /// No description provided for @honamMyOrders.
  ///
  /// In fr, this message translates to:
  /// **'Mes commandes'**
  String get honamMyOrders;

  /// No description provided for @honamChoosePharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la pharmacie'**
  String get honamChoosePharmacy;

  /// No description provided for @honamAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse de livraison'**
  String get honamAddress;

  /// No description provided for @honamNote.
  ///
  /// In fr, this message translates to:
  /// **'Note pour le pharmacien (facultatif)'**
  String get honamNote;

  /// No description provided for @honamSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer à la pharmacie'**
  String get honamSubmit;

  /// No description provided for @honamNeedPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajoute la photo de l\'ordonnance.'**
  String get honamNeedPhoto;

  /// No description provided for @honamNeedAddress.
  ///
  /// In fr, this message translates to:
  /// **'Indique l\'adresse de livraison.'**
  String get honamNeedAddress;

  /// No description provided for @honamFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'opération n\'a pas abouti. Réessaie.'**
  String get honamFailed;

  /// No description provided for @honamOrderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commande n° {id}'**
  String honamOrderTitle(String id);

  /// No description provided for @honamStSubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Envoyée, en attente du pharmacien'**
  String get honamStSubmitted;

  /// No description provided for @honamStQuoted.
  ///
  /// In fr, this message translates to:
  /// **'Devis reçu'**
  String get honamStQuoted;

  /// No description provided for @honamStAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Devis accepté, à payer'**
  String get honamStAccepted;

  /// No description provided for @honamStPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payée, en préparation'**
  String get honamStPaid;

  /// No description provided for @honamStReady.
  ///
  /// In fr, this message translates to:
  /// **'Prête, coursier attendu'**
  String get honamStReady;

  /// No description provided for @honamStInDelivery.
  ///
  /// In fr, this message translates to:
  /// **'En livraison'**
  String get honamStInDelivery;

  /// No description provided for @honamStDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrée'**
  String get honamStDelivered;

  /// No description provided for @honamStRejected.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance refusée'**
  String get honamStRejected;

  /// No description provided for @honamStExpired.
  ///
  /// In fr, this message translates to:
  /// **'Devis expiré'**
  String get honamStExpired;

  /// No description provided for @honamStCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get honamStCancelled;

  /// No description provided for @honamQuote.
  ///
  /// In fr, this message translates to:
  /// **'Devis'**
  String get honamQuote;

  /// No description provided for @honamUnavailableItem.
  ///
  /// In fr, this message translates to:
  /// **'Indisponible'**
  String get honamUnavailableItem;

  /// No description provided for @honamMedicines.
  ///
  /// In fr, this message translates to:
  /// **'Médicaments'**
  String get honamMedicines;

  /// No description provided for @honamDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Livraison'**
  String get honamDelivery;

  /// No description provided for @honamTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total à payer'**
  String get honamTotal;

  /// No description provided for @honamAcceptQuote.
  ///
  /// In fr, this message translates to:
  /// **'Accepter le devis'**
  String get honamAcceptQuote;

  /// No description provided for @honamPayTo.
  ///
  /// In fr, this message translates to:
  /// **'Envoie {amount} depuis ton compte Mobile Money au {phone} (la pharmacie), puis confirme.'**
  String honamPayTo(String amount, String phone);

  /// No description provided for @honamDeclarePaid.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai payé la pharmacie'**
  String get honamDeclarePaid;

  /// No description provided for @honamPaidDeclared.
  ///
  /// In fr, this message translates to:
  /// **'Paiement signalé : la pharmacie va le confirmer.'**
  String get honamPaidDeclared;

  /// No description provided for @honamPaymentNotReceived.
  ///
  /// In fr, this message translates to:
  /// **'La pharmacie n\'a pas reçu ton paiement. Vérifie le numéro et le montant.'**
  String get honamPaymentNotReceived;

  /// No description provided for @honamCode.
  ///
  /// In fr, this message translates to:
  /// **'Ton code de remise'**
  String get honamCode;

  /// No description provided for @honamCodeHelp.
  ///
  /// In fr, this message translates to:
  /// **'Donne ce code au coursier, seulement quand tu as le colis en main.'**
  String get honamCodeHelp;

  /// No description provided for @honamOriginal.
  ///
  /// In fr, this message translates to:
  /// **'Le coursier récupérera l\'ordonnance originale.'**
  String get honamOriginal;

  /// No description provided for @honamRefundDue.
  ///
  /// In fr, this message translates to:
  /// **'La pharmacie te doit {amount} : {reason}'**
  String honamRefundDue(String amount, String reason);

  /// No description provided for @honamRefundReceived.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai reçu le remboursement'**
  String get honamRefundReceived;

  /// No description provided for @honamCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la commande'**
  String get honamCancel;

  /// No description provided for @honamResend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer à une autre pharmacie'**
  String get honamResend;

  /// No description provided for @honamReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif : {reason}'**
  String honamReason(String reason);

  /// No description provided for @honamTimeline.
  ///
  /// In fr, this message translates to:
  /// **'Suivi'**
  String get honamTimeline;

  /// No description provided for @honamOrderMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages de la commande'**
  String get honamOrderMessages;

  /// No description provided for @honamWriteMessage.
  ///
  /// In fr, this message translates to:
  /// **'Écrire un message'**
  String get honamWriteMessage;

  /// No description provided for @honamCourierMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode coursier'**
  String get honamCourierMode;

  /// No description provided for @honamCourierJoin.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre Win Pokou'**
  String get honamCourierJoin;

  /// No description provided for @honamCourierJoinBody.
  ///
  /// In fr, this message translates to:
  /// **'5 courses d\'essai sans commission pendant un mois. Ensuite : adhésion Win Pokou et pack de courses payé d\'avance.'**
  String get honamCourierJoinBody;

  /// No description provided for @honamRidesLeft.
  ///
  /// In fr, this message translates to:
  /// **'Courses restantes : {count}'**
  String honamRidesLeft(String count);

  /// No description provided for @honamUnlimited.
  ///
  /// In fr, this message translates to:
  /// **'Courses illimitées'**
  String get honamUnlimited;

  /// No description provided for @honamMembership.
  ///
  /// In fr, this message translates to:
  /// **'Adhésion Win Pokou : {amount} HT / mois'**
  String honamMembership(String amount);

  /// No description provided for @honamPayMembership.
  ///
  /// In fr, this message translates to:
  /// **'Payer l\'adhésion'**
  String get honamPayMembership;

  /// No description provided for @honamPacks.
  ///
  /// In fr, this message translates to:
  /// **'Packs de courses'**
  String get honamPacks;

  /// No description provided for @honamPackPrice.
  ///
  /// In fr, this message translates to:
  /// **'{amount} HT'**
  String honamPackPrice(String amount);

  /// No description provided for @honamAvailableRides.
  ///
  /// In fr, this message translates to:
  /// **'Courses disponibles'**
  String get honamAvailableRides;

  /// No description provided for @honamMyRides.
  ///
  /// In fr, this message translates to:
  /// **'Mes courses'**
  String get honamMyRides;

  /// No description provided for @honamNoRides.
  ///
  /// In fr, this message translates to:
  /// **'Aucune course pour l\'instant.'**
  String get honamNoRides;

  /// No description provided for @honamAcceptRide.
  ///
  /// In fr, this message translates to:
  /// **'Accepter la course'**
  String get honamAcceptRide;

  /// No description provided for @honamPickup.
  ///
  /// In fr, this message translates to:
  /// **'Colis récupéré'**
  String get honamPickup;

  /// No description provided for @honamDeliver.
  ///
  /// In fr, this message translates to:
  /// **'Valider la remise'**
  String get honamDeliver;

  /// No description provided for @honamEnterCode.
  ///
  /// In fr, this message translates to:
  /// **'Code donné par le patient'**
  String get honamEnterCode;

  /// No description provided for @honamCoursePaid.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai reçu le prix de la course'**
  String get honamCoursePaid;

  /// No description provided for @honamPaymentLinkOpened.
  ///
  /// In fr, this message translates to:
  /// **'Termine le paiement dans la page qui s\'ouvre.'**
  String get honamPaymentLinkOpened;

  /// No description provided for @honamCourierSuspended.
  ///
  /// In fr, this message translates to:
  /// **'Compte coursier suspendu après 3 défauts de livraison. Contacte le support pour un recours.'**
  String get honamCourierSuspended;

  /// No description provided for @honamPriceNote.
  ///
  /// In fr, this message translates to:
  /// **'Prix hors taxes, TVA du pays en sus.'**
  String get honamPriceNote;

  /// No description provided for @certTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié'**
  String get certTitle;

  /// No description provided for @certPitch.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom vérifié, et la trace de ce qu\'on t\'écrit.'**
  String get certPitch;

  /// No description provided for @certHowItWorks.
  ///
  /// In fr, this message translates to:
  /// **'Ton identité est vérifiée par le nom du titulaire du compte Mobile Money qui paie.'**
  String get certHowItWorks;

  /// No description provided for @certStartTrial.
  ///
  /// In fr, this message translates to:
  /// **'{days, select, 30{Commencer l\'essai d\'un mois} other{Commencer l\'essai de {days} jours}}'**
  String certStartTrial(String days);

  /// No description provided for @certTrialNote.
  ///
  /// In fr, this message translates to:
  /// **'Pendant l\'essai, le mode preuve est disponible. Le badge s\'affiche au premier paiement, qui vérifie ton nom.'**
  String get certTrialNote;

  /// No description provided for @certPlanPrice.
  ///
  /// In fr, this message translates to:
  /// **'{ht} HT · {ttc} TTC'**
  String certPlanPrice(String ht, String ttc);

  /// No description provided for @certSubscribe.
  ///
  /// In fr, this message translates to:
  /// **'Choisir'**
  String get certSubscribe;

  /// No description provided for @certActive.
  ///
  /// In fr, this message translates to:
  /// **'Badge actif'**
  String get certActive;

  /// No description provided for @certTrialUntil.
  ///
  /// In fr, this message translates to:
  /// **'Essai jusqu\'au {date}'**
  String certTrialUntil(String date);

  /// No description provided for @certActiveUntil.
  ///
  /// In fr, this message translates to:
  /// **'Actif jusqu\'au {date}'**
  String certActiveUntil(String date);

  /// No description provided for @certExpired.
  ///
  /// In fr, this message translates to:
  /// **'Abonnement expiré'**
  String get certExpired;

  /// No description provided for @certMismatchTitle.
  ///
  /// In fr, this message translates to:
  /// **'Les noms ne correspondent pas'**
  String get certMismatchTitle;

  /// No description provided for @certMismatchBody.
  ///
  /// In fr, this message translates to:
  /// **'Le nom saisi ne correspond pas à celui du titulaire du compte Mobile Money qui a payé. Corrige-le tel qu\'il figure sur sa pièce d\'identité.'**
  String get certMismatchBody;

  /// No description provided for @proofModeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve'**
  String get proofModeTitle;

  /// No description provided for @proofModeOnBanner.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve actif. Les messages supprimés restent visibles, barrés, pour tous.'**
  String get proofModeOnBanner;

  /// No description provided for @proofModeEnable.
  ///
  /// In fr, this message translates to:
  /// **'Activer le mode preuve'**
  String get proofModeEnable;

  /// No description provided for @proofModeDisable.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver le mode preuve'**
  String get proofModeDisable;

  /// No description provided for @proofModeNeedsCert.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve demande Pokou certifié (essai gratuit disponible).'**
  String get proofModeNeedsCert;

  /// No description provided for @deleteForAll.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer pour tous'**
  String get deleteForAll;

  /// No description provided for @deleteProofWarning.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve est actif. Ton message restera visible, barré, pour tous les participants, avec l’heure de la suppression.'**
  String get deleteProofWarning;

  /// No description provided for @deletedKept.
  ///
  /// In fr, this message translates to:
  /// **'Message supprimé, conservé par le mode preuve'**
  String get deletedKept;

  /// No description provided for @certCorrectName.
  ///
  /// In fr, this message translates to:
  /// **'Nom complet du titulaire'**
  String get certCorrectName;

  /// No description provided for @certRetryName.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier ce nom'**
  String get certRetryName;

  /// No description provided for @certStillMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Ce nom ne correspond toujours pas.'**
  String get certStillMismatch;

  /// No description provided for @proofExport.
  ///
  /// In fr, this message translates to:
  /// **'Exporter la discussion en PDF'**
  String get proofExport;

  /// No description provided for @proofModeOn.
  ///
  /// In fr, this message translates to:
  /// **'{name} a activé le mode preuve'**
  String proofModeOn(String name);

  /// No description provided for @proofModeOff.
  ///
  /// In fr, this message translates to:
  /// **'{name} a désactivé le mode preuve'**
  String proofModeOff(String name);

  /// No description provided for @proofOriginal.
  ///
  /// In fr, this message translates to:
  /// **'Version d\'origine : {text}'**
  String proofOriginal(String text);

  /// No description provided for @proofDisableReserved.
  ///
  /// In fr, this message translates to:
  /// **'Seule la personne qui l\'a activé, ou un administrateur au badge payant, peut le désactiver.'**
  String get proofDisableReserved;

  /// No description provided for @marketBoost3.
  ///
  /// In fr, this message translates to:
  /// **'3 jours · 600 FCFA'**
  String get marketBoost3;

  /// No description provided for @marketBoost7.
  ///
  /// In fr, this message translates to:
  /// **'7 jours · 1 300 FCFA'**
  String get marketBoost7;

  /// No description provided for @marketUseHonam.
  ///
  /// In fr, this message translates to:
  /// **'Les médicaments ne se vendent pas sur Assimé : passe par Honam.'**
  String get marketUseHonam;

  /// No description provided for @honamMissingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Un produit manque'**
  String get honamMissingTitle;

  /// No description provided for @honamMissingBody.
  ///
  /// In fr, this message translates to:
  /// **'{amount} manquent : {reason}. Que préfères-tu ?'**
  String honamMissingBody(String amount, String reason);

  /// No description provided for @honamKeepRest.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir le reste'**
  String get honamKeepRest;

  /// No description provided for @honamCancelAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout annuler'**
  String get honamCancelAll;

  /// No description provided for @honamRefundDelay.
  ///
  /// In fr, this message translates to:
  /// **'La pharmacie te rembourse sous 2 h, sur le numéro qui a payé.'**
  String get honamRefundDelay;

  /// No description provided for @honamZones.
  ///
  /// In fr, this message translates to:
  /// **'Zones et créneaux (ex. Bè, Tokoin — soirs)'**
  String get honamZones;

  /// No description provided for @honamWallet.
  ///
  /// In fr, this message translates to:
  /// **'Numéro du compte Mobile Money qui reçoit le prix des courses'**
  String get honamWallet;

  /// No description provided for @honamRules.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte les règles d\'or : je remets le colis seulement contre le code, je ne regarde pas les ordonnances, je reste courtois.'**
  String get honamRules;

  /// No description provided for @honamApply.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer ma candidature'**
  String get honamApply;

  /// No description provided for @honamPending.
  ///
  /// In fr, this message translates to:
  /// **'Candidature envoyée : l\'équipe Pokou la vérifie.'**
  String get honamPending;

  /// No description provided for @honamLaunch.
  ///
  /// In fr, this message translates to:
  /// **'Ville qui ouvre : 2 mois d’adhésion offerts et 5 courses gratuites, puis ton pack.'**
  String get honamLaunch;

  /// No description provided for @honamQueenLocked.
  ///
  /// In fr, this message translates to:
  /// **'Queen Pokou se débloque après un mois sans défaut de livraison.'**
  String get honamQueenLocked;

  /// No description provided for @koryDeclaredTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total déclaré : {amount}'**
  String koryDeclaredTotal(String amount);

  /// No description provided for @koryRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Reste à collecter : {amount}'**
  String koryRemaining(String amount);

  /// No description provided for @onbBabaWelcome.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue sur Pokou ! Moi, c\'est Baba, l\'assistant de l\'application. Comment veux-tu que tes proches t\'appellent ?'**
  String get onbBabaWelcome;

  /// No description provided for @onbContactsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retrouve tes proches'**
  String get onbContactsTitle;

  /// No description provided for @onbContactsBody.
  ///
  /// In fr, this message translates to:
  /// **'Je peux chercher lesquels de tes contacts sont déjà sur Pokou. Leurs numéros sont comparés sans que ton carnet d\'adresses soit conservé. Tu pourras changer d\'avis dans Confidentialité.'**
  String get onbContactsBody;

  /// No description provided for @onbContactsAllow.
  ///
  /// In fr, this message translates to:
  /// **'Oui, retrouve-les'**
  String get onbContactsAllow;

  /// No description provided for @onbLater.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get onbLater;

  /// No description provided for @proofModeDirectHint.
  ///
  /// In fr, this message translates to:
  /// **'Tout ce qui s\'écrit reste prouvable : un message supprimé reste barré, une modification garde l\'original. Seule toi pourras le couper.'**
  String get proofModeDirectHint;

  /// No description provided for @proofDisableReservedDirect.
  ///
  /// In fr, this message translates to:
  /// **'Seule la personne qui a activé le mode preuve peut le désactiver.'**
  String get proofDisableReservedDirect;

  /// No description provided for @proofExportMe.
  ///
  /// In fr, this message translates to:
  /// **'Moi'**
  String get proofExportMe;

  /// No description provided for @proofExportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pokou — export du mode preuve'**
  String get proofExportTitle;

  /// No description provided for @proofExportBetween.
  ///
  /// In fr, this message translates to:
  /// **'Discussion entre {me} et {contact}'**
  String proofExportBetween(String me, String contact);

  /// No description provided for @proofExportPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve actif depuis le {since} · exporté le {now} depuis ce téléphone'**
  String proofExportPeriod(String since, String now);

  /// No description provided for @proofExportFooter.
  ///
  /// In fr, this message translates to:
  /// **'Page {page} sur {pages} — produit sur l\'appareil : le serveur Pokou n\'a pas accès aux messages chiffrés.'**
  String proofExportFooter(String page, String pages);

  /// No description provided for @proofExportAttachment.
  ///
  /// In fr, this message translates to:
  /// **'[pièce jointe]'**
  String get proofExportAttachment;

  /// No description provided for @proofExportEdited.
  ///
  /// In fr, this message translates to:
  /// **'Modifié le {at}'**
  String proofExportEdited(String at);

  /// No description provided for @proofExportDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Supprimé le {at}, conservé par le mode preuve'**
  String proofExportDeleted(String at);

  /// No description provided for @proTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié Pro'**
  String get proTitle;

  /// No description provided for @proTeaser.
  ///
  /// In fr, this message translates to:
  /// **'Pour une activité : nom commercial et « Géré par »'**
  String get proTeaser;

  /// No description provided for @proPitch.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom commercial s\'affiche en premier, avec « Géré par » et ton nom vérifié. Le profil Pro accueillera tes annonces Assimé.'**
  String get proPitch;

  /// No description provided for @proSteps.
  ///
  /// In fr, this message translates to:
  /// **'1. Tu envoies ton justificatif. 2. Le support le vérifie sous {hours} h. 3. Tu ne paies qu\'après la validation.'**
  String proSteps(String hours);

  /// No description provided for @proPending.
  ///
  /// In fr, this message translates to:
  /// **'Vérification en cours. Réponse au plus tard le {due}.'**
  String proPending(String due);

  /// No description provided for @proApproved.
  ///
  /// In fr, this message translates to:
  /// **'Justificatif validé : tu peux activer Pokou certifié Pro.'**
  String get proApproved;

  /// No description provided for @proPay.
  ///
  /// In fr, this message translates to:
  /// **'Payer Pokou certifié Pro'**
  String get proPay;

  /// No description provided for @proCorrection.
  ///
  /// In fr, this message translates to:
  /// **'Justificatif à corriger'**
  String get proCorrection;

  /// No description provided for @proRejected.
  ///
  /// In fr, this message translates to:
  /// **'Dossier refusé'**
  String get proRejected;

  /// No description provided for @proActivity.
  ///
  /// In fr, this message translates to:
  /// **'Ton activité'**
  String get proActivity;

  /// No description provided for @proBusinessName.
  ///
  /// In fr, this message translates to:
  /// **'Nom commercial'**
  String get proBusinessName;

  /// No description provided for @proActivityField.
  ///
  /// In fr, this message translates to:
  /// **'Activité (couture, boutique, transport…)'**
  String get proActivityField;

  /// No description provided for @proDocument.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter le justificatif'**
  String get proDocument;

  /// No description provided for @proDocumentChosen.
  ///
  /// In fr, this message translates to:
  /// **'Justificatif ajouté — toucher pour changer'**
  String get proDocumentChosen;

  /// No description provided for @proDocumentNote.
  ///
  /// In fr, this message translates to:
  /// **'Registre de commerce, carte professionnelle ou patente. Vu par le support seulement, jamais affiché.'**
  String get proDocumentNote;

  /// No description provided for @proSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer pour vérification'**
  String get proSend;

  /// No description provided for @proManagedBy.
  ///
  /// In fr, this message translates to:
  /// **'Géré par {name}'**
  String proManagedBy(String name);

  /// No description provided for @proProfileNote.
  ///
  /// In fr, this message translates to:
  /// **'C\'est ainsi que les autres voient ton profil Pro.'**
  String get proProfileNote;

  /// No description provided for @actionDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get actionDone;

  /// No description provided for @badgeProLabel.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié Pro'**
  String get badgeProLabel;

  /// No description provided for @certAdvantageNameTitle.
  ///
  /// In fr, this message translates to:
  /// **'Un nom vérifié'**
  String get certAdvantageNameTitle;

  /// No description provided for @certAdvantageNameBody.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge montre que tu es bien toi, grâce au compte Mobile Money qui paie.'**
  String get certAdvantageNameBody;

  /// No description provided for @certAdvantageProofTitle.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve'**
  String get certAdvantageProofTitle;

  /// No description provided for @certAdvantageProofBody.
  ///
  /// In fr, this message translates to:
  /// **'Dans une conversation, les messages supprimés restent visibles, barrés, pour tous.'**
  String get certAdvantageProofBody;

  /// No description provided for @certAdvantageExportTitle.
  ///
  /// In fr, this message translates to:
  /// **'L\'export daté'**
  String get certAdvantageExportTitle;

  /// No description provided for @certAdvantageExportBody.
  ///
  /// In fr, this message translates to:
  /// **'Garde une conversation en PDF, avec les dates et les heures.'**
  String get certAdvantageExportBody;

  /// No description provided for @certFormulaLabel.
  ///
  /// In fr, this message translates to:
  /// **'Formule'**
  String get certFormulaLabel;

  /// No description provided for @certMonthlyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Au mois'**
  String get certMonthlyLabel;

  /// No description provided for @certYearlyLabel.
  ///
  /// In fr, this message translates to:
  /// **'À l\'année'**
  String get certYearlyLabel;

  /// No description provided for @certMonthsOffered.
  ///
  /// In fr, this message translates to:
  /// **'{months, plural, =1{Un mois offert} =2{Deux mois offerts} other{{months} mois offerts}}'**
  String certMonthsOffered(int months);

  /// No description provided for @certTtcPerMonth.
  ///
  /// In fr, this message translates to:
  /// **'{amount} TTC par mois'**
  String certTtcPerMonth(String amount);

  /// No description provided for @certTtcPerYear.
  ///
  /// In fr, this message translates to:
  /// **'{amount} TTC par an'**
  String certTtcPerYear(String amount);

  /// No description provided for @certSeeProOffer.
  ///
  /// In fr, this message translates to:
  /// **'Professionnel ? Voir Pokou certifié Pro'**
  String get certSeeProOffer;

  /// No description provided for @certPayNowShowBadge.
  ///
  /// In fr, this message translates to:
  /// **'Payer maintenant et afficher mon badge'**
  String get certPayNowShowBadge;

  /// No description provided for @certPayTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier et payer'**
  String get certPayTitle;

  /// No description provided for @certNameFieldLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom et prénom, comme sur ta pièce d\'identité'**
  String get certNameFieldLabel;

  /// No description provided for @certNameFieldHelp.
  ///
  /// In fr, this message translates to:
  /// **'Pokou le compare au nom du titulaire du compte Mobile Money, déjà vérifié par ton opérateur. Ce nom s\'affichera avec ton badge.'**
  String get certNameFieldHelp;

  /// No description provided for @certPayWith.
  ///
  /// In fr, this message translates to:
  /// **'Payer avec'**
  String get certPayWith;

  /// No description provided for @certOwnWallet.
  ///
  /// In fr, this message translates to:
  /// **'Le compte Mobile Money de ce numéro'**
  String get certOwnWallet;

  /// No description provided for @certOtherWallet.
  ///
  /// In fr, this message translates to:
  /// **'Un autre compte Mobile Money'**
  String get certOtherWallet;

  /// No description provided for @certOtherWalletHint.
  ///
  /// In fr, this message translates to:
  /// **'Numéro du compte Mobile Money'**
  String get certOtherWalletHint;

  /// No description provided for @certVatLabel.
  ///
  /// In fr, this message translates to:
  /// **'TVA {rate} %'**
  String certVatLabel(String rate);

  /// No description provided for @certTotalLabel.
  ///
  /// In fr, this message translates to:
  /// **'Total'**
  String get certTotalLabel;

  /// No description provided for @certPaymentNote.
  ///
  /// In fr, this message translates to:
  /// **'Paiement par CashPay. Facture disponible dans ton compte.'**
  String get certPaymentNote;

  /// No description provided for @certVerifyAndPay.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier et payer {amount}'**
  String certVerifyAndPay(String amount);

  /// No description provided for @certMismatchAlertBody.
  ///
  /// In fr, this message translates to:
  /// **'Le nom du titulaire de ce compte Mobile Money ne correspond pas à ton nom. Corrige ton nom ou paie depuis ton propre compte Mobile Money.'**
  String get certMismatchAlertBody;

  /// No description provided for @certNameNeverShown.
  ///
  /// In fr, this message translates to:
  /// **'Le nom du titulaire n\'est jamais affiché. Ton essai et le mode preuve continuent en attendant.'**
  String get certNameNeverShown;

  /// No description provided for @certBadgeActiveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge est actif'**
  String get certBadgeActiveTitle;

  /// No description provided for @certBadgeActiveBody.
  ///
  /// In fr, this message translates to:
  /// **'Tes contacts voient désormais ton nom vérifié.'**
  String get certBadgeActiveBody;

  /// No description provided for @certNameVerifiedBy.
  ///
  /// In fr, this message translates to:
  /// **'Nom vérifié par {operator}'**
  String certNameVerifiedBy(String operator);

  /// No description provided for @certNextPaymentLabel.
  ///
  /// In fr, this message translates to:
  /// **'Prochain paiement'**
  String get certNextPaymentLabel;

  /// No description provided for @certDownloadInvoice.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger la facture'**
  String get certDownloadInvoice;

  /// No description provided for @proofModeActivatesAnywhere.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve s\'active dans toutes tes discussions, à deux ou en groupe.'**
  String get proofModeActivatesAnywhere;

  /// No description provided for @certTrialEndingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton essai se termine dans {days} jours, le {date}.'**
  String certTrialEndingTitle(String days, String date);

  /// No description provided for @certIfYouPay.
  ///
  /// In fr, this message translates to:
  /// **'Si tu paies'**
  String get certIfYouPay;

  /// No description provided for @certIfYouPayBadge.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge s\'affiche, ton nom est vérifié par ton compte Mobile Money'**
  String get certIfYouPayBadge;

  /// No description provided for @certIfYouPayProof.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve et l\'export daté continuent'**
  String get certIfYouPayProof;

  /// No description provided for @certWithoutPayment.
  ///
  /// In fr, this message translates to:
  /// **'Sans paiement'**
  String get certWithoutPayment;

  /// No description provided for @certWithoutPaymentActivate.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne peux plus activer le mode preuve dans une nouvelle discussion'**
  String get certWithoutPaymentActivate;

  /// No description provided for @certWithoutPaymentTraces.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui a déjà été enregistré reste visible de tous'**
  String get certWithoutPaymentTraces;

  /// No description provided for @certPayAndShowBadge.
  ///
  /// In fr, this message translates to:
  /// **'Payer et afficher mon badge'**
  String get certPayAndShowBadge;

  /// No description provided for @certLater.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get certLater;

  /// No description provided for @certPausedScreenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Badge en pause'**
  String get certPausedScreenTitle;

  /// No description provided for @proofLearnMore.
  ///
  /// In fr, this message translates to:
  /// **'En savoir plus'**
  String get proofLearnMore;

  /// No description provided for @proofLearnMoreBody.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve n\'est jamais caché : un message système l\'annonce et un bandeau reste en haut de la discussion. Un message supprimé par son auteur reste visible, barré, pour tous, avec l\'heure de la suppression ; un message modifié garde sa version d\'origine. La trace reste chez les autres participants même si quelqu\'un supprime la discussion, quitte le groupe ou change de téléphone. Tu peux exporter la discussion en PDF daté.'**
  String get proofLearnMoreBody;

  /// No description provided for @proofDirectHeaderSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Discussion à deux · mode preuve actif'**
  String get proofDirectHeaderSubtitle;

  /// No description provided for @proofGroupHeaderSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{count} membres · mode preuve actif'**
  String proofGroupHeaderSubtitle(String count);

  /// No description provided for @proofActivateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Activer le mode preuve ?'**
  String get proofActivateTitle;

  /// No description provided for @proofActivateGroupBody.
  ///
  /// In fr, this message translates to:
  /// **'Dans « {name} », un message supprimé par son auteur restera visible, barré, pour les {count} membres, avec l\'heure de la suppression.'**
  String proofActivateGroupBody(String name, String count);

  /// No description provided for @proofActivateGroupBodyAll.
  ///
  /// In fr, this message translates to:
  /// **'Dans « {name} », un message supprimé par son auteur restera visible, barré, pour tous les membres, avec l\'heure de la suppression.'**
  String proofActivateGroupBodyAll(String name);

  /// No description provided for @proofActivateDirectBody.
  ///
  /// In fr, this message translates to:
  /// **'Dans ta discussion avec {name}, un message supprimé par son auteur restera visible, barré, pour vous deux, avec l\'heure de la suppression.'**
  String proofActivateDirectBody(String name);

  /// No description provided for @proofActivateBulletGroupNotice.
  ///
  /// In fr, this message translates to:
  /// **'Tous les membres sont prévenus : un message dans le groupe et un bandeau permanent.'**
  String get proofActivateBulletGroupNotice;

  /// No description provided for @proofActivateBulletDirectNotice.
  ///
  /// In fr, this message translates to:
  /// **'{name} est prévenu : un message dans la discussion et un bandeau permanent.'**
  String proofActivateBulletDirectNotice(String name);

  /// No description provided for @proofActivateBulletFromNow.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les messages envoyés à partir de maintenant sont concernés.'**
  String get proofActivateBulletFromNow;

  /// No description provided for @proofActivateBulletCanDisable.
  ///
  /// In fr, this message translates to:
  /// **'Tu pourras le désactiver ; les messages envoyés pendant le mode gardent la règle.'**
  String get proofActivateBulletCanDisable;

  /// No description provided for @proofDeactivateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver le mode preuve ?'**
  String get proofDeactivateTitle;

  /// No description provided for @proofDeactivateBulletNotice.
  ///
  /// In fr, this message translates to:
  /// **'Les participants sont prévenus par un message dans la discussion.'**
  String get proofDeactivateBulletNotice;

  /// No description provided for @proofDeactivateBulletKeepsRule.
  ///
  /// In fr, this message translates to:
  /// **'Les messages envoyés pendant le mode gardent la règle : leur version d\'origine reste visible.'**
  String get proofDeactivateBulletKeepsRule;

  /// No description provided for @proofDeactivateBulletReenable.
  ///
  /// In fr, this message translates to:
  /// **'Tu pourras le réactiver quand tu veux.'**
  String get proofDeactivateBulletReenable;

  /// No description provided for @proofKeepMode.
  ///
  /// In fr, this message translates to:
  /// **'Garder le mode preuve'**
  String get proofKeepMode;

  /// No description provided for @proofReservedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver le mode preuve'**
  String get proofReservedTitle;

  /// No description provided for @proofReservedBody.
  ///
  /// In fr, this message translates to:
  /// **'Dans un groupe, il se désactive par la personne qui l\'a activé ou par un administrateur qui a un badge payant, Pokou certifié ou Pro. L\'essai ne suffit pas.'**
  String get proofReservedBody;

  /// No description provided for @proofReservedYourBadge.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge'**
  String get proofReservedYourBadge;

  /// No description provided for @proofReservedLevelRequired.
  ///
  /// In fr, this message translates to:
  /// **'Niveau requis'**
  String get proofReservedLevelRequired;

  /// No description provided for @proofReservedPaidBadge.
  ///
  /// In fr, this message translates to:
  /// **'Badge payant'**
  String get proofReservedPaidBadge;

  /// No description provided for @proofReservedTrial.
  ///
  /// In fr, this message translates to:
  /// **'Essai'**
  String get proofReservedTrial;

  /// No description provided for @proofReservedNote.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement vérifie ton nom et affiche ton badge ; tu peux alors désactiver le mode preuve. Les commerçants et associations peuvent choisir Pokou certifié Pro.'**
  String get proofReservedNote;

  /// No description provided for @proofDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce message ?'**
  String get proofDeleteTitle;

  /// No description provided for @proofDeleteWarningTitle.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve est actif.'**
  String get proofDeleteWarningTitle;

  /// No description provided for @proofDeleteForMeOnly.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer pour moi seulement'**
  String get proofDeleteForMeOnly;

  /// No description provided for @proofBannerBy.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve activé par {name}.'**
  String proofBannerBy(String name);

  /// No description provided for @proofBannerRule.
  ///
  /// In fr, this message translates to:
  /// **'Les messages supprimés restent visibles, barrés, pour tous.'**
  String get proofBannerRule;

  /// No description provided for @proofChooseDiscussion.
  ///
  /// In fr, this message translates to:
  /// **'Choisis une discussion'**
  String get proofChooseDiscussion;

  /// No description provided for @proofChooseDiscussionNote.
  ///
  /// In fr, this message translates to:
  /// **'Avec ton badge, le mode preuve s\'active dans n\'importe quelle discussion : à deux ou en groupe, que tu en sois administrateur ou non. Les participants sont toujours prévenus.'**
  String get proofChooseDiscussionNote;

  /// No description provided for @proofSearchDiscussion.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une discussion'**
  String get proofSearchDiscussion;

  /// No description provided for @proofDirectSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Discussion à deux'**
  String get proofDirectSubtitle;

  /// No description provided for @proofGroupSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Groupe'**
  String get proofGroupSubtitle;

  /// No description provided for @proofActivatedFor.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve activé dans « {name} »'**
  String proofActivatedFor(String name);

  /// No description provided for @proofExportOptionsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Exporter la discussion'**
  String get proofExportOptionsTitle;

  /// No description provided for @proofExportPeriodLabel.
  ///
  /// In fr, this message translates to:
  /// **'Période'**
  String get proofExportPeriodLabel;

  /// No description provided for @proofExportSinceActivation.
  ///
  /// In fr, this message translates to:
  /// **'Depuis l\'activation du mode preuve'**
  String get proofExportSinceActivation;

  /// No description provided for @proofExportAllDiscussion.
  ///
  /// In fr, this message translates to:
  /// **'Toute la discussion'**
  String get proofExportAllDiscussion;

  /// No description provided for @proofExportCustomDates.
  ///
  /// In fr, this message translates to:
  /// **'Choisir des dates'**
  String get proofExportCustomDates;

  /// No description provided for @proofIncludeMedia.
  ///
  /// In fr, this message translates to:
  /// **'Inclure les photos et les documents'**
  String get proofIncludeMedia;

  /// No description provided for @proofIncludeMediaNote.
  ///
  /// In fr, this message translates to:
  /// **'Le PDF sera plus lourd'**
  String get proofIncludeMediaNote;

  /// No description provided for @proofExportContains.
  ///
  /// In fr, this message translates to:
  /// **'Le PDF contient'**
  String get proofExportContains;

  /// No description provided for @proofExportContainsDates.
  ///
  /// In fr, this message translates to:
  /// **'Date et heure de chaque message'**
  String get proofExportContainsDates;

  /// No description provided for @proofExportContainsDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Messages supprimés ou modifiés, avec leur version d\'origine'**
  String get proofExportContainsDeleted;

  /// No description provided for @proofExportContainsHash.
  ///
  /// In fr, this message translates to:
  /// **'Empreinte d\'intégrité du fichier (SHA-256)'**
  String get proofExportContainsHash;

  /// No description provided for @proofExportLegalNote.
  ///
  /// In fr, this message translates to:
  /// **'Le PDF est créé sur ton téléphone ; Pokou n\'en garde aucune copie. Sa valeur juridique est appréciée par le juge.'**
  String get proofExportLegalNote;

  /// No description provided for @proofCreatePdf.
  ///
  /// In fr, this message translates to:
  /// **'Créer le PDF'**
  String get proofCreatePdf;

  /// No description provided for @proofReadyTitle.
  ///
  /// In fr, this message translates to:
  /// **'PDF prêt'**
  String get proofReadyTitle;

  /// No description provided for @proofReadySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {size} Ko'**
  String proofReadySubtitle(String name, String size);

  /// No description provided for @proofReadyPreviewNote.
  ///
  /// In fr, this message translates to:
  /// **'Le PDF reprend chaque message avec sa date et son heure, les messages supprimés barrés et les versions d\'origine.'**
  String get proofReadyPreviewNote;

  /// No description provided for @proofIntegrityHash.
  ///
  /// In fr, this message translates to:
  /// **'Empreinte d\'intégrité (SHA-256)'**
  String get proofIntegrityHash;

  /// No description provided for @proofIntegrityNote.
  ///
  /// In fr, this message translates to:
  /// **'Garde le fichier tel quel : la moindre modification change l\'empreinte.'**
  String get proofIntegrityNote;

  /// No description provided for @proOfferTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pour les commerçants et les organisations'**
  String get proOfferTitle;

  /// No description provided for @proOfferAudience.
  ///
  /// In fr, this message translates to:
  /// **'Commerçants, vendeurs, entreprises, associations'**
  String get proOfferAudience;

  /// No description provided for @proOfferPointName.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom commercial vérifié, avec le badge Pro'**
  String get proOfferPointName;

  /// No description provided for @proOfferPointProfile.
  ///
  /// In fr, this message translates to:
  /// **'Un profil Pro : adresse, horaires, activité'**
  String get proOfferPointProfile;

  /// No description provided for @proOfferPointBadge.
  ///
  /// In fr, this message translates to:
  /// **'Le badge Pro sur tes statuts, puis sur tes annonces Assimé'**
  String get proOfferPointBadge;

  /// No description provided for @proOfferPointBadgeLot1.
  ///
  /// In fr, this message translates to:
  /// **'Le badge Pro sur ton profil et sur tes statuts'**
  String get proOfferPointBadgeLot1;

  /// No description provided for @proOfferPointProof.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve et l\'export daté, comme Pokou certifié'**
  String get proOfferPointProof;

  /// No description provided for @proPerMonth.
  ///
  /// In fr, this message translates to:
  /// **'par mois'**
  String get proPerMonth;

  /// No description provided for @proPriceTtcCancel.
  ///
  /// In fr, this message translates to:
  /// **'{amount} TTC · résiliable à tout moment'**
  String proPriceTtcCancel(String amount);

  /// No description provided for @proHowItWorks.
  ///
  /// In fr, this message translates to:
  /// **'Comment ça marche'**
  String get proHowItWorks;

  /// No description provided for @proStepSendTitle.
  ///
  /// In fr, this message translates to:
  /// **'Envoie ton justificatif'**
  String get proStepSendTitle;

  /// No description provided for @proStepSendBody.
  ///
  /// In fr, this message translates to:
  /// **'RCCM, NIF ou récépissé d\'association'**
  String get proStepSendBody;

  /// No description provided for @proStepCheckTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pokou vérifie sous {hours} h'**
  String proStepCheckTitle(String hours);

  /// No description provided for @proStepCheckBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu es prévenu dès la décision'**
  String get proStepCheckBody;

  /// No description provided for @proStepPayTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu paies et ton badge s\'affiche'**
  String get proStepPayTitle;

  /// No description provided for @proStepPayBody.
  ///
  /// In fr, this message translates to:
  /// **'Aucun paiement avant la validation'**
  String get proStepPayBody;

  /// No description provided for @proStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get proStart;

  /// No description provided for @proStepOf.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié Pro · étape {step} sur 3'**
  String proStepOf(String step);

  /// No description provided for @proActivityLabel.
  ///
  /// In fr, this message translates to:
  /// **'Activité'**
  String get proActivityLabel;

  /// No description provided for @proAddressLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse ou repère'**
  String get proAddressLabel;

  /// No description provided for @proDocumentLabel.
  ///
  /// In fr, this message translates to:
  /// **'Justificatif'**
  String get proDocumentLabel;

  /// No description provided for @proDocRccm.
  ///
  /// In fr, this message translates to:
  /// **'RCCM'**
  String get proDocRccm;

  /// No description provided for @proDocNif.
  ///
  /// In fr, this message translates to:
  /// **'NIF'**
  String get proDocNif;

  /// No description provided for @proDocRecepisse.
  ///
  /// In fr, this message translates to:
  /// **'Récépissé'**
  String get proDocRecepisse;

  /// No description provided for @proDocumentSize.
  ///
  /// In fr, this message translates to:
  /// **'Photo · {size} Mo'**
  String proDocumentSize(String size);

  /// No description provided for @proChange.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get proChange;

  /// No description provided for @proDocumentNameNote.
  ///
  /// In fr, this message translates to:
  /// **'Le nom commercial doit figurer sur le justificatif. Ton nom vérifié reste visible sous le nom commercial : « Géré par… ».'**
  String get proDocumentNameNote;

  /// No description provided for @proPendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérification en cours'**
  String get proPendingTitle;

  /// No description provided for @proPendingBody.
  ///
  /// In fr, this message translates to:
  /// **'Le support de Pokou vérifie ton justificatif sous {hours} h. Tu reçois une notification dès la décision.'**
  String proPendingBody(String hours);

  /// No description provided for @proStepSent.
  ///
  /// In fr, this message translates to:
  /// **'Justificatif envoyé'**
  String get proStepSent;

  /// No description provided for @proStepSupport.
  ///
  /// In fr, this message translates to:
  /// **'Vérification par le support'**
  String get proStepSupport;

  /// No description provided for @proAtTheLatest.
  ///
  /// In fr, this message translates to:
  /// **'Au plus tard le {date}'**
  String proAtTheLatest(String date);

  /// No description provided for @proStepPayBadge.
  ///
  /// In fr, this message translates to:
  /// **'Paiement et badge Pro'**
  String get proStepPayBadge;

  /// No description provided for @proAfterValidation.
  ///
  /// In fr, this message translates to:
  /// **'Après la validation'**
  String get proAfterValidation;

  /// No description provided for @proPendingKeep.
  ///
  /// In fr, this message translates to:
  /// **'En attendant, tu gardes ton badge Pokou certifié, tes discussions et le mode preuve.'**
  String get proPendingKeep;

  /// No description provided for @proNameMismatchTitle.
  ///
  /// In fr, this message translates to:
  /// **'Le nom ne correspond pas'**
  String get proNameMismatchTitle;

  /// No description provided for @proWhatToDo.
  ///
  /// In fr, this message translates to:
  /// **'Que veux-tu faire ?'**
  String get proWhatToDo;

  /// No description provided for @proUseDocumentName.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser « {name} »'**
  String proUseDocumentName(String name);

  /// No description provided for @proNameOnDocument.
  ///
  /// In fr, this message translates to:
  /// **'{type, select, NIF{Le nom inscrit sur ton NIF} RECEPISSE{Le nom inscrit sur ton récépissé} other{Le nom inscrit sur ton RCCM}}'**
  String proNameOnDocument(String type);

  /// No description provided for @proSendOtherDocument.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer un autre justificatif'**
  String get proSendOtherDocument;

  /// No description provided for @proNoPaymentTaken.
  ///
  /// In fr, this message translates to:
  /// **'Aucun paiement n\'a été pris. Tu peux renvoyer autant de fois que nécessaire.'**
  String get proNoPaymentTaken;

  /// No description provided for @proCorrectAndResend.
  ///
  /// In fr, this message translates to:
  /// **'Corriger et renvoyer'**
  String get proCorrectAndResend;

  /// No description provided for @proContactSupport.
  ///
  /// In fr, this message translates to:
  /// **'Contacter le support'**
  String get proContactSupport;

  /// No description provided for @proSupportHint.
  ///
  /// In fr, this message translates to:
  /// **'Réponds à la notification de la décision : elle arrive au support.'**
  String get proSupportHint;

  /// No description provided for @proGoodNews.
  ///
  /// In fr, this message translates to:
  /// **'Bonne nouvelle : {name} est vérifiée.'**
  String proGoodNews(String name);

  /// No description provided for @proDocumentVerifiedBySupport.
  ///
  /// In fr, this message translates to:
  /// **'{type, select, NIF{NIF vérifié par le support} RECEPISSE{Récépissé vérifié par le support} other{RCCM vérifié par le support}}'**
  String proDocumentVerifiedBySupport(String type);

  /// No description provided for @proNameShownAfterPayment.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom commercial s\'affiche dès le paiement'**
  String get proNameShownAfterPayment;

  /// No description provided for @proReplacesCertified.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge Pokou certifié s\'arrête : le badge Pro le remplace, sans double paiement.'**
  String get proReplacesCertified;

  /// No description provided for @proPayTtc.
  ///
  /// In fr, this message translates to:
  /// **'Payer {amount} TTC'**
  String proPayTtc(String amount);

  /// No description provided for @proProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get proProfileTitle;

  /// No description provided for @proManagedByVerified.
  ///
  /// In fr, this message translates to:
  /// **'Géré par {name} · nom vérifié'**
  String proManagedByVerified(String name);

  /// No description provided for @proDeclaredAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse déclarée'**
  String get proDeclaredAddress;

  /// No description provided for @proHoursLine.
  ///
  /// In fr, this message translates to:
  /// **'{days}, {open} à {close}'**
  String proHoursLine(String days, String open, String close);

  /// No description provided for @proOpenNow.
  ///
  /// In fr, this message translates to:
  /// **'Ouvert'**
  String get proOpenNow;

  /// No description provided for @proClosedNow.
  ///
  /// In fr, this message translates to:
  /// **'Fermé'**
  String get proClosedNow;

  /// No description provided for @proSinceDate.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié Pro depuis {date}'**
  String proSinceDate(String date);

  /// No description provided for @contactReport.
  ///
  /// In fr, this message translates to:
  /// **'Signaler {name}'**
  String contactReport(String name);

  /// No description provided for @contactReportReasonHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui ne va pas'**
  String get contactReportReasonHint;

  /// No description provided for @contactReportSend.
  ///
  /// In fr, this message translates to:
  /// **'Signaler'**
  String get contactReportSend;

  /// No description provided for @contactReportSent.
  ///
  /// In fr, this message translates to:
  /// **'Signalement envoyé à l\'équipe Pokou.'**
  String get contactReportSent;

  /// No description provided for @honamCity.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get honamCity;

  /// No description provided for @honamOtherCity.
  ///
  /// In fr, this message translates to:
  /// **'Une autre ville'**
  String get honamOtherCity;

  /// No description provided for @honamYourCity.
  ///
  /// In fr, this message translates to:
  /// **'Ta ville'**
  String get honamYourCity;

  /// No description provided for @honamNotServed.
  ///
  /// In fr, this message translates to:
  /// **'Honam ne livre pas encore dans cette ville. Inscris-toi : on te prévient à l\'ouverture.'**
  String get honamNotServed;

  /// No description provided for @honamJoinWaitlist.
  ///
  /// In fr, this message translates to:
  /// **'M\'inscrire sur la liste d\'attente'**
  String get honamJoinWaitlist;

  /// No description provided for @honamWaitlistDone.
  ///
  /// In fr, this message translates to:
  /// **'Inscrit·e pour {city}'**
  String honamWaitlistDone(String city);

  /// No description provided for @honamWaitlistBody.
  ///
  /// In fr, this message translates to:
  /// **'On te prévient dès que Honam livre dans ta ville. Rien d\'autre.'**
  String get honamWaitlistBody;

  /// No description provided for @honamReferralCodeField.
  ///
  /// In fr, this message translates to:
  /// **'Code de parrainage (facultatif)'**
  String get honamReferralCodeField;

  /// No description provided for @honamReferralTitle.
  ///
  /// In fr, this message translates to:
  /// **'Invite un coursier'**
  String get honamReferralTitle;

  /// No description provided for @honamReferralBody.
  ///
  /// In fr, this message translates to:
  /// **'{rides} courses offertes à la première livraison de ton filleul.'**
  String honamReferralBody(String rides);

  /// No description provided for @honamReferralShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager mon code'**
  String get honamReferralShare;

  /// No description provided for @honamReferralMessage.
  ///
  /// In fr, this message translates to:
  /// **'Livre pour Honam avec Pokou : utilise mon code de parrainage {code} dans le mode coursier.'**
  String honamReferralMessage(String code);

  /// No description provided for @honamReferralCount.
  ///
  /// In fr, this message translates to:
  /// **'Filleuls : {count}'**
  String honamReferralCount(String count);

  /// No description provided for @honamTrialEnded.
  ///
  /// In fr, this message translates to:
  /// **'Ton essai est terminé'**
  String get honamTrialEnded;

  /// No description provided for @honamRecommendedPack.
  ///
  /// In fr, this message translates to:
  /// **'D\'après tes courses du mois, le pack {pack} te suffit.'**
  String honamRecommendedPack(String pack);

  /// No description provided for @honamNavigate.
  ///
  /// In fr, this message translates to:
  /// **'Itinéraire dans mon appli de cartes'**
  String get honamNavigate;

  /// No description provided for @honamLocationShared.
  ///
  /// In fr, this message translates to:
  /// **'Ta position est partagée toutes les 15 s pendant la course, jamais après.'**
  String get honamLocationShared;

  /// No description provided for @honamLocationDenied.
  ///
  /// In fr, this message translates to:
  /// **'Autorise la localisation pour que le patient suive sa livraison.'**
  String get honamLocationDenied;

  /// No description provided for @honamCourier.
  ///
  /// In fr, this message translates to:
  /// **'le coursier'**
  String get honamCourier;

  /// No description provided for @honamTrackingTitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} est en route'**
  String honamTrackingTitle(String name);

  /// No description provided for @honamTrackingWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Position pas encore reçue.'**
  String get honamTrackingWaiting;

  /// No description provided for @honamTrackingDistance.
  ///
  /// In fr, this message translates to:
  /// **'À {km} km de chez toi'**
  String honamTrackingDistance(String km);

  /// No description provided for @honamTrackingUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour il y a {minutes} min'**
  String honamTrackingUpdated(String minutes);

  /// No description provided for @honamTrackingStale.
  ///
  /// In fr, this message translates to:
  /// **'Position non à jour'**
  String get honamTrackingStale;

  /// No description provided for @honamTrackingShowMap.
  ///
  /// In fr, this message translates to:
  /// **'Afficher la carte'**
  String get honamTrackingShowMap;

  /// No description provided for @honamTrackingMapDataSaver.
  ///
  /// In fr, this message translates to:
  /// **'Voir sur la carte (consomme des données)'**
  String get honamTrackingMapDataSaver;

  /// No description provided for @assimeFavoritesAlerts.
  ///
  /// In fr, this message translates to:
  /// **'Favoris et alertes'**
  String get assimeFavoritesAlerts;

  /// No description provided for @assimeFavorites.
  ///
  /// In fr, this message translates to:
  /// **'Favoris'**
  String get assimeFavorites;

  /// No description provided for @assimeAlerts.
  ///
  /// In fr, this message translates to:
  /// **'Alertes'**
  String get assimeAlerts;

  /// No description provided for @assimeNoFavorites.
  ///
  /// In fr, this message translates to:
  /// **'Aucun favori'**
  String get assimeNoFavorites;

  /// No description provided for @assimeFavoritesHint.
  ///
  /// In fr, this message translates to:
  /// **'Touche le cœur d\'une annonce pour la garder ici.'**
  String get assimeFavoritesHint;

  /// No description provided for @assimeAddFavorite.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter aux favoris'**
  String get assimeAddFavorite;

  /// No description provided for @assimeRemoveFavorite.
  ///
  /// In fr, this message translates to:
  /// **'Retirer des favoris'**
  String get assimeRemoveFavorite;

  /// No description provided for @assimeNewAlert.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle alerte'**
  String get assimeNewAlert;

  /// No description provided for @assimeAlertQuery.
  ///
  /// In fr, this message translates to:
  /// **'Ce que tu cherches'**
  String get assimeAlertQuery;

  /// No description provided for @assimeAlertMaxPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix maximum (facultatif)'**
  String get assimeAlertMaxPrice;

  /// No description provided for @assimeAlertNote.
  ///
  /// In fr, this message translates to:
  /// **'On te prévient quand une annonce correspond. L\'alerte ne lit que les annonces, jamais tes messages.'**
  String get assimeAlertNote;

  /// No description provided for @assimeNoAlerts.
  ///
  /// In fr, this message translates to:
  /// **'Aucune alerte pour l\'instant.'**
  String get assimeNoAlerts;

  /// No description provided for @assimeAlertUpTo.
  ///
  /// In fr, this message translates to:
  /// **'jusqu\'à {price} FCFA'**
  String assimeAlertUpTo(String price);

  /// No description provided for @assimeAlertMatches.
  ///
  /// In fr, this message translates to:
  /// **'{count} annonce(s) trouvée(s)'**
  String assimeAlertMatches(String count);

  /// No description provided for @assimeSponsored.
  ///
  /// In fr, this message translates to:
  /// **'Sponsorisé'**
  String get assimeSponsored;

  /// No description provided for @assimeWhyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi je vois cette annonce ?'**
  String get assimeWhyTitle;

  /// No description provided for @assimeWhyNotSponsored.
  ///
  /// In fr, this message translates to:
  /// **'Cette annonce n\'est plus mise en avant.'**
  String get assimeWhyNotSponsored;

  /// No description provided for @assimeReportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bilan de la mise en avant'**
  String get assimeReportTitle;

  /// No description provided for @assimeReportEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de mise en avant pour cette annonce.'**
  String get assimeReportEmpty;

  /// No description provided for @assimeReportPeriod.
  ///
  /// In fr, this message translates to:
  /// **'{days} jours · du {start} au {end}'**
  String assimeReportPeriod(String days, String start, String end);

  /// No description provided for @assimeReportImpressions.
  ///
  /// In fr, this message translates to:
  /// **'Vue en tête des résultats : {count} fois'**
  String assimeReportImpressions(String count);

  /// No description provided for @assimeReportStatusViews.
  ///
  /// In fr, this message translates to:
  /// **'Vue dans les statuts : {count} fois'**
  String assimeReportStatusViews(String count);

  /// No description provided for @assimeReportContacts.
  ///
  /// In fr, this message translates to:
  /// **'Personnes qui t\'ont contacté : {count}'**
  String assimeReportContacts(String count);

  /// No description provided for @assimeStatusPending.
  ///
  /// In fr, this message translates to:
  /// **'Place dans les statuts : en relecture par la modération'**
  String get assimeStatusPending;

  /// No description provided for @assimeStatusRejected.
  ///
  /// In fr, this message translates to:
  /// **'Place dans les statuts refusée par la modération'**
  String get assimeStatusRejected;

  /// No description provided for @koryKindTontine.
  ///
  /// In fr, this message translates to:
  /// **'Tontine'**
  String get koryKindTontine;

  /// No description provided for @koryFieldStake.
  ///
  /// In fr, this message translates to:
  /// **'Mise de chacun par tour (FCFA)'**
  String get koryFieldStake;

  /// No description provided for @koryRotation.
  ///
  /// In fr, this message translates to:
  /// **'Ordre des tours'**
  String get koryRotation;

  /// No description provided for @koryRotationHint.
  ///
  /// In fr, this message translates to:
  /// **'Glisse pour ordonner. L\'ordre est fixé à l\'ouverture et ne change plus.'**
  String get koryRotationHint;

  /// No description provided for @koryRemoveFromRotation.
  ///
  /// In fr, this message translates to:
  /// **'Retirer de la tontine'**
  String get koryRemoveFromRotation;

  /// No description provided for @koryNeedRotation.
  ///
  /// In fr, this message translates to:
  /// **'Une tontine demande au moins deux participants.'**
  String get koryNeedRotation;

  /// No description provided for @koryTontineNote.
  ///
  /// In fr, this message translates to:
  /// **'Chaque tour, chacun envoie sa mise au compte Mobile Money du bénéficiaire, qui confirme ce qu\'il a reçu. Pokou ne touche jamais l\'argent.'**
  String get koryTontineNote;

  /// No description provided for @koryRounds.
  ///
  /// In fr, this message translates to:
  /// **'Les tours'**
  String get koryRounds;

  /// No description provided for @koryRoundNumber.
  ///
  /// In fr, this message translates to:
  /// **'Tour {number}'**
  String koryRoundNumber(String number);

  /// No description provided for @koryRoundConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'{confirmed} confirmés sur {expected}'**
  String koryRoundConfirmed(String confirmed, String expected);

  /// No description provided for @koryNextRound.
  ///
  /// In fr, this message translates to:
  /// **'Passer au tour suivant'**
  String get koryNextRound;

  /// No description provided for @koryNextRoundBody.
  ///
  /// In fr, this message translates to:
  /// **'Le tour en cours se termine. Les contributions déjà déclarées restent à confirmer par son bénéficiaire.'**
  String get koryNextRoundBody;

  /// No description provided for @koryLastRoundBody.
  ///
  /// In fr, this message translates to:
  /// **'C\'était le dernier tour : la tontine sera clôturée. Le journal reste consultable.'**
  String get koryLastRoundBody;

  /// No description provided for @welcomeStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get welcomeStart;

  /// No description provided for @authAcceptAndContinue.
  ///
  /// In fr, this message translates to:
  /// **'Accepter et continuer'**
  String get authAcceptAndContinue;

  /// No description provided for @authAcceptNotice.
  ///
  /// In fr, this message translates to:
  /// **'En touchant « Accepter et continuer », tu acceptes les conditions d\'utilisation et la politique de confidentialité, et tu déclares avoir l\'âge requis.'**
  String get authAcceptNotice;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In fr, this message translates to:
  /// **'Cette action est définitive.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountRemovedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui est supprimé'**
  String get deleteAccountRemovedTitle;

  /// No description provided for @deleteAccountRemovedProfile.
  ///
  /// In fr, this message translates to:
  /// **'Ton profil, ta photo et ta sauvegarde'**
  String get deleteAccountRemovedProfile;

  /// No description provided for @deleteAccountRemovedChats.
  ///
  /// In fr, this message translates to:
  /// **'Tes discussions sur ce téléphone'**
  String get deleteAccountRemovedChats;

  /// No description provided for @deleteAccountRemovedBadge.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge, sans remboursement du mois en cours'**
  String get deleteAccountRemovedBadge;

  /// No description provided for @deleteAccountKeptTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui reste'**
  String get deleteAccountKeptTitle;

  /// No description provided for @deleteAccountKeptMessages.
  ///
  /// In fr, this message translates to:
  /// **'Les messages déjà reçus par tes contacts'**
  String get deleteAccountKeptMessages;

  /// No description provided for @deleteAccountKeptProof.
  ///
  /// In fr, this message translates to:
  /// **'Les traces du mode preuve chez les autres participants'**
  String get deleteAccountKeptProof;

  /// No description provided for @deleteAccountKeptKory.
  ///
  /// In fr, this message translates to:
  /// **'Le journal des cagnottes Kory, qui ne s’efface pas'**
  String get deleteAccountKeptKory;

  /// No description provided for @deleteAccountConfirmLabel.
  ///
  /// In fr, this message translates to:
  /// **'Confirme ton numéro'**
  String get deleteAccountConfirmLabel;

  /// No description provided for @deleteAccountMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Ce numéro ne correspond pas à ton compte.'**
  String get deleteAccountMismatch;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In fr, this message translates to:
  /// **'La suppression a échoué. Réessaie.'**
  String get deleteAccountFailed;

  /// No description provided for @helpTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aide et support'**
  String get helpTitle;

  /// No description provided for @helpSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher dans l’aide'**
  String get helpSearchHint;

  /// No description provided for @helpAskBaba.
  ///
  /// In fr, this message translates to:
  /// **'Demander à Baba'**
  String get helpAskBaba;

  /// No description provided for @helpAskBabaSub.
  ///
  /// In fr, this message translates to:
  /// **'L’assistant IA répond tout de suite'**
  String get helpAskBabaSub;

  /// No description provided for @helpFaqTitle.
  ///
  /// In fr, this message translates to:
  /// **'Questions fréquentes'**
  String get helpFaqTitle;

  /// No description provided for @helpQMoney.
  ///
  /// In fr, this message translates to:
  /// **'Pokou touche-t-il mon argent ?'**
  String get helpQMoney;

  /// No description provided for @helpAMoney.
  ///
  /// In fr, this message translates to:
  /// **'Non. Cagnottes, pharmacies et coursiers se paient de compte Mobile Money à compte Mobile Money. Pokou ne garde jamais ton argent.'**
  String get helpAMoney;

  /// No description provided for @helpQProof.
  ///
  /// In fr, this message translates to:
  /// **'Comment marche le mode preuve ?'**
  String get helpQProof;

  /// No description provided for @helpAProof.
  ///
  /// In fr, this message translates to:
  /// **'Activé par un titulaire de Pokou certifié, il garde visibles, barrés, les messages supprimés ou modifiés. C’est toujours affiché en tête de la discussion.'**
  String get helpAProof;

  /// No description provided for @helpQSms.
  ///
  /// In fr, this message translates to:
  /// **'Je ne reçois pas le code SMS'**
  String get helpQSms;

  /// No description provided for @helpASms.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie le numéro et le réseau, puis attends la fin du compte à rebours pour redemander un code. Pokou ne te demandera jamais ce code, ni par message ni par appel.'**
  String get helpASms;

  /// No description provided for @helpQCourier.
  ///
  /// In fr, this message translates to:
  /// **'Comment rejoindre Win Pokou ?'**
  String get helpQCourier;

  /// No description provided for @helpACourier.
  ///
  /// In fr, this message translates to:
  /// **'Dans Plus, ouvre la carte Win Pokou : identité, zones, compte Mobile Money et règles d’or. Win Pokou ouvre ville par ville.'**
  String get helpACourier;

  /// No description provided for @helpQScam.
  ///
  /// In fr, this message translates to:
  /// **'Comment repérer une arnaque ?'**
  String get helpQScam;

  /// No description provided for @helpAScam.
  ///
  /// In fr, this message translates to:
  /// **'Méfie-toi de qui demande un code reçu par SMS, ton code PIN ou un paiement urgent. Pokou ne le fait jamais. Bloque et signale le contact.'**
  String get helpAScam;

  /// No description provided for @helpSupport.
  ///
  /// In fr, this message translates to:
  /// **'Écrire au support'**
  String get helpSupport;

  /// No description provided for @helpSupportSub.
  ///
  /// In fr, this message translates to:
  /// **'Réponse dans l’application'**
  String get helpSupportSub;

  /// No description provided for @helpReport.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un problème'**
  String get helpReport;

  /// No description provided for @supportContactIntro.
  ///
  /// In fr, this message translates to:
  /// **'Pose ta question : l’équipe Pokou te répond ici, dans l’application.'**
  String get supportContactIntro;

  /// No description provided for @supportMessageHint.
  ///
  /// In fr, this message translates to:
  /// **'Ton message'**
  String get supportMessageHint;

  /// No description provided for @supportSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get supportSend;

  /// No description provided for @supportSent.
  ///
  /// In fr, this message translates to:
  /// **'Message envoyé au support.'**
  String get supportSent;

  /// No description provided for @supportMyRequests.
  ///
  /// In fr, this message translates to:
  /// **'Mes demandes'**
  String get supportMyRequests;

  /// No description provided for @supportNoRequests.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande pour l’instant.'**
  String get supportNoRequests;

  /// No description provided for @supportStatusOpen.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get supportStatusOpen;

  /// No description provided for @supportStatusAnswered.
  ///
  /// In fr, this message translates to:
  /// **'Répondu'**
  String get supportStatusAnswered;

  /// No description provided for @supportStatusClosed.
  ///
  /// In fr, this message translates to:
  /// **'Clôturé'**
  String get supportStatusClosed;

  /// No description provided for @supportKindQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Question au support'**
  String get supportKindQuestion;

  /// No description provided for @supportKindProblem.
  ///
  /// In fr, this message translates to:
  /// **'Problème signalé'**
  String get supportKindProblem;

  /// No description provided for @supportReplyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Réponse de l’équipe'**
  String get supportReplyLabel;

  /// No description provided for @supportSentOn.
  ///
  /// In fr, this message translates to:
  /// **'Envoyée le {date}'**
  String supportSentOn(String date);

  /// No description provided for @supportTooShort.
  ///
  /// In fr, this message translates to:
  /// **'Écris au moins 10 caractères.'**
  String get supportTooShort;

  /// No description provided for @supportTooMany.
  ///
  /// In fr, this message translates to:
  /// **'Tu as déjà envoyé plusieurs demandes. L’équipe y répond : réessaie plus tard.'**
  String get supportTooMany;

  /// No description provided for @supportFailed.
  ///
  /// In fr, this message translates to:
  /// **'Envoi impossible. Vérifie ta connexion et réessaie.'**
  String get supportFailed;

  /// No description provided for @supportLoadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger tes demandes.'**
  String get supportLoadFailed;

  /// No description provided for @supportProblemIntro.
  ///
  /// In fr, this message translates to:
  /// **'Dis-nous ce qui ne marche pas : l’équipe Pokou s’en occupe.'**
  String get supportProblemIntro;

  /// No description provided for @supportCategoryLabel.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get supportCategoryLabel;

  /// No description provided for @supportCategoryAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte et connexion'**
  String get supportCategoryAccount;

  /// No description provided for @supportCategoryMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get supportCategoryMessages;

  /// No description provided for @supportCategoryCalls.
  ///
  /// In fr, this message translates to:
  /// **'Appels'**
  String get supportCategoryCalls;

  /// No description provided for @supportCategoryNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get supportCategoryNotifications;

  /// No description provided for @supportCategoryCrash.
  ///
  /// In fr, this message translates to:
  /// **'L’application se ferme ou bloque'**
  String get supportCategoryCrash;

  /// No description provided for @supportCategoryOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get supportCategoryOther;

  /// No description provided for @supportDescriptionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get supportDescriptionLabel;

  /// No description provided for @supportDescriptionHint.
  ///
  /// In fr, this message translates to:
  /// **'Que s’est-il passé ? Qu’attendais-tu ?'**
  String get supportDescriptionHint;

  /// No description provided for @supportScreenshotAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une capture d’écran'**
  String get supportScreenshotAdd;

  /// No description provided for @supportScreenshotOptional.
  ///
  /// In fr, this message translates to:
  /// **'Facultatif'**
  String get supportScreenshotOptional;

  /// No description provided for @supportScreenshotRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get supportScreenshotRemove;

  /// No description provided for @supportDiagnosticsNote.
  ///
  /// In fr, this message translates to:
  /// **'La version de l’application et le système de ton téléphone sont joints, rien d’autre. Tes messages restent chiffrés : l’équipe ne les voit pas.'**
  String get supportDiagnosticsNote;

  /// No description provided for @supportProblemSentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Merci, c’est transmis'**
  String get supportProblemSentTitle;

  /// No description provided for @supportProblemSentBody.
  ///
  /// In fr, this message translates to:
  /// **'L’équipe Pokou va examiner ton signalement. Tu en suis l’état dans « Écrire au support ».'**
  String get supportProblemSentBody;

  /// No description provided for @supportDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get supportDone;

  /// No description provided for @helpNoResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucune question ne correspond. Demande à Baba.'**
  String get helpNoResult;

  /// No description provided for @aboutTitle.
  ///
  /// In fr, this message translates to:
  /// **'À propos de Pokou'**
  String get aboutTitle;

  /// No description provided for @aboutVersion.
  ///
  /// In fr, this message translates to:
  /// **'Version {version}'**
  String aboutVersion(String version);

  /// No description provided for @aboutTagline.
  ///
  /// In fr, this message translates to:
  /// **'La super app panafricaine'**
  String get aboutTagline;

  /// No description provided for @aboutIntro.
  ///
  /// In fr, this message translates to:
  /// **'Pokou réunit tes échanges, ta communauté et tes services du quotidien dans une seule application. Tu peux discuter, cotiser à plusieurs, te faire livrer tes médicaments, vendre et acheter près de chez toi.\n\nPokou est née de nos cultures africaines et s\'adresse à tous les peuples du monde. Elle est faite pour tout le monde.'**
  String get aboutIntro;

  /// No description provided for @aboutNamesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Le sens de nos noms'**
  String get aboutNamesTitle;

  /// No description provided for @aboutPokou.
  ///
  /// In fr, this message translates to:
  /// **'le Nom de la reine Abla Pokou, reine Akan, fille du Roi Oseï Tutu du Ghana, et devenue la figure fondatrice du peuple Baoulé.'**
  String get aboutPokou;

  /// No description provided for @aboutKory.
  ///
  /// In fr, this message translates to:
  /// **'le cauris, symbole ancestral d\'échange et de partage. C\'est le service de cagnottes et de tontines.'**
  String get aboutKory;

  /// No description provided for @aboutHonam.
  ///
  /// In fr, this message translates to:
  /// **'« aide-moi » en éwé. C\'est le service d\'accès aux pharmacies et de livraison de médicaments.'**
  String get aboutHonam;

  /// No description provided for @aboutAssime.
  ///
  /// In fr, this message translates to:
  /// **'« au marché » en éwé. C\'est le service de petites annonces.'**
  String get aboutAssime;

  /// No description provided for @aboutAblavi.
  ///
  /// In fr, this message translates to:
  /// **'“Abla” désigne en éwé les natives du mardi.'**
  String get aboutAblavi;

  /// No description provided for @aboutKimia.
  ///
  /// In fr, this message translates to:
  /// **'“la paix” en lingala'**
  String get aboutKimia;

  /// No description provided for @aboutKomi.
  ///
  /// In fr, this message translates to:
  /// **'désigne les natifs du “Samedi” en éwé.'**
  String get aboutKomi;

  /// No description provided for @aboutNanaOhene.
  ///
  /// In fr, this message translates to:
  /// **'prononcé “Nana Ohini” en Akan (Ghana) signifie “le grand père, le sage”'**
  String get aboutNanaOhene;

  /// No description provided for @aboutNanaOhemaa.
  ///
  /// In fr, this message translates to:
  /// **'signifie “la Reine mère, grand mère, l\'ancêtre, ou encore Queen mother”'**
  String get aboutNanaOhemaa;

  /// No description provided for @aboutNana.
  ///
  /// In fr, this message translates to:
  /// **'est un titre royal qui signifie “votre altesse”.'**
  String get aboutNana;

  /// No description provided for @aboutWetri.
  ///
  /// In fr, this message translates to:
  /// **'« mois », en éwé'**
  String get aboutWetri;

  /// No description provided for @aboutEpe.
  ///
  /// In fr, this message translates to:
  /// **'« année », en éwé'**
  String get aboutEpe;

  /// No description provided for @aboutNextNames.
  ///
  /// In fr, this message translates to:
  /// **'Ce n\'est qu\'un début : chaque nouveau service portera lui aussi un nom venu d\'une langue africaine.'**
  String get aboutNextNames;

  /// No description provided for @aboutCommitmentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notre engagement'**
  String get aboutCommitmentTitle;

  /// No description provided for @aboutCommitmentBody.
  ///
  /// In fr, this message translates to:
  /// **'Pokou est un écosystème de services numériques exploité par P & ASSOCIÉS.\n\nPokou n\'émet pas de monnaie électronique, ne tient pas de comptes de paiement et ne conserve aucun fonds. Tes paiements partent directement de ton compte Mobile Money et passent par des prestataires de services de paiement habilités.\n\nHONAM ne vend pas de médicaments. Il facilite l\'envoi de tes ordonnances et l\'organisation de la livraison, sous la responsabilité de ton pharmacien.'**
  String get aboutCommitmentBody;

  /// No description provided for @aboutContactTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nous contacter'**
  String get aboutContactTitle;

  /// No description provided for @aboutContactSupport.
  ///
  /// In fr, this message translates to:
  /// **'Service client'**
  String get aboutContactSupport;

  /// No description provided for @aboutContactGeneral.
  ///
  /// In fr, this message translates to:
  /// **'Contact'**
  String get aboutContactGeneral;

  /// No description provided for @aboutContactPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Protection des données'**
  String get aboutContactPrivacy;

  /// No description provided for @aboutContactPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone et Pokou'**
  String get aboutContactPhone;

  /// No description provided for @aboutLicenses.
  ///
  /// In fr, this message translates to:
  /// **'Licences des logiciels libres'**
  String get aboutLicenses;

  /// No description provided for @legalEssentials.
  ///
  /// In fr, this message translates to:
  /// **'L’essentiel'**
  String get legalEssentials;

  /// No description provided for @legalFullText.
  ///
  /// In fr, this message translates to:
  /// **'Texte complet'**
  String get legalFullText;

  /// No description provided for @termsE1.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne touche jamais l’argent : cagnottes, pharmacies et coursiers se paient de compte Mobile Money à compte Mobile Money.'**
  String get termsE1;

  /// No description provided for @termsE2.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve garde la trace des messages supprimés, et c’est toujours affiché.'**
  String get termsE2;

  /// No description provided for @termsE3.
  ///
  /// In fr, this message translates to:
  /// **'Honam n’est pas un service d’urgence.'**
  String get termsE3;

  /// No description provided for @termsE4.
  ///
  /// In fr, this message translates to:
  /// **'Les badges payants se résilient à tout moment.'**
  String get termsE4;

  /// No description provided for @privacyE1.
  ///
  /// In fr, this message translates to:
  /// **'Ton numéro n’est jamais montré à un vendeur ni à un coursier.'**
  String get privacyE1;

  /// No description provided for @privacyE2.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne lit pas tes messages. Un signalement n’envoie que les 5 derniers au support.'**
  String get privacyE2;

  /// No description provided for @privacyE3.
  ///
  /// In fr, this message translates to:
  /// **'La position du coursier n’est pas conservée après la livraison.'**
  String get privacyE3;

  /// No description provided for @privacyE4.
  ///
  /// In fr, this message translates to:
  /// **'Les annonces sponsorisées sont ciblées par ville, jamais à partir de tes messages.'**
  String get privacyE4;

  /// No description provided for @languageNote.
  ///
  /// In fr, this message translates to:
  /// **'La langue de l’application ne change pas celle de tes messages. Les noms Pokou, Kory, Honam et Assimé restent les mêmes dans toutes les langues.'**
  String get languageNote;

  /// No description provided for @securityPinWarning.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne te demandera jamais ton code PIN ni le code reçu par SMS, ni par message ni par appel.'**
  String get securityPinWarning;

  /// No description provided for @statusReplyPrivate.
  ///
  /// In fr, this message translates to:
  /// **'Ta réponse arrive en privé, dans votre discussion à deux.'**
  String get statusReplyPrivate;

  /// No description provided for @statusViewersNote.
  ///
  /// In fr, this message translates to:
  /// **'Toi seul vois cette liste. Les réponses arrivent en privé, dans vos discussions.'**
  String get statusViewersNote;

  /// No description provided for @statusWhoSees.
  ///
  /// In fr, this message translates to:
  /// **'Qui voit mes statuts'**
  String get statusWhoSees;

  /// No description provided for @attachCompressNote.
  ///
  /// In fr, this message translates to:
  /// **'Photos et vidéos sont compressées avant l’envoi pour économiser tes données.'**
  String get attachCompressNote;

  /// No description provided for @otpTitle.
  ///
  /// In fr, this message translates to:
  /// **'Saisis le code'**
  String get otpTitle;

  /// No description provided for @pinForgot.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN oublié ?'**
  String get pinForgot;

  /// No description provided for @pinTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton code PIN'**
  String get pinTitle;

  /// No description provided for @statusReplyHint.
  ///
  /// In fr, this message translates to:
  /// **'Répondre à {name}…'**
  String statusReplyHint(String name);

  /// No description provided for @statusReplyQuote.
  ///
  /// In fr, this message translates to:
  /// **'↩ En réponse à ton statut'**
  String get statusReplyQuote;

  /// No description provided for @statusReplySent.
  ///
  /// In fr, this message translates to:
  /// **'Réponse envoyée en privé.'**
  String get statusReplySent;

  /// No description provided for @changeNumberTitle.
  ///
  /// In fr, this message translates to:
  /// **'Changer de numéro'**
  String get changeNumberTitle;

  /// No description provided for @changeNumberOld.
  ///
  /// In fr, this message translates to:
  /// **'Ancien numéro'**
  String get changeNumberOld;

  /// No description provided for @changeNumberNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau numéro'**
  String get changeNumberNew;

  /// No description provided for @changeNumberNotify.
  ///
  /// In fr, this message translates to:
  /// **'Prévenir mes contacts'**
  String get changeNumberNotify;

  /// No description provided for @changeNumberNotifyAll.
  ///
  /// In fr, this message translates to:
  /// **'Tous mes contacts'**
  String get changeNumberNotifyAll;

  /// No description provided for @changeNumberNotifyChatted.
  ///
  /// In fr, this message translates to:
  /// **'Ceux avec qui j’ai discuté'**
  String get changeNumberNotifyChatted;

  /// No description provided for @changeNumberNotifyNone.
  ///
  /// In fr, this message translates to:
  /// **'Personne'**
  String get changeNumberNotifyNone;

  /// No description provided for @changeNumberNotifyNoneSub.
  ///
  /// In fr, this message translates to:
  /// **'Tes groupes sont toujours prévenus'**
  String get changeNumberNotifyNoneSub;

  /// No description provided for @changeNumberInfo.
  ///
  /// In fr, this message translates to:
  /// **'Ton compte, tes discussions, ton badge Pokou certifié et tes cagnottes Kory te suivent. Un code est envoyé au nouveau numéro.'**
  String get changeNumberInfo;

  /// No description provided for @changeNumberKoryWarning.
  ///
  /// In fr, this message translates to:
  /// **'Si tu es collecteur d’une cagnotte, ton numéro de collecte ne change pas tout seul : modifie-le dans Kory, les membres en seront prévenus.'**
  String get changeNumberKoryWarning;

  /// No description provided for @changeNumberSendCode.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le code'**
  String get changeNumberSendCode;

  /// No description provided for @changeNumberCodeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code reçu par SMS'**
  String get changeNumberCodeLabel;

  /// No description provided for @changeNumberConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le changement'**
  String get changeNumberConfirm;

  /// No description provided for @changeNumberDone.
  ///
  /// In fr, this message translates to:
  /// **'Ton numéro est changé.'**
  String get changeNumberDone;

  /// No description provided for @pinForgotIntro.
  ///
  /// In fr, this message translates to:
  /// **'Sans ton code PIN, tu retrouves ton compte ainsi :'**
  String get pinForgotIntro;

  /// No description provided for @pinForgotWait.
  ///
  /// In fr, this message translates to:
  /// **'Attendre 7 jours'**
  String get pinForgotWait;

  /// No description provided for @pinForgotWaitSub.
  ///
  /// In fr, this message translates to:
  /// **'Ensuite, tu te connectes sans code PIN avec le code SMS, à condition de garder ton numéro'**
  String get pinForgotWaitSub;

  /// No description provided for @pinForgotWarning.
  ///
  /// In fr, this message translates to:
  /// **'Le délai de 7 jours empêche quelqu’un qui aurait volé ta carte SIM de prendre ton compte tout de suite.'**
  String get pinForgotWarning;

  /// No description provided for @pinForgotMeanwhile.
  ///
  /// In fr, this message translates to:
  /// **'Pendant l’attente, tes contacts continuent de te voir et tes messages t’attendent.'**
  String get pinForgotMeanwhile;

  /// No description provided for @pinForgotContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get pinForgotContinue;

  /// No description provided for @pinForgotScheduled.
  ///
  /// In fr, this message translates to:
  /// **'C’est noté. À partir du {date}, le code SMS suffira pour te connecter.'**
  String pinForgotScheduled(String date);

  /// No description provided for @groupDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le groupe'**
  String get groupDelete;

  /// No description provided for @groupDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer « {name} » ?'**
  String groupDeleteTitle(String name);

  /// No description provided for @groupDeleteBody.
  ///
  /// In fr, this message translates to:
  /// **'Le groupe disparaît pour tous ses membres, avec ses messages. Cette action est définitive.'**
  String get groupDeleteBody;

  /// No description provided for @groupDeleteFailed.
  ///
  /// In fr, this message translates to:
  /// **'Suppression impossible — réessaie.'**
  String get groupDeleteFailed;

  /// No description provided for @groupManageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Gérer le groupe'**
  String get groupManageTitle;

  /// No description provided for @groupManageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Autorisations, nouveaux membres, messages éphémères'**
  String get groupManageSubtitle;

  /// No description provided for @groupPermissions.
  ///
  /// In fr, this message translates to:
  /// **'Autorisations'**
  String get groupPermissions;

  /// No description provided for @groupEditInfoSetting.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le nom et la photo'**
  String get groupEditInfoSetting;

  /// No description provided for @groupSendSetting.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer des messages'**
  String get groupSendSetting;

  /// No description provided for @groupApproveSetting.
  ///
  /// In fr, this message translates to:
  /// **'Approuver les nouveaux membres'**
  String get groupApproveSetting;

  /// No description provided for @groupApproveSettingSub.
  ///
  /// In fr, this message translates to:
  /// **'Un administrateur valide chaque entrée par lien'**
  String get groupApproveSettingSub;

  /// No description provided for @groupAllMembers.
  ///
  /// In fr, this message translates to:
  /// **'Tous les membres'**
  String get groupAllMembers;

  /// No description provided for @groupDisappearing.
  ///
  /// In fr, this message translates to:
  /// **'Messages éphémères'**
  String get groupDisappearing;

  /// No description provided for @groupDisappearingOff.
  ///
  /// In fr, this message translates to:
  /// **'Désactivés'**
  String get groupDisappearingOff;

  /// No description provided for @groupDisappearing24h.
  ///
  /// In fr, this message translates to:
  /// **'24 heures'**
  String get groupDisappearing24h;

  /// No description provided for @groupDisappearing7d.
  ///
  /// In fr, this message translates to:
  /// **'7 jours'**
  String get groupDisappearing7d;

  /// No description provided for @groupDisappearing90d.
  ///
  /// In fr, this message translates to:
  /// **'90 jours'**
  String get groupDisappearing90d;

  /// No description provided for @groupJoinRequests.
  ///
  /// In fr, this message translates to:
  /// **'Demandes d’entrée'**
  String get groupJoinRequests;

  /// No description provided for @groupNoJoinRequest.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande en attente.'**
  String get groupNoJoinRequest;

  /// No description provided for @groupApprove.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get groupApprove;

  /// No description provided for @groupReject.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get groupReject;

  /// No description provided for @groupJoinPending.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée : un administrateur doit valider ton entrée.'**
  String get groupJoinPending;

  /// No description provided for @groupSettingsSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Réglage non enregistré — réessaie.'**
  String get groupSettingsSaveFailed;

  /// No description provided for @groupLeaveKoryNote.
  ///
  /// In fr, this message translates to:
  /// **'Quitter le groupe ne supprime pas la cagnotte en cours : tes contributions restent dans le journal Kory.'**
  String get groupLeaveKoryNote;

  /// No description provided for @messageWaiting.
  ///
  /// In fr, this message translates to:
  /// **'En attente de ce message…'**
  String get messageWaiting;

  /// No description provided for @messageUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Ce message n’est plus disponible'**
  String get messageUnavailable;

  /// No description provided for @messageWaitingTitle.
  ///
  /// In fr, this message translates to:
  /// **'En attente de ce message'**
  String get messageWaitingTitle;

  /// No description provided for @messageWaitingHelp.
  ///
  /// In fr, this message translates to:
  /// **'Ce message est chiffré de bout en bout et ton téléphone n’a pas pu l’ouvrir, par exemple après une réinstallation. Pokou a demandé à l’expéditeur de te le renvoyer : il s’affichera dès que son téléphone sera connecté.'**
  String get messageWaitingHelp;

  /// No description provided for @messageUnavailableHelp.
  ///
  /// In fr, this message translates to:
  /// **'L’expéditeur ne peut plus renvoyer ce message : il ne l’a plus sur son téléphone, ou tu n’étais pas encore dans le groupe quand il a été écrit. Tu peux lui demander de te le réécrire.'**
  String get messageUnavailableHelp;

  /// No description provided for @messageWaitingRetry.
  ///
  /// In fr, this message translates to:
  /// **'Redemander'**
  String get messageWaitingRetry;

  /// No description provided for @callWaitingNotice.
  ///
  /// In fr, this message translates to:
  /// **'Tu es déjà en appel. Refuser le garde ; accepter le termine.'**
  String get callWaitingNotice;

  /// No description provided for @callEndAndAccept.
  ///
  /// In fr, this message translates to:
  /// **'Terminer et accepter'**
  String get callEndAndAccept;

  /// No description provided for @koryOverline.
  ///
  /// In fr, this message translates to:
  /// **'Épargne solidaire'**
  String get koryOverline;

  /// No description provided for @koryActiveCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 active} other{{count} actives}}'**
  String koryActiveCount(int count);

  /// No description provided for @searchIntro.
  ///
  /// In fr, this message translates to:
  /// **'Cherche dans tes messages, les chaînes et les annonces d’Assimé.'**
  String get searchIntro;

  /// No description provided for @searchRecent.
  ///
  /// In fr, this message translates to:
  /// **'Recherches récentes'**
  String get searchRecent;

  /// No description provided for @homeTagline.
  ///
  /// In fr, this message translates to:
  /// **'Tout ce qui compte, au même endroit.'**
  String get homeTagline;

  /// No description provided for @homeWhatToDo.
  ///
  /// In fr, this message translates to:
  /// **'Que veux-tu faire ?'**
  String get homeWhatToDo;

  /// No description provided for @homeInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get homeInProgress;

  /// No description provided for @homeKoryPitch.
  ///
  /// In fr, this message translates to:
  /// **'Collecte à plusieurs pour un projet, un événement ou une tontine.'**
  String get homeKoryPitch;

  /// No description provided for @homeHonamPitch.
  ///
  /// In fr, this message translates to:
  /// **'Envoie ton ordonnance et reçois les devis des pharmacies proches.'**
  String get homeHonamPitch;

  /// No description provided for @homeAssimeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Assimé'**
  String get homeAssimeTitle;

  /// No description provided for @homeAssimeSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Petites annonces'**
  String get homeAssimeSubtitle;

  /// No description provided for @homeAssimePitch.
  ///
  /// In fr, this message translates to:
  /// **'Achète et vends près de chez toi, en toute confiance.'**
  String get homeAssimePitch;

  /// No description provided for @homeAssimeCta.
  ///
  /// In fr, this message translates to:
  /// **'Voir les annonces'**
  String get homeAssimeCta;

  /// No description provided for @koryPledgeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Je m’engage'**
  String get koryPledgeTitle;

  /// No description provided for @koryPledgeSubtitleDue.
  ///
  /// In fr, this message translates to:
  /// **'{title} · clôture le {date}'**
  String koryPledgeSubtitleDue(Object date, Object title);

  /// No description provided for @koryPledgeStart.
  ///
  /// In fr, this message translates to:
  /// **'Montant de départ'**
  String get koryPledgeStart;

  /// No description provided for @koryPledgeDailyToggle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un montant journalier'**
  String get koryPledgeDailyToggle;

  /// No description provided for @koryPledgeDailyToggleSub.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté chaque jour à ton engagement, jusqu’à la clôture'**
  String get koryPledgeDailyToggleSub;

  /// No description provided for @koryPledgePerDay.
  ///
  /// In fr, this message translates to:
  /// **'Montant par jour'**
  String get koryPledgePerDay;

  /// No description provided for @koryPledgeStartRow.
  ///
  /// In fr, this message translates to:
  /// **'Départ'**
  String get koryPledgeStartRow;

  /// No description provided for @koryPledgeDailyRow.
  ///
  /// In fr, this message translates to:
  /// **'{amount} × {days} jours'**
  String koryPledgeDailyRow(Object amount, Object days);

  /// No description provided for @koryPledgeTotalAt.
  ///
  /// In fr, this message translates to:
  /// **'Total engagé au {date}'**
  String koryPledgeTotalAt(Object date);

  /// No description provided for @koryPledgeEditableNotice.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux modifier ton engagement pendant 8 h. Ensuite il devient ferme : il s’inscrit au journal et le collecteur le voit.'**
  String get koryPledgeEditableNotice;

  /// No description provided for @koryPledgeConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer mon engagement'**
  String get koryPledgeConfirm;

  /// No description provided for @koryPledgeNeedDue.
  ///
  /// In fr, this message translates to:
  /// **'Un montant journalier demande une date de fin.'**
  String get koryPledgeNeedDue;

  /// No description provided for @koryMyPledgeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon engagement'**
  String get koryMyPledgeTitle;

  /// No description provided for @koryEditableFor.
  ///
  /// In fr, this message translates to:
  /// **'Modifiable encore {duration}'**
  String koryEditableFor(Object duration);

  /// No description provided for @koryFirmToday.
  ///
  /// In fr, this message translates to:
  /// **'Devient ferme aujourd’hui à {time}'**
  String koryFirmToday(Object time);

  /// No description provided for @koryFirmOn.
  ///
  /// In fr, this message translates to:
  /// **'Devient ferme le {date} à {time}'**
  String koryFirmOn(Object date, Object time);

  /// No description provided for @koryDailyRow.
  ///
  /// In fr, this message translates to:
  /// **'Montant journalier'**
  String get koryDailyRow;

  /// No description provided for @koryPerDay.
  ///
  /// In fr, this message translates to:
  /// **'{amount} par jour'**
  String koryPerDay(Object amount);

  /// No description provided for @koryPledgeEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier mon engagement'**
  String get koryPledgeEdit;

  /// No description provided for @koryTimelineSaved.
  ///
  /// In fr, this message translates to:
  /// **'Engagement enregistré'**
  String get koryTimelineSaved;

  /// No description provided for @koryTimelineEditable.
  ///
  /// In fr, this message translates to:
  /// **'Modifiable pendant 8 h'**
  String get koryTimelineEditable;

  /// No description provided for @koryTimelineUntil.
  ///
  /// In fr, this message translates to:
  /// **'Jusqu’à {time} · le collecteur ne le voit pas encore'**
  String koryTimelineUntil(Object time);

  /// No description provided for @koryTimelineFirm.
  ///
  /// In fr, this message translates to:
  /// **'Engagement ferme'**
  String get koryTimelineFirm;

  /// No description provided for @koryTimelineFirmSub.
  ///
  /// In fr, this message translates to:
  /// **'Inscrit au journal, visible du collecteur'**
  String get koryTimelineFirmSub;

  /// No description provided for @koryPayNowOrLater.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux verser dès maintenant, ou attendre la clôture : Pokou te rappellera ce qu’il reste à verser.'**
  String get koryPayNowOrLater;

  /// No description provided for @koryPayNow.
  ///
  /// In fr, this message translates to:
  /// **'Verser maintenant'**
  String get koryPayNow;

  /// No description provided for @koryFirmSince.
  ///
  /// In fr, this message translates to:
  /// **'Ferme depuis le {date}'**
  String koryFirmSince(Object date);

  /// No description provided for @koryPaidConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Versé et confirmé'**
  String get koryPaidConfirmed;

  /// No description provided for @koryRemainingToPay.
  ///
  /// In fr, this message translates to:
  /// **'Reste à verser'**
  String get koryRemainingToPay;

  /// No description provided for @koryNextDailyAdd.
  ///
  /// In fr, this message translates to:
  /// **'Prochain ajout journalier : demain, +{amount}'**
  String koryNextDailyAdd(Object amount);

  /// No description provided for @koryFirmNotice.
  ///
  /// In fr, this message translates to:
  /// **'Un engagement ferme ne se modifie plus. En cas d’imprévu, écris au collecteur : lui seul peut l’annuler, et c’est noté au journal.'**
  String get koryFirmNotice;

  /// No description provided for @koryPayAmount.
  ///
  /// In fr, this message translates to:
  /// **'Verser {amount}'**
  String koryPayAmount(Object amount);

  /// No description provided for @koryWriteTo.
  ///
  /// In fr, this message translates to:
  /// **'Écrire à {name}'**
  String koryWriteTo(Object name);

  /// No description provided for @koryMyPledgeTotal.
  ///
  /// In fr, this message translates to:
  /// **'Engagé : {amount}'**
  String koryMyPledgeTotal(Object amount);

  /// No description provided for @koryContestedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contribution contestée'**
  String get koryContestedTitle;

  /// No description provided for @koryContestedHead.
  ///
  /// In fr, this message translates to:
  /// **'{name} n’a pas constaté ton envoi'**
  String koryContestedHead(Object name);

  /// No description provided for @koryContestedDeclared.
  ///
  /// In fr, this message translates to:
  /// **'{amount} déclarés à {time}'**
  String koryContestedDeclared(Object amount, Object time);

  /// No description provided for @koryContestedReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif : « {reason} »'**
  String koryContestedReason(Object reason);

  /// No description provided for @koryCheckReference.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier la référence'**
  String get koryCheckReference;

  /// No description provided for @koryAddSmsCapture.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une capture du SMS'**
  String get koryAddSmsCapture;

  /// No description provided for @koryContestedOperatorNotice.
  ///
  /// In fr, this message translates to:
  /// **'Si tu as envoyé sur un autre numéro, seul ton opérateur peut récupérer l’argent : il ne passe jamais par Pokou.'**
  String get koryContestedOperatorNotice;

  /// No description provided for @koryResubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyé au collecteur pour une nouvelle vérification.'**
  String get koryResubmitted;

  /// No description provided for @koryRejectReasonTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi ne l’as-tu pas reçu ?'**
  String get koryRejectReasonTitle;

  /// No description provided for @koryRejectReasonHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. Rien reçu sur mon compte Mobile Money à cette heure-là.'**
  String get koryRejectReasonHint;

  /// No description provided for @koryFinishTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fin de la collecte'**
  String get koryFinishTitle;

  /// No description provided for @koryFinishSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{title} · vue du collecteur'**
  String koryFinishSubtitle(Object title);

  /// No description provided for @koryFinishDueNotice.
  ///
  /// In fr, this message translates to:
  /// **'La date de fin est atteinte : à toi de clôturer ou de prolonger.'**
  String get koryFinishDueNotice;

  /// No description provided for @koryEngaged.
  ///
  /// In fr, this message translates to:
  /// **'Engagé'**
  String get koryEngaged;

  /// No description provided for @koryParticipantsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 participant} other{{count} participants}}'**
  String koryParticipantsCount(num count);

  /// No description provided for @koryConfirmedLabel.
  ///
  /// In fr, this message translates to:
  /// **'Confirmé'**
  String get koryConfirmedLabel;

  /// No description provided for @koryOnGoal.
  ///
  /// In fr, this message translates to:
  /// **'sur {amount}'**
  String koryOnGoal(Object amount);

  /// No description provided for @koryToConfirmLabel.
  ///
  /// In fr, this message translates to:
  /// **'À confirmer'**
  String get koryToConfirmLabel;

  /// No description provided for @koryDeclarationsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 déclaration} other{{count} déclarations}}'**
  String koryDeclarationsCount(num count);

  /// No description provided for @koryWhatDoYouDo.
  ///
  /// In fr, this message translates to:
  /// **'Que fais-tu ?'**
  String get koryWhatDoYouDo;

  /// No description provided for @koryCloseCollect.
  ///
  /// In fr, this message translates to:
  /// **'Clôturer la collecte'**
  String get koryCloseCollect;

  /// No description provided for @koryCloseCollectSub.
  ///
  /// In fr, this message translates to:
  /// **'Chacun reçoit ce qu’il lui reste à verser, et le lien vers son compte Mobile Money'**
  String get koryCloseCollectSub;

  /// No description provided for @koryExtend.
  ///
  /// In fr, this message translates to:
  /// **'Prolonger'**
  String get koryExtend;

  /// No description provided for @koryExtendSub.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle date de fin : {date} · les engagements restent fermes'**
  String koryExtendSub(Object date);

  /// No description provided for @koryFinishJournalNote.
  ///
  /// In fr, this message translates to:
  /// **'Les participants sont prévenus par une notification. Le journal garde la date et ton choix.'**
  String get koryFinishJournalNote;

  /// No description provided for @koryCloseAndNotify.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Clôturer et prévenir le participant} other{Clôturer et prévenir les {count} participants}}'**
  String koryCloseAndNotify(num count);

  /// No description provided for @koryExtendTo.
  ///
  /// In fr, this message translates to:
  /// **'Prolonger jusqu’au {date}'**
  String koryExtendTo(Object date);

  /// No description provided for @koryFinishCta.
  ///
  /// In fr, this message translates to:
  /// **'Clôturer ou prolonger'**
  String get koryFinishCta;

  /// No description provided for @koryClosedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Collecte clôturée'**
  String get koryClosedTitle;

  /// No description provided for @koryClosedSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{title} · vue du participant'**
  String koryClosedSubtitle(Object title);

  /// No description provided for @koryClosedBody.
  ///
  /// In fr, this message translates to:
  /// **'{name} a clôturé la collecte le {date}. Il te reste à verser la fin de ton engagement.'**
  String koryClosedBody(Object date, Object name);

  /// No description provided for @koryAlreadyConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Déjà confirmé'**
  String get koryAlreadyConfirmed;

  /// No description provided for @koryToPay.
  ///
  /// In fr, this message translates to:
  /// **'À verser'**
  String get koryToPay;

  /// No description provided for @korySendTo.
  ///
  /// In fr, this message translates to:
  /// **'Envoie à'**
  String get korySendTo;

  /// No description provided for @koryReferenceToGive.
  ///
  /// In fr, this message translates to:
  /// **'Référence à indiquer {reference}'**
  String koryReferenceToGive(Object reference);

  /// No description provided for @koryCopyReference.
  ///
  /// In fr, this message translates to:
  /// **'Copier la référence'**
  String get koryCopyReference;

  /// No description provided for @koryPayFromWallet.
  ///
  /// In fr, this message translates to:
  /// **'Verser {amount} depuis mon compte Mobile Money'**
  String koryPayFromWallet(Object amount);

  /// No description provided for @koryAlreadySent.
  ///
  /// In fr, this message translates to:
  /// **'J’ai déjà envoyé'**
  String get koryAlreadySent;

  /// No description provided for @notifCenterTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifCenterTitle;

  /// No description provided for @notifReadAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout lire'**
  String get notifReadAll;

  /// No description provided for @notifToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd’hui'**
  String get notifToday;

  /// No description provided for @notifYesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get notifYesterday;

  /// No description provided for @notifEarlier.
  ///
  /// In fr, this message translates to:
  /// **'Plus tôt'**
  String get notifEarlier;

  /// No description provided for @notifMessagesElsewhere.
  ///
  /// In fr, this message translates to:
  /// **'Les messages n’apparaissent pas ici : ils restent dans Discussions.'**
  String get notifMessagesElsewhere;

  /// No description provided for @notifEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification pour l’instant.'**
  String get notifEmpty;

  /// No description provided for @notifServiceCertified.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié'**
  String get notifServiceCertified;

  /// No description provided for @notifSettings.
  ///
  /// In fr, this message translates to:
  /// **'Réglages des notifications'**
  String get notifSettings;

  /// No description provided for @certPausedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Badge en pause'**
  String get certPausedTitle;

  /// No description provided for @certPausedBody.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement du {due} n’a pas abouti. Ton badge est masqué depuis le {since}, après {days} jours de grâce.'**
  String certPausedBody(Object days, Object due, Object since);

  /// No description provided for @certWhatRemains.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui reste'**
  String get certWhatRemains;

  /// No description provided for @certRemainsChats.
  ///
  /// In fr, this message translates to:
  /// **'Tes discussions et tes contacts'**
  String get certRemainsChats;

  /// No description provided for @certRemainsTraces.
  ///
  /// In fr, this message translates to:
  /// **'Les traces déjà enregistrées par le mode preuve'**
  String get certRemainsTraces;

  /// No description provided for @certWhatPaused.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui est en pause'**
  String get certWhatPaused;

  /// No description provided for @certPausedBadge.
  ///
  /// In fr, this message translates to:
  /// **'Le badge et le nom vérifié'**
  String get certPausedBadge;

  /// No description provided for @certPausedProof.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve des nouveaux messages et l’export daté'**
  String get certPausedProof;

  /// No description provided for @certPausedWallet.
  ///
  /// In fr, this message translates to:
  /// **'Le paiement se fait par ton compte Mobile Money. Si ton solde était insuffisant, recharge-le puis réessaie.'**
  String get certPausedWallet;

  /// No description provided for @certPausedPay.
  ///
  /// In fr, this message translates to:
  /// **'Payer {amount} et réafficher mon badge'**
  String certPausedPay(Object amount);

  /// No description provided for @certChangePlan.
  ///
  /// In fr, this message translates to:
  /// **'Changer de formule'**
  String get certChangePlan;

  /// No description provided for @annSoldTitle.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme vendue'**
  String get annSoldTitle;

  /// No description provided for @annSoldWho.
  ///
  /// In fr, this message translates to:
  /// **'À qui l’as-tu vendue ? Cette personne pourra noter la transaction.'**
  String get annSoldWho;

  /// No description provided for @annSoldDiscussionOf.
  ///
  /// In fr, this message translates to:
  /// **'Discussion du {date}'**
  String annSoldDiscussionOf(Object date);

  /// No description provided for @annSoldOutside.
  ///
  /// In fr, this message translates to:
  /// **'Quelqu’un hors de Pokou'**
  String get annSoldOutside;

  /// No description provided for @annSoldOutsideSub.
  ///
  /// In fr, this message translates to:
  /// **'Pas de note possible pour cette vente'**
  String get annSoldOutsideSub;

  /// No description provided for @annSoldFinalPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix final'**
  String get annSoldFinalPrice;

  /// No description provided for @annSoldPriceHelp.
  ///
  /// In fr, this message translates to:
  /// **'Visible seulement de toi et de l’acheteur'**
  String get annSoldPriceHelp;

  /// No description provided for @annSoldConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la vente'**
  String get annSoldConfirm;

  /// No description provided for @annSoldBadge.
  ///
  /// In fr, this message translates to:
  /// **'Vendue'**
  String get annSoldBadge;

  /// No description provided for @annSoldDone.
  ///
  /// In fr, this message translates to:
  /// **'Vente enregistrée.'**
  String get annSoldDone;

  /// No description provided for @annRateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Noter la transaction'**
  String get annRateTitle;

  /// No description provided for @annRateHow.
  ///
  /// In fr, this message translates to:
  /// **'Comment s’est passée ta transaction ?'**
  String get annRateHow;

  /// No description provided for @annRate1.
  ///
  /// In fr, this message translates to:
  /// **'Décevant'**
  String get annRate1;

  /// No description provided for @annRate2.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get annRate2;

  /// No description provided for @annRate3.
  ///
  /// In fr, this message translates to:
  /// **'Correct'**
  String get annRate3;

  /// No description provided for @annRate4.
  ///
  /// In fr, this message translates to:
  /// **'Très bien'**
  String get annRate4;

  /// No description provided for @annRate5.
  ///
  /// In fr, this message translates to:
  /// **'Excellent'**
  String get annRate5;

  /// No description provided for @annRateStars.
  ///
  /// In fr, this message translates to:
  /// **'{count} étoiles sur 5'**
  String annRateStars(Object count);

  /// No description provided for @annRateWentWell.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui s’est bien passé'**
  String get annRateWentWell;

  /// No description provided for @annTagAsDescribed.
  ///
  /// In fr, this message translates to:
  /// **'Conforme à l’annonce'**
  String get annTagAsDescribed;

  /// No description provided for @annTagPunctual.
  ///
  /// In fr, this message translates to:
  /// **'Ponctuelle'**
  String get annTagPunctual;

  /// No description provided for @annTagFairPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix respecté'**
  String get annTagFairPrice;

  /// No description provided for @annTagFriendly.
  ///
  /// In fr, this message translates to:
  /// **'Aimable'**
  String get annTagFriendly;

  /// No description provided for @annTagCommunication.
  ///
  /// In fr, this message translates to:
  /// **'Bonne communication'**
  String get annTagCommunication;

  /// No description provided for @annRateComment.
  ///
  /// In fr, this message translates to:
  /// **'Ton avis (facultatif)'**
  String get annRateComment;

  /// No description provided for @annRateNotice.
  ///
  /// In fr, this message translates to:
  /// **'Ton avis s’affiche avec ton prénom et l’initiale de ton nom. Seule une vente confirmée par le vendeur peut être notée, une seule fois.'**
  String get annRateNotice;

  /// No description provided for @annRatePublish.
  ///
  /// In fr, this message translates to:
  /// **'Publier mon avis'**
  String get annRatePublish;

  /// No description provided for @annRatePublished.
  ///
  /// In fr, this message translates to:
  /// **'Merci, ton avis est publié.'**
  String get annRatePublished;

  /// No description provided for @annRateAlready.
  ///
  /// In fr, this message translates to:
  /// **'Tu as déjà noté cette vente.'**
  String get annRateAlready;

  /// No description provided for @annRateSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{seller} · {product}'**
  String annRateSubtitle(Object product, Object seller);

  /// No description provided for @backupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde'**
  String get backupTitle;

  /// No description provided for @backupWhere.
  ///
  /// In fr, this message translates to:
  /// **'Pokou, chiffrée sur ton téléphone'**
  String get backupWhere;

  /// No description provided for @backupLast.
  ///
  /// In fr, this message translates to:
  /// **'Dernière sauvegarde'**
  String get backupLast;

  /// No description provided for @backupContent.
  ///
  /// In fr, this message translates to:
  /// **'Contenu'**
  String get backupContent;

  /// No description provided for @backupContentValue.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 discussion} other{{count} discussions}} · {size}'**
  String backupContentValue(num count, Object size);

  /// No description provided for @backupNever.
  ///
  /// In fr, this message translates to:
  /// **'Jamais'**
  String get backupNever;

  /// No description provided for @backupExplain.
  ///
  /// In fr, this message translates to:
  /// **'Tes discussions sont chiffrées sur ce téléphone avec ton mot de passe avant d’être envoyées. Sans lui, personne ne peut les lire, pas même Pokou : garde-le précieusement.'**
  String get backupExplain;

  /// No description provided for @backupSetPassword.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un mot de passe'**
  String get backupSetPassword;

  /// No description provided for @backupChangePassword.
  ///
  /// In fr, this message translates to:
  /// **'Changer le mot de passe'**
  String get backupChangePassword;

  /// No description provided for @backupPasswordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe de sauvegarde'**
  String get backupPasswordLabel;

  /// No description provided for @backupPasswordConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirme le mot de passe'**
  String get backupPasswordConfirm;

  /// No description provided for @backupPasswordTooShort.
  ///
  /// In fr, this message translates to:
  /// **'8 caractères au moins.'**
  String get backupPasswordTooShort;

  /// No description provided for @backupPasswordMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les deux mots de passe ne correspondent pas.'**
  String get backupPasswordMismatch;

  /// No description provided for @backupNow.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarder maintenant'**
  String get backupNow;

  /// No description provided for @backupDone.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde terminée.'**
  String get backupDone;

  /// No description provided for @backupDaily.
  ///
  /// In fr, this message translates to:
  /// **'Une sauvegarde est faite chaque jour, à l’ouverture de Pokou.'**
  String get backupDaily;

  /// No description provided for @backupDelete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la sauvegarde'**
  String get backupDelete;

  /// No description provided for @backupFailed.
  ///
  /// In fr, this message translates to:
  /// **'La sauvegarde n’a pas abouti. Réessaie.'**
  String get backupFailed;

  /// No description provided for @welcomeBackBaba.
  ///
  /// In fr, this message translates to:
  /// **'Bon retour, {name} ! J’ai retrouvé ton compte et ta sauvegarde. Tes groupes, tes cagnottes Kory et ton badge te suivent.'**
  String welcomeBackBaba(Object name);

  /// No description provided for @welcomeBackOrder.
  ///
  /// In fr, this message translates to:
  /// **'Discussions et état du mode preuve d’abord ; photos et vidéos ensuite, en Wi-Fi.'**
  String get welcomeBackOrder;

  /// No description provided for @welcomeBackOldPhone.
  ///
  /// In fr, this message translates to:
  /// **'Ton ancien téléphone sera déconnecté.'**
  String get welcomeBackOldPhone;

  /// No description provided for @welcomeBackRestore.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer'**
  String get welcomeBackRestore;

  /// No description provided for @welcomeBackSkip.
  ///
  /// In fr, this message translates to:
  /// **'Continuer sans restaurer'**
  String get welcomeBackSkip;

  /// No description provided for @restoreWrongPassword.
  ///
  /// In fr, this message translates to:
  /// **'Ce mot de passe ne correspond pas à la sauvegarde.'**
  String get restoreWrongPassword;

  /// No description provided for @restoreCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Restauration de tes discussions'**
  String get restoreCardTitle;

  /// No description provided for @restoreCardBody.
  ///
  /// In fr, this message translates to:
  /// **'{done} discussions sur {total}. Photos et vidéos ensuite, en Wi‑Fi.'**
  String restoreCardBody(Object done, Object total);

  /// No description provided for @restoreDone.
  ///
  /// In fr, this message translates to:
  /// **'Tes discussions sont de retour.'**
  String get restoreDone;

  /// No description provided for @koryParticipantsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Participants'**
  String get koryParticipantsTitle;

  /// No description provided for @koryStepOf.
  ///
  /// In fr, this message translates to:
  /// **'{title} · étape {step} sur {total}'**
  String koryStepOf(Object step, Object title, Object total);

  /// No description provided for @koryLastName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get koryLastName;

  /// No description provided for @koryFirstName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get koryFirstName;

  /// No description provided for @koryPhoneField.
  ///
  /// In fr, this message translates to:
  /// **'Numéro'**
  String get koryPhoneField;

  /// No description provided for @koryAddParticipant.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get koryAddParticipant;

  /// No description provided for @koryAddedCount.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutés · {count}'**
  String koryAddedCount(Object count);

  /// No description provided for @koryFromContacts.
  ///
  /// In fr, this message translates to:
  /// **'Depuis mes contacts'**
  String get koryFromContacts;

  /// No description provided for @koryOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Sur Pokou'**
  String get koryOnPokou;

  /// No description provided for @koryInvitedChip.
  ///
  /// In fr, this message translates to:
  /// **'Invité·e'**
  String get koryInvitedChip;

  /// No description provided for @koryCollectorChip.
  ///
  /// In fr, this message translates to:
  /// **'Collecteur'**
  String get koryCollectorChip;

  /// No description provided for @koryRemoveParticipant.
  ///
  /// In fr, this message translates to:
  /// **'Retirer {name}'**
  String koryRemoveParticipant(Object name);

  /// No description provided for @koryInviteNote.
  ///
  /// In fr, this message translates to:
  /// **'Sans Pokou, la personne reçoit un SMS d’invitation. Elle reste « Invitée » jusqu’à son inscription, puis s’engage comme les autres.'**
  String get koryInviteNote;

  /// No description provided for @koryContinueWith.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Continuer sans participant} =1{Continuer avec 1 participant} other{Continuer avec {count} participants}}'**
  String koryContinueWith(num count);

  /// No description provided for @koryInvalidPhone.
  ///
  /// In fr, this message translates to:
  /// **'Ce numéro n’est pas valide.'**
  String get koryInvalidPhone;

  /// No description provided for @storageManage.
  ///
  /// In fr, this message translates to:
  /// **'Gérer le stockage'**
  String get storageManage;

  /// No description provided for @storageBigFiles.
  ///
  /// In fr, this message translates to:
  /// **'Fichiers de plus de 5 Mo'**
  String get storageBigFiles;

  /// No description provided for @storageAutoDownload.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement automatique'**
  String get storageAutoDownload;

  /// No description provided for @storageOnWifi.
  ///
  /// In fr, this message translates to:
  /// **'En Wi-Fi'**
  String get storageOnWifi;

  /// No description provided for @autoDownloadNone.
  ///
  /// In fr, this message translates to:
  /// **'Rien'**
  String get autoDownloadNone;

  /// No description provided for @autoDownloadPhotos.
  ///
  /// In fr, this message translates to:
  /// **'Photos'**
  String get autoDownloadPhotos;

  /// No description provided for @autoDownloadPhotosVideos.
  ///
  /// In fr, this message translates to:
  /// **'Photos et vidéos'**
  String get autoDownloadPhotosVideos;

  /// No description provided for @autoDownloadAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get autoDownloadAll;

  /// No description provided for @storageCallSaver.
  ///
  /// In fr, this message translates to:
  /// **'Économiser les données pendant les appels'**
  String get storageCallSaver;

  /// No description provided for @storageCallSaverSub.
  ///
  /// In fr, this message translates to:
  /// **'Qualité réduite, appel plus stable'**
  String get storageCallSaverSub;

  /// No description provided for @storagePokouUses.
  ///
  /// In fr, this message translates to:
  /// **'Pokou · {size}'**
  String storagePokouUses(Object size);

  /// No description provided for @storageOtherDiscussion.
  ///
  /// In fr, this message translates to:
  /// **'Autres fichiers'**
  String get storageOtherDiscussion;

  /// No description provided for @callReconnecting.
  ///
  /// In fr, this message translates to:
  /// **'Reconnexion…'**
  String get callReconnecting;

  /// No description provided for @homeSearchEverything.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un contact, un service, une annonce'**
  String get homeSearchEverything;

  /// No description provided for @homeBabaTitle.
  ///
  /// In fr, this message translates to:
  /// **'Besoin d’un coup de main ?'**
  String get homeBabaTitle;

  /// No description provided for @homeBabaSub.
  ///
  /// In fr, this message translates to:
  /// **'Pose ta question à Baba, il s’occupe du reste.'**
  String get homeBabaSub;

  /// No description provided for @homeAlertsActive.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 alerte active} other{{count} alertes actives}}'**
  String homeAlertsActive(num count);

  /// No description provided for @homeSeeAllUnread.
  ///
  /// In fr, this message translates to:
  /// **'Tout voir ({count} non lus)'**
  String homeSeeAllUnread(Object count);

  /// No description provided for @homeServicesSub.
  ///
  /// In fr, this message translates to:
  /// **'Des services simples, pensés pour ton quotidien.'**
  String get homeServicesSub;

  /// No description provided for @homeKoryOverline.
  ///
  /// In fr, this message translates to:
  /// **'CAGNOTTES & TONTINES'**
  String get homeKoryOverline;

  /// No description provided for @homeHonamOverline.
  ///
  /// In fr, this message translates to:
  /// **'« AIDE-MOI »'**
  String get homeHonamOverline;

  /// No description provided for @homeAssimeOverline.
  ///
  /// In fr, this message translates to:
  /// **'« AU MARCHÉ »'**
  String get homeAssimeOverline;

  /// No description provided for @homeKoryInProgress.
  ///
  /// In fr, this message translates to:
  /// **'KORY • CAGNOTTE'**
  String get homeKoryInProgress;

  /// No description provided for @homeHonamInProgress.
  ///
  /// In fr, this message translates to:
  /// **'HONAM • SANTÉ'**
  String get homeHonamInProgress;

  /// No description provided for @homeKoryNoMoney.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne touche pas l’argent'**
  String get homeKoryNoMoney;

  /// No description provided for @discussionsStatusesNews.
  ///
  /// In fr, this message translates to:
  /// **'STATUTS'**
  String get discussionsStatusesNews;

  /// No description provided for @statusMyStatus.
  ///
  /// In fr, this message translates to:
  /// **'Mon statut'**
  String get statusMyStatus;

  /// No description provided for @babaAlwaysThere.
  ///
  /// In fr, this message translates to:
  /// **'Toujours là pour traduire, résumer ou répondre à tes questions.'**
  String get babaAlwaysThere;

  /// No description provided for @koryHeadline.
  ///
  /// In fr, this message translates to:
  /// **'Kory · Le cauris'**
  String get koryHeadline;

  /// No description provided for @koryWalletChip.
  ///
  /// In fr, this message translates to:
  /// **'COMPTE MOBILE MONEY À COMPTE MOBILE MONEY'**
  String get koryWalletChip;

  /// No description provided for @koryNeverTouches.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne touche jamais ton argent. Les contributions passent directement de compte Mobile Money à compte Mobile Money, sans intermédiaire.'**
  String get koryNeverTouches;

  /// No description provided for @koryMonthActivity.
  ///
  /// In fr, this message translates to:
  /// **'ACTIVITÉ DU MOIS'**
  String get koryMonthActivity;

  /// No description provided for @backupDestTitle.
  ///
  /// In fr, this message translates to:
  /// **'Où sauvegarder'**
  String get backupDestTitle;

  /// No description provided for @backupDestDrive.
  ///
  /// In fr, this message translates to:
  /// **'Google Drive'**
  String get backupDestDrive;

  /// No description provided for @backupDestDriveSub.
  ///
  /// In fr, this message translates to:
  /// **'Sur ton compte Google, dans un dossier caché que seul Pokou peut lire'**
  String get backupDestDriveSub;

  /// No description provided for @backupDestPokou.
  ///
  /// In fr, this message translates to:
  /// **'Pokou'**
  String get backupDestPokou;

  /// No description provided for @backupGoogleAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte Google'**
  String get backupGoogleAccount;

  /// No description provided for @backupChangeAccount.
  ///
  /// In fr, this message translates to:
  /// **'Changer de compte'**
  String get backupChangeAccount;

  /// No description provided for @backupNoAccount.
  ///
  /// In fr, this message translates to:
  /// **'Aucun compte choisi'**
  String get backupNoAccount;

  /// No description provided for @backupWhereDrive.
  ///
  /// In fr, this message translates to:
  /// **'Google Drive · {email}'**
  String backupWhereDrive(Object email);

  /// No description provided for @restoreFindDrive.
  ///
  /// In fr, this message translates to:
  /// **'Retrouver ma sauvegarde Google Drive'**
  String get restoreFindDrive;

  /// No description provided for @restoreNoDrive.
  ///
  /// In fr, this message translates to:
  /// **'Aucune sauvegarde Pokou sur ce compte Google.'**
  String get restoreNoDrive;

  /// No description provided for @restoreWelcomeNoBackup.
  ///
  /// In fr, this message translates to:
  /// **'Bon retour ! Si tu avais sauvegardé tes discussions sur Google Drive, retrouve-les ici.'**
  String get restoreWelcomeNoBackup;

  /// No description provided for @marketPriceInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Ce prix n\'est pas valide. Écris seulement le montant, par exemple 5000.'**
  String get marketPriceInvalid;

  /// No description provided for @marketPublishFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'annonce n\'a pas pu être publiée. Rien n\'est perdu : vérifie ta connexion et réessaie.'**
  String get marketPublishFailed;

  /// No description provided for @statusChangeFont.
  ///
  /// In fr, this message translates to:
  /// **'Changer la police'**
  String get statusChangeFont;

  /// No description provided for @statusChangeBackground.
  ///
  /// In fr, this message translates to:
  /// **'Changer le fond'**
  String get statusChangeBackground;

  /// No description provided for @statusBackgroundNumber.
  ///
  /// In fr, this message translates to:
  /// **'Fond {number}'**
  String statusBackgroundNumber(String number);

  /// No description provided for @statusVisible24h.
  ///
  /// In fr, this message translates to:
  /// **'Visible 24 h, par les contacts que tu as choisis.'**
  String get statusVisible24h;

  /// No description provided for @homeUnreadSummary.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 message non lu} other{{count} messages non lus}}'**
  String homeUnreadSummary(int count);

  /// No description provided for @homeServicesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Services'**
  String get homeServicesTitle;

  /// No description provided for @homeKoryShort.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes et tontines à plusieurs'**
  String get homeKoryShort;

  /// No description provided for @homeHonamShort.
  ///
  /// In fr, this message translates to:
  /// **'Tes médicaments livrés'**
  String get homeHonamShort;

  /// No description provided for @homeAssimeShort.
  ///
  /// In fr, this message translates to:
  /// **'Acheter et vendre près de chez toi'**
  String get homeAssimeShort;

  /// No description provided for @homeDaysLeft.
  ///
  /// In fr, this message translates to:
  /// **'{days, plural, =0{Dernier jour} =1{1 jour} other{{days} jours}}'**
  String homeDaysLeft(int days);

  /// No description provided for @emojiNoRecents.
  ///
  /// In fr, this message translates to:
  /// **'Tes emojis récents apparaîtront ici.'**
  String get emojiNoRecents;

  /// No description provided for @emojiSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un emoji'**
  String get emojiSearchHint;

  /// No description provided for @composerBackspace.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get composerBackspace;

  /// No description provided for @messageCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get messageCopy;

  /// No description provided for @messageCopied.
  ///
  /// In fr, this message translates to:
  /// **'Message copié'**
  String get messageCopied;

  /// No description provided for @messageSelectText.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionner le texte'**
  String get messageSelectText;

  /// No description provided for @messageSelectHint.
  ///
  /// In fr, this message translates to:
  /// **'Appui long sur un mot pour le sélectionner, puis étends la sélection.'**
  String get messageSelectHint;

  /// No description provided for @messageCopyAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout copier'**
  String get messageCopyAll;

  /// No description provided for @honamUiFilterToReceive.
  ///
  /// In fr, this message translates to:
  /// **'À recevoir'**
  String get honamUiFilterToReceive;

  /// No description provided for @honamUiFilterCompleted.
  ///
  /// In fr, this message translates to:
  /// **'Terminées'**
  String get honamUiFilterCompleted;

  /// No description provided for @honamUiFilterCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulées'**
  String get honamUiFilterCancelled;

  /// No description provided for @honamUiInProgressCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 commande en cours} other{{count} commandes en cours}}'**
  String honamUiInProgressCount(int count);

  /// No description provided for @honamUiOrderNo.
  ///
  /// In fr, this message translates to:
  /// **'N° {id}'**
  String honamUiOrderNo(String id);

  /// No description provided for @honamUiPrescription.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance'**
  String get honamUiPrescription;

  /// No description provided for @honamUiQuotePending.
  ///
  /// In fr, this message translates to:
  /// **'Devis en attente'**
  String get honamUiQuotePending;

  /// No description provided for @honamUiQuotePendingBody.
  ///
  /// In fr, this message translates to:
  /// **'Le pharmacien n\'a pas encore envoyé son devis.'**
  String get honamUiQuotePendingBody;

  /// No description provided for @honamUiItemsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 article} other{{count} articles}}'**
  String honamUiItemsCount(int count);

  /// No description provided for @honamUiSeeMore.
  ///
  /// In fr, this message translates to:
  /// **'Voir plus'**
  String get honamUiSeeMore;

  /// No description provided for @honamUiSeeLess.
  ///
  /// In fr, this message translates to:
  /// **'Voir moins'**
  String get honamUiSeeLess;

  /// No description provided for @honamUiSeeOrder.
  ///
  /// In fr, this message translates to:
  /// **'Voir la commande'**
  String get honamUiSeeOrder;

  /// No description provided for @honamUiDateAt.
  ///
  /// In fr, this message translates to:
  /// **'{date} à {time}'**
  String honamUiDateAt(String date, String time);

  /// No description provided for @honamUiSubmittedOn.
  ///
  /// In fr, this message translates to:
  /// **'Envoyée le {date}'**
  String honamUiSubmittedOn(String date);

  /// No description provided for @honamUiQuotedOn.
  ///
  /// In fr, this message translates to:
  /// **'Devis reçu le {date}'**
  String honamUiQuotedOn(String date);

  /// No description provided for @honamUiDeliveredOn.
  ///
  /// In fr, this message translates to:
  /// **'Livrée le {date}'**
  String honamUiDeliveredOn(String date);

  /// No description provided for @honamUiRejectedOn.
  ///
  /// In fr, this message translates to:
  /// **'Refusée le {date}'**
  String honamUiRejectedOn(String date);

  /// No description provided for @honamUiExpiredOn.
  ///
  /// In fr, this message translates to:
  /// **'Devis expiré le {date}'**
  String honamUiExpiredOn(String date);

  /// No description provided for @honamUiCancelledOn.
  ///
  /// In fr, this message translates to:
  /// **'Annulée le {date}'**
  String honamUiCancelledOn(String date);

  /// No description provided for @honamUiStepOf.
  ///
  /// In fr, this message translates to:
  /// **'Étape {step} sur {total}'**
  String honamUiStepOf(int step, int total);

  /// No description provided for @honamUiEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune commande'**
  String get honamUiEmptyTitle;

  /// No description provided for @honamUiEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Photographie ton ordonnance : une pharmacie proche t\'envoie un devis, et un coursier te livre.'**
  String get honamUiEmptyBody;

  /// No description provided for @honamUiEmptyCompleted.
  ///
  /// In fr, this message translates to:
  /// **'Aucune commande terminée pour l\'instant.'**
  String get honamUiEmptyCompleted;

  /// No description provided for @honamUiEmptyCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Aucune commande annulée.'**
  String get honamUiEmptyCancelled;

  /// No description provided for @honamUiOrdersError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger tes commandes'**
  String get honamUiOrdersError;

  /// No description provided for @honamUiPharmaciesError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les pharmacies'**
  String get honamUiPharmaciesError;

  /// No description provided for @honamUiKm.
  ///
  /// In fr, this message translates to:
  /// **'{km} km'**
  String honamUiKm(String km);

  /// No description provided for @honamUiCall.
  ///
  /// In fr, this message translates to:
  /// **'Appeler {name}'**
  String honamUiCall(String name);

  /// No description provided for @honamUiSamu.
  ///
  /// In fr, this message translates to:
  /// **'SAMU'**
  String get honamUiSamu;

  /// No description provided for @honamUiFire.
  ///
  /// In fr, this message translates to:
  /// **'Pompiers'**
  String get honamUiFire;

  /// No description provided for @honamUiPolice.
  ///
  /// In fr, this message translates to:
  /// **'Police'**
  String get honamUiPolice;

  /// No description provided for @honamUiHeadSubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance envoyée'**
  String get honamUiHeadSubmitted;

  /// No description provided for @honamUiHelpSubmitted.
  ///
  /// In fr, this message translates to:
  /// **'Le pharmacien prépare ton devis. On te prévient dès qu\'il arrive.'**
  String get honamUiHelpSubmitted;

  /// No description provided for @honamUiHeadQuoted.
  ///
  /// In fr, this message translates to:
  /// **'Ton devis est arrivé'**
  String get honamUiHeadQuoted;

  /// No description provided for @honamUiHelpQuoted.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie les articles et le total, puis accepte le devis.'**
  String get honamUiHelpQuoted;

  /// No description provided for @honamUiHeadAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Paie la pharmacie'**
  String get honamUiHeadAccepted;

  /// No description provided for @honamUiHelpAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Envoie le montant depuis ton compte Mobile Money, puis confirme ton paiement.'**
  String get honamUiHelpAccepted;

  /// No description provided for @honamUiHeadPaid.
  ///
  /// In fr, this message translates to:
  /// **'Commande en préparation'**
  String get honamUiHeadPaid;

  /// No description provided for @honamUiHelpPaid.
  ///
  /// In fr, this message translates to:
  /// **'La pharmacie prépare ton colis. Garde ton code de remise sous la main.'**
  String get honamUiHelpPaid;

  /// No description provided for @honamUiHeadReady.
  ///
  /// In fr, this message translates to:
  /// **'Ton colis est prêt'**
  String get honamUiHeadReady;

  /// No description provided for @honamUiHelpReady.
  ///
  /// In fr, this message translates to:
  /// **'Un coursier vient le chercher à la pharmacie.'**
  String get honamUiHelpReady;

  /// No description provided for @honamUiHeadInDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Ta commande est en route'**
  String get honamUiHeadInDelivery;

  /// No description provided for @honamUiHelpInDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Donne ton code au coursier seulement quand tu as le colis en main.'**
  String get honamUiHelpInDelivery;

  /// No description provided for @honamUiHeadDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Commande livrée !'**
  String get honamUiHeadDelivered;

  /// No description provided for @honamUiHelpDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Merci d\'avoir commandé avec Honam. Prends soin de toi.'**
  String get honamUiHelpDelivered;

  /// No description provided for @honamUiHeadRejected.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance refusée'**
  String get honamUiHeadRejected;

  /// No description provided for @honamUiHelpRejected.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux l\'envoyer à une autre pharmacie.'**
  String get honamUiHelpRejected;

  /// No description provided for @honamUiHeadExpired.
  ///
  /// In fr, this message translates to:
  /// **'Devis expiré'**
  String get honamUiHeadExpired;

  /// No description provided for @honamUiHelpExpired.
  ///
  /// In fr, this message translates to:
  /// **'Le devis n\'a pas été accepté à temps. Tu peux renvoyer ton ordonnance.'**
  String get honamUiHelpExpired;

  /// No description provided for @honamUiHeadCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Commande annulée'**
  String get honamUiHeadCancelled;

  /// No description provided for @honamUiHelpCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Cette commande n\'ira pas plus loin.'**
  String get honamUiHelpCancelled;

  /// No description provided for @honamUiDeliveryInfo.
  ///
  /// In fr, this message translates to:
  /// **'Suivi de livraison'**
  String get honamUiDeliveryInfo;

  /// No description provided for @honamUiNoSteps.
  ///
  /// In fr, this message translates to:
  /// **'Aucune étape enregistrée pour l\'instant.'**
  String get honamUiNoSteps;

  /// No description provided for @honamUiItemsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Articles de la commande'**
  String get honamUiItemsTitle;

  /// No description provided for @honamUiOrderId.
  ///
  /// In fr, this message translates to:
  /// **'N° de commande'**
  String get honamUiOrderId;

  /// No description provided for @honamUiCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get honamUiCopy;

  /// No description provided for @honamUiOrderIdCopied.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de commande copié'**
  String get honamUiOrderIdCopied;

  /// No description provided for @honamUiOrderTime.
  ///
  /// In fr, this message translates to:
  /// **'Commande passée'**
  String get honamUiOrderTime;

  /// No description provided for @honamUiQuoteTime.
  ///
  /// In fr, this message translates to:
  /// **'Devis reçu'**
  String get honamUiQuoteTime;

  /// No description provided for @honamUiPaymentTime.
  ///
  /// In fr, this message translates to:
  /// **'Paiement confirmé'**
  String get honamUiPaymentTime;

  /// No description provided for @honamUiShipTime.
  ///
  /// In fr, this message translates to:
  /// **'Départ du coursier'**
  String get honamUiShipTime;

  /// No description provided for @honamUiDeliveredTime.
  ///
  /// In fr, this message translates to:
  /// **'Remise du colis'**
  String get honamUiDeliveredTime;

  /// No description provided for @honamUiClosedTime.
  ///
  /// In fr, this message translates to:
  /// **'Fin de la commande'**
  String get honamUiClosedTime;

  /// No description provided for @honamUiPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacie'**
  String get honamUiPharmacy;

  /// No description provided for @honamUiCourier.
  ///
  /// In fr, this message translates to:
  /// **'Coursier'**
  String get honamUiCourier;

  /// No description provided for @honamUiNoMessages.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message pour l\'instant.'**
  String get honamUiNoMessages;

  /// No description provided for @honamUiTrack.
  ///
  /// In fr, this message translates to:
  /// **'Suivre ma commande'**
  String get honamUiTrack;

  /// No description provided for @honamUiRefundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Remboursement'**
  String get honamUiRefundTitle;

  /// No description provided for @honamUiUnitPrice.
  ///
  /// In fr, this message translates to:
  /// **'{price} l\'unité'**
  String honamUiUnitPrice(String price);

  /// No description provided for @koryHomeNewPot.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle cagnotte'**
  String get koryHomeNewPot;

  /// No description provided for @koryHomeActivePots.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune cagnotte active} =1{1 cagnotte active} other{{count} cagnottes actives}}'**
  String koryHomeActivePots(int count);

  /// No description provided for @koryHomeCollected.
  ///
  /// In fr, this message translates to:
  /// **'{amount} réunis'**
  String koryHomeCollected(String amount);

  /// No description provided for @koryHomeSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Trouver une cagnotte'**
  String get koryHomeSearchHint;

  /// No description provided for @koryHomeSearchClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer la recherche'**
  String get koryHomeSearchClear;

  /// No description provided for @koryHomeFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get koryHomeFilterAll;

  /// No description provided for @koryHomeFilterCagnottes.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes'**
  String get koryHomeFilterCagnottes;

  /// No description provided for @koryHomeFilterCotisations.
  ///
  /// In fr, this message translates to:
  /// **'Cotisations'**
  String get koryHomeFilterCotisations;

  /// No description provided for @koryHomeFilterTontines.
  ///
  /// In fr, this message translates to:
  /// **'Tontines'**
  String get koryHomeFilterTontines;

  /// No description provided for @koryHomeFilterOpen.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get koryHomeFilterOpen;

  /// No description provided for @koryHomeFilterClosed.
  ///
  /// In fr, this message translates to:
  /// **'Clôturées'**
  String get koryHomeFilterClosed;

  /// No description provided for @koryHomeFeatured.
  ///
  /// In fr, this message translates to:
  /// **'À la une'**
  String get koryHomeFeatured;

  /// No description provided for @koryHomeDaysLeft.
  ///
  /// In fr, this message translates to:
  /// **'{days, plural, =0{Dernier jour aujourd’hui} =1{1 jour restant} other{{days} jours restants}}'**
  String koryHomeDaysLeft(int days);

  /// No description provided for @koryHomeOverdue.
  ///
  /// In fr, this message translates to:
  /// **'Échéance dépassée'**
  String get koryHomeOverdue;

  /// No description provided for @koryHomeContribute.
  ///
  /// In fr, this message translates to:
  /// **'Contribuer'**
  String get koryHomeContribute;

  /// No description provided for @koryHomeView.
  ///
  /// In fr, this message translates to:
  /// **'Consulter'**
  String get koryHomeView;

  /// No description provided for @koryHomeRoundOf.
  ///
  /// In fr, this message translates to:
  /// **'Tour {current} sur {total}'**
  String koryHomeRoundOf(String current, String total);

  /// No description provided for @koryHomeBeneficiary.
  ///
  /// In fr, this message translates to:
  /// **'Bénéficiaire : {name}'**
  String koryHomeBeneficiary(String name);

  /// No description provided for @koryHomeNoMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucune cagnotte ne correspond'**
  String get koryHomeNoMatch;

  /// No description provided for @koryHomeNoMatchBody.
  ///
  /// In fr, this message translates to:
  /// **'Essaie un autre nom, ou retire le filtre.'**
  String get koryHomeNoMatchBody;

  /// No description provided for @koryHomeShowAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout afficher'**
  String get koryHomeShowAll;

  /// No description provided for @koryHomePercent.
  ///
  /// In fr, this message translates to:
  /// **'{percent} %'**
  String koryHomePercent(String percent);

  /// No description provided for @groupClosedDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Ce groupe a été supprimé.'**
  String get groupClosedDeleted;

  /// No description provided for @groupClosedRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne fais plus partie de ce groupe.'**
  String get groupClosedRemoved;

  /// No description provided for @statusVideoTooLong.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo trop longue : 60 secondes au plus pour un statut.'**
  String get statusVideoTooLong;

  /// No description provided for @statusVideoLimitHint.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo de 60 secondes au plus'**
  String get statusVideoLimitHint;

  /// No description provided for @homeAdLabel.
  ///
  /// In fr, this message translates to:
  /// **'Sponsorisé'**
  String get homeAdLabel;

  /// No description provided for @homeAdCta.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir'**
  String get homeAdCta;

  /// No description provided for @homeBabaHello.
  ///
  /// In fr, this message translates to:
  /// **'Moi, c’est Baba.'**
  String get homeBabaHello;

  /// No description provided for @homeBabaCta.
  ///
  /// In fr, this message translates to:
  /// **'Parler à Baba'**
  String get homeBabaCta;

  /// No description provided for @koryXAcceptInvite.
  ///
  /// In fr, this message translates to:
  /// **'Accepter l’invitation'**
  String get koryXAcceptInvite;

  /// No description provided for @koryXAcceptSwap.
  ///
  /// In fr, this message translates to:
  /// **'Accepter l’échange'**
  String get koryXAcceptSwap;

  /// No description provided for @koryXAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Accepté'**
  String get koryXAccepted;

  /// No description provided for @koryXAcceptedOf.
  ///
  /// In fr, this message translates to:
  /// **'Ont accepté : {accepted} sur {total}'**
  String koryXAcceptedOf(String accepted, String total);

  /// No description provided for @koryXAcceptedToast.
  ///
  /// In fr, this message translates to:
  /// **'C’est noté : tu fais partie de la tontine.'**
  String get koryXAcceptedToast;

  /// No description provided for @koryXAddMemberHint.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un membre : il cotise dès l’échéance suivante'**
  String get koryXAddMemberHint;

  /// No description provided for @koryXAdminOnly.
  ///
  /// In fr, this message translates to:
  /// **'{title} · réservé à l’administrateur'**
  String koryXAdminOnly(String title);

  /// No description provided for @koryXAdminWithDeputy.
  ///
  /// In fr, this message translates to:
  /// **'{admin} · suppléant {deputy}'**
  String koryXAdminWithDeputy(String admin, String deputy);

  /// No description provided for @koryXAdministrator.
  ///
  /// In fr, this message translates to:
  /// **'Administrateur'**
  String get koryXAdministrator;

  /// No description provided for @koryXAllAccepted.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Le membre a accepté. La tontine est ouverte.} other{Les {count} membres ont accepté. La tontine est ouverte.}}'**
  String koryXAllAccepted(int count);

  /// No description provided for @koryXAllGroupMembers.
  ///
  /// In fr, this message translates to:
  /// **'Tous les membres de la discussion'**
  String get koryXAllGroupMembers;

  /// No description provided for @koryXAllPaid.
  ///
  /// In fr, this message translates to:
  /// **'Tu es à jour : aucune échéance à régler pour l’instant.'**
  String get koryXAllPaid;

  /// No description provided for @koryXAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant'**
  String get koryXAmount;

  /// No description provided for @koryXAmountHidden.
  ///
  /// In fr, this message translates to:
  /// **'un montant masqué'**
  String get koryXAmountHidden;

  /// No description provided for @koryXAmountLabel.
  ///
  /// In fr, this message translates to:
  /// **'Montant'**
  String get koryXAmountLabel;

  /// No description provided for @koryXAmountPer.
  ///
  /// In fr, this message translates to:
  /// **'{amount}, {period}'**
  String koryXAmountPer(String amount, String period);

  /// No description provided for @koryXAmountTo.
  ///
  /// In fr, this message translates to:
  /// **'{amount} à {name}'**
  String koryXAmountTo(String amount, String name);

  /// No description provided for @koryXAmountsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Montants individuels'**
  String get koryXAmountsLabel;

  /// No description provided for @koryXApproveSwap.
  ///
  /// In fr, this message translates to:
  /// **'Valider l’échange'**
  String get koryXApproveSwap;

  /// No description provided for @koryXBeneficiary.
  ///
  /// In fr, this message translates to:
  /// **'Bénéficiaire'**
  String get koryXBeneficiary;

  /// No description provided for @koryXBeneficiaryField.
  ///
  /// In fr, this message translates to:
  /// **'Bénéficiaire (facultatif)'**
  String get koryXBeneficiaryField;

  /// No description provided for @koryXCalendar.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier des tours'**
  String get koryXCalendar;

  /// No description provided for @koryXCalendarDay.
  ///
  /// In fr, this message translates to:
  /// **'Calendrier des tours · levée le {day}'**
  String koryXCalendarDay(String day);

  /// No description provided for @koryXCalendarUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Échange validé : le calendrier est à jour.'**
  String get koryXCalendarUpdated;

  /// No description provided for @koryXCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get koryXCancelled;

  /// No description provided for @koryXCancelledRounds.
  ///
  /// In fr, this message translates to:
  /// **'Tours annulés'**
  String get koryXCancelledRounds;

  /// No description provided for @koryXCaptureAdded.
  ///
  /// In fr, this message translates to:
  /// **'Capture du SMS ajoutée'**
  String get koryXCaptureAdded;

  /// No description provided for @koryXChangeAmount.
  ///
  /// In fr, this message translates to:
  /// **'Changer le montant'**
  String get koryXChangeAmount;

  /// No description provided for @koryXChangeCollector.
  ///
  /// In fr, this message translates to:
  /// **'Changer de collecteur'**
  String get koryXChangeCollector;

  /// No description provided for @koryXChangeCollectorSub.
  ///
  /// In fr, this message translates to:
  /// **'Un membre de la cotisation ; tous sont prévenus'**
  String get koryXChangeCollectorSub;

  /// No description provided for @koryXCheckAndCreate.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier et créer'**
  String get koryXCheckAndCreate;

  /// No description provided for @koryXCheckWallet.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie dans ton application Mobile Money ou dans le SMS de l’opérateur. Chaque réponse est horodatée dans le journal.'**
  String get koryXCheckWallet;

  /// No description provided for @koryXCheckWalletShort.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie ton compte Mobile Money, puis réponds'**
  String get koryXCheckWalletShort;

  /// No description provided for @koryXChoose.
  ///
  /// In fr, this message translates to:
  /// **'Choisir'**
  String get koryXChoose;

  /// No description provided for @koryXChooseMembers.
  ///
  /// In fr, this message translates to:
  /// **'Choisir les membres'**
  String get koryXChooseMembers;

  /// No description provided for @koryXChooseMembersSub.
  ///
  /// In fr, this message translates to:
  /// **'Par exemple, seulement les adultes du groupe'**
  String get koryXChooseMembersSub;

  /// No description provided for @koryXClosesOn.
  ///
  /// In fr, this message translates to:
  /// **'clôture le {date}'**
  String koryXClosesOn(String date);

  /// No description provided for @koryXClosing.
  ///
  /// In fr, this message translates to:
  /// **'Clôture'**
  String get koryXClosing;

  /// No description provided for @koryXCoOrganizer.
  ///
  /// In fr, this message translates to:
  /// **'Co-organisateur · confirme'**
  String get koryXCoOrganizer;

  /// No description provided for @koryXCollectType.
  ///
  /// In fr, this message translates to:
  /// **'Type de collecte'**
  String get koryXCollectType;

  /// No description provided for @koryXCollectorLabel.
  ///
  /// In fr, this message translates to:
  /// **'Collecteur'**
  String get koryXCollectorLabel;

  /// No description provided for @koryXCollectorWallet.
  ///
  /// In fr, this message translates to:
  /// **'Collecteur · {wallet}'**
  String koryXCollectorWallet(String wallet);

  /// No description provided for @koryXConcernedMembers.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Membre concerné · 1} other{Membres concernés · {count}}}'**
  String koryXConcernedMembers(int count);

  /// No description provided for @koryXConfirmReceipts.
  ///
  /// In fr, this message translates to:
  /// **'Confirment les réceptions'**
  String get koryXConfirmReceipts;

  /// No description provided for @koryXConfirmedOf.
  ///
  /// In fr, this message translates to:
  /// **'Confirmées : {done} sur {total}'**
  String koryXConfirmedOf(String done, String total);

  /// No description provided for @koryXConfirmedOnExpected.
  ///
  /// In fr, this message translates to:
  /// **'confirmés sur {expected} attendus'**
  String koryXConfirmedOnExpected(String expected);

  /// No description provided for @koryXConfirmedOnPlanned.
  ///
  /// In fr, this message translates to:
  /// **'confirmés sur {planned} prévus'**
  String koryXConfirmedOnPlanned(String planned);

  /// No description provided for @koryXContestedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 contestée} other{{count} contestées}}'**
  String koryXContestedCount(int count);

  /// No description provided for @koryXContestedThenConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'contestée, puis confirmée'**
  String get koryXContestedThenConfirmed;

  /// No description provided for @koryXContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get koryXContinue;

  /// No description provided for @koryXContinueWithMembers.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Continuer avec 1 membre} other{Continuer avec {count} membres}}'**
  String koryXContinueWithMembers(int count);

  /// No description provided for @koryXContributeAmount.
  ///
  /// In fr, this message translates to:
  /// **'Contribuer {amount}'**
  String koryXContributeAmount(String amount);

  /// No description provided for @koryXContributionsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune contribution} =1{1 contribution} other{{count} contributions}}'**
  String koryXContributionsCount(int count);

  /// No description provided for @koryXCotisationJournal.
  ///
  /// In fr, this message translates to:
  /// **'Journal de la cotisation'**
  String get koryXCotisationJournal;

  /// No description provided for @koryXCotisationStopped.
  ///
  /// In fr, this message translates to:
  /// **'Cette cotisation est arrêtée. Le journal reste consultable.'**
  String get koryXCotisationStopped;

  /// No description provided for @koryXCreateCagnotte.
  ///
  /// In fr, this message translates to:
  /// **'Créer la cagnotte'**
  String get koryXCreateCagnotte;

  /// No description provided for @koryXCreateCotisation.
  ///
  /// In fr, this message translates to:
  /// **'Créer la cotisation'**
  String get koryXCreateCotisation;

  /// No description provided for @koryXCsvAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant (FCFA)'**
  String get koryXCsvAmount;

  /// No description provided for @koryXCsvDate.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get koryXCsvDate;

  /// No description provided for @koryXCsvEvent.
  ///
  /// In fr, this message translates to:
  /// **'Évènement'**
  String get koryXCsvEvent;

  /// No description provided for @koryXCsvPerson.
  ///
  /// In fr, this message translates to:
  /// **'Personne'**
  String get koryXCsvPerson;

  /// No description provided for @koryXCsvReference.
  ///
  /// In fr, this message translates to:
  /// **'Référence'**
  String get koryXCsvReference;

  /// No description provided for @koryXCsvStatus.
  ///
  /// In fr, this message translates to:
  /// **'Statut'**
  String get koryXCsvStatus;

  /// No description provided for @koryXDeclared.
  ///
  /// In fr, this message translates to:
  /// **'Déclarée'**
  String get koryXDeclared;

  /// No description provided for @koryXDeclaredLabel.
  ///
  /// In fr, this message translates to:
  /// **'Total déclaré'**
  String get koryXDeclaredLabel;

  /// No description provided for @koryXDeclaredUntil.
  ///
  /// In fr, this message translates to:
  /// **'Ta contribution reste « Déclarée » jusqu’à ce que {name} confirme l’avoir reçue. Tu es prévenu dès qu’il confirme ou conteste.'**
  String koryXDeclaredUntil(String name);

  /// No description provided for @koryXDeclineConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne feras pas partie de la tontine. L’administrateur est prévenu.'**
  String get koryXDeclineConfirm;

  /// No description provided for @koryXDeclineInvite.
  ///
  /// In fr, this message translates to:
  /// **'Refuser l’invitation'**
  String get koryXDeclineInvite;

  /// No description provided for @koryXDeclinedInvite.
  ///
  /// In fr, this message translates to:
  /// **'A refusé'**
  String get koryXDeclinedInvite;

  /// No description provided for @koryXDeputy.
  ///
  /// In fr, this message translates to:
  /// **'Suppléant'**
  String get koryXDeputy;

  /// No description provided for @koryXDeputyIs.
  ///
  /// In fr, this message translates to:
  /// **'Suppléant de l’administrateur : {name}'**
  String koryXDeputyIs(String name);

  /// No description provided for @koryXDeputyNotice.
  ///
  /// In fr, this message translates to:
  /// **'{name} a les mêmes droits que toi sur la tontine : relancer, valider un échange de mois, passer au tour suivant, dissoudre.'**
  String koryXDeputyNotice(String name);

  /// No description provided for @koryXDialUssd.
  ///
  /// In fr, this message translates to:
  /// **'Composer le code USSD {operator}'**
  String koryXDialUssd(String operator);

  /// No description provided for @koryXDissolve.
  ///
  /// In fr, this message translates to:
  /// **'Dissoudre la tontine'**
  String get koryXDissolve;

  /// No description provided for @koryXDissolveFinal.
  ///
  /// In fr, this message translates to:
  /// **'Dissoudre arrête la tontine pour tous. C’est définitif.'**
  String get koryXDissolveFinal;

  /// No description provided for @koryXDissolveNoMoreRounds.
  ///
  /// In fr, this message translates to:
  /// **'Plus aucun tour n’est appelé.'**
  String get koryXDissolveNoMoreRounds;

  /// No description provided for @koryXDissolveNotified.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Le membre est prévenu, avec le motif.} other{Les {count} membres sont prévenus, avec le motif.}}'**
  String koryXDissolveNotified(int count);

  /// No description provided for @koryXDissolveSettle.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui a été versé entre membres se règle entre vous : Pokou n’a jamais touché l’argent.'**
  String get koryXDissolveSettle;

  /// No description provided for @koryXDissolved.
  ///
  /// In fr, this message translates to:
  /// **'Dissoute'**
  String get koryXDissolved;

  /// No description provided for @koryXDissolvedReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif : « {reason} ». Le journal et le rapport restent consultables.'**
  String koryXDissolvedReason(String reason);

  /// No description provided for @koryXDissolvedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tontine dissoute'**
  String get koryXDissolvedTitle;

  /// No description provided for @koryXDrawAt.
  ///
  /// In fr, this message translates to:
  /// **'Tirage au sort · {date}, {time}'**
  String koryXDrawAt(String date, String time);

  /// No description provided for @koryXDrawAtStart.
  ///
  /// In fr, this message translates to:
  /// **'Tirage au sort au démarrage'**
  String get koryXDrawAtStart;

  /// No description provided for @koryXDrawAtStartSub.
  ///
  /// In fr, this message translates to:
  /// **'Fait par Pokou, journalisé, non rejouable'**
  String get koryXDrawAtStartSub;

  /// No description provided for @koryXDrawLogged.
  ///
  /// In fr, this message translates to:
  /// **'Tirage au sort journalisé'**
  String get koryXDrawLogged;

  /// No description provided for @koryXDrawnOn.
  ///
  /// In fr, this message translates to:
  /// **'Ordre tiré au sort le {date}, journalisé.'**
  String koryXDrawnOn(String date);

  /// No description provided for @koryXDue.
  ///
  /// In fr, this message translates to:
  /// **'À venir'**
  String get koryXDue;

  /// No description provided for @koryXDueOn.
  ///
  /// In fr, this message translates to:
  /// **'{month} · échéance le {day}'**
  String koryXDueOn(String month, String day);

  /// No description provided for @koryXEach.
  ///
  /// In fr, this message translates to:
  /// **'{amount} chacun'**
  String koryXEach(String amount);

  /// No description provided for @koryXEditCotisation.
  ///
  /// In fr, this message translates to:
  /// **'Modifier ou arrêter la cotisation'**
  String get koryXEditCotisation;

  /// No description provided for @koryXEditCotisationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la cotisation'**
  String get koryXEditCotisationTitle;

  /// No description provided for @koryXEditNotice.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Ce qui est dû pour {month} reste dû, et les mois passés restent au journal. Le membre est prévenu.} other{Ce qui est dû pour {month} reste dû, et les mois passés restent au journal. Les {count} membres sont prévenus.}}'**
  String koryXEditNotice(int count, String month);

  /// No description provided for @koryXEditableRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Modifiable · reste {amount} à verser'**
  String koryXEditableRemaining(String amount);

  /// No description provided for @koryXEnd.
  ///
  /// In fr, this message translates to:
  /// **'Fin'**
  String get koryXEnd;

  /// No description provided for @koryXEveryFortnight.
  ///
  /// In fr, this message translates to:
  /// **'Chaque quinzaine'**
  String get koryXEveryFortnight;

  /// No description provided for @koryXEveryMonth.
  ///
  /// In fr, this message translates to:
  /// **'Chaque mois'**
  String get koryXEveryMonth;

  /// No description provided for @koryXEveryQuarter.
  ///
  /// In fr, this message translates to:
  /// **'Chaque trimestre'**
  String get koryXEveryQuarter;

  /// No description provided for @koryXEveryWeek.
  ///
  /// In fr, this message translates to:
  /// **'Chaque semaine'**
  String get koryXEveryWeek;

  /// No description provided for @koryXEvtClosed.
  ///
  /// In fr, this message translates to:
  /// **'La collecte est clôturée.'**
  String get koryXEvtClosed;

  /// No description provided for @koryXEvtConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'{reviewer} a confirmé {amount} de {who}'**
  String koryXEvtConfirmed(String reviewer, String amount, String who);

  /// No description provided for @koryXEvtContested.
  ///
  /// In fr, this message translates to:
  /// **'{reviewer} a contesté {amount} de {who}'**
  String koryXEvtContested(String reviewer, String amount, String who);

  /// No description provided for @koryXEvtContestedReason.
  ///
  /// In fr, this message translates to:
  /// **'{reviewer} a contesté {amount} de {who} : « {reason} »'**
  String koryXEvtContestedReason(
    String reviewer,
    String amount,
    String who,
    String reason,
  );

  /// No description provided for @koryXEvtCreated.
  ///
  /// In fr, this message translates to:
  /// **'{name} a créé la collecte ({kind})'**
  String koryXEvtCreated(String name, String kind);

  /// No description provided for @koryXEvtDeclared.
  ///
  /// In fr, this message translates to:
  /// **'{who} a déclaré {amount}'**
  String koryXEvtDeclared(String who, String amount);

  /// No description provided for @koryXEvtDeclaredRef.
  ///
  /// In fr, this message translates to:
  /// **'{who} a déclaré {amount} · réf. {ref}'**
  String koryXEvtDeclaredRef(String who, String amount, String ref);

  /// No description provided for @koryXEvtDissolved.
  ///
  /// In fr, this message translates to:
  /// **'La tontine est dissoute : « {reason} »'**
  String koryXEvtDissolved(String reason);

  /// No description provided for @koryXEvtDrawn.
  ///
  /// In fr, this message translates to:
  /// **'Pokou a tiré l’ordre des tours au sort · empreinte {seal}'**
  String koryXEvtDrawn(String seal);

  /// No description provided for @koryXEvtExtended.
  ///
  /// In fr, this message translates to:
  /// **'La collecte est prolongée jusqu’au {date}'**
  String koryXEvtExtended(String date);

  /// No description provided for @koryXEvtOrderFixed.
  ///
  /// In fr, this message translates to:
  /// **'L’ordre des tours est fixé ; la tontine démarre'**
  String get koryXEvtOrderFixed;

  /// No description provided for @koryXEvtSwap.
  ///
  /// In fr, this message translates to:
  /// **'{a} et {b} ont échangé leurs mois'**
  String koryXEvtSwap(String a, String b);

  /// No description provided for @koryXExportCsv.
  ///
  /// In fr, this message translates to:
  /// **'Exporter en CSV'**
  String get koryXExportCsv;

  /// No description provided for @koryXExportPdf.
  ///
  /// In fr, this message translates to:
  /// **'Exporter en PDF'**
  String get koryXExportPdf;

  /// No description provided for @koryXFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get koryXFilterAll;

  /// No description provided for @koryXFilterConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Confirmées'**
  String get koryXFilterConfirmed;

  /// No description provided for @koryXFilterContested.
  ///
  /// In fr, this message translates to:
  /// **'Contestées'**
  String get koryXFilterContested;

  /// No description provided for @koryXFirmRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Ferme · reste {amount} à verser'**
  String koryXFirmRemaining(String amount);

  /// No description provided for @koryXFirstDue.
  ///
  /// In fr, this message translates to:
  /// **'Première échéance'**
  String get koryXFirstDue;

  /// No description provided for @koryXFirstRound.
  ///
  /// In fr, this message translates to:
  /// **'Premier tour'**
  String get koryXFirstRound;

  /// No description provided for @koryXFixOrder.
  ///
  /// In fr, this message translates to:
  /// **'Je fixe l’ordre moi-même'**
  String get koryXFixOrder;

  /// No description provided for @koryXFixOrderSub.
  ///
  /// In fr, this message translates to:
  /// **'Chacun voit son mois dès l’ouverture'**
  String get koryXFixOrderSub;

  /// No description provided for @koryXFixedAt.
  ///
  /// In fr, this message translates to:
  /// **'Ordre fixé par l’administrateur · {date}'**
  String koryXFixedAt(String date);

  /// No description provided for @koryXFixedOn.
  ///
  /// In fr, this message translates to:
  /// **'Ordre fixé par l’administrateur le {date}, journalisé.'**
  String koryXFixedOn(String date);

  /// No description provided for @koryXFixedOrder.
  ///
  /// In fr, this message translates to:
  /// **'Ordre fixé par l’administrateur'**
  String get koryXFixedOrder;

  /// No description provided for @koryXFreeNotice.
  ///
  /// In fr, this message translates to:
  /// **'Sans frais. Pokou ne touche pas l’argent : chacun verse depuis son compte Mobile Money au collecteur.'**
  String get koryXFreeNotice;

  /// No description provided for @koryXFromDueOf.
  ///
  /// In fr, this message translates to:
  /// **'À partir de l’échéance du {date}'**
  String koryXFromDueOf(String date);

  /// No description provided for @koryXGoalLabel.
  ///
  /// In fr, this message translates to:
  /// **'Objectif'**
  String get koryXGoalLabel;

  /// No description provided for @koryXGroupPeople.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{{name} · 1 personne} other{{name} · {count} personnes}}'**
  String koryXGroupPeople(int count, String name);

  /// No description provided for @koryXHaveContributed.
  ///
  /// In fr, this message translates to:
  /// **'Ont cotisé : {done} sur {total}'**
  String koryXHaveContributed(String done, String total);

  /// No description provided for @koryXHoursAgo.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{il y a 1 h} other{il y a {count} h}}'**
  String koryXHoursAgo(int count);

  /// No description provided for @koryXISent.
  ///
  /// In fr, this message translates to:
  /// **'J’ai envoyé'**
  String get koryXISent;

  /// No description provided for @koryXInProgress.
  ///
  /// In fr, this message translates to:
  /// **'en cours'**
  String get koryXInProgress;

  /// No description provided for @koryXIncludingYou.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Toi seul} other{{count}, dont toi}}'**
  String koryXIncludingYou(int count);

  /// No description provided for @koryXIndividualAmounts.
  ///
  /// In fr, this message translates to:
  /// **'Montants individuels'**
  String get koryXIndividualAmounts;

  /// No description provided for @koryXInvitation.
  ///
  /// In fr, this message translates to:
  /// **'Invitation'**
  String get koryXInvitation;

  /// No description provided for @koryXJoinAndPledge.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre et m’engager'**
  String get koryXJoinAndPledge;

  /// No description provided for @koryXJoinNotice.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne touche pas l’argent. Tu t’engages sur un montant, puis tu verses depuis ton compte Mobile Money au collecteur et tu déclares ton versement.'**
  String get koryXJoinNotice;

  /// No description provided for @koryXJournalLocked.
  ///
  /// In fr, this message translates to:
  /// **'Chaque action est horodatée et ne peut pas être effacée, même par l’organisateur.'**
  String get koryXJournalLocked;

  /// No description provided for @koryXKoryPlus.
  ///
  /// In fr, this message translates to:
  /// **'Kory Plus'**
  String get koryXKoryPlus;

  /// No description provided for @koryXLastDue.
  ///
  /// In fr, this message translates to:
  /// **'Dernière échéance'**
  String get koryXLastDue;

  /// No description provided for @koryXLastDueOn.
  ///
  /// In fr, this message translates to:
  /// **'Dernière échéance : {date}'**
  String koryXLastDueOn(String date);

  /// No description provided for @koryXLate.
  ///
  /// In fr, this message translates to:
  /// **'En retard'**
  String get koryXLate;

  /// No description provided for @koryXLateCount.
  ///
  /// In fr, this message translates to:
  /// **'En retard · {count}'**
  String koryXLateCount(String count);

  /// No description provided for @koryXLeveeCaption.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 membre × {amount}} other{{count} membres × {amount}}}'**
  String koryXLeveeCaption(int count, String amount);

  /// No description provided for @koryXLeveePerRound.
  ///
  /// In fr, this message translates to:
  /// **'Levée de chaque tour'**
  String get koryXLeveePerRound;

  /// No description provided for @koryXLinkFrom.
  ///
  /// In fr, this message translates to:
  /// **'Organisée par {name}'**
  String koryXLinkFrom(String name);

  /// No description provided for @koryXLinkedChat.
  ///
  /// In fr, this message translates to:
  /// **'Discussion liée'**
  String get koryXLinkedChat;

  /// No description provided for @koryXMakeCoOrganizer.
  ///
  /// In fr, this message translates to:
  /// **'Désigner co-organisateur'**
  String get koryXMakeCoOrganizer;

  /// No description provided for @koryXMakeDeputy.
  ///
  /// In fr, this message translates to:
  /// **'Désigner suppléant'**
  String get koryXMakeDeputy;

  /// No description provided for @koryXMembersAndOrder.
  ///
  /// In fr, this message translates to:
  /// **'Membres et ordre'**
  String get koryXMembersAndOrder;

  /// No description provided for @koryXMembersAndRounds.
  ///
  /// In fr, this message translates to:
  /// **'Membres et tours'**
  String get koryXMembersAndRounds;

  /// No description provided for @koryXMembersCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Membres · 1} other{Membres · {count}}}'**
  String koryXMembersCount(int count);

  /// No description provided for @koryXMembersLabel.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get koryXMembersLabel;

  /// No description provided for @koryXMembersNoticeAlone.
  ///
  /// In fr, this message translates to:
  /// **'Tu confirmes les réceptions. Un membre qui rejoint le groupe plus tard ne cotise pas d’office : tu l’ajoutes depuis la cotisation, et il cotise dès l’échéance suivante.'**
  String get koryXMembersNoticeAlone;

  /// No description provided for @koryXMembersNoticeWith.
  ///
  /// In fr, this message translates to:
  /// **'Toi et {name} confirmez les réceptions. Un membre qui rejoint le groupe plus tard ne cotise pas d’office : tu l’ajoutes depuis la cotisation, et il cotise dès l’échéance suivante.'**
  String koryXMembersNoticeWith(String name);

  /// No description provided for @koryXMembersTimes.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 membre × {amount}, {period}} other{{count} membres × {amount}, {period}}}'**
  String koryXMembersTimes(int count, String amount, String period);

  /// No description provided for @koryXMembersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get koryXMembersTitle;

  /// No description provided for @koryXMessageOptional.
  ///
  /// In fr, this message translates to:
  /// **'Message (facultatif)'**
  String get koryXMessageOptional;

  /// No description provided for @koryXMinutesAgo.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{il y a 1 min} other{il y a {count} min}}'**
  String koryXMinutesAgo(int count);

  /// No description provided for @koryXMoreActions.
  ///
  /// In fr, this message translates to:
  /// **'Plus d’actions'**
  String get koryXMoreActions;

  /// No description provided for @koryXMyDues.
  ///
  /// In fr, this message translates to:
  /// **'Mes échéances'**
  String get koryXMyDues;

  /// No description provided for @koryXMyLevee.
  ///
  /// In fr, this message translates to:
  /// **'Ma levée'**
  String get koryXMyLevee;

  /// No description provided for @koryXMyLeveeOf.
  ///
  /// In fr, this message translates to:
  /// **'Ta levée de {month}'**
  String koryXMyLeveeOf(String month);

  /// No description provided for @koryXMyPledgeAmount.
  ///
  /// In fr, this message translates to:
  /// **'Mon engagement · {amount}'**
  String koryXMyPledgeAmount(String amount);

  /// No description provided for @koryXName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get koryXName;

  /// No description provided for @koryXNeedFirstDue.
  ///
  /// In fr, this message translates to:
  /// **'Choisis la date de la première échéance.'**
  String get koryXNeedFirstDue;

  /// No description provided for @koryXNeedGroup.
  ///
  /// In fr, this message translates to:
  /// **'Une tontine s’ouvre depuis une discussion de groupe : choisis-la.'**
  String get koryXNeedGroup;

  /// No description provided for @koryXNewAmountPerMember.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau montant par membre'**
  String get koryXNewAmountPerMember;

  /// No description provided for @koryXNewCotisation.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle cotisation'**
  String get koryXNewCotisation;

  /// No description provided for @koryXNewTontine.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle tontine'**
  String get koryXNewTontine;

  /// No description provided for @koryXNextDueIn.
  ///
  /// In fr, this message translates to:
  /// **'{days, plural, =0{Prochaine échéance · {date}, aujourd’hui} =1{Prochaine échéance · {date}, demain} other{Prochaine échéance · {date}, dans {days} jours}}'**
  String koryXNextDueIn(int days, String date);

  /// No description provided for @koryXNextDues.
  ///
  /// In fr, this message translates to:
  /// **'Prochaines échéances'**
  String get koryXNextDues;

  /// No description provided for @koryXNextRounds.
  ///
  /// In fr, this message translates to:
  /// **'Prochains tours'**
  String get koryXNextRounds;

  /// No description provided for @koryXNoDeputyNotice.
  ///
  /// In fr, this message translates to:
  /// **'Sans suppléant, toi seul administres la tontine : relances, échanges de mois, tour suivant, dissolution.'**
  String get koryXNoDeputyNotice;

  /// No description provided for @koryXNoDueYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore d’échéance : le calendrier commence à la première date choisie.'**
  String get koryXNoDueYet;

  /// No description provided for @koryXNoEnd.
  ///
  /// In fr, this message translates to:
  /// **'Sans date de fin'**
  String get koryXNoEnd;

  /// No description provided for @koryXNoGroups.
  ///
  /// In fr, this message translates to:
  /// **'Aucune discussion de groupe pour l’instant.'**
  String get koryXNoGroups;

  /// No description provided for @koryXNoLinkedChat.
  ///
  /// In fr, this message translates to:
  /// **'Aucune discussion'**
  String get koryXNoLinkedChat;

  /// No description provided for @koryXNoSwapPossible.
  ///
  /// In fr, this message translates to:
  /// **'Aucun mois à venir ne peut être échangé.'**
  String get koryXNoSwapPossible;

  /// No description provided for @koryXNoTransferNotice.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne transfère pas l’argent. Vérifie le nom du destinataire affiché par ton opérateur avant de valider. Les frais de ton opérateur s’appliquent.'**
  String get koryXNoTransferNotice;

  /// No description provided for @koryXNotNow.
  ///
  /// In fr, this message translates to:
  /// **'Pas maintenant'**
  String get koryXNotNow;

  /// No description provided for @koryXNothingToConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Rien à confirmer pour l’instant.'**
  String get koryXNothingToConfirm;

  /// No description provided for @koryXOfWhichToConfirm.
  ///
  /// In fr, this message translates to:
  /// **'dont {amount} à confirmer'**
  String koryXOfWhichToConfirm(String amount);

  /// No description provided for @koryXOnDay.
  ///
  /// In fr, this message translates to:
  /// **'le {date}'**
  String koryXOnDay(String date);

  /// No description provided for @koryXOnGoalOf.
  ///
  /// In fr, this message translates to:
  /// **'sur un objectif de {amount}'**
  String koryXOnGoalOf(String amount);

  /// No description provided for @koryXOnlyYouConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie dans ton application Mobile Money ou dans le SMS de l’opérateur. Tu es le seul à confirmer ce que tu as reçu ; chaque réponse est horodatée au journal.'**
  String get koryXOnlyYouConfirm;

  /// No description provided for @koryXOnlyYouConfirmShort.
  ///
  /// In fr, this message translates to:
  /// **'C’est ta levée : toi seul confirmes'**
  String get koryXOnlyYouConfirmShort;

  /// No description provided for @koryXOpenAndInvite.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Ouvrir et inviter 1 membre} other{Ouvrir et inviter {count} membres}}'**
  String koryXOpenAndInvite(int count);

  /// No description provided for @koryXOpenPot.
  ///
  /// In fr, this message translates to:
  /// **'Voir la collecte'**
  String get koryXOpenPot;

  /// No description provided for @koryXOrganizerCollector.
  ///
  /// In fr, this message translates to:
  /// **'Organisateur · collecteur'**
  String get koryXOrganizerCollector;

  /// No description provided for @koryXOrganizerSide.
  ///
  /// In fr, this message translates to:
  /// **'vue de l’organisateur'**
  String get koryXOrganizerSide;

  /// No description provided for @koryXOrganizerView.
  ///
  /// In fr, this message translates to:
  /// **'{title} · vue de l’organisateur'**
  String koryXOrganizerView(String title);

  /// No description provided for @koryXOutOf.
  ///
  /// In fr, this message translates to:
  /// **'{done} sur {total}'**
  String koryXOutOf(String done, String total);

  /// No description provided for @koryXOverdueSince.
  ///
  /// In fr, this message translates to:
  /// **'Échéance du {date} dépassée'**
  String koryXOverdueSince(String date);

  /// No description provided for @koryXPaidOf.
  ///
  /// In fr, this message translates to:
  /// **'À jour : {paid} sur {total}'**
  String koryXPaidOf(String paid, String total);

  /// No description provided for @koryXParticipants.
  ///
  /// In fr, this message translates to:
  /// **'Participants'**
  String get koryXParticipants;

  /// No description provided for @koryXPastRounds.
  ///
  /// In fr, this message translates to:
  /// **'Tours passés'**
  String get koryXPastRounds;

  /// No description provided for @koryXPause.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en pause'**
  String get koryXPause;

  /// No description provided for @koryXPauseSub.
  ///
  /// In fr, this message translates to:
  /// **'Pas d’échéance le {date} ; reprise à la suivante'**
  String koryXPauseSub(String date);

  /// No description provided for @koryXPendingSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Kory Plus · {group} · en attente des membres'**
  String koryXPendingSubtitle(String group);

  /// No description provided for @koryXPeople.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 personne} other{{count} personnes}}'**
  String koryXPeople(int count);

  /// No description provided for @koryXPeriodBiweekly.
  ///
  /// In fr, this message translates to:
  /// **'chaque quinzaine'**
  String get koryXPeriodBiweekly;

  /// No description provided for @koryXPeriodCounts.
  ///
  /// In fr, this message translates to:
  /// **'À jour : {up} · à confirmer : {pending} · en retard : {late}'**
  String koryXPeriodCounts(String up, String pending, String late);

  /// No description provided for @koryXPeriodQuarterly.
  ///
  /// In fr, this message translates to:
  /// **'chaque trimestre'**
  String get koryXPeriodQuarterly;

  /// No description provided for @koryXPeriodicity.
  ///
  /// In fr, this message translates to:
  /// **'Périodicité'**
  String get koryXPeriodicity;

  /// No description provided for @koryXPickCollector.
  ///
  /// In fr, this message translates to:
  /// **'Choisis le nouveau collecteur.'**
  String get koryXPickCollector;

  /// No description provided for @koryXPlannedPerDue.
  ///
  /// In fr, this message translates to:
  /// **'Total prévu à chaque échéance'**
  String get koryXPlannedPerDue;

  /// No description provided for @koryXPlannedTo.
  ///
  /// In fr, this message translates to:
  /// **'Prévue · à verser à {name}'**
  String koryXPlannedTo(String name);

  /// No description provided for @koryXPreviousDues.
  ///
  /// In fr, this message translates to:
  /// **'Échéances précédentes'**
  String get koryXPreviousDues;

  /// No description provided for @koryXReasonRequired.
  ///
  /// In fr, this message translates to:
  /// **'Motif (obligatoire)'**
  String get koryXReasonRequired;

  /// No description provided for @koryXRecapNotice.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Le membre est prévenu par une notification de « {group} ».} other{Les {count} membres sont prévenus par une notification de « {group} ».}}'**
  String koryXRecapNotice(int count, String group);

  /// No description provided for @koryXRecapNoticeAlone.
  ///
  /// In fr, this message translates to:
  /// **'Ensuite, ajoute les membres par leur numéro, ou partage le lien de la cotisation.'**
  String get koryXRecapNoticeAlone;

  /// No description provided for @koryXRefShort.
  ///
  /// In fr, this message translates to:
  /// **'réf. {ref}'**
  String koryXRefShort(String ref);

  /// No description provided for @koryXReferenceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Référence à indiquer'**
  String get koryXReferenceLabel;

  /// No description provided for @koryXRefuse.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get koryXRefuse;

  /// No description provided for @koryXRejectNeedsReason.
  ///
  /// In fr, this message translates to:
  /// **'« Pas reçu » demande un motif ; la contribution passe en « Contestée » et la personne est prévenue.'**
  String get koryXRejectNeedsReason;

  /// No description provided for @koryXRemainingLabel.
  ///
  /// In fr, this message translates to:
  /// **'Reste à collecter'**
  String get koryXRemainingLabel;

  /// No description provided for @koryXRemindHint.
  ///
  /// In fr, this message translates to:
  /// **'Relance-les : chacun reçoit une notification.'**
  String get koryXRemindHint;

  /// No description provided for @koryXRemindLate.
  ///
  /// In fr, this message translates to:
  /// **'Relancer les retardataires'**
  String get koryXRemindLate;

  /// No description provided for @koryXRemindMembers.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Tout le monde a répondu} =1{Relancer 1 membre} other{Relancer les {count} membres}}'**
  String koryXRemindMembers(int count);

  /// No description provided for @koryXRemindTooSoon.
  ///
  /// In fr, this message translates to:
  /// **'Une relance a déjà été envoyée il y a moins de 12 h.'**
  String get koryXRemindTooSoon;

  /// No description provided for @koryXReminded.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Personne à relancer.} =1{1 personne relancée.} other{{count} personnes relancées.}}'**
  String koryXReminded(int count);

  /// No description provided for @koryXRemindedAt.
  ///
  /// In fr, this message translates to:
  /// **'Relancés le {date} à {time} ; chacun peut couper ses notifications.'**
  String koryXRemindedAt(String date, String time);

  /// No description provided for @koryXRemoveCapture.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la capture'**
  String get koryXRemoveCapture;

  /// No description provided for @koryXReport.
  ///
  /// In fr, this message translates to:
  /// **'Rapport'**
  String get koryXReport;

  /// No description provided for @koryXReportKept.
  ///
  /// In fr, this message translates to:
  /// **'Le rapport et le journal restent consultables et exportables par chacun, même si la tontine est dissoute.'**
  String get koryXReportKept;

  /// No description provided for @koryXReportMeaning.
  ///
  /// In fr, this message translates to:
  /// **'« A cotisé » veut dire « confirmé par le bénéficiaire du tour » : Pokou ne voit jamais l’argent.'**
  String get koryXReportMeaning;

  /// No description provided for @koryXReportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rapport de la tontine'**
  String get koryXReportTitle;

  /// No description provided for @koryXRequestSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée.'**
  String get koryXRequestSent;

  /// No description provided for @koryXRoundCounts.
  ///
  /// In fr, this message translates to:
  /// **'Confirmées : {confirmed} · déclarées : {declared} · en retard : {late}'**
  String koryXRoundCounts(String confirmed, String declared, String late);

  /// No description provided for @koryXRoundOfMonth.
  ///
  /// In fr, this message translates to:
  /// **'Tour {number} sur {total} · {month}'**
  String koryXRoundOfMonth(String number, String total, String month);

  /// No description provided for @koryXRoundsSpan.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 · en {from}} other{{count} · de {from} à {to}}}'**
  String koryXRoundsSpan(int count, String from, String to);

  /// No description provided for @koryXSaveAndNotify.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Enregistrer et prévenir le membre} other{Enregistrer et prévenir les {count} membres}}'**
  String koryXSaveAndNotify(int count);

  /// No description provided for @koryXSavedAndNotified.
  ///
  /// In fr, this message translates to:
  /// **'Enregistré. Les membres sont prévenus.'**
  String get koryXSavedAndNotified;

  /// No description provided for @koryXSeal.
  ///
  /// In fr, this message translates to:
  /// **'Fait par Pokou, journalisé, non rejouable · empreinte {seal}'**
  String koryXSeal(String seal);

  /// No description provided for @koryXSeeJournal.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout le journal'**
  String get koryXSeeJournal;

  /// No description provided for @koryXSeeReport.
  ///
  /// In fr, this message translates to:
  /// **'Voir le rapport de la tontine'**
  String get koryXSeeReport;

  /// No description provided for @koryXSendRequest.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande'**
  String get koryXSendRequest;

  /// No description provided for @koryXSendRequestTo.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande à {name}'**
  String koryXSendRequestTo(String name);

  /// No description provided for @koryXSentAt.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé'**
  String get koryXSentAt;

  /// No description provided for @koryXShareLink.
  ///
  /// In fr, this message translates to:
  /// **'Partager le lien'**
  String get koryXShareLink;

  /// No description provided for @koryXSmsCaptureAttached.
  ///
  /// In fr, this message translates to:
  /// **'Capture du SMS jointe'**
  String get koryXSmsCaptureAttached;

  /// No description provided for @koryXSomeoneDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Quelqu’un a refusé : quand tous les autres auront accepté, tu pourras démarrer sans lui, ou dissoudre.'**
  String get koryXSomeoneDeclined;

  /// No description provided for @koryXStakeDue.
  ///
  /// In fr, this message translates to:
  /// **'{amount} par membre · échéance le {date}'**
  String koryXStakeDue(String amount, String date);

  /// No description provided for @koryXStakeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Cotisation par membre'**
  String get koryXStakeLabel;

  /// No description provided for @koryXStakePerMember.
  ///
  /// In fr, this message translates to:
  /// **'Cotisation par membre'**
  String get koryXStakePerMember;

  /// No description provided for @koryXStartWithout.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Démarrer sans la personne qui a refusé} other{Démarrer sans les {count} personnes qui ont refusé}}'**
  String koryXStartWithout(int count);

  /// No description provided for @koryXStartsWhenAllAccept.
  ///
  /// In fr, this message translates to:
  /// **'La tontine démarre quand tous les membres ont accepté l’invitation. Chacun est prévenu, et l’ordre des tours est alors fixé.'**
  String get koryXStartsWhenAllAccept;

  /// No description provided for @koryXStatusAfter.
  ///
  /// In fr, this message translates to:
  /// **'Statut après déclaration'**
  String get koryXStatusAfter;

  /// No description provided for @koryXStepParams.
  ///
  /// In fr, this message translates to:
  /// **'Étape 1 sur 3 · paramètres'**
  String get koryXStepParams;

  /// No description provided for @koryXStopConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Plus aucune échéance après celle en cours. Ce qui est dû reste dû, et le journal reste consultable.'**
  String get koryXStopConfirm;

  /// No description provided for @koryXStopCotisation.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter la cotisation'**
  String get koryXStopCotisation;

  /// No description provided for @koryXSwapCalendarNotice.
  ///
  /// In fr, this message translates to:
  /// **'Le calendrier change pour tous ; c’est noté au journal.'**
  String get koryXSwapCalendarNotice;

  /// No description provided for @koryXSwapMyMonth.
  ///
  /// In fr, this message translates to:
  /// **'Échanger mon mois'**
  String get koryXSwapMyMonth;

  /// No description provided for @koryXSwapNotice.
  ///
  /// In fr, this message translates to:
  /// **'Chacun voit ce calendrier. Un échange de mois se fait entre deux membres, avec l’accord de l’administrateur.'**
  String get koryXSwapNotice;

  /// No description provided for @koryXSwapRequest.
  ///
  /// In fr, this message translates to:
  /// **'Échange de mois entre {a} et {b}'**
  String koryXSwapRequest(String a, String b);

  /// No description provided for @koryXSwapRounds.
  ///
  /// In fr, this message translates to:
  /// **'Tour {a} contre tour {b}'**
  String koryXSwapRounds(String a, String b);

  /// No description provided for @koryXSwapStep1.
  ///
  /// In fr, this message translates to:
  /// **'Tu envoies la demande'**
  String get koryXSwapStep1;

  /// No description provided for @koryXSwapStep2.
  ///
  /// In fr, this message translates to:
  /// **'{name} accepte'**
  String koryXSwapStep2(String name);

  /// No description provided for @koryXSwapStep3.
  ///
  /// In fr, this message translates to:
  /// **'{name}, l’administrateur, valide'**
  String koryXSwapStep3(String name);

  /// No description provided for @koryXSwapWaitingAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Accepté · en attente de l’administrateur'**
  String get koryXSwapWaitingAdmin;

  /// No description provided for @koryXSwapWaitingMember.
  ///
  /// In fr, this message translates to:
  /// **'En attente de la réponse de {name}'**
  String koryXSwapWaitingMember(String name);

  /// No description provided for @koryXThisRound.
  ///
  /// In fr, this message translates to:
  /// **'Ce tour'**
  String get koryXThisRound;

  /// No description provided for @koryXToConfirmCount.
  ///
  /// In fr, this message translates to:
  /// **'À confirmer · {count}'**
  String koryXToConfirmCount(String count);

  /// No description provided for @koryXTodayAt.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd’hui, {time}'**
  String koryXTodayAt(String time);

  /// No description provided for @koryXTontineDone.
  ///
  /// In fr, this message translates to:
  /// **'La tontine est terminée : tous les tours ont eu lieu.'**
  String get koryXTontineDone;

  /// No description provided for @koryXTontineInviteFrom.
  ///
  /// In fr, this message translates to:
  /// **'Tontine Kory Plus · invitation de {name}'**
  String koryXTontineInviteFrom(String name);

  /// No description provided for @koryXTontinePlus.
  ///
  /// In fr, this message translates to:
  /// **'Tontine Plus'**
  String get koryXTontinePlus;

  /// No description provided for @koryXTontineStarts.
  ///
  /// In fr, this message translates to:
  /// **'La tontine démarre'**
  String get koryXTontineStarts;

  /// No description provided for @koryXTontineStep.
  ///
  /// In fr, this message translates to:
  /// **'Kory Plus · étape {step} sur 3'**
  String koryXTontineStep(String step);

  /// No description provided for @koryXTontineStepOf.
  ///
  /// In fr, this message translates to:
  /// **'{title} · étape {step} sur 3'**
  String koryXTontineStepOf(String title, String step);

  /// No description provided for @koryXTransactionRef.
  ///
  /// In fr, this message translates to:
  /// **'Référence de transaction'**
  String get koryXTransactionRef;

  /// No description provided for @koryXTransactionRefHelp.
  ///
  /// In fr, this message translates to:
  /// **'Elle figure dans le SMS de confirmation de ton opérateur.'**
  String get koryXTransactionRefHelp;

  /// No description provided for @koryXUpcoming.
  ///
  /// In fr, this message translates to:
  /// **'À venir'**
  String get koryXUpcoming;

  /// No description provided for @koryXVisibleToAll.
  ///
  /// In fr, this message translates to:
  /// **'Visibles de tous'**
  String get koryXVisibleToAll;

  /// No description provided for @koryXVisibleToAllMembers.
  ///
  /// In fr, this message translates to:
  /// **'{title} · visible de tous les membres'**
  String koryXVisibleToAllMembers(String title);

  /// No description provided for @koryXVisibleToCollector.
  ///
  /// In fr, this message translates to:
  /// **'Visibles du collecteur seulement'**
  String get koryXVisibleToCollector;

  /// No description provided for @koryXWaiting.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get koryXWaiting;

  /// No description provided for @koryXWhatHappensNext.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui se passe ensuite'**
  String get koryXWhatHappensNext;

  /// No description provided for @koryXWhatToChange.
  ///
  /// In fr, this message translates to:
  /// **'Que veux-tu changer ?'**
  String get koryXWhatToChange;

  /// No description provided for @koryXWhichJournal.
  ///
  /// In fr, this message translates to:
  /// **'Quel journal ouvrir ?'**
  String get koryXWhichJournal;

  /// No description provided for @koryXWithAnotherMember.
  ///
  /// In fr, this message translates to:
  /// **'avec un autre membre'**
  String get koryXWithAnotherMember;

  /// No description provided for @koryXWithWhom.
  ///
  /// In fr, this message translates to:
  /// **'Avec qui ?'**
  String get koryXWithWhom;

  /// No description provided for @koryXWithdrawRequest.
  ///
  /// In fr, this message translates to:
  /// **'Retirer ma demande'**
  String get koryXWithdrawRequest;

  /// No description provided for @koryXYouAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Tu as accepté. La tontine démarre dès que tous auront répondu.'**
  String get koryXYouAccepted;

  /// No description provided for @koryXYouAnd.
  ///
  /// In fr, this message translates to:
  /// **'Toi et {name}'**
  String koryXYouAnd(String name);

  /// No description provided for @koryXYouDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Tu as refusé cette invitation.'**
  String get koryXYouDeclined;

  /// No description provided for @koryXYouReceive.
  ///
  /// In fr, this message translates to:
  /// **'Tu reçois la levée de ce tour'**
  String get koryXYouReceive;

  /// No description provided for @koryXYourContributions.
  ///
  /// In fr, this message translates to:
  /// **'Tes cotisations'**
  String get koryXYourContributions;

  /// No description provided for @koryXYourMonth.
  ///
  /// In fr, this message translates to:
  /// **'Ton mois'**
  String get koryXYourMonth;

  /// No description provided for @koryXUpToDate.
  ///
  /// In fr, this message translates to:
  /// **'À jour'**
  String get koryXUpToDate;

  /// No description provided for @koryXPlusFeeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Frais d’ouverture Kory Plus'**
  String get koryXPlusFeeTitle;

  /// No description provided for @koryXPlusFeeBody.
  ///
  /// In fr, this message translates to:
  /// **'{ht} HT ({ttc} TTC) par membre, une fois, par mobile money ou carte.'**
  String koryXPlusFeeBody(String ht, String ttc);

  /// No description provided for @koryXPlusFeePaidOf.
  ///
  /// In fr, this message translates to:
  /// **'{paid} membres sur {total} ont payé'**
  String koryXPlusFeePaidOf(String paid, String total);

  /// No description provided for @koryXPayAndJoin.
  ///
  /// In fr, this message translates to:
  /// **'Payer {amount} et rejoindre'**
  String koryXPayAndJoin(String amount);

  /// No description provided for @koryXPayMyFee.
  ///
  /// In fr, this message translates to:
  /// **'Payer mes frais · {amount}'**
  String koryXPayMyFee(String amount);

  /// No description provided for @koryXFeePaymentPending.
  ///
  /// In fr, this message translates to:
  /// **'Paiement en cours de confirmation. La page se met à jour dès qu’il est reçu.'**
  String get koryXFeePaymentPending;

  /// No description provided for @koryXFeePaid.
  ///
  /// In fr, this message translates to:
  /// **'Payé'**
  String get koryXFeePaid;

  /// No description provided for @koryXFeeYouPaid.
  ///
  /// In fr, this message translates to:
  /// **'Tes frais sont réglés : tu fais partie de la tontine.'**
  String get koryXFeeYouPaid;

  /// No description provided for @koryXStartsWhenAllPaid.
  ///
  /// In fr, this message translates to:
  /// **'La tontine démarre dès que tous les membres ont payé leurs frais d’ouverture.'**
  String get koryXStartsWhenAllPaid;

  /// No description provided for @linkCall.
  ///
  /// In fr, this message translates to:
  /// **'Appeler'**
  String get linkCall;

  /// No description provided for @linkWriteOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Écrire sur Pokou'**
  String get linkWriteOnPokou;

  /// No description provided for @linkCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get linkCopy;

  /// No description provided for @linkCopied.
  ///
  /// In fr, this message translates to:
  /// **'Copié'**
  String get linkCopied;

  /// No description provided for @linkDial.
  ///
  /// In fr, this message translates to:
  /// **'Composer ce code'**
  String get linkDial;

  /// No description provided for @linkOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir le lien'**
  String get linkOpen;

  /// No description provided for @linkSendEmail.
  ///
  /// In fr, this message translates to:
  /// **'Écrire un e-mail'**
  String get linkSendEmail;

  /// No description provided for @linkOpenFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d’ouvrir ce lien sur ce téléphone.'**
  String get linkOpenFailed;

  /// No description provided for @koryFrozenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Collecte suspendue par l’équipe Pokou'**
  String get koryFrozenTitle;

  /// No description provided for @koryFrozenBody.
  ///
  /// In fr, this message translates to:
  /// **'Le temps d’une vérification, on peut la consulter mais plus rien n’y bouge. Motif : {reason}'**
  String koryFrozenBody(String reason);

  /// No description provided for @courierStatusRejected.
  ///
  /// In fr, this message translates to:
  /// **'Candidature refusée'**
  String get courierStatusRejected;

  /// No description provided for @courierRejectedBody.
  ///
  /// In fr, this message translates to:
  /// **'L’équipe Pokou n’a pas retenu ta candidature de coursier. Tu peux écrire au support pour en savoir plus.'**
  String get courierRejectedBody;

  /// No description provided for @welcomeServiceStatus.
  ///
  /// In fr, this message translates to:
  /// **'Partage tes statuts, visibles 24 h'**
  String get welcomeServiceStatus;

  /// No description provided for @welcomeServiceProof.
  ///
  /// In fr, this message translates to:
  /// **'Garde la preuve de tes échanges'**
  String get welcomeServiceProof;

  /// No description provided for @authPhoneGenericHint.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get authPhoneGenericHint;

  /// No description provided for @authContactsNotice.
  ///
  /// In fr, this message translates to:
  /// **'Les personnes qui ont déjà ton numéro dans leurs contacts pourront te trouver sur Pokou.'**
  String get authContactsNotice;

  /// No description provided for @authAcceptIntro.
  ///
  /// In fr, this message translates to:
  /// **'En continuant, tu confirmes avoir au moins 13 ans et tu acceptes les '**
  String get authAcceptIntro;

  /// No description provided for @authAcceptAnd.
  ///
  /// In fr, this message translates to:
  /// **' et la '**
  String get authAcceptAnd;

  /// No description provided for @authAcceptEnd.
  ///
  /// In fr, this message translates to:
  /// **'.'**
  String get authAcceptEnd;

  /// No description provided for @authVerifyButton.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier'**
  String get authVerifyButton;

  /// No description provided for @otpDigitsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code à 6 chiffres'**
  String get otpDigitsLabel;

  /// No description provided for @otpAutoFilled.
  ///
  /// In fr, this message translates to:
  /// **'Code rempli automatiquement'**
  String get otpAutoFilled;

  /// No description provided for @otpAutoVerifyNote.
  ///
  /// In fr, this message translates to:
  /// **'Dès les 6 chiffres saisis, la vérification part toute seule.'**
  String get otpAutoVerifyNote;

  /// No description provided for @otpErrorHint.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie le dernier SMS reçu. Au 5e échec, la saisie est bloquée 15 minutes.'**
  String get otpErrorHint;

  /// No description provided for @otpWrongAttempts.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Code incorrect. Il te reste 1 essai.} other{Code incorrect. Il te reste {count} essais.}}'**
  String otpWrongAttempts(int count);

  /// No description provided for @twoStepPinLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN à 6 chiffres'**
  String get twoStepPinLabel;

  /// No description provided for @twoStepRecoveryNote.
  ///
  /// In fr, this message translates to:
  /// **'Sans ton code PIN, la reconnexion reste possible au bout de 7 jours. Ce délai bloque une personne qui aurait récupéré ton numéro.'**
  String get twoStepRecoveryNote;

  /// No description provided for @homeKoryCardSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes'**
  String get homeKoryCardSubtitle;

  /// No description provided for @homeHonamCardSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacies'**
  String get homeHonamCardSubtitle;

  /// No description provided for @marketSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Petites annonces'**
  String get marketSubtitle;

  /// No description provided for @onbAnalyticsSub.
  ///
  /// In fr, this message translates to:
  /// **'Anonymes, pour améliorer l\'application'**
  String get onbAnalyticsSub;

  /// No description provided for @onbMarketingSub.
  ///
  /// In fr, this message translates to:
  /// **'Par notification ou par SMS'**
  String get onbMarketingSub;

  /// No description provided for @onbStart.
  ///
  /// In fr, this message translates to:
  /// **'C\'est parti'**
  String get onbStart;

  /// No description provided for @onbAiTag.
  ///
  /// In fr, this message translates to:
  /// **'IA'**
  String get onbAiTag;

  /// No description provided for @onbBabaRole.
  ///
  /// In fr, this message translates to:
  /// **'Assistant de Pokou'**
  String get onbBabaRole;

  /// No description provided for @onbBabaAiNotice.
  ///
  /// In fr, this message translates to:
  /// **'Baba est une intelligence artificielle : seuls les messages que tu lui écris sont envoyés à son service d\'IA, après ton accord. Il ne lit pas tes autres discussions et ne te demandera jamais un code reçu par SMS.'**
  String get onbBabaAiNotice;

  /// No description provided for @onbBabaReady.
  ///
  /// In fr, this message translates to:
  /// **'Ton compte est prêt, {name} ! Je suis là pour t\'aider à prendre Pokou en main.'**
  String onbBabaReady(String name);

  /// No description provided for @onbFoundCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{C\'est fait ! 1 de tes contacts est déjà sur Pokou :} other{C\'est fait ! {count} de tes contacts sont déjà sur Pokou :}}'**
  String onbFoundCount(int count);

  /// No description provided for @onbSeeAllFound.
  ///
  /// In fr, this message translates to:
  /// **'Voir les {count} contacts'**
  String onbSeeAllFound(int count);

  /// No description provided for @onbWrite.
  ///
  /// In fr, this message translates to:
  /// **'Écrire'**
  String get onbWrite;

  /// No description provided for @onbInviteOthers.
  ///
  /// In fr, this message translates to:
  /// **'Pour les autres, je prépare une invitation à envoyer par SMS ou WhatsApp, si tu veux.'**
  String get onbInviteOthers;

  /// No description provided for @onbInviteMine.
  ///
  /// In fr, this message translates to:
  /// **'Inviter mes proches'**
  String get onbInviteMine;

  /// No description provided for @onbGoToChats.
  ///
  /// In fr, this message translates to:
  /// **'Aller à mes discussions'**
  String get onbGoToChats;

  /// No description provided for @emptyChatsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tes discussions arrivent ici'**
  String get emptyChatsTitle;

  /// No description provided for @emptyChatsBody.
  ///
  /// In fr, this message translates to:
  /// **'Retrouve les proches qui ont déjà Pokou, ou invite les autres par SMS.'**
  String get emptyChatsBody;

  /// No description provided for @emptyChatsFind.
  ///
  /// In fr, this message translates to:
  /// **'Retrouver mes proches'**
  String get emptyChatsFind;

  /// No description provided for @emptyChatsInviteSms.
  ///
  /// In fr, this message translates to:
  /// **'Inviter par SMS'**
  String get emptyChatsInviteSms;

  /// No description provided for @emptyKoryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune cagnotte pour l\'instant'**
  String get emptyKoryTitle;

  /// No description provided for @emptyKoryBody.
  ///
  /// In fr, this message translates to:
  /// **'Un anniversaire, un mariage, une tontine entre collègues : chacun s\'engage, puis verse depuis son compte Mobile Money.'**
  String get emptyKoryBody;

  /// No description provided for @emptyKoryJoinLink.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre avec un lien'**
  String get emptyKoryJoinLink;

  /// No description provided for @emptyKoryNoMoney.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne touche jamais l\'argent et ne prend aucune commission sur les cagnottes.'**
  String get emptyKoryNoMoney;

  /// No description provided for @emptyHonamNotEmergency.
  ///
  /// In fr, this message translates to:
  /// **'Honam n\'est pas un service d\'urgence. En cas d\'urgence, appelle les secours.'**
  String get emptyHonamNotEmergency;

  /// No description provided for @emptyAssimeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune annonce'**
  String get emptyAssimeTitle;

  /// No description provided for @emptyAssimeTitleIn.
  ///
  /// In fr, this message translates to:
  /// **'Aucune annonce à {city}'**
  String emptyAssimeTitleIn(String city);

  /// No description provided for @emptyAssimeBody.
  ///
  /// In fr, this message translates to:
  /// **'Personne ne vend de « {query} » près de chez toi pour l\'instant.'**
  String emptyAssimeBody(String query);

  /// No description provided for @emptyAssimeAlert.
  ///
  /// In fr, this message translates to:
  /// **'Créer une alerte'**
  String get emptyAssimeAlert;

  /// No description provided for @emptyAssimeAlertDone.
  ///
  /// In fr, this message translates to:
  /// **'Alerte créée : tu seras prévenu dès qu\'une annonce correspond.'**
  String get emptyAssimeAlertDone;

  /// No description provided for @emptyAssimeWholeCountry.
  ///
  /// In fr, this message translates to:
  /// **'Chercher dans tout le {country}'**
  String emptyAssimeWholeCountry(String country);

  /// No description provided for @emptyAssimeEverywhere.
  ///
  /// In fr, this message translates to:
  /// **'Chercher partout'**
  String get emptyAssimeEverywhere;

  /// No description provided for @emptyAssimeAlertNote.
  ///
  /// In fr, this message translates to:
  /// **'L’alerte t’envoie au plus une notification par jour.'**
  String get emptyAssimeAlertNote;

  /// No description provided for @lot1SoonTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt : Kory, Honam, Assimé'**
  String get lot1SoonTitle;

  /// No description provided for @lot1SoonBody.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes, pharmacie et petites annonces arrivent ville par ville.'**
  String get lot1SoonBody;

  /// No description provided for @lot1SoonNotify.
  ///
  /// In fr, this message translates to:
  /// **'Me prévenir'**
  String get lot1SoonNotify;

  /// No description provided for @lot1SoonNoted.
  ///
  /// In fr, this message translates to:
  /// **'C\'est noté : tu seras prévenu dès l\'ouverture dans ta ville.'**
  String get lot1SoonNoted;

  /// No description provided for @welcomeBackBabaLot1.
  ///
  /// In fr, this message translates to:
  /// **'Bon retour, {name} ! J\'ai retrouvé ton compte et ta sauvegarde. Tes groupes, tes discussions et ton badge te suivent.'**
  String welcomeBackBabaLot1(String name);

  /// No description provided for @notifDirect.
  ///
  /// In fr, this message translates to:
  /// **'Discussions à deux'**
  String get notifDirect;

  /// No description provided for @notifPreview.
  ///
  /// In fr, this message translates to:
  /// **'Aperçu du message'**
  String get notifPreview;

  /// No description provided for @notifPreviewSub.
  ///
  /// In fr, this message translates to:
  /// **'Le texte n\'apparaît pas sur l\'écran verrouillé'**
  String get notifPreviewSub;

  /// No description provided for @notifReactions.
  ///
  /// In fr, this message translates to:
  /// **'Réactions'**
  String get notifReactions;

  /// No description provided for @notifRingtone.
  ///
  /// In fr, this message translates to:
  /// **'Sonnerie'**
  String get notifRingtone;

  /// No description provided for @notifVibrate.
  ///
  /// In fr, this message translates to:
  /// **'Vibreur'**
  String get notifVibrate;

  /// No description provided for @notifModules.
  ///
  /// In fr, this message translates to:
  /// **'Modules'**
  String get notifModules;

  /// No description provided for @notifModuleKorySub.
  ///
  /// In fr, this message translates to:
  /// **'Engagements, rappels de versement, clôtures'**
  String get notifModuleKorySub;

  /// No description provided for @notifModuleHonamSub.
  ///
  /// In fr, this message translates to:
  /// **'Devis, livraison, code de remise'**
  String get notifModuleHonamSub;

  /// No description provided for @notifModuleAssimeSub.
  ///
  /// In fr, this message translates to:
  /// **'Alertes de recherche, au plus une par jour'**
  String get notifModuleAssimeSub;

  /// No description provided for @notifRingtoneNote.
  ///
  /// In fr, this message translates to:
  /// **'La sonnerie de Pokou est la seule proposée pour l\'instant.'**
  String get notifRingtoneNote;

  /// No description provided for @accountSecurityTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte et sécurité'**
  String get accountSecurityTitle;

  /// No description provided for @accountSecurityWarning.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne te demandera jamais ton code PIN ni le code reçu par SMS, ni par message ni par appel.'**
  String get accountSecurityWarning;

  /// No description provided for @accountPinTitle.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN'**
  String get accountPinTitle;

  /// No description provided for @accountPinRowSub.
  ///
  /// In fr, this message translates to:
  /// **'Demandé sur un nouveau téléphone'**
  String get accountPinRowSub;

  /// No description provided for @accountPinOn.
  ///
  /// In fr, this message translates to:
  /// **'Activé'**
  String get accountPinOn;

  /// No description provided for @accountPinOff.
  ///
  /// In fr, this message translates to:
  /// **'Désactivé'**
  String get accountPinOff;

  /// No description provided for @accountPinUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Indisponible'**
  String get accountPinUnknown;

  /// No description provided for @accountPinIntro.
  ///
  /// In fr, this message translates to:
  /// **'Choisis un code à 6 chiffres. Il est demandé quand ton numéro se connecte sur un nouveau téléphone.'**
  String get accountPinIntro;

  /// No description provided for @accountPinCurrent.
  ///
  /// In fr, this message translates to:
  /// **'Ton code actuel'**
  String get accountPinCurrent;

  /// No description provided for @accountPinChoose.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ton code'**
  String get accountPinChoose;

  /// No description provided for @accountPinConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirme ton code'**
  String get accountPinConfirm;

  /// No description provided for @accountPinMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les deux codes ne correspondent pas. Choisis-le à nouveau.'**
  String get accountPinMismatch;

  /// No description provided for @accountPinReminder.
  ///
  /// In fr, this message translates to:
  /// **'Me le redemander de temps en temps'**
  String get accountPinReminder;

  /// No description provided for @accountPinReminderSub.
  ///
  /// In fr, this message translates to:
  /// **'Pour ne pas l\'oublier'**
  String get accountPinReminderSub;

  /// No description provided for @accountPinNote.
  ///
  /// In fr, this message translates to:
  /// **'Ton code PIN protège ton compte si quelqu\'un récupère ta carte SIM. Ne le note pas dans ton téléphone.'**
  String get accountPinNote;

  /// No description provided for @accountPinEnable.
  ///
  /// In fr, this message translates to:
  /// **'Activer le code PIN'**
  String get accountPinEnable;

  /// No description provided for @accountPinSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer le code PIN'**
  String get accountPinSave;

  /// No description provided for @accountPinEnabled.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN activé.'**
  String get accountPinEnabled;

  /// No description provided for @accountPinChanged.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN modifié.'**
  String get accountPinChanged;

  /// No description provided for @accountPinChange.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le code PIN'**
  String get accountPinChange;

  /// No description provided for @accountPinDisable.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver le code PIN'**
  String get accountPinDisable;

  /// No description provided for @accountPinDisableConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver'**
  String get accountPinDisableConfirm;

  /// No description provided for @accountPinDisabled.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN désactivé.'**
  String get accountPinDisabled;

  /// No description provided for @accountPinReminderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton code PIN'**
  String get accountPinReminderTitle;

  /// No description provided for @accountPinReminderBody.
  ///
  /// In fr, this message translates to:
  /// **'Saisis ton code PIN pour vérifier que tu t\'en souviens.'**
  String get accountPinReminderBody;

  /// No description provided for @accountPinReminderLater.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get accountPinReminderLater;

  /// No description provided for @accountPinReminderOk.
  ///
  /// In fr, this message translates to:
  /// **'C\'est bien ton code.'**
  String get accountPinReminderOk;

  /// No description provided for @accountExport.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger mes données'**
  String get accountExport;

  /// No description provided for @accountExportSub.
  ///
  /// In fr, this message translates to:
  /// **'Profil, contacts et réglages, en fichier'**
  String get accountExportSub;

  /// No description provided for @accountExportFailed.
  ///
  /// In fr, this message translates to:
  /// **'Export impossible — vérifie ta connexion.'**
  String get accountExportFailed;

  /// No description provided for @privacyWhoCanSee.
  ///
  /// In fr, this message translates to:
  /// **'Qui peut voir'**
  String get privacyWhoCanSee;

  /// No description provided for @privacySeenAt.
  ///
  /// In fr, this message translates to:
  /// **'Vu à'**
  String get privacySeenAt;

  /// No description provided for @privacyStatuses.
  ///
  /// In fr, this message translates to:
  /// **'Statuts'**
  String get privacyStatuses;

  /// No description provided for @privacyReadReceiptsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Accusés de lecture'**
  String get privacyReadReceiptsTitle;

  /// No description provided for @privacyReadReceiptsSub.
  ///
  /// In fr, this message translates to:
  /// **'Désactivés, tu ne vois plus ceux des autres'**
  String get privacyReadReceiptsSub;

  /// No description provided for @privacyGroupsAndStrangers.
  ///
  /// In fr, this message translates to:
  /// **'Groupes et inconnus'**
  String get privacyGroupsAndStrangers;

  /// No description provided for @privacyGroupAdd.
  ///
  /// In fr, this message translates to:
  /// **'Qui peut m\'ajouter aux groupes'**
  String get privacyGroupAdd;

  /// No description provided for @privacyGroupAddSub.
  ///
  /// In fr, this message translates to:
  /// **'Les autres t\'envoient une invitation'**
  String get privacyGroupAddSub;

  /// No description provided for @privacySilenceUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Couper les appels d\'inconnus'**
  String get privacySilenceUnknown;

  /// No description provided for @privacySilenceUnknownSub.
  ///
  /// In fr, this message translates to:
  /// **'Ils restent dans la liste des appels'**
  String get privacySilenceUnknownSub;

  /// No description provided for @privacyBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Bloqués'**
  String get privacyBlocked;

  /// No description provided for @privacyBlockedEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Personne n\'est bloqué.'**
  String get privacyBlockedEmpty;

  /// No description provided for @privacyBlockedNote.
  ///
  /// In fr, this message translates to:
  /// **'Une personne bloquée ne peut plus t\'écrire ni t\'appeler. Elle n\'en est pas prévenue.'**
  String get privacyBlockedNote;

  /// No description provided for @privacyUnblock.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer'**
  String get privacyUnblock;

  /// No description provided for @storagePhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone · {size}'**
  String storagePhone(Object size);

  /// No description provided for @storagePokouOnly.
  ///
  /// In fr, this message translates to:
  /// **'Pokou · {size}'**
  String storagePokouOnly(Object size);

  /// No description provided for @storageFreeSpace.
  ///
  /// In fr, this message translates to:
  /// **'{size} libres'**
  String storageFreeSpace(Object size);

  /// No description provided for @storageOthers.
  ///
  /// In fr, this message translates to:
  /// **'Autres'**
  String get storageOthers;

  /// No description provided for @storageFreeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Libre'**
  String get storageFreeLabel;

  /// No description provided for @storageFree.
  ///
  /// In fr, this message translates to:
  /// **'Libérer {size}'**
  String storageFree(Object size);

  /// No description provided for @storageFreed.
  ///
  /// In fr, this message translates to:
  /// **'{size} libérés.'**
  String storageFreed(Object size);

  /// No description provided for @storageFreeBody.
  ///
  /// In fr, this message translates to:
  /// **'Les photos, vidéos et documents de cette discussion sont retirés du téléphone. Ils se retéléchargeront si tu les rouvres ; les messages restent.'**
  String get storageFreeBody;

  /// No description provided for @languageNoteLot1.
  ///
  /// In fr, this message translates to:
  /// **'La langue de l\'application ne change pas celle de tes messages. Le nom Pokou reste le même dans toutes les langues.'**
  String get languageNoteLot1;

  /// No description provided for @helpQCertified.
  ///
  /// In fr, this message translates to:
  /// **'Comment payer Pokou certifié ?'**
  String get helpQCertified;

  /// No description provided for @helpACertified.
  ///
  /// In fr, this message translates to:
  /// **'Dans Réglages, touche « Pokou certifié » et choisis ta formule. Le paiement se fait depuis ton compte Mobile Money : ton identité est vérifiée par le nom de son titulaire. Le badge se résilie à tout moment.'**
  String get helpACertified;

  /// No description provided for @helpQBlock.
  ///
  /// In fr, this message translates to:
  /// **'Comment bloquer un inconnu ?'**
  String get helpQBlock;

  /// No description provided for @helpABlock.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre la discussion, touche son nom en haut, puis « Bloquer ». Il ne peut plus t\'écrire ni t\'appeler, et n\'en est pas prévenu. Dans Réglages › Confidentialité, tu peux aussi couper les appels d\'inconnus.'**
  String get helpABlock;

  /// No description provided for @aboutNameTitle.
  ///
  /// In fr, this message translates to:
  /// **'Le sens de notre nom'**
  String get aboutNameTitle;

  /// No description provided for @legalPrivacyPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Politique de confidentialité'**
  String get legalPrivacyPolicy;

  /// No description provided for @legalUpdatedOn.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour : {date}'**
  String legalUpdatedOn(Object date);

  /// No description provided for @legalDownloadPdf.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger en PDF'**
  String get legalDownloadPdf;

  /// No description provided for @legalPdfFailed.
  ///
  /// In fr, this message translates to:
  /// **'PDF impossible à produire pour l\'instant.'**
  String get legalPdfFailed;

  /// No description provided for @termsLot1Messaging.
  ///
  /// In fr, this message translates to:
  /// **'Pokou est une messagerie : chacun reste responsable de ce qu\'il envoie.'**
  String get termsLot1Messaging;

  /// No description provided for @privacyLot1Numbers.
  ///
  /// In fr, this message translates to:
  /// **'Aucun numéro de téléphone n\'est affiché dans les discussions de groupe.'**
  String get privacyLot1Numbers;

  /// No description provided for @privacyLot1Codes.
  ///
  /// In fr, this message translates to:
  /// **'Une demande de code secret est repérée sur ton téléphone, sans que Pokou lise le message.'**
  String get privacyLot1Codes;

  /// No description provided for @actionEdit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get actionEdit;

  /// No description provided for @statusVisibleBy.
  ///
  /// In fr, this message translates to:
  /// **'Visible par : {audience}'**
  String statusVisibleBy(Object audience);

  /// No description provided for @statusFeedSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Visibles 24 h, puis ils disparaissent'**
  String get statusFeedSubtitle;

  /// No description provided for @statusRecent.
  ///
  /// In fr, this message translates to:
  /// **'Récents'**
  String get statusRecent;

  /// No description provided for @statusSeen.
  ///
  /// In fr, this message translates to:
  /// **'Vus'**
  String get statusSeen;

  /// No description provided for @statusNoneYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun statut pour l\'instant.'**
  String get statusNoneYet;

  /// No description provided for @statusJustNow.
  ///
  /// In fr, this message translates to:
  /// **'À l\'instant'**
  String get statusJustNow;

  /// No description provided for @statusMinutesAgo.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Il y a 1 minute} other{Il y a {count} minutes}}'**
  String statusMinutesAgo(num count);

  /// No description provided for @statusHoursAgo.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Il y a 1 heure} other{Il y a {count} heures}}'**
  String statusHoursAgo(num count);

  /// No description provided for @statusYesterdayAt.
  ///
  /// In fr, this message translates to:
  /// **'Hier, {time}'**
  String statusYesterdayAt(Object time);

  /// No description provided for @statusLikeAction.
  ///
  /// In fr, this message translates to:
  /// **'Aimer'**
  String get statusLikeAction;

  /// No description provided for @statusReportBody.
  ///
  /// In fr, this message translates to:
  /// **'Signaler le statut de {name} à l\'équipe Pokou ?'**
  String statusReportBody(Object name);

  /// No description provided for @statusReportSent.
  ///
  /// In fr, this message translates to:
  /// **'Statut signalé.'**
  String get statusReportSent;

  /// No description provided for @changeNumberHint.
  ///
  /// In fr, this message translates to:
  /// **'Numéro'**
  String get changeNumberHint;

  /// No description provided for @changeNumberInfoLot1.
  ///
  /// In fr, this message translates to:
  /// **'Ton compte, tes discussions et ton badge Pokou certifié te suivent. Un code est envoyé au nouveau numéro.'**
  String get changeNumberInfoLot1;

  /// No description provided for @statusExcludedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun contact exclu} =1{1 contact exclu} other{{count} contacts exclus}}'**
  String statusExcludedCount(num count);

  /// No description provided for @statusAllowedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Personne pour le moment} =1{1 contact} other{{count} contacts}}'**
  String statusAllowedCount(num count);

  /// No description provided for @statusRule24h.
  ///
  /// In fr, this message translates to:
  /// **'Un statut disparaît après 24 h'**
  String get statusRule24h;

  /// No description provided for @statusRuleViewers.
  ///
  /// In fr, this message translates to:
  /// **'Toi seul vois qui a vu tes statuts'**
  String get statusRuleViewers;

  /// No description provided for @statusRuleViewersSub.
  ///
  /// In fr, this message translates to:
  /// **'Personne d\'autre ne voit ce nombre'**
  String get statusRuleViewersSub;

  /// No description provided for @statusRuleReply.
  ///
  /// In fr, this message translates to:
  /// **'Une réponse arrive en privé'**
  String get statusRuleReply;

  /// No description provided for @statusRuleReplySub.
  ///
  /// In fr, this message translates to:
  /// **'Dans votre discussion à deux'**
  String get statusRuleReplySub;

  /// No description provided for @statusRuleReport.
  ///
  /// In fr, this message translates to:
  /// **'Tout statut peut être signalé'**
  String get statusRuleReport;

  /// No description provided for @statusProofNote.
  ///
  /// In fr, this message translates to:
  /// **'Les statuts ne sont pas des messages d\'une discussion : le mode preuve ne les concerne pas.'**
  String get statusProofNote;

  /// No description provided for @koryMqVerified.
  ///
  /// In fr, this message translates to:
  /// **'vérifié'**
  String get koryMqVerified;

  /// No description provided for @koryMqCollectorLine.
  ///
  /// In fr, this message translates to:
  /// **'Collecteur : {name} · {wallet} · vérifié par code'**
  String koryMqCollectorLine(String name, String wallet);

  /// No description provided for @koryMqBeneficiaryLine.
  ///
  /// In fr, this message translates to:
  /// **'Bénéficiaire : {name}'**
  String koryMqBeneficiaryLine(String name);

  /// No description provided for @koryMqOpenOperatorApp.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir l’application {operator}'**
  String koryMqOpenOperatorApp(String operator);

  /// No description provided for @koryMqDialUssd.
  ///
  /// In fr, this message translates to:
  /// **'Composer le code USSD'**
  String get koryMqDialUssd;

  /// No description provided for @koryMqPrefilled.
  ///
  /// In fr, this message translates to:
  /// **'prérempli'**
  String get koryMqPrefilled;

  /// No description provided for @koryMqCheckWalletOf.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie dans ton application {operator} ou dans le SMS de l’opérateur. Chaque réponse est horodatée dans le journal.'**
  String koryMqCheckWalletOf(String operator);

  /// No description provided for @koryMqRoundSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{title} · tour {current} sur {total}'**
  String koryMqRoundSubtitle(String title, String current, String total);

  /// No description provided for @koryMqAmountConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'{amount} confirmés'**
  String koryMqAmountConfirmed(String amount);

  /// No description provided for @koryMqOnExpected.
  ///
  /// In fr, this message translates to:
  /// **'sur {amount} attendus'**
  String koryMqOnExpected(String amount);

  /// No description provided for @koryMqTimesStake.
  ///
  /// In fr, this message translates to:
  /// **'{count} × {amount}'**
  String koryMqTimesStake(String count, String amount);

  /// No description provided for @koryMqLeveeCounts.
  ///
  /// In fr, this message translates to:
  /// **'{confirmed} confirmées · {toConfirm} à confirmer · {late} en retard'**
  String koryMqLeveeCounts(String confirmed, String toConfirm, String late);

  /// No description provided for @koryMqReminded.
  ///
  /// In fr, this message translates to:
  /// **'relance {when}'**
  String koryMqReminded(String when);

  /// No description provided for @koryMqThisMorning.
  ///
  /// In fr, this message translates to:
  /// **'ce matin'**
  String get koryMqThisMorning;

  /// No description provided for @koryMqTodayAt.
  ///
  /// In fr, this message translates to:
  /// **'aujourd’hui à {time}'**
  String koryMqTodayAt(String time);

  /// No description provided for @koryMqYesterday.
  ///
  /// In fr, this message translates to:
  /// **'hier'**
  String get koryMqYesterday;

  /// No description provided for @koryMqOnDay.
  ///
  /// In fr, this message translates to:
  /// **'le {day}'**
  String koryMqOnDay(String day);

  /// No description provided for @koryMqLeveeDay.
  ///
  /// In fr, this message translates to:
  /// **'Jour de la levée'**
  String get koryMqLeveeDay;

  /// No description provided for @koryMqDueDay.
  ///
  /// In fr, this message translates to:
  /// **'Jour de l’échéance'**
  String get koryMqDueDay;

  /// No description provided for @koryMqDue.
  ///
  /// In fr, this message translates to:
  /// **'Échéance'**
  String get koryMqDue;

  /// No description provided for @koryMqEveryWeekday.
  ///
  /// In fr, this message translates to:
  /// **'chaque {weekday}'**
  String koryMqEveryWeekday(String weekday);

  /// No description provided for @koryMqDayOfMonth.
  ///
  /// In fr, this message translates to:
  /// **'le {day} du mois'**
  String koryMqDayOfMonth(String day);

  /// No description provided for @koryMqBeneficiary.
  ///
  /// In fr, this message translates to:
  /// **'Bénéficiaire'**
  String get koryMqBeneficiary;

  /// No description provided for @koryMqGoalOptional.
  ///
  /// In fr, this message translates to:
  /// **'Objectif (facultatif)'**
  String get koryMqGoalOptional;

  /// No description provided for @koryMqAmountPerMember.
  ///
  /// In fr, this message translates to:
  /// **'Montant par membre'**
  String get koryMqAmountPerMember;

  /// No description provided for @koryMqMembers.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get koryMqMembers;

  /// No description provided for @koryMqRounds.
  ///
  /// In fr, this message translates to:
  /// **'Tours'**
  String get koryMqRounds;

  /// No description provided for @koryMqPlusFeeNotice.
  ///
  /// In fr, this message translates to:
  /// **'Kory Plus · {ht} HT ({ttc} TTC) par membre, une fois, à l’ouverture. Les cotisations vont directement au bénéficiaire de chaque tour.'**
  String koryMqPlusFeeNotice(String ht, String ttc);

  /// No description provided for @koryMqFreeNoticeDue.
  ///
  /// In fr, this message translates to:
  /// **'Sans frais. Pokou ne touche pas l’argent : à chaque échéance, chacun verse depuis son compte Mobile Money au collecteur.'**
  String get koryMqFreeNoticeDue;

  /// No description provided for @koryMqRoundCounts.
  ///
  /// In fr, this message translates to:
  /// **'{confirmed} confirmées · {declared} déclarées · {late} en retard'**
  String koryMqRoundCounts(String confirmed, String declared, String late);

  /// No description provided for @koryMqStake.
  ///
  /// In fr, this message translates to:
  /// **'Cotisation'**
  String get koryMqStake;

  /// No description provided for @koryMqTtc.
  ///
  /// In fr, this message translates to:
  /// **'{amount} TTC'**
  String koryMqTtc(String amount);

  /// No description provided for @koryMqFeeHtOnce.
  ///
  /// In fr, this message translates to:
  /// **'{amount} HT, une fois, par mobile money ou carte'**
  String koryMqFeeHtOnce(String amount);

  /// No description provided for @koryMqPayForRemaining.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Payer pour le dernier · {amount} TTC} other{Payer pour les {count} restants · {amount} TTC}}'**
  String koryMqPayForRemaining(int count, String amount);

  /// No description provided for @koryMqPayTtcByCashPay.
  ///
  /// In fr, this message translates to:
  /// **'Payer {amount} TTC'**
  String koryMqPayTtcByCashPay(String amount);

  /// No description provided for @koryMqStartsWhenAllPaid.
  ///
  /// In fr, this message translates to:
  /// **'La tontine démarre quand tous ont payé leurs frais et accepté. Frais non remboursables une fois la tontine ouverte.'**
  String get koryMqStartsWhenAllPaid;

  /// No description provided for @koryMqAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get koryMqAdd;

  /// No description provided for @koryMqAddMember.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un membre'**
  String get koryMqAddMember;

  /// No description provided for @koryMqEveryoneIn.
  ///
  /// In fr, this message translates to:
  /// **'Tous les membres de la discussion sont déjà dans la tontine.'**
  String get koryMqEveryoneIn;

  /// No description provided for @koryMqOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Sur Pokou'**
  String get koryMqOnPokou;

  /// No description provided for @koryMqRemoveDeputy.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le rôle de suppléant'**
  String get koryMqRemoveDeputy;

  /// No description provided for @koryMqRemoveMember.
  ///
  /// In fr, this message translates to:
  /// **'Retirer de la tontine'**
  String get koryMqRemoveMember;

  /// No description provided for @koryMqAndOthers.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{et 1 autre} other{et {count} autres}}'**
  String koryMqAndOthers(int count);

  /// No description provided for @koryMqRemindersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rappels de cette cotisation'**
  String get koryMqRemindersTitle;

  /// No description provided for @koryMqRemindersSub.
  ///
  /// In fr, this message translates to:
  /// **'J−2, jour J et relance J+1'**
  String get koryMqRemindersSub;

  /// No description provided for @koryMqConfirmedOf.
  ///
  /// In fr, this message translates to:
  /// **'{done} confirmées sur {total}'**
  String koryMqConfirmedOf(String done, String total);

  /// No description provided for @koryMqUpToDate.
  ///
  /// In fr, this message translates to:
  /// **'À jour'**
  String get koryMqUpToDate;

  /// No description provided for @koryMqConfirmedDeclared.
  ///
  /// In fr, this message translates to:
  /// **'{confirmed} confirmées · {declared} déclarées'**
  String koryMqConfirmedDeclared(String confirmed, String declared);

  /// No description provided for @koryMqLateCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 en retard} other{{count} en retard}}'**
  String koryMqLateCount(int count);

  /// No description provided for @koryMqHaveContributed.
  ///
  /// In fr, this message translates to:
  /// **'{done} sur {total} ont cotisé'**
  String koryMqHaveContributed(String done, String total);

  /// No description provided for @koryMqPlusFeeNotRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Les frais Kory Plus ne sont pas remboursés.'**
  String get koryMqPlusFeeNotRefunded;

  /// No description provided for @koryMqSeeTontine.
  ///
  /// In fr, this message translates to:
  /// **'Voir la tontine'**
  String get koryMqSeeTontine;

  /// No description provided for @koryMqAllPaid.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Le membre a payé ses frais. La tontine est ouverte.} other{Les {count} membres ont payé leurs frais. La tontine est ouverte.}}'**
  String koryMqAllPaid(int count);

  /// No description provided for @koryMqAmounts.
  ///
  /// In fr, this message translates to:
  /// **'Montants'**
  String get koryMqAmounts;

  /// No description provided for @koryMqVerifiedByCode.
  ///
  /// In fr, this message translates to:
  /// **'vérifié par code'**
  String get koryMqVerifiedByCode;

  /// No description provided for @koryMqOnPlanned.
  ///
  /// In fr, this message translates to:
  /// **'sur {amount} prévus'**
  String koryMqOnPlanned(String amount);

  /// No description provided for @koryMqPeriodCounts.
  ///
  /// In fr, this message translates to:
  /// **'{up} à jour · {pending} à confirmer · {late} en retard'**
  String koryMqPeriodCounts(String up, String pending, String late);

  /// No description provided for @koryMqPreviousMonths.
  ///
  /// In fr, this message translates to:
  /// **'Mois précédents'**
  String get koryMqPreviousMonths;

  /// No description provided for @koryMqAmountMonthlyOn.
  ///
  /// In fr, this message translates to:
  /// **'{amount}, le {day} de chaque mois'**
  String koryMqAmountMonthlyOn(String amount, String day);

  /// No description provided for @koryMqOutsidersAfter.
  ///
  /// In fr, this message translates to:
  /// **'Hors du groupe : après création'**
  String get koryMqOutsidersAfter;

  /// No description provided for @koryMqAddOutside.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter hors du groupe'**
  String get koryMqAddOutside;

  /// No description provided for @koryMqConfirms.
  ///
  /// In fr, this message translates to:
  /// **'Confirme'**
  String get koryMqConfirms;

  /// No description provided for @koryMqAndOtherMembers.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{et 1 autre membre} other{et {count} autres membres}}'**
  String koryMqAndOtherMembers(int count);

  /// No description provided for @koryMqDueFrom.
  ///
  /// In fr, this message translates to:
  /// **'{day}, dès le {date}'**
  String koryMqDueFrom(String day, String date);

  /// No description provided for @koryMqRemindersNotice.
  ///
  /// In fr, this message translates to:
  /// **'Rappels à J−2 et le jour J, relance à J+1 si rien n’est déclaré ; chacun peut les couper pour lui.'**
  String get koryMqRemindersNotice;

  /// No description provided for @koryMqChangeCollectorSub.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau numéro vérifié par code ; tous prévenus'**
  String get koryMqChangeCollectorSub;

  /// No description provided for @offiEntryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Espace pharmacie'**
  String get offiEntryTitle;

  /// No description provided for @offiEntryToDo.
  ///
  /// In fr, this message translates to:
  /// **'{pharmacy} · {count} à traiter'**
  String offiEntryToDo(String pharmacy, int count);

  /// No description provided for @offiNotStaffTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune pharmacie sur ce compte'**
  String get offiNotStaffTitle;

  /// No description provided for @offiNotStaffBody.
  ///
  /// In fr, this message translates to:
  /// **'Ce numéro n’est rattaché à l’équipe d’aucune pharmacie Honam.'**
  String get offiNotStaffBody;

  /// No description provided for @offiTabOrders.
  ///
  /// In fr, this message translates to:
  /// **'Commandes'**
  String get offiTabOrders;

  /// No description provided for @offiTabHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get offiTabHistory;

  /// No description provided for @offiTabSubscription.
  ///
  /// In fr, this message translates to:
  /// **'Abonnement'**
  String get offiTabSubscription;

  /// No description provided for @offiTabAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get offiTabAccount;

  /// No description provided for @offiLeave.
  ///
  /// In fr, this message translates to:
  /// **'Quitter l’espace pharmacie'**
  String get offiLeave;

  /// No description provided for @offiOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouverte'**
  String get offiOpen;

  /// No description provided for @offiHidden.
  ///
  /// In fr, this message translates to:
  /// **'Non visible'**
  String get offiHidden;

  /// No description provided for @offiSuspended.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacie suspendue : {reason}'**
  String offiSuspended(String reason);

  /// No description provided for @offiWalletNotVerified.
  ///
  /// In fr, this message translates to:
  /// **'Les patients ne vous voient pas encore : votre compte Mobile Money doit être vérifié par l’équipe Pokou.'**
  String get offiWalletNotVerified;

  /// No description provided for @offiRenewToShow.
  ///
  /// In fr, this message translates to:
  /// **'Les patients ne vous voient plus : abonnement ou crédit à renouveler.'**
  String get offiRenewToShow;

  /// No description provided for @offiPatient.
  ///
  /// In fr, this message translates to:
  /// **'Patiente'**
  String get offiPatient;

  /// No description provided for @offiAgoNow.
  ///
  /// In fr, this message translates to:
  /// **'à l’instant'**
  String get offiAgoNow;

  /// No description provided for @offiAgoMinutes.
  ///
  /// In fr, this message translates to:
  /// **'il y a {minutes} min'**
  String offiAgoMinutes(int minutes);

  /// No description provided for @offiAgoHours.
  ///
  /// In fr, this message translates to:
  /// **'il y a {hours} h'**
  String offiAgoHours(int hours);

  /// No description provided for @offiStepReceived.
  ///
  /// In fr, this message translates to:
  /// **'Reçue'**
  String get offiStepReceived;

  /// No description provided for @offiStepQuote.
  ///
  /// In fr, this message translates to:
  /// **'Devis'**
  String get offiStepQuote;

  /// No description provided for @offiStepPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payée'**
  String get offiStepPaid;

  /// No description provided for @offiStepReady.
  ///
  /// In fr, this message translates to:
  /// **'Prête'**
  String get offiStepReady;

  /// No description provided for @offiStepDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrée'**
  String get offiStepDelivered;

  /// No description provided for @offiStepSemantics.
  ///
  /// In fr, this message translates to:
  /// **'Étape en cours : {step}'**
  String offiStepSemantics(String step);

  /// No description provided for @offiTimelineQuoted.
  ///
  /// In fr, this message translates to:
  /// **'Devis envoyé'**
  String get offiTimelineQuoted;

  /// No description provided for @offiTimelineAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Devis accepté'**
  String get offiTimelineAccepted;

  /// No description provided for @offiOrdersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commandes'**
  String get offiOrdersTitle;

  /// No description provided for @offiSegToDo.
  ///
  /// In fr, this message translates to:
  /// **'À traiter · {count}'**
  String offiSegToDo(int count);

  /// No description provided for @offiSegOngoing.
  ///
  /// In fr, this message translates to:
  /// **'En cours · {count}'**
  String offiSegOngoing(int count);

  /// No description provided for @offiSegDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrées · {count}'**
  String offiSegDelivered(int count);

  /// No description provided for @offiEmptyToDo.
  ///
  /// In fr, this message translates to:
  /// **'Rien à traiter'**
  String get offiEmptyToDo;

  /// No description provided for @offiEmptyOngoing.
  ///
  /// In fr, this message translates to:
  /// **'Aucune commande en cours'**
  String get offiEmptyOngoing;

  /// No description provided for @offiEmptyDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Aucune commande livrée'**
  String get offiEmptyDelivered;

  /// No description provided for @offiEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Les nouvelles ordonnances arrivent ici dès qu’une patiente vous les envoie.'**
  String get offiEmptyBody;

  /// No description provided for @offiTagNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle ordonnance'**
  String get offiTagNew;

  /// No description provided for @offiTagQuoteSent.
  ///
  /// In fr, this message translates to:
  /// **'Devis envoyé'**
  String get offiTagQuoteSent;

  /// No description provided for @offiTagPaymentToConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Paiement à confirmer'**
  String get offiTagPaymentToConfirm;

  /// No description provided for @offiTagPaymentAwaited.
  ///
  /// In fr, this message translates to:
  /// **'Paiement attendu'**
  String get offiTagPaymentAwaited;

  /// No description provided for @offiTagMissingChoice.
  ///
  /// In fr, this message translates to:
  /// **'Choix de la patiente attendu'**
  String get offiTagMissingChoice;

  /// No description provided for @offiTagReadyToGo.
  ///
  /// In fr, this message translates to:
  /// **'Prête à partir'**
  String get offiTagReadyToGo;

  /// No description provided for @offiTagSearching.
  ///
  /// In fr, this message translates to:
  /// **'Recherche d’un coursier'**
  String get offiTagSearching;

  /// No description provided for @offiTagCourierComing.
  ///
  /// In fr, this message translates to:
  /// **'Coursier en route'**
  String get offiTagCourierComing;

  /// No description provided for @offiTagInDelivery.
  ///
  /// In fr, this message translates to:
  /// **'En livraison'**
  String get offiTagInDelivery;

  /// No description provided for @offiTagCourseToPay.
  ///
  /// In fr, this message translates to:
  /// **'Course à payer'**
  String get offiTagCourseToPay;

  /// No description provided for @offiTagDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrée'**
  String get offiTagDelivered;

  /// No description provided for @offiTagCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get offiTagCancelled;

  /// No description provided for @offiTagRejected.
  ///
  /// In fr, this message translates to:
  /// **'Refusée'**
  String get offiTagRejected;

  /// No description provided for @offiTagExpired.
  ///
  /// In fr, this message translates to:
  /// **'Expirée'**
  String get offiTagExpired;

  /// No description provided for @offiTagRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Remboursée'**
  String get offiTagRefunded;

  /// No description provided for @offiAwaitedOnWallet.
  ///
  /// In fr, this message translates to:
  /// **'{amount} attendus sur votre compte Mobile Money'**
  String offiAwaitedOnWallet(String amount);

  /// No description provided for @offiPaidAt.
  ///
  /// In fr, this message translates to:
  /// **'Payée {amount} à {time}'**
  String offiPaidAt(String amount, String time);

  /// No description provided for @offiNoCourierYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun coursier pour l’instant'**
  String get offiNoCourierYet;

  /// No description provided for @offiDeliveredBy.
  ///
  /// In fr, this message translates to:
  /// **'Livrée à {time} · {courier}'**
  String offiDeliveredBy(String time, String courier);

  /// No description provided for @offiMakeQuote.
  ///
  /// In fr, this message translates to:
  /// **'Établir le devis'**
  String get offiMakeQuote;

  /// No description provided for @offiCheckPayment.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier le paiement'**
  String get offiCheckPayment;

  /// No description provided for @offiAskCourier.
  ///
  /// In fr, this message translates to:
  /// **'Demander un coursier'**
  String get offiAskCourier;

  /// No description provided for @offiQuoteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Devis pour {patient}'**
  String offiQuoteTitle(String patient);

  /// No description provided for @offiReceivedAt.
  ///
  /// In fr, this message translates to:
  /// **'reçue à {time}'**
  String offiReceivedAt(String time);

  /// No description provided for @offiPrescriptionOf.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance de {patient}'**
  String offiPrescriptionOf(String patient);

  /// No description provided for @offiZoom.
  ///
  /// In fr, this message translates to:
  /// **'Agrandir'**
  String get offiZoom;

  /// No description provided for @offiOriginalToCollect.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance originale à récupérer'**
  String get offiOriginalToCollect;

  /// No description provided for @offiOriginalNotice.
  ///
  /// In fr, this message translates to:
  /// **'{patient} sera prévenue : « Prépare l’original de ton ordonnance pour le coursier. » Le coursier le rapporte à la pharmacie.'**
  String offiOriginalNotice(String patient);

  /// No description provided for @offiProducts.
  ///
  /// In fr, this message translates to:
  /// **'Produits'**
  String get offiProducts;

  /// No description provided for @offiAddProduct.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un produit'**
  String get offiAddProduct;

  /// No description provided for @offiAddProductTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un produit'**
  String get offiAddProductTitle;

  /// No description provided for @offiEditProduct.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le produit'**
  String get offiEditProduct;

  /// No description provided for @offiRemoveProduct.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le produit'**
  String get offiRemoveProduct;

  /// No description provided for @offiProductName.
  ///
  /// In fr, this message translates to:
  /// **'Produit'**
  String get offiProductName;

  /// No description provided for @offiProductNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. Amoxicilline 500 mg, 12 gélules'**
  String get offiProductNameHint;

  /// No description provided for @offiProductQuantity.
  ///
  /// In fr, this message translates to:
  /// **'Quantité'**
  String get offiProductQuantity;

  /// No description provided for @offiProductUnitPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix unitaire'**
  String get offiProductUnitPrice;

  /// No description provided for @offiAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Disponible'**
  String get offiAvailable;

  /// No description provided for @offiUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Indisponible'**
  String get offiUnavailable;

  /// No description provided for @offiAvailableHint.
  ///
  /// In fr, this message translates to:
  /// **'Un produit indisponible reste visible sur le devis, sans être compté.'**
  String get offiAvailableHint;

  /// No description provided for @offiQuantity.
  ///
  /// In fr, this message translates to:
  /// **'× {count}'**
  String offiQuantity(int count);

  /// No description provided for @offiSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get offiSave;

  /// No description provided for @offiMedicines.
  ///
  /// In fr, this message translates to:
  /// **'Médicaments'**
  String get offiMedicines;

  /// No description provided for @offiCourseAddedByHonam.
  ///
  /// In fr, this message translates to:
  /// **'Course, ajoutée par Honam'**
  String get offiCourseAddedByHonam;

  /// No description provided for @offiOriginalReturn.
  ///
  /// In fr, this message translates to:
  /// **'Retour de l’original'**
  String get offiOriginalReturn;

  /// No description provided for @offiTotalToPay.
  ///
  /// In fr, this message translates to:
  /// **'Total à payer'**
  String get offiTotalToPay;

  /// No description provided for @offiCourseNote.
  ///
  /// In fr, this message translates to:
  /// **'Le prix de la course est fixé par Honam selon le pays ; vous le reversez au coursier après la livraison.'**
  String get offiCourseNote;

  /// No description provided for @offiQuoteSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le devis à {patient}'**
  String offiQuoteSend(String patient);

  /// No description provided for @offiQuoteUpdate.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le devis'**
  String get offiQuoteUpdate;

  /// No description provided for @offiQuoteSent.
  ///
  /// In fr, this message translates to:
  /// **'Devis envoyé à {patient}'**
  String offiQuoteSent(String patient);

  /// No description provided for @offiQuoteNothingAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit disponible : refusez plutôt l’ordonnance.'**
  String get offiQuoteNothingAvailable;

  /// No description provided for @offiQuoteWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Devis envoyé : {patient} a jusqu’au {date} pour l’accepter.'**
  String offiQuoteWaiting(String patient, String date);

  /// No description provided for @offiRejectPrescription.
  ///
  /// In fr, this message translates to:
  /// **'Refuser l’ordonnance'**
  String get offiRejectPrescription;

  /// No description provided for @offiRejectTitle.
  ///
  /// In fr, this message translates to:
  /// **'Refuser l’ordonnance'**
  String get offiRejectTitle;

  /// No description provided for @offiPatientReceivedAt.
  ///
  /// In fr, this message translates to:
  /// **'{patient} · reçue à {time}'**
  String offiPatientReceivedAt(String patient, String time);

  /// No description provided for @offiReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif'**
  String get offiReason;

  /// No description provided for @offiReasonUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Produits indisponibles'**
  String get offiReasonUnavailable;

  /// No description provided for @offiReasonUnavailableHint.
  ///
  /// In fr, this message translates to:
  /// **'{patient} verra d’autres pharmacies proches'**
  String offiReasonUnavailableHint(String patient);

  /// No description provided for @offiReasonIllegible.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance illisible ou incomplète'**
  String get offiReasonIllegible;

  /// No description provided for @offiReasonIllegibleHint.
  ///
  /// In fr, this message translates to:
  /// **'Une nouvelle photo suffit souvent'**
  String get offiReasonIllegibleHint;

  /// No description provided for @offiReasonInPerson.
  ///
  /// In fr, this message translates to:
  /// **'Délivrance en personne obligatoire'**
  String get offiReasonInPerson;

  /// No description provided for @offiReasonInPersonHint.
  ///
  /// In fr, this message translates to:
  /// **'{patient} pourra la retirer à la pharmacie'**
  String offiReasonInPersonHint(String patient);

  /// No description provided for @offiReasonExpired.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance périmée ou douteuse'**
  String get offiReasonExpired;

  /// No description provided for @offiReasonExpiredHint.
  ///
  /// In fr, this message translates to:
  /// **'À présenter en personne à un pharmacien'**
  String get offiReasonExpiredHint;

  /// No description provided for @offiReasonOutOfZone.
  ///
  /// In fr, this message translates to:
  /// **'Hors de votre zone de livraison'**
  String get offiReasonOutOfZone;

  /// No description provided for @offiReasonOutOfZoneHint.
  ///
  /// In fr, this message translates to:
  /// **'{patient} verra des pharmacies plus proches'**
  String offiReasonOutOfZoneHint(String patient);

  /// No description provided for @offiReasonOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre motif'**
  String get offiReasonOther;

  /// No description provided for @offiReasonOtherHint.
  ///
  /// In fr, this message translates to:
  /// **'Expliquez-le dans le message'**
  String get offiReasonOtherHint;

  /// No description provided for @offiMessageFor.
  ///
  /// In fr, this message translates to:
  /// **'Message pour {patient}'**
  String offiMessageFor(String patient);

  /// No description provided for @offiRejectMsgUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, nous n’avons pas tous les produits de votre ordonnance aujourd’hui. Honam vous propose des pharmacies proches qui peuvent vous servir.'**
  String offiRejectMsgUnavailable(String patient);

  /// No description provided for @offiRejectMsgIllegible.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, votre ordonnance est illisible ou incomplète sur la photo. Pouvez-vous la renvoyer, bien à plat et nette ?'**
  String offiRejectMsgIllegible(String patient);

  /// No description provided for @offiRejectMsgInPerson.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, ce traitement doit être délivré en personne. Vous pouvez venir le retirer à la pharmacie.'**
  String offiRejectMsgInPerson(String patient);

  /// No description provided for @offiRejectMsgExpired.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, cette ordonnance est périmée ou nous ne pouvons pas la valider à distance. Présentez-la en personne à un pharmacien.'**
  String offiRejectMsgExpired(String patient);

  /// No description provided for @offiRejectMsgOutOfZone.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, votre adresse est hors de notre zone de livraison. Honam vous propose des pharmacies plus proches.'**
  String offiRejectMsgOutOfZone(String patient);

  /// No description provided for @offiRejectMsgOther.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, nous ne pouvons pas servir cette ordonnance : '**
  String offiRejectMsgOther(String patient);

  /// No description provided for @offiAskNewPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Plutôt demander une nouvelle photo'**
  String get offiAskNewPhoto;

  /// No description provided for @offiAskPhotoMessage.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, la photo de votre ordonnance n’est pas lisible. Pouvez-vous en envoyer une nouvelle, bien à plat et nette ?'**
  String offiAskPhotoMessage(String patient);

  /// No description provided for @offiMessageSentTo.
  ///
  /// In fr, this message translates to:
  /// **'Message envoyé à {patient}'**
  String offiMessageSentTo(String patient);

  /// No description provided for @offiRejectAndNotify.
  ///
  /// In fr, this message translates to:
  /// **'Refuser et prévenir {patient}'**
  String offiRejectAndNotify(String patient);

  /// No description provided for @offiRejectedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance refusée'**
  String get offiRejectedTitle;

  /// No description provided for @offiExpiredTitle.
  ///
  /// In fr, this message translates to:
  /// **'Devis expiré'**
  String get offiExpiredTitle;

  /// No description provided for @offiExpiredBody.
  ///
  /// In fr, this message translates to:
  /// **'Le devis n’a pas été accepté à temps : la commande est close, sans rien à rembourser.'**
  String get offiExpiredBody;

  /// No description provided for @offiPatientNotifiedAt.
  ///
  /// In fr, this message translates to:
  /// **'{patient} · prévenue à {time}'**
  String offiPatientNotifiedAt(String patient, String time);

  /// No description provided for @offiRejectedNothingPaid.
  ///
  /// In fr, this message translates to:
  /// **'{patient} n’a rien payé : il n’y a rien à rembourser.'**
  String offiRejectedNothingPaid(String patient);

  /// No description provided for @offiMessageSentToTitle.
  ///
  /// In fr, this message translates to:
  /// **'Message envoyé à {patient}'**
  String offiMessageSentToTitle(String patient);

  /// No description provided for @offiWhatNext.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui se passe ensuite'**
  String get offiWhatNext;

  /// No description provided for @offiNext1.
  ///
  /// In fr, this message translates to:
  /// **'{patient} reçoit votre message et le motif.'**
  String offiNext1(String patient);

  /// No description provided for @offiNext2.
  ///
  /// In fr, this message translates to:
  /// **'Honam lui propose les pharmacies ouvertes les plus proches : elle y renvoie son ordonnance d’un geste.'**
  String get offiNext2;

  /// No description provided for @offiNext3.
  ///
  /// In fr, this message translates to:
  /// **'La commande passe dans votre historique, avec son motif.'**
  String get offiNext3;

  /// No description provided for @offiPaymentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paiement de {patient}'**
  String offiPaymentTitle(String patient);

  /// No description provided for @offiPaymentPendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paiement en attente'**
  String get offiPaymentPendingTitle;

  /// No description provided for @offiQuoteSentAt.
  ///
  /// In fr, this message translates to:
  /// **'Devis envoyé à {time}'**
  String offiQuoteSentAt(String time);

  /// No description provided for @offiPatientRemindedAt.
  ///
  /// In fr, this message translates to:
  /// **'{patient} · relancée à {time}'**
  String offiPatientRemindedAt(String patient, String time);

  /// No description provided for @offiAmountAwaited.
  ///
  /// In fr, this message translates to:
  /// **'Montant attendu'**
  String get offiAmountAwaited;

  /// No description provided for @offiOnYourWallet.
  ///
  /// In fr, this message translates to:
  /// **'Sur votre compte Mobile Money · {wallet}'**
  String offiOnYourWallet(String wallet);

  /// No description provided for @offiPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get offiPending;

  /// No description provided for @offiPatientDeclaredPaid.
  ///
  /// In fr, this message translates to:
  /// **'{patient} a signalé son paiement à {time}'**
  String offiPatientDeclaredPaid(String patient, String time);

  /// No description provided for @offiCheckBeforeValidating.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez la réception dans votre application Mobile Money ou dans le SMS de l’opérateur avant de valider. L’argent ne passe pas par Pokou.'**
  String get offiCheckBeforeValidating;

  /// No description provided for @offiFollowUp.
  ///
  /// In fr, this message translates to:
  /// **'Suivi'**
  String get offiFollowUp;

  /// No description provided for @offiOrder.
  ///
  /// In fr, this message translates to:
  /// **'Commande'**
  String get offiOrder;

  /// No description provided for @offiCourse.
  ///
  /// In fr, this message translates to:
  /// **'Course'**
  String get offiCourse;

  /// No description provided for @offiOtherNumberNote.
  ///
  /// In fr, this message translates to:
  /// **'Si {patient} a payé sur un autre numéro, seul son opérateur peut récupérer l’argent : il ne passe jamais par Pokou.'**
  String offiOtherNumberNote(String patient);

  /// No description provided for @offiPaymentReceived.
  ///
  /// In fr, this message translates to:
  /// **'Paiement reçu, je prépare'**
  String get offiPaymentReceived;

  /// No description provided for @offiPaymentFinallyReceived.
  ///
  /// In fr, this message translates to:
  /// **'Paiement reçu finalement'**
  String get offiPaymentFinallyReceived;

  /// No description provided for @offiNotYetReceived.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore reçu'**
  String get offiNotYetReceived;

  /// No description provided for @offiConfirmPaymentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paiement reçu ?'**
  String get offiConfirmPaymentTitle;

  /// No description provided for @offiConfirmPaymentBody.
  ///
  /// In fr, this message translates to:
  /// **'Confirmez-vous avoir reçu {amount} sur votre compte Mobile Money ? La commande passe en préparation et 100 FCFA sont décomptés de votre crédit.'**
  String offiConfirmPaymentBody(String amount);

  /// No description provided for @offiConfirmPaymentYes.
  ///
  /// In fr, this message translates to:
  /// **'Oui, reçu'**
  String get offiConfirmPaymentYes;

  /// No description provided for @offiCancelOrder.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la commande'**
  String get offiCancelOrder;

  /// No description provided for @offiCancelOrderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la commande ?'**
  String get offiCancelOrderTitle;

  /// No description provided for @offiCancelOrderYes.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la commande'**
  String get offiCancelOrderYes;

  /// No description provided for @offiCancelUnpaidBody.
  ///
  /// In fr, this message translates to:
  /// **'Rien n’a été reçu : la commande est close sans remboursement, et la patiente est prévenue.'**
  String get offiCancelUnpaidBody;

  /// No description provided for @offiCancelUnpaidReason.
  ///
  /// In fr, this message translates to:
  /// **'Paiement non reçu par la pharmacie'**
  String get offiCancelUnpaidReason;

  /// No description provided for @offiPaymentMissingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paiement non reçu'**
  String get offiPaymentMissingTitle;

  /// No description provided for @offiPatientAwaits.
  ///
  /// In fr, this message translates to:
  /// **'{patient} · {amount} attendus'**
  String offiPatientAwaits(String patient, String amount);

  /// No description provided for @offiWhatPatientSaid.
  ///
  /// In fr, this message translates to:
  /// **'Ce qu’a signalé {patient}'**
  String offiWhatPatientSaid(String patient);

  /// No description provided for @offiTime.
  ///
  /// In fr, this message translates to:
  /// **'Heure'**
  String get offiTime;

  /// No description provided for @offiAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant'**
  String get offiAmount;

  /// No description provided for @offiWhatYouSee.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous constatez'**
  String get offiWhatYouSee;

  /// No description provided for @offiNothingReceived.
  ///
  /// In fr, this message translates to:
  /// **'Rien reçu'**
  String get offiNothingReceived;

  /// No description provided for @offiNothingReceivedHint.
  ///
  /// In fr, this message translates to:
  /// **'{patient} doit vérifier le numéro et le montant'**
  String offiNothingReceivedHint(String patient);

  /// No description provided for @offiDifferentAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant différent reçu'**
  String get offiDifferentAmount;

  /// No description provided for @offiDifferentAmountHint.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez-le : {patient} devra payer le reste'**
  String offiDifferentAmountHint(String patient);

  /// No description provided for @offiAmountReceived.
  ///
  /// In fr, this message translates to:
  /// **'Montant reçu'**
  String get offiAmountReceived;

  /// No description provided for @offiDontPrepareYet.
  ///
  /// In fr, this message translates to:
  /// **'Ne préparez rien tant que l’argent n’apparaît pas sur votre compte. Une capture d’écran ou un SMS transféré ne prouvent pas un paiement.'**
  String get offiDontPrepareYet;

  /// No description provided for @offiNotifyPatient.
  ///
  /// In fr, this message translates to:
  /// **'Prévenir {patient}'**
  String offiNotifyPatient(String patient);

  /// No description provided for @offiWaitMore.
  ///
  /// In fr, this message translates to:
  /// **'Attendre encore'**
  String get offiWaitMore;

  /// No description provided for @offiNotReceivedMessage.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, la pharmacie n’a pas reçu vos {amount} sur {wallet}. Vérifiez le numéro et le montant, puis renvoyez la référence du paiement.'**
  String offiNotReceivedMessage(String patient, String amount, String wallet);

  /// No description provided for @offiDifferentAmountMessage.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, la pharmacie a reçu {received} au lieu de {expected}. Il reste {rest} à payer pour que nous préparions votre commande.'**
  String offiDifferentAmountMessage(
    String patient,
    String received,
    String expected,
    String rest,
  );

  /// No description provided for @offiPreparationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Préparation de {patient}'**
  String offiPreparationTitle(String patient);

  /// No description provided for @offiProductsToPrepare.
  ///
  /// In fr, this message translates to:
  /// **'Produits à préparer'**
  String get offiProductsToPrepare;

  /// No description provided for @offiMissing.
  ///
  /// In fr, this message translates to:
  /// **'Manquant'**
  String get offiMissing;

  /// No description provided for @offiMissingProduct.
  ///
  /// In fr, this message translates to:
  /// **'Produit manquant'**
  String get offiMissingProduct;

  /// No description provided for @offiMissingReason.
  ///
  /// In fr, this message translates to:
  /// **'Manquant : {names}'**
  String offiMissingReason(String names);

  /// No description provided for @offiHonamProposes.
  ///
  /// In fr, this message translates to:
  /// **'Honam propose à {patient}'**
  String offiHonamProposes(String patient);

  /// No description provided for @offiReceiveRest.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir le reste'**
  String get offiReceiveRest;

  /// No description provided for @offiReceiveRestHint.
  ///
  /// In fr, this message translates to:
  /// **'Les autres produits sont livrés'**
  String get offiReceiveRestHint;

  /// No description provided for @offiCancelAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout annuler'**
  String get offiCancelAll;

  /// No description provided for @offiCancelAllHint.
  ///
  /// In fr, this message translates to:
  /// **'Et commander ailleurs'**
  String get offiCancelAllHint;

  /// No description provided for @offiRefunded.
  ///
  /// In fr, this message translates to:
  /// **'remboursés'**
  String get offiRefunded;

  /// No description provided for @offiWaitingChoice.
  ///
  /// In fr, this message translates to:
  /// **'En attente du choix de {patient}'**
  String offiWaitingChoice(String patient);

  /// No description provided for @offiWaitingChoiceShort.
  ///
  /// In fr, this message translates to:
  /// **'Choix attendu'**
  String get offiWaitingChoiceShort;

  /// No description provided for @offiPatientKeeps.
  ///
  /// In fr, this message translates to:
  /// **'Reçoit le reste'**
  String get offiPatientKeeps;

  /// No description provided for @offiRefundToDo.
  ///
  /// In fr, this message translates to:
  /// **'Rembourser {amount} à {patient}'**
  String offiRefundToDo(String amount, String patient);

  /// No description provided for @offiRefundConfirmedShort.
  ///
  /// In fr, this message translates to:
  /// **'Remboursement de {amount} confirmé'**
  String offiRefundConfirmedShort(String amount);

  /// No description provided for @offiNoCourierYetNote.
  ///
  /// In fr, this message translates to:
  /// **'Aucun coursier n’a encore été appelé : il ne l’est qu’une fois la commande prête. Un manque se signale maintenant, pas après.'**
  String get offiNoCourierYetNote;

  /// No description provided for @offiCancelWholeOrder.
  ///
  /// In fr, this message translates to:
  /// **'Annuler toute la commande'**
  String get offiCancelWholeOrder;

  /// No description provided for @offiCancelPaidBody.
  ///
  /// In fr, this message translates to:
  /// **'{patient} sera remboursée de {amount} en totalité, sous 2 h, uniquement sur le numéro qui a payé.'**
  String offiCancelPaidBody(String patient, String amount);

  /// No description provided for @offiCancelPaidReason.
  ///
  /// In fr, this message translates to:
  /// **'Commande annulée par la pharmacie ; remboursement complet'**
  String get offiCancelPaidReason;

  /// No description provided for @offiRefundTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rembourser {patient}'**
  String offiRefundTitle(String patient);

  /// No description provided for @offiCancelledAt.
  ///
  /// In fr, this message translates to:
  /// **'Commande annulée à {time}'**
  String offiCancelledAt(String time);

  /// No description provided for @offiRequestedAt.
  ///
  /// In fr, this message translates to:
  /// **'Demandé à {time}'**
  String offiRequestedAt(String time);

  /// No description provided for @offiPatientKeepsRest.
  ///
  /// In fr, this message translates to:
  /// **'{patient} reçoit le reste'**
  String offiPatientKeepsRest(String patient);

  /// No description provided for @offiPatientCancelsAll.
  ///
  /// In fr, this message translates to:
  /// **'{patient} préfère tout annuler'**
  String offiPatientCancelsAll(String patient);

  /// No description provided for @offiToRefund.
  ///
  /// In fr, this message translates to:
  /// **'À rembourser'**
  String get offiToRefund;

  /// No description provided for @offiOnTheirNumber.
  ///
  /// In fr, this message translates to:
  /// **'Sur son numéro · {phone}'**
  String offiOnTheirNumber(String phone);

  /// No description provided for @offiTheNumberThatPaid.
  ///
  /// In fr, this message translates to:
  /// **'Le numéro qui vous a payé'**
  String get offiTheNumberThatPaid;

  /// No description provided for @offiCopyNumber.
  ///
  /// In fr, this message translates to:
  /// **'Copier le numéro'**
  String get offiCopyNumber;

  /// No description provided for @offiRefundOnlyThisNumber.
  ///
  /// In fr, this message translates to:
  /// **'Remboursez uniquement ce numéro, même si quelqu’un vous en donne un autre.'**
  String get offiRefundOnlyThisNumber;

  /// No description provided for @offiTransferReference.
  ///
  /// In fr, this message translates to:
  /// **'Référence du transfert'**
  String get offiTransferReference;

  /// No description provided for @offiTransferReferenceHint.
  ///
  /// In fr, this message translates to:
  /// **'Elle figure dans le SMS de confirmation'**
  String get offiTransferReferenceHint;

  /// No description provided for @offiRefundBefore.
  ///
  /// In fr, this message translates to:
  /// **'À faire avant {time}. {patient} doit recevoir {amount} : si des frais s’appliquent, ils sont pour vous.'**
  String offiRefundBefore(String time, String patient, String amount);

  /// No description provided for @offiIRefunded.
  ///
  /// In fr, this message translates to:
  /// **'J’ai remboursé {patient}'**
  String offiIRefunded(String patient);

  /// No description provided for @offiWaitingPatientConfirm.
  ///
  /// In fr, this message translates to:
  /// **'En attente de la confirmation de {patient}'**
  String offiWaitingPatientConfirm(String patient);

  /// No description provided for @offiCancelledTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commande annulée'**
  String get offiCancelledTitle;

  /// No description provided for @offiPatientCancelledAt.
  ///
  /// In fr, this message translates to:
  /// **'{patient} · annulée à {time}'**
  String offiPatientCancelledAt(String patient, String time);

  /// No description provided for @offiRefundConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Remboursement confirmé'**
  String get offiRefundConfirmed;

  /// No description provided for @offiRefundSentTo.
  ///
  /// In fr, this message translates to:
  /// **'{amount} envoyés à {patient}'**
  String offiRefundSentTo(String amount, String patient);

  /// No description provided for @offiRefundSentToAt.
  ///
  /// In fr, this message translates to:
  /// **'{amount} envoyés à {patient} à {time}'**
  String offiRefundSentToAt(String amount, String patient, String time);

  /// No description provided for @offiReference.
  ///
  /// In fr, this message translates to:
  /// **'Réf. {reference}'**
  String offiReference(String reference);

  /// No description provided for @offiPatientConfirmedAt.
  ///
  /// In fr, this message translates to:
  /// **'{patient} a confirmé la réception à {time}'**
  String offiPatientConfirmedAt(String patient, String time);

  /// No description provided for @offiCancelledNothingPaid.
  ///
  /// In fr, this message translates to:
  /// **'Commande annulée avant paiement : rien à rembourser.'**
  String get offiCancelledNothingPaid;

  /// No description provided for @offiCollectedFrom.
  ///
  /// In fr, this message translates to:
  /// **'Encaissé auprès de {patient}'**
  String offiCollectedFrom(String patient);

  /// No description provided for @offiRefundedTo.
  ///
  /// In fr, this message translates to:
  /// **'Remboursé à {patient}'**
  String offiRefundedTo(String patient);

  /// No description provided for @offiCourseNoCourier.
  ///
  /// In fr, this message translates to:
  /// **'Course, aucun coursier appelé'**
  String get offiCourseNoCourier;

  /// No description provided for @offiLeftForPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Reste pour la pharmacie'**
  String get offiLeftForPharmacy;

  /// No description provided for @offiWhatHonamKeeps.
  ///
  /// In fr, this message translates to:
  /// **'Ce que retient Honam'**
  String get offiWhatHonamKeeps;

  /// No description provided for @offiKeptInHistory.
  ///
  /// In fr, this message translates to:
  /// **'La commande reste dans votre historique avec son motif : {reason}'**
  String offiKeptInHistory(String reason);

  /// No description provided for @offiAskCourierTitle.
  ///
  /// In fr, this message translates to:
  /// **'Demander un coursier'**
  String get offiAskCourierTitle;

  /// No description provided for @offiOrderOf.
  ///
  /// In fr, this message translates to:
  /// **'Commande de {patient} · {address}'**
  String offiOrderOf(String patient, String address);

  /// No description provided for @offiSearching.
  ///
  /// In fr, this message translates to:
  /// **'Recherche en cours…'**
  String get offiSearching;

  /// No description provided for @offiSince.
  ///
  /// In fr, this message translates to:
  /// **'Depuis {minutes} min {seconds}'**
  String offiSince(int minutes, int seconds);

  /// No description provided for @offiProposedAttached.
  ///
  /// In fr, this message translates to:
  /// **'Proposée à vos coursiers rattachés'**
  String get offiProposedAttached;

  /// No description provided for @offiProposedAttachedHint.
  ///
  /// In fr, this message translates to:
  /// **'Ils la voient {minutes} min avant les autres'**
  String offiProposedAttachedHint(int minutes);

  /// No description provided for @offiProposedZone.
  ///
  /// In fr, this message translates to:
  /// **'Proposée aux coursiers de la zone'**
  String get offiProposedZone;

  /// No description provided for @offiCourierAccepts.
  ///
  /// In fr, this message translates to:
  /// **'Un coursier accepte'**
  String get offiCourierAccepts;

  /// No description provided for @offiCourierAcceptsHint.
  ///
  /// In fr, this message translates to:
  /// **'Vous voyez son nom, et l’écran passe à la livraison'**
  String get offiCourierAcceptsHint;

  /// No description provided for @offiCoursePaidToCourier.
  ///
  /// In fr, this message translates to:
  /// **'Course payée au coursier'**
  String get offiCoursePaidToCourier;

  /// No description provided for @offiBy.
  ///
  /// In fr, this message translates to:
  /// **'Par'**
  String get offiBy;

  /// No description provided for @offiByYourWallet.
  ///
  /// In fr, this message translates to:
  /// **'Votre pharmacie, sur son compte Mobile Money'**
  String get offiByYourWallet;

  /// No description provided for @offiSealedNote.
  ///
  /// In fr, this message translates to:
  /// **'Le colis reste fermé, au nom de {patient}. Le coursier ne voit ni l’ordonnance ni les produits.'**
  String offiSealedNote(String patient);

  /// No description provided for @offiNoCourierTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun coursier disponible'**
  String get offiNoCourierTitle;

  /// No description provided for @offiNoCourierBody.
  ///
  /// In fr, this message translates to:
  /// **'Aucun coursier n’a accepté la course depuis {minutes} minutes.'**
  String offiNoCourierBody(int minutes);

  /// No description provided for @offiRetrySearch.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser la recherche'**
  String get offiRetrySearch;

  /// No description provided for @offiProposePickupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Proposer le retrait à la pharmacie'**
  String get offiProposePickupTitle;

  /// No description provided for @offiProposePickupBody.
  ///
  /// In fr, this message translates to:
  /// **'{patient} est prévenue. Si elle accepte de venir, vous lui remboursez la course de {amount}.'**
  String offiProposePickupBody(String patient, String amount);

  /// No description provided for @offiProposePickup.
  ///
  /// In fr, this message translates to:
  /// **'Proposer le retrait'**
  String get offiProposePickup;

  /// No description provided for @offiPickupMessage.
  ///
  /// In fr, this message translates to:
  /// **'Bonjour {patient}, aucun coursier n’est disponible pour le moment. Vous pouvez retirer votre commande à la pharmacie : nous vous rembourserons alors la course de {amount}.'**
  String offiPickupMessage(String patient, String amount);

  /// No description provided for @offiInviteCouriers.
  ///
  /// In fr, this message translates to:
  /// **'Inviter vos livreurs habituels'**
  String get offiInviteCouriers;

  /// No description provided for @offiBackToOrders.
  ///
  /// In fr, this message translates to:
  /// **'Retour aux commandes'**
  String get offiBackToOrders;

  /// No description provided for @offiDeliveryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Livraison de {patient}'**
  String offiDeliveryTitle(String patient);

  /// No description provided for @offiVerifiedCourier.
  ///
  /// In fr, this message translates to:
  /// **'Coursier vérifié'**
  String get offiVerifiedCourier;

  /// No description provided for @offiAcceptedAt.
  ///
  /// In fr, this message translates to:
  /// **'A accepté la course à {time}.'**
  String offiAcceptedAt(String time);

  /// No description provided for @offiWrite.
  ///
  /// In fr, this message translates to:
  /// **'Écrire'**
  String get offiWrite;

  /// No description provided for @offiHandover.
  ///
  /// In fr, this message translates to:
  /// **'Remise du colis'**
  String get offiHandover;

  /// No description provided for @offiCheckSealed.
  ///
  /// In fr, this message translates to:
  /// **'Sachet fermé, au nom de {patient}.'**
  String offiCheckSealed(String patient);

  /// No description provided for @offiCheckDosage.
  ///
  /// In fr, this message translates to:
  /// **'Posologie notée sur chaque boîte'**
  String get offiCheckDosage;

  /// No description provided for @offiCheckPhoto.
  ///
  /// In fr, this message translates to:
  /// **'La personne au comptoir est celle de la photo'**
  String get offiCheckPhoto;

  /// No description provided for @offiAfterDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Après la livraison'**
  String get offiAfterDelivery;

  /// No description provided for @offiAfterDeliveryBody.
  ///
  /// In fr, this message translates to:
  /// **'{patient} donne son code à {courier}, qui le saisit dans Honam : la commande se clôt.'**
  String offiAfterDeliveryBody(String patient, String courier);

  /// No description provided for @offiCourseToPay.
  ///
  /// In fr, this message translates to:
  /// **'Course à payer à {courier}'**
  String offiCourseToPay(String courier);

  /// No description provided for @offiHandedTo.
  ///
  /// In fr, this message translates to:
  /// **'Colis remis à {courier}'**
  String offiHandedTo(String courier);

  /// No description provided for @offiFollowDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Suivre la livraison'**
  String get offiFollowDelivery;

  /// No description provided for @offiReportDefault.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un défaut du coursier'**
  String get offiReportDefault;

  /// No description provided for @offiHandedAt.
  ///
  /// In fr, this message translates to:
  /// **'Colis remis à {courier} à {time}'**
  String offiHandedAt(String courier, String time);

  /// No description provided for @offiTrackingNote.
  ///
  /// In fr, this message translates to:
  /// **'Position mise à jour toutes les 15 secondes, visible jusqu’à la saisie du code. Elle n’est pas conservée après la livraison.'**
  String get offiTrackingNote;

  /// No description provided for @offiDeliveredTo.
  ///
  /// In fr, this message translates to:
  /// **'Livrée à {patient}'**
  String offiDeliveredTo(String patient);

  /// No description provided for @offiCodeEnteredBy.
  ///
  /// In fr, this message translates to:
  /// **'Code saisi par {courier} à {time}'**
  String offiCodeEnteredBy(String courier, String time);

  /// No description provided for @offiToSettle.
  ///
  /// In fr, this message translates to:
  /// **'À régler'**
  String get offiToSettle;

  /// No description provided for @offiPayCourierOn.
  ///
  /// In fr, this message translates to:
  /// **'Payez {courier} sur son compte Mobile Money :'**
  String offiPayCourierOn(String courier);

  /// No description provided for @offiNoFeeOnPayment.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne prélève rien sur ce paiement.'**
  String get offiNoFeeOnPayment;

  /// No description provided for @offiPaidToCourier.
  ///
  /// In fr, this message translates to:
  /// **'Course reversée à {courier}'**
  String offiPaidToCourier(String courier);

  /// No description provided for @offiIPaid.
  ///
  /// In fr, this message translates to:
  /// **'J’ai payé {courier}'**
  String offiIPaid(String courier);

  /// No description provided for @offiWaitingCourierConfirm.
  ///
  /// In fr, this message translates to:
  /// **'En attente de la confirmation de {courier}'**
  String offiWaitingCourierConfirm(String courier);

  /// No description provided for @offiOriginal.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance originale'**
  String get offiOriginal;

  /// No description provided for @offiOriginalBack.
  ///
  /// In fr, this message translates to:
  /// **'Reçue'**
  String get offiOriginalBack;

  /// No description provided for @offiOriginalCollected.
  ///
  /// In fr, this message translates to:
  /// **'Récupérée par {courier} à {time}, à rapporter à son prochain passage.'**
  String offiOriginalCollected(String courier, String time);

  /// No description provided for @offiOriginalWithCourier.
  ///
  /// In fr, this message translates to:
  /// **'Chez {courier}, à rapporter à son prochain passage.'**
  String offiOriginalWithCourier(String courier);

  /// No description provided for @offiOriginalReturnedAt.
  ///
  /// In fr, this message translates to:
  /// **'Rapportée à la pharmacie le {date}.'**
  String offiOriginalReturnedAt(String date);

  /// No description provided for @offiOriginalReceived.
  ///
  /// In fr, this message translates to:
  /// **'Original reçu'**
  String get offiOriginalReceived;

  /// No description provided for @offiClosedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Commande close'**
  String get offiClosedTitle;

  /// No description provided for @offiPatientDeliveredAt.
  ///
  /// In fr, this message translates to:
  /// **'{patient} · livrée à {time}'**
  String offiPatientDeliveredAt(String patient, String time);

  /// No description provided for @offiCourseSettled.
  ///
  /// In fr, this message translates to:
  /// **'Course réglée'**
  String get offiCourseSettled;

  /// No description provided for @offiCourseSettledBody.
  ///
  /// In fr, this message translates to:
  /// **'{amount} payés à {courier} ; {courier} a confirmé la réception à {time}.'**
  String offiCourseSettledBody(String amount, String courier, String time);

  /// No description provided for @offiReportDeliveryDefault.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un défaut de livraison'**
  String get offiReportDeliveryDefault;

  /// No description provided for @offiCouriersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos coursiers'**
  String get offiCouriersTitle;

  /// No description provided for @offiInviteYourCouriers.
  ///
  /// In fr, this message translates to:
  /// **'Invitez vos livreurs habituels'**
  String get offiInviteYourCouriers;

  /// No description provided for @offiInviteYourCouriersBody.
  ///
  /// In fr, this message translates to:
  /// **'Vos courses leur sont proposées en premier, pendant {minutes} min, avant les autres coursiers de la zone. Ils restent libres d’accepter d’autres pharmacies. Ils doivent être coursiers Pokou validés.'**
  String offiInviteYourCouriersBody(int minutes);

  /// No description provided for @offiNoAttachedCourier.
  ///
  /// In fr, this message translates to:
  /// **'Aucun coursier rattaché pour l’instant.'**
  String get offiNoAttachedCourier;

  /// No description provided for @offiDefaults.
  ///
  /// In fr, this message translates to:
  /// **'{count} défaut(s)'**
  String offiDefaults(int count);

  /// No description provided for @offiUnpaidCourses.
  ///
  /// In fr, this message translates to:
  /// **'{count} course(s) à payer'**
  String offiUnpaidCourses(int count);

  /// No description provided for @offiCoursesCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} courses'**
  String offiCoursesCount(int count);

  /// No description provided for @offiAttached.
  ///
  /// In fr, this message translates to:
  /// **'Rattaché'**
  String get offiAttached;

  /// No description provided for @offiCourierSuspended.
  ///
  /// In fr, this message translates to:
  /// **'Suspendu'**
  String get offiCourierSuspended;

  /// No description provided for @offiShareLink.
  ///
  /// In fr, this message translates to:
  /// **'Partager le lien'**
  String get offiShareLink;

  /// No description provided for @offiAttachByNumber.
  ///
  /// In fr, this message translates to:
  /// **'Rattacher'**
  String get offiAttachByNumber;

  /// No description provided for @offiAttachHint.
  ///
  /// In fr, this message translates to:
  /// **'Le numéro d’un coursier Pokou déjà validé.'**
  String get offiAttachHint;

  /// No description provided for @offiCourierNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro du coursier'**
  String get offiCourierNumber;

  /// No description provided for @offiAttach.
  ///
  /// In fr, this message translates to:
  /// **'Rattacher'**
  String get offiAttach;

  /// No description provided for @offiCourierAttached.
  ///
  /// In fr, this message translates to:
  /// **'Coursier rattaché'**
  String get offiCourierAttached;

  /// No description provided for @offiCouriersNote.
  ///
  /// In fr, this message translates to:
  /// **'Sans coursier rattaché disponible, la course part aux coursiers de la zone, comme d’habitude.'**
  String get offiCouriersNote;

  /// No description provided for @offiDetachHint.
  ///
  /// In fr, this message translates to:
  /// **'Appui long sur un coursier pour le retirer.'**
  String get offiDetachHint;

  /// No description provided for @offiDetachTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retirer {name} ?'**
  String offiDetachTitle(String name);

  /// No description provided for @offiDetachBody.
  ///
  /// In fr, this message translates to:
  /// **'Il ne verra plus vos courses en premier.'**
  String get offiDetachBody;

  /// No description provided for @offiDetach.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get offiDetach;

  /// No description provided for @offiCourierInviteText.
  ///
  /// In fr, this message translates to:
  /// **'Livre pour {pharmacy} avec Honam : installe Pokou et deviens coursier'**
  String offiCourierInviteText(String pharmacy);

  /// No description provided for @offiChatSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Coursier vérifié · course de {patient}'**
  String offiChatSubtitle(String patient);

  /// No description provided for @offiChatNotice.
  ///
  /// In fr, this message translates to:
  /// **'Discussion entre la pharmacie et le coursier, liée à la course de {patient}. La patiente ne la voit pas. Les numéros restent masqués.'**
  String offiChatNotice(String patient);

  /// No description provided for @offiQuickReady.
  ///
  /// In fr, this message translates to:
  /// **'Le colis est prêt'**
  String get offiQuickReady;

  /// No description provided for @offiQuickWhere.
  ///
  /// In fr, this message translates to:
  /// **'Où êtes-vous ?'**
  String get offiQuickWhere;

  /// No description provided for @offiQuickThanks.
  ///
  /// In fr, this message translates to:
  /// **'Merci'**
  String get offiQuickThanks;

  /// No description provided for @offiWriteTo.
  ///
  /// In fr, this message translates to:
  /// **'Écrire à {courier}…'**
  String offiWriteTo(String courier);

  /// No description provided for @offiSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get offiSend;

  /// No description provided for @offiDefectTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un défaut'**
  String get offiDefectTitle;

  /// No description provided for @offiCourseOf.
  ///
  /// In fr, this message translates to:
  /// **'Course de {courier} · {date}'**
  String offiCourseOf(String courier, String date);

  /// No description provided for @offiWhatHappened.
  ///
  /// In fr, this message translates to:
  /// **'Que s’est-il passé ?'**
  String get offiWhatHappened;

  /// No description provided for @offiDefectNoShow.
  ///
  /// In fr, this message translates to:
  /// **'Coursier jamais venu'**
  String get offiDefectNoShow;

  /// No description provided for @offiDefectLate.
  ///
  /// In fr, this message translates to:
  /// **'Retard important, sans prévenir'**
  String get offiDefectLate;

  /// No description provided for @offiDefectDamaged.
  ///
  /// In fr, this message translates to:
  /// **'Colis ouvert ou abîmé'**
  String get offiDefectDamaged;

  /// No description provided for @offiDefectOriginal.
  ///
  /// In fr, this message translates to:
  /// **'Original de l’ordonnance non rapporté'**
  String get offiDefectOriginal;

  /// No description provided for @offiDefectBehaviour.
  ///
  /// In fr, this message translates to:
  /// **'Comportement inapproprié'**
  String get offiDefectBehaviour;

  /// No description provided for @offiDetails.
  ///
  /// In fr, this message translates to:
  /// **'Précisions'**
  String get offiDetails;

  /// No description provided for @offiDefectNoteOngoing.
  ///
  /// In fr, this message translates to:
  /// **'Le défaut est compté à {courier} et la commande revient à « prête » pour un autre coursier. Au 3e défaut, le compte coursier est suspendu.'**
  String offiDefectNoteOngoing(String courier);

  /// No description provided for @offiDefectNoteDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Le défaut est compté à {courier}. Au 3e défaut, le compte coursier est suspendu.'**
  String offiDefectNoteDelivered(String courier);

  /// No description provided for @offiSendReport.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le signalement'**
  String get offiSendReport;

  /// No description provided for @offiDefaultSent.
  ///
  /// In fr, this message translates to:
  /// **'Signalement envoyé'**
  String get offiDefaultSent;

  /// No description provided for @offiHistoryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get offiHistoryTitle;

  /// No description provided for @offiPreviousMonth.
  ///
  /// In fr, this message translates to:
  /// **'Mois précédent'**
  String get offiPreviousMonth;

  /// No description provided for @offiNextMonth.
  ///
  /// In fr, this message translates to:
  /// **'Mois suivant'**
  String get offiNextMonth;

  /// No description provided for @offiStatDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrées'**
  String get offiStatDelivered;

  /// No description provided for @offiStatCollected.
  ///
  /// In fr, this message translates to:
  /// **'Encaissé'**
  String get offiStatCollected;

  /// No description provided for @offiStatCollectedHint.
  ///
  /// In fr, this message translates to:
  /// **'médicaments et courses'**
  String get offiStatCollectedHint;

  /// No description provided for @offiStatCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulées'**
  String get offiStatCancelled;

  /// No description provided for @offiFilterAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get offiFilterAll;

  /// No description provided for @offiFilterDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrées'**
  String get offiFilterDelivered;

  /// No description provided for @offiFilterCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulées'**
  String get offiFilterCancelled;

  /// No description provided for @offiHistoryEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Rien ce mois-ci'**
  String get offiHistoryEmpty;

  /// No description provided for @offiHistoryEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Les commandes livrées, refusées ou annulées s’affichent ici.'**
  String get offiHistoryEmptyBody;

  /// No description provided for @offiDeliveredAtShort.
  ///
  /// In fr, this message translates to:
  /// **'livrée à {time}'**
  String offiDeliveredAtShort(String time);

  /// No description provided for @offiExportMonth.
  ///
  /// In fr, this message translates to:
  /// **'Exporter le mois en CSV'**
  String get offiExportMonth;

  /// No description provided for @offiCsvDate.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get offiCsvDate;

  /// No description provided for @offiCsvOrder.
  ///
  /// In fr, this message translates to:
  /// **'Commande'**
  String get offiCsvOrder;

  /// No description provided for @offiCsvPatient.
  ///
  /// In fr, this message translates to:
  /// **'Patiente'**
  String get offiCsvPatient;

  /// No description provided for @offiCsvStatus.
  ///
  /// In fr, this message translates to:
  /// **'Statut'**
  String get offiCsvStatus;

  /// No description provided for @offiCsvMedicines.
  ///
  /// In fr, this message translates to:
  /// **'Médicaments (FCFA)'**
  String get offiCsvMedicines;

  /// No description provided for @offiCsvCourse.
  ///
  /// In fr, this message translates to:
  /// **'Course (FCFA)'**
  String get offiCsvCourse;

  /// No description provided for @offiCsvTotal.
  ///
  /// In fr, this message translates to:
  /// **'Encaissé (FCFA)'**
  String get offiCsvTotal;

  /// No description provided for @offiCsvRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Remboursé (FCFA)'**
  String get offiCsvRefunded;

  /// No description provided for @offiCsvCourier.
  ///
  /// In fr, this message translates to:
  /// **'Coursier'**
  String get offiCsvCourier;

  /// No description provided for @offiSubscriptionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Abonnement'**
  String get offiSubscriptionTitle;

  /// No description provided for @offiPlanWetri.
  ///
  /// In fr, this message translates to:
  /// **'Wétri HONAM'**
  String get offiPlanWetri;

  /// No description provided for @offiPlanEpe.
  ///
  /// In fr, this message translates to:
  /// **'ÉPÉ HONAM'**
  String get offiPlanEpe;

  /// No description provided for @offiActive.
  ///
  /// In fr, this message translates to:
  /// **'Actif'**
  String get offiActive;

  /// No description provided for @offiPerMonthHt.
  ///
  /// In fr, this message translates to:
  /// **'{amount} HT par mois'**
  String offiPerMonthHt(String amount);

  /// No description provided for @offiTtcWithVat.
  ///
  /// In fr, this message translates to:
  /// **'Soit {amount} TTC avec la TVA de {vat} %'**
  String offiTtcWithVat(String amount, int vat);

  /// No description provided for @offiNextPayment.
  ///
  /// In fr, this message translates to:
  /// **'Prochain paiement le {date}'**
  String offiNextPayment(String date);

  /// No description provided for @offiRenewNow.
  ///
  /// In fr, this message translates to:
  /// **'Renouveler maintenant'**
  String get offiRenewNow;

  /// No description provided for @offiChoose.
  ///
  /// In fr, this message translates to:
  /// **'Choisir cette formule'**
  String get offiChoose;

  /// No description provided for @offiPaidByCashPay.
  ///
  /// In fr, this message translates to:
  /// **'Paiement par CashPay : mobile money ou carte'**
  String get offiPaidByCashPay;

  /// No description provided for @offiFreeMonths.
  ///
  /// In fr, this message translates to:
  /// **'{months} mois offerts'**
  String offiFreeMonths(int months);

  /// No description provided for @offiEpePitch.
  ///
  /// In fr, this message translates to:
  /// **'{price} HT par an au lieu de {instead}, soit {ttc} TTC'**
  String offiEpePitch(String price, String instead, String ttc);

  /// No description provided for @offiSwitchToYearly.
  ///
  /// In fr, this message translates to:
  /// **'Passer à l’annuel'**
  String get offiSwitchToYearly;

  /// No description provided for @offiCreditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Crédit de commandes'**
  String get offiCreditTitle;

  /// No description provided for @offiCreditSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'100 FCFA par commande payée'**
  String get offiCreditSubtitle;

  /// No description provided for @offiCreditBalance.
  ///
  /// In fr, this message translates to:
  /// **'Crédit'**
  String get offiCreditBalance;

  /// No description provided for @offiOrdersLeft.
  ///
  /// In fr, this message translates to:
  /// **'Soit {count} commandes payées'**
  String offiOrdersLeft(int count);

  /// No description provided for @offiCreditLow.
  ///
  /// In fr, this message translates to:
  /// **'Crédit bientôt épuisé'**
  String get offiCreditLow;

  /// No description provided for @offiBuyCredit.
  ///
  /// In fr, this message translates to:
  /// **'Acheter {ht} HT · {ttc} TTC'**
  String offiBuyCredit(String ht, String ttc);

  /// No description provided for @offiPricesHt.
  ///
  /// In fr, this message translates to:
  /// **'Prix hors taxes, TVA du pays en sus. Rien n’est accordé avant la confirmation du paiement.'**
  String get offiPricesHt;

  /// No description provided for @offiPaymentPending.
  ///
  /// In fr, this message translates to:
  /// **'Paiement en cours : l’abonnement ou le crédit s’affiche dès sa confirmation.'**
  String get offiPaymentPending;

  /// No description provided for @offiAccountTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get offiAccountTitle;

  /// No description provided for @offiOpeningHours.
  ///
  /// In fr, this message translates to:
  /// **'Horaires'**
  String get offiOpeningHours;

  /// No description provided for @offiCounterPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone du comptoir'**
  String get offiCounterPhone;

  /// No description provided for @offiReceivingWallet.
  ///
  /// In fr, this message translates to:
  /// **'Compte Mobile Money de réception'**
  String get offiReceivingWallet;

  /// No description provided for @offiWalletVerified.
  ///
  /// In fr, this message translates to:
  /// **'vérifié'**
  String get offiWalletVerified;

  /// No description provided for @offiWalletPending.
  ///
  /// In fr, this message translates to:
  /// **'vérification en attente'**
  String get offiWalletPending;

  /// No description provided for @offiAttachedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} rattaché(s)'**
  String offiAttachedCount(int count);

  /// No description provided for @offiOnDuty.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacie de garde'**
  String get offiOnDuty;

  /// No description provided for @offiOnDutyHint.
  ///
  /// In fr, this message translates to:
  /// **'Les patients voient la mention « De garde » dans l’annuaire.'**
  String get offiOnDutyHint;

  /// No description provided for @offiTeamNote.
  ///
  /// In fr, this message translates to:
  /// **'Pour changer d’adresse, d’horaires, de compte Mobile Money ou ajouter un collaborateur, écrivez au support Pokou.'**
  String get offiTeamNote;

  /// No description provided for @courierTransportMoto.
  ///
  /// In fr, this message translates to:
  /// **'moto'**
  String get courierTransportMoto;

  /// No description provided for @courierTransportBike.
  ///
  /// In fr, this message translates to:
  /// **'vélo'**
  String get courierTransportBike;

  /// No description provided for @courierTransportWalk.
  ///
  /// In fr, this message translates to:
  /// **'à pied'**
  String get courierTransportWalk;

  /// No description provided for @honamPAddAddress.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter l’adresse de livraison'**
  String get honamPAddAddress;

  /// No description provided for @honamPAmountToSend.
  ///
  /// In fr, this message translates to:
  /// **'Montant à envoyer'**
  String get honamPAmountToSend;

  /// No description provided for @honamPArrivesAround.
  ///
  /// In fr, this message translates to:
  /// **'{name} arrive vers {time}'**
  String honamPArrivesAround(String name, String time);

  /// No description provided for @honamPArrivesIn.
  ///
  /// In fr, this message translates to:
  /// **'{name} arrive dans {minutes} min'**
  String honamPArrivesIn(String name, int minutes);

  /// No description provided for @honamPAtKm.
  ///
  /// In fr, this message translates to:
  /// **'à {km} km'**
  String honamPAtKm(String km);

  /// No description provided for @honamPCallRelayed.
  ///
  /// In fr, this message translates to:
  /// **'Appeler {name} par Pokou, numéro masqué'**
  String honamPCallRelayed(String name);

  /// No description provided for @honamPCancelAllBody.
  ///
  /// In fr, this message translates to:
  /// **'Rien n’est livré. La pharmacie te rembourse {amount}.'**
  String honamPCancelAllBody(String amount);

  /// No description provided for @honamPCheckRecipient.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie que ton opérateur affiche bien « {pharmacy} » avant de valider. Les frais de l’opérateur s’appliquent.'**
  String honamPCheckRecipient(String pharmacy);

  /// No description provided for @honamPCodeLater.
  ///
  /// In fr, this message translates to:
  /// **'Ton code de remise s’affiche quand le coursier est en route. Ne le donne qu’à lui, au moment où il te remet le colis.'**
  String get honamPCodeLater;

  /// No description provided for @honamPCopyAmount.
  ///
  /// In fr, this message translates to:
  /// **'Copier le montant'**
  String get honamPCopyAmount;

  /// No description provided for @honamPCurrentLine.
  ///
  /// In fr, this message translates to:
  /// **'{pharmacy} · {amount}, course comprise'**
  String honamPCurrentLine(String pharmacy, String amount);

  /// No description provided for @honamPCurrentOrder.
  ///
  /// In fr, this message translates to:
  /// **'Commande en cours'**
  String get honamPCurrentOrder;

  /// No description provided for @honamPDeliverTo.
  ///
  /// In fr, this message translates to:
  /// **'Livrer à {address}'**
  String honamPDeliverTo(String address);

  /// No description provided for @honamPDeliveryByHonam.
  ///
  /// In fr, this message translates to:
  /// **'Course, ajoutée par Honam'**
  String get honamPDeliveryByHonam;

  /// No description provided for @honamPDialUssd.
  ///
  /// In fr, this message translates to:
  /// **'Composer le code USSD'**
  String get honamPDialUssd;

  /// No description provided for @honamPFollowOrder.
  ///
  /// In fr, this message translates to:
  /// **'Suivre ma commande'**
  String get honamPFollowOrder;

  /// No description provided for @honamPFollowWithoutMap.
  ///
  /// In fr, this message translates to:
  /// **'Suivre sans la carte'**
  String get honamPFollowWithoutMap;

  /// No description provided for @honamPGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Générique'**
  String get honamPGeneric;

  /// No description provided for @honamPGenericOffered.
  ///
  /// In fr, this message translates to:
  /// **'Un générique t’est proposé pour : {names}. Une question ? Écris à la pharmacie avant de payer.'**
  String honamPGenericOffered(String names);

  /// No description provided for @honamPGiveCodeOnly.
  ///
  /// In fr, this message translates to:
  /// **'Donne-le seulement à {name}, quand il te remet le colis.'**
  String honamPGiveCodeOnly(String name);

  /// No description provided for @honamPGoingToPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'{name} va chercher ta commande à la pharmacie'**
  String honamPGoingToPharmacy(String name);

  /// No description provided for @honamPHome.
  ///
  /// In fr, this message translates to:
  /// **'Chez toi'**
  String get honamPHome;

  /// No description provided for @honamPInDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Commande en livraison'**
  String get honamPInDelivery;

  /// No description provided for @honamPInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get honamPInProgress;

  /// No description provided for @honamPKeepRestBody.
  ///
  /// In fr, this message translates to:
  /// **'Le reste de ta commande est livré. La pharmacie te rembourse {amount}.'**
  String honamPKeepRestBody(String amount);

  /// No description provided for @honamPLandmark.
  ///
  /// In fr, this message translates to:
  /// **'Repère : {landmark}'**
  String honamPLandmark(String landmark);

  /// No description provided for @honamPLandmarkHint.
  ///
  /// In fr, this message translates to:
  /// **'Portail bleu face au kiosque'**
  String get honamPLandmarkHint;

  /// No description provided for @honamPLandmarkLabel.
  ///
  /// In fr, this message translates to:
  /// **'Repère pour le coursier'**
  String get honamPLandmarkLabel;

  /// No description provided for @honamPLater.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get honamPLater;

  /// No description provided for @honamPLightTracking.
  ///
  /// In fr, this message translates to:
  /// **'Suivi léger, presque sans données : la carte se charge seulement si tu la demandes. C’est le mode par défaut avec l’économie de données.'**
  String get honamPLightTracking;

  /// No description provided for @honamPMessageHint.
  ///
  /// In fr, this message translates to:
  /// **'À livrer avant 13 h, merci'**
  String get honamPMessageHint;

  /// No description provided for @honamPMessageToPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Message à la pharmacie'**
  String get honamPMessageToPharmacy;

  /// No description provided for @honamPMissingLead.
  ///
  /// In fr, this message translates to:
  /// **'{pharmacy} n’a plus ce produit : {reason}. Que préfères-tu ?'**
  String honamPMissingLead(String pharmacy, String reason);

  /// No description provided for @honamPMissingNoAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Sans réponse de ta part sous 15 minutes, tout est annulé et remboursé.'**
  String get honamPMissingNoAnswer;

  /// No description provided for @honamPMore.
  ///
  /// In fr, this message translates to:
  /// **'Plus d’options'**
  String get honamPMore;

  /// No description provided for @honamPMyOrder.
  ///
  /// In fr, this message translates to:
  /// **'Ma commande'**
  String get honamPMyOrder;

  /// No description provided for @honamPNothingPaid.
  ///
  /// In fr, this message translates to:
  /// **'{pharmacy} · rien n’a été payé'**
  String honamPNothingPaid(String pharmacy);

  /// No description provided for @honamPOnItsWallet.
  ///
  /// In fr, this message translates to:
  /// **'Sur son application Mobile Money'**
  String get honamPOnItsWallet;

  /// No description provided for @honamPOrderOf.
  ///
  /// In fr, this message translates to:
  /// **'Commande de {pharmacy}'**
  String honamPOrderOf(String pharmacy);

  /// No description provided for @honamPPaidOrderOf.
  ///
  /// In fr, this message translates to:
  /// **'{pharmacy} · commande payée'**
  String honamPPaidOrderOf(String pharmacy);

  /// No description provided for @honamPPast.
  ///
  /// In fr, this message translates to:
  /// **'Passées'**
  String get honamPPast;

  /// No description provided for @honamPPastQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Une question sur une commande passée ? Ouvre-la : la discussion avec la pharmacie y reste.'**
  String get honamPPastQuestion;

  /// No description provided for @honamPPayAmount.
  ///
  /// In fr, this message translates to:
  /// **'Payer {amount}'**
  String honamPPayAmount(String amount);

  /// No description provided for @honamPPayDirectly.
  ///
  /// In fr, this message translates to:
  /// **'Tu paies la pharmacie directement depuis ton compte Mobile Money. Pokou ne touche pas l’argent et ne prend rien sur les médicaments.'**
  String get honamPPayDirectly;

  /// No description provided for @honamPPayTitle.
  ///
  /// In fr, this message translates to:
  /// **'Payer la pharmacie'**
  String get honamPPayTitle;

  /// No description provided for @honamPPharmacyHonam.
  ///
  /// In fr, this message translates to:
  /// **'{pharmacy} · Honam'**
  String honamPPharmacyHonam(String pharmacy);

  /// No description provided for @honamPPhotoAdded.
  ///
  /// In fr, this message translates to:
  /// **'Photo ajoutée'**
  String get honamPPhotoAdded;

  /// No description provided for @honamPPhotoHelp.
  ///
  /// In fr, this message translates to:
  /// **'Toute la page est visible, nom du médecin compris.'**
  String get honamPPhotoHelp;

  /// No description provided for @honamPPillCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get honamPPillCancelled;

  /// No description provided for @honamPPillDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrée'**
  String get honamPPillDelivered;

  /// No description provided for @honamPPillExpired.
  ///
  /// In fr, this message translates to:
  /// **'Expirée'**
  String get honamPPillExpired;

  /// No description provided for @honamPPillOnTheWay.
  ///
  /// In fr, this message translates to:
  /// **'En route'**
  String get honamPPillOnTheWay;

  /// No description provided for @honamPPillPreparing.
  ///
  /// In fr, this message translates to:
  /// **'En préparation'**
  String get honamPPillPreparing;

  /// No description provided for @honamPPillRefundPending.
  ///
  /// In fr, this message translates to:
  /// **'Remboursement attendu'**
  String get honamPPillRefundPending;

  /// No description provided for @honamPPillRefunded.
  ///
  /// In fr, this message translates to:
  /// **'Remboursée'**
  String get honamPPillRefunded;

  /// No description provided for @honamPPillRejected.
  ///
  /// In fr, this message translates to:
  /// **'Refusée'**
  String get honamPPillRejected;

  /// No description provided for @honamPPillToPay.
  ///
  /// In fr, this message translates to:
  /// **'Devis à payer'**
  String get honamPPillToPay;

  /// No description provided for @honamPPillWaitingQuote.
  ///
  /// In fr, this message translates to:
  /// **'Devis attendu'**
  String get honamPPillWaitingQuote;

  /// No description provided for @honamPPrescriptionSent.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance envoyée'**
  String get honamPPrescriptionSent;

  /// No description provided for @honamPPrivacyNotice.
  ///
  /// In fr, this message translates to:
  /// **'Seule la pharmacie choisie voit ta photo. Le coursier ne voit ni l’ordonnance ni les produits.'**
  String get honamPPrivacyNotice;

  /// No description provided for @honamPProducts.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 produit} other{{count} produits}}'**
  String honamPProducts(int count);

  /// No description provided for @honamPQuoteFrom.
  ///
  /// In fr, this message translates to:
  /// **'Devis de {pharmacy}'**
  String honamPQuoteFrom(String pharmacy);

  /// No description provided for @honamPReason.
  ///
  /// In fr, this message translates to:
  /// **'Motif'**
  String get honamPReason;

  /// No description provided for @honamPReceivedAt.
  ///
  /// In fr, this message translates to:
  /// **'Reçu {when}'**
  String honamPReceivedAt(String when);

  /// No description provided for @honamPRef.
  ///
  /// In fr, this message translates to:
  /// **'réf. {reference}'**
  String honamPRef(String reference);

  /// No description provided for @honamPReferenceHelp.
  ///
  /// In fr, this message translates to:
  /// **'Dans le SMS de confirmation {operator}'**
  String honamPReferenceHelp(String operator);

  /// No description provided for @honamPRefundDone.
  ///
  /// In fr, this message translates to:
  /// **'Remboursement de {amount} reçu.'**
  String honamPRefundDone(String amount);

  /// No description provided for @honamPRefundToPayer.
  ///
  /// In fr, this message translates to:
  /// **'Le remboursement arrive sous 2 h, uniquement sur le numéro qui a payé : {wallet}.'**
  String honamPRefundToPayer(String wallet);

  /// No description provided for @honamPRefuseQuote.
  ///
  /// In fr, this message translates to:
  /// **'Refuser le devis'**
  String get honamPRefuseQuote;

  /// No description provided for @honamPRefusedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnance refusée'**
  String get honamPRefusedTitle;

  /// No description provided for @honamPRetake.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre'**
  String get honamPRetake;

  /// No description provided for @honamPSamePhoto.
  ///
  /// In fr, this message translates to:
  /// **'La même photo est envoyée : tu n’as rien à refaire.'**
  String get honamPSamePhoto;

  /// No description provided for @honamPSeeQuoteAndPay.
  ///
  /// In fr, this message translates to:
  /// **'Voir le devis et payer'**
  String get honamPSeeQuoteAndPay;

  /// No description provided for @honamPSendElsewhere.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer à une autre pharmacie'**
  String get honamPSendElsewhere;

  /// No description provided for @honamPSendTo.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer à {pharmacy}'**
  String honamPSendTo(String pharmacy);

  /// No description provided for @honamPSentAt.
  ///
  /// In fr, this message translates to:
  /// **'{pharmacy} · envoyée {when}'**
  String honamPSentAt(String pharmacy, String when);

  /// No description provided for @honamPShowMap.
  ///
  /// In fr, this message translates to:
  /// **'Afficher la carte'**
  String get honamPShowMap;

  /// No description provided for @honamPStepDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrée'**
  String get honamPStepDelivered;

  /// No description provided for @honamPStepOnTheWay.
  ///
  /// In fr, this message translates to:
  /// **'En route'**
  String get honamPStepOnTheWay;

  /// No description provided for @honamPStepPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payée'**
  String get honamPStepPaid;

  /// No description provided for @honamPStepPaymentReceived.
  ///
  /// In fr, this message translates to:
  /// **'La pharmacie a reçu ton paiement'**
  String get honamPStepPaymentReceived;

  /// No description provided for @honamPStepPaymentSignaled.
  ///
  /// In fr, this message translates to:
  /// **'Paiement signalé'**
  String get honamPStepPaymentSignaled;

  /// No description provided for @honamPStepPharmacyChecks.
  ///
  /// In fr, this message translates to:
  /// **'La pharmacie vérifie la réception'**
  String get honamPStepPharmacyChecks;

  /// No description provided for @honamPStepPreparing.
  ///
  /// In fr, this message translates to:
  /// **'Préparation, puis départ du coursier'**
  String get honamPStepPreparing;

  /// No description provided for @honamPStepPreparingBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu suis la livraison et reçois ton code'**
  String get honamPStepPreparingBody;

  /// No description provided for @honamPStepQuote.
  ///
  /// In fr, this message translates to:
  /// **'Devis'**
  String get honamPStepQuote;

  /// No description provided for @honamPStepSent.
  ///
  /// In fr, this message translates to:
  /// **'Envoyée'**
  String get honamPStepSent;

  /// No description provided for @honamPToPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'À {pharmacy}'**
  String honamPToPharmacy(String pharmacy);

  /// No description provided for @honamPTodayAt.
  ///
  /// In fr, this message translates to:
  /// **'aujourd’hui, {time}'**
  String honamPTodayAt(String time);

  /// No description provided for @honamPTomorrowAt.
  ///
  /// In fr, this message translates to:
  /// **'demain, {time}'**
  String honamPTomorrowAt(String time);

  /// No description provided for @honamPTotalToPay.
  ///
  /// In fr, this message translates to:
  /// **'Total à payer'**
  String get honamPTotalToPay;

  /// No description provided for @honamPUpdatedSecondsAgo.
  ///
  /// In fr, this message translates to:
  /// **'mis à jour il y a {seconds} s'**
  String honamPUpdatedSecondsAgo(int seconds);

  /// No description provided for @honamPValidUntil.
  ///
  /// In fr, this message translates to:
  /// **'valable jusqu’à {when}'**
  String honamPValidUntil(String when);

  /// No description provided for @honamPValidateChoice.
  ///
  /// In fr, this message translates to:
  /// **'Valider mon choix'**
  String get honamPValidateChoice;

  /// No description provided for @honamPVerifiedCourier.
  ///
  /// In fr, this message translates to:
  /// **'Coursier vérifié'**
  String get honamPVerifiedCourier;

  /// No description provided for @honamPWaitingQuoteBody.
  ///
  /// In fr, this message translates to:
  /// **'{pharmacy} lit ton ordonnance et prépare le devis. Tu reçois une notification dès qu’il arrive.'**
  String honamPWaitingQuoteBody(String pharmacy);

  /// No description provided for @honamPWriteToPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Écrire à la pharmacie'**
  String get honamPWriteToPharmacy;

  /// No description provided for @honamPYesterdayAt.
  ///
  /// In fr, this message translates to:
  /// **'hier, {time}'**
  String honamPYesterdayAt(String time);

  /// No description provided for @courierAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get courierAccept;

  /// No description provided for @courierAcceptConditions.
  ///
  /// In fr, this message translates to:
  /// **'J’accepte les conditions coursier'**
  String get courierAcceptConditions;

  /// No description provided for @courierAccident.
  ///
  /// In fr, this message translates to:
  /// **'Accident ou panne'**
  String get courierAccident;

  /// No description provided for @courierAccidentBody.
  ///
  /// In fr, this message translates to:
  /// **'La pharmacie est prévenue et la course est réattribuée'**
  String get courierAccidentBody;

  /// No description provided for @courierAddZone.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un quartier'**
  String get courierAddZone;

  /// No description provided for @courierAddressNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Adresse introuvable'**
  String get courierAddressNotFound;

  /// No description provided for @courierAddressNotFoundBody.
  ///
  /// In fr, this message translates to:
  /// **'{name} est prévenu(e) et peut te guider par message'**
  String courierAddressNotFoundBody(String name);

  /// No description provided for @courierAfterHandover.
  ///
  /// In fr, this message translates to:
  /// **'Après la remise : la course est décomptée de ton essai ou de ton pack, et {pharmacy} te paie {amount} sur ton compte Mobile Money. Tu confirmes la réception dans le mode coursier.'**
  String courierAfterHandover(String pharmacy, String amount);

  /// No description provided for @courierAfternoon.
  ///
  /// In fr, this message translates to:
  /// **'Après-midi'**
  String get courierAfternoon;

  /// No description provided for @courierAlreadyValidated.
  ///
  /// In fr, this message translates to:
  /// **'Déjà validé'**
  String get courierAlreadyValidated;

  /// No description provided for @courierAnswerIn30.
  ///
  /// In fr, this message translates to:
  /// **'Réponds dans 30 secondes'**
  String get courierAnswerIn30;

  /// No description provided for @courierApplicationOpen30.
  ///
  /// In fr, this message translates to:
  /// **'Ta candidature reste ouverte 30 jours.'**
  String get courierApplicationOpen30;

  /// No description provided for @courierAskCode.
  ///
  /// In fr, this message translates to:
  /// **'Demande le code à {name} : il s’affiche dans son application. Saisis-le quand tu lui remets le colis.'**
  String courierAskCode(String name);

  /// No description provided for @courierAtTheLatest.
  ///
  /// In fr, this message translates to:
  /// **'Au plus tard {when}'**
  String courierAtTheLatest(String when);

  /// No description provided for @courierAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Disponible'**
  String get courierAvailable;

  /// No description provided for @courierAvailableBody.
  ///
  /// In fr, this message translates to:
  /// **'Les courses t’arrivent, même quand tu discutes'**
  String get courierAvailableBody;

  /// No description provided for @courierAwaitingPayment.
  ///
  /// In fr, this message translates to:
  /// **'Livrée · paiement de la pharmacie en attente'**
  String get courierAwaitingPayment;

  /// No description provided for @courierBack.
  ///
  /// In fr, this message translates to:
  /// **'le verso'**
  String get courierBack;

  /// No description provided for @courierBackToPokou.
  ///
  /// In fr, this message translates to:
  /// **'Retour à Pokou'**
  String get courierBackToPokou;

  /// No description provided for @courierBackWhereYouWere.
  ///
  /// In fr, this message translates to:
  /// **'Tu étais dans une autre section : tu y reviens après ta réponse.'**
  String get courierBackWhereYouWere;

  /// No description provided for @courierBecome.
  ///
  /// In fr, this message translates to:
  /// **'Je rejoins Win Pokou'**
  String get courierBecome;

  /// No description provided for @courierBefore.
  ///
  /// In fr, this message translates to:
  /// **'avant {when}'**
  String courierBefore(String when);

  /// No description provided for @courierBirthDate.
  ///
  /// In fr, this message translates to:
  /// **'Date de naissance'**
  String get courierBirthDate;

  /// No description provided for @courierCallAgain.
  ///
  /// In fr, this message translates to:
  /// **'Rappeler {name}, numéro masqué'**
  String courierCallAgain(String name);

  /// No description provided for @courierCallPatient.
  ///
  /// In fr, this message translates to:
  /// **'Appeler {name}'**
  String courierCallPatient(String name);

  /// No description provided for @courierCallRelayed.
  ///
  /// In fr, this message translates to:
  /// **'Appel relayé par Pokou, numéro masqué'**
  String get courierCallRelayed;

  /// No description provided for @courierChooseDate.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la date'**
  String get courierChooseDate;

  /// No description provided for @courierChoosePack.
  ///
  /// In fr, this message translates to:
  /// **'Choisir {pack}'**
  String courierChoosePack(String pack);

  /// No description provided for @courierChooseYourPack.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ton pack pour continuer à livrer'**
  String get courierChooseYourPack;

  /// No description provided for @courierCodeRefused.
  ///
  /// In fr, this message translates to:
  /// **'Le code est refusé'**
  String get courierCodeRefused;

  /// No description provided for @courierCodeRefusedBody.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie les chiffres avec {name}, puis réessaie'**
  String courierCodeRefusedBody(String name);

  /// No description provided for @courierContactSupport.
  ///
  /// In fr, this message translates to:
  /// **'Contacter le support'**
  String get courierContactSupport;

  /// No description provided for @courierContest.
  ///
  /// In fr, this message translates to:
  /// **'Contestation'**
  String get courierContest;

  /// No description provided for @courierContestDefault.
  ///
  /// In fr, this message translates to:
  /// **'Contester ce défaut'**
  String get courierContestDefault;

  /// No description provided for @courierContestHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui s’est passé, en quelques mots'**
  String get courierContestHint;

  /// No description provided for @courierContestHow.
  ///
  /// In fr, this message translates to:
  /// **'Si tu contestes, le support compare l’heure de retrait, ta position pendant la course et les appels passés par Pokou.'**
  String get courierContestHow;

  /// No description provided for @courierContestSent.
  ///
  /// In fr, this message translates to:
  /// **'Contestation envoyée au support'**
  String get courierContestSent;

  /// No description provided for @courierContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get courierContinue;

  /// No description provided for @courierCopyLink.
  ///
  /// In fr, this message translates to:
  /// **'Copier mon lien'**
  String get courierCopyLink;

  /// No description provided for @courierCouldNotVerify.
  ///
  /// In fr, this message translates to:
  /// **'Le support n’a pas pu vérifier ton identité.'**
  String get courierCouldNotVerify;

  /// No description provided for @courierCountOf.
  ///
  /// In fr, this message translates to:
  /// **'{count} sur {total}'**
  String courierCountOf(int count, int total);

  /// No description provided for @courierDefaultLead.
  ///
  /// In fr, this message translates to:
  /// **'{pharmacy} a signalé un défaut sur la course du {when}.'**
  String courierDefaultLead(String pharmacy, String when);

  /// No description provided for @courierDefaultTitle.
  ///
  /// In fr, this message translates to:
  /// **'Défaut signalé'**
  String get courierDefaultTitle;

  /// No description provided for @courierDefaults.
  ///
  /// In fr, this message translates to:
  /// **'Défauts'**
  String get courierDefaults;

  /// No description provided for @courierDefaultsInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Défauts en cours'**
  String get courierDefaultsInProgress;

  /// No description provided for @courierDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Colis remis : la course est validée.'**
  String get courierDelivered;

  /// No description provided for @courierDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Livraison'**
  String get courierDelivery;

  /// No description provided for @courierDeliveryAt.
  ///
  /// In fr, this message translates to:
  /// **'Livraison : {address}'**
  String courierDeliveryAt(String address);

  /// No description provided for @courierDeliveryTo.
  ///
  /// In fr, this message translates to:
  /// **'Livraison à {name}'**
  String courierDeliveryTo(String name);

  /// No description provided for @courierDocCni.
  ///
  /// In fr, this message translates to:
  /// **'CNI'**
  String get courierDocCni;

  /// No description provided for @courierDocPassport.
  ///
  /// In fr, this message translates to:
  /// **'Passeport'**
  String get courierDocPassport;

  /// No description provided for @courierDocVoter.
  ///
  /// In fr, this message translates to:
  /// **'Carte d’électeur'**
  String get courierDocVoter;

  /// No description provided for @courierDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get courierDone;

  /// No description provided for @courierEarned.
  ///
  /// In fr, this message translates to:
  /// **'{amount} gagnés'**
  String courierEarned(String amount);

  /// No description provided for @courierEarningsNote.
  ///
  /// In fr, this message translates to:
  /// **'Chaque pharmacie te paie la course sur ton compte Mobile Money {wallet}. Un paiement en retard se signale depuis la course.'**
  String courierEarningsNote(String wallet);

  /// No description provided for @courierEarningsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes courses et gains'**
  String get courierEarningsTitle;

  /// No description provided for @courierEnterCode.
  ///
  /// In fr, this message translates to:
  /// **'Saisir le code'**
  String get courierEnterCode;

  /// No description provided for @courierEvening.
  ///
  /// In fr, this message translates to:
  /// **'Soir'**
  String get courierEvening;

  /// No description provided for @courierFirstDeliveryDone.
  ///
  /// In fr, this message translates to:
  /// **'Première livraison faite'**
  String get courierFirstDeliveryDone;

  /// No description provided for @courierFiveAttempts.
  ///
  /// In fr, this message translates to:
  /// **'5 essais au maximum. Chaque essai est enregistré.'**
  String get courierFiveAttempts;

  /// No description provided for @courierFree.
  ///
  /// In fr, this message translates to:
  /// **'Gratuit'**
  String get courierFree;

  /// No description provided for @courierFri.
  ///
  /// In fr, this message translates to:
  /// **'Ven.'**
  String get courierFri;

  /// No description provided for @courierFriendActive.
  ///
  /// In fr, this message translates to:
  /// **'Coursier actif'**
  String get courierFriendActive;

  /// No description provided for @courierFriendApplying.
  ///
  /// In fr, this message translates to:
  /// **'Inscription en cours'**
  String get courierFriendApplying;

  /// No description provided for @courierFriendDeclined.
  ///
  /// In fr, this message translates to:
  /// **'Non retenu'**
  String get courierFriendDeclined;

  /// No description provided for @courierFriendMessage.
  ///
  /// In fr, this message translates to:
  /// **'Salut ! Je livre pour Honam avec Pokou : payé à chaque course, près de chez toi, quand tu veux. Rejoins-moi avec mon code {code}.'**
  String courierFriendMessage(String code);

  /// No description provided for @courierFriendNotice.
  ///
  /// In fr, this message translates to:
  /// **'Tu reçois des courses offertes quand ton ami termine sa première livraison. L’invitation est réservée aux 18 ans et plus, dans une ville où Honam est ouvert.'**
  String get courierFriendNotice;

  /// No description provided for @courierFromPerMonth.
  ///
  /// In fr, this message translates to:
  /// **'{amount} par mois'**
  String courierFromPerMonth(String amount);

  /// No description provided for @courierFront.
  ///
  /// In fr, this message translates to:
  /// **'le recto'**
  String get courierFront;

  /// No description provided for @courierGains.
  ///
  /// In fr, this message translates to:
  /// **'Gains'**
  String get courierGains;

  /// No description provided for @courierGiftNotice.
  ///
  /// In fr, this message translates to:
  /// **'Tu reçois {count} courses offertes quand ton filleul termine sa première livraison.'**
  String courierGiftNotice(int count);

  /// No description provided for @courierGoOffline.
  ///
  /// In fr, this message translates to:
  /// **'Passer indisponible'**
  String get courierGoOffline;

  /// No description provided for @courierGoOnline.
  ///
  /// In fr, this message translates to:
  /// **'Passer disponible'**
  String get courierGoOnline;

  /// No description provided for @courierGoToMode.
  ///
  /// In fr, this message translates to:
  /// **'Passer en mode coursier'**
  String get courierGoToMode;

  /// No description provided for @courierHandoverCode.
  ///
  /// In fr, this message translates to:
  /// **'Code de remise'**
  String get courierHandoverCode;

  /// No description provided for @courierHonamOpen.
  ///
  /// In fr, this message translates to:
  /// **'Honam ouvert'**
  String get courierHonamOpen;

  /// No description provided for @courierHowDoYouDeliver.
  ///
  /// In fr, this message translates to:
  /// **'Comment livres-tu ?'**
  String get courierHowDoYouDeliver;

  /// No description provided for @courierHowMuch.
  ///
  /// In fr, this message translates to:
  /// **'Combien je peux gagner ?'**
  String get courierHowMuch;

  /// No description provided for @courierHt.
  ///
  /// In fr, this message translates to:
  /// **'{amount} HT'**
  String courierHt(String amount);

  /// No description provided for @courierIdDocument.
  ///
  /// In fr, this message translates to:
  /// **'Pièce d’identité'**
  String get courierIdDocument;

  /// No description provided for @courierIdNameNotice.
  ///
  /// In fr, this message translates to:
  /// **'Le nom de ta pièce doit être celui du titulaire de ton compte Mobile Money.'**
  String get courierIdNameNotice;

  /// No description provided for @courierIdPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Ta pièce sert seulement à vérifier ton identité. Elle est chiffrée et supprimée 30 jours après la décision.'**
  String get courierIdPrivacy;

  /// No description provided for @courierInviteMessage.
  ///
  /// In fr, this message translates to:
  /// **'Livre pour Honam avec moi : payé à chaque course, près de chez toi. Mon code : {code} — {link}'**
  String courierInviteMessage(String code, String link);

  /// No description provided for @courierInviteSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{count} courses offertes après sa première livraison'**
  String courierInviteSubtitle(int count);

  /// No description provided for @courierInviteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Invite un coursier'**
  String get courierInviteTitle;

  /// No description provided for @courierInvitedBy.
  ///
  /// In fr, this message translates to:
  /// **'Invité par {name}'**
  String courierInvitedBy(String name);

  /// No description provided for @courierInviterCodeApplied.
  ///
  /// In fr, this message translates to:
  /// **'Coursier vérifié · code {code} appliqué'**
  String courierInviterCodeApplied(String code);

  /// No description provided for @courierInviterGets.
  ///
  /// In fr, this message translates to:
  /// **'{name} t’a recommandé : il reçoit {count} courses offertes quand tu termines ta première livraison.'**
  String courierInviterGets(String name, int count);

  /// No description provided for @courierItemBack.
  ///
  /// In fr, this message translates to:
  /// **'Verso de la pièce illisible'**
  String get courierItemBack;

  /// No description provided for @courierItemFront.
  ///
  /// In fr, this message translates to:
  /// **'Recto de la pièce illisible'**
  String get courierItemFront;

  /// No description provided for @courierItemSelfie.
  ///
  /// In fr, this message translates to:
  /// **'Selfie'**
  String get courierItemSelfie;

  /// No description provided for @courierItemWallet.
  ///
  /// In fr, this message translates to:
  /// **'Compte Mobile Money'**
  String get courierItemWallet;

  /// No description provided for @courierItinerary.
  ///
  /// In fr, this message translates to:
  /// **'Itinéraire'**
  String get courierItinerary;

  /// No description provided for @courierKmAfterPickup.
  ///
  /// In fr, this message translates to:
  /// **'{km} km après le retrait'**
  String courierKmAfterPickup(String km);

  /// No description provided for @courierKmFromYou.
  ///
  /// In fr, this message translates to:
  /// **'à {km} km de toi'**
  String courierKmFromYou(String km);

  /// No description provided for @courierLaunchCaption.
  ///
  /// In fr, this message translates to:
  /// **'5 courses gratuites et 2 mois d’adhésion offerts : tu ne paies que ton pack'**
  String get courierLaunchCaption;

  /// No description provided for @courierLaunchLine.
  ///
  /// In fr, this message translates to:
  /// **'Si Honam vient d’ouvrir dans ta ville'**
  String get courierLaunchLine;

  /// No description provided for @courierLetGo.
  ///
  /// In fr, this message translates to:
  /// **'Laisser passer cette course'**
  String get courierLetGo;

  /// No description provided for @courierMembershipAndPack.
  ///
  /// In fr, this message translates to:
  /// **'Adhésion et pack {pack}'**
  String courierMembershipAndPack(String pack);

  /// No description provided for @courierMembershipAndPackOf.
  ///
  /// In fr, this message translates to:
  /// **'Adhésion et pack de {month}'**
  String courierMembershipAndPackOf(String month);

  /// No description provided for @courierMembershipAndPackTtc.
  ///
  /// In fr, this message translates to:
  /// **'Adhésion et pack : {amount} TTC par mois'**
  String courierMembershipAndPackTtc(String amount);

  /// No description provided for @courierMembershipFirst.
  ///
  /// In fr, this message translates to:
  /// **'L’adhésion se paie d’abord ; le pack se choisit ensuite, dans le même écran.'**
  String get courierMembershipFirst;

  /// No description provided for @courierMembershipLine.
  ///
  /// In fr, this message translates to:
  /// **'Adhésion Win Pokou'**
  String get courierMembershipLine;

  /// No description provided for @courierMinutesOf.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min sur {total}'**
  String courierMinutesOf(int minutes, int total);

  /// No description provided for @courierMon.
  ///
  /// In fr, this message translates to:
  /// **'Lun.'**
  String get courierMon;

  /// No description provided for @courierMonthEarnings.
  ///
  /// In fr, this message translates to:
  /// **'Gains du mois'**
  String get courierMonthEarnings;

  /// No description provided for @courierMoreRides.
  ///
  /// In fr, this message translates to:
  /// **'Courses en plus ce mois-ci'**
  String get courierMoreRides;

  /// No description provided for @courierMorning.
  ///
  /// In fr, this message translates to:
  /// **'Matin'**
  String get courierMorning;

  /// No description provided for @courierNeedAge.
  ///
  /// In fr, this message translates to:
  /// **'18 ans ou plus, une pièce d’identité'**
  String get courierNeedAge;

  /// No description provided for @courierNeedPhone.
  ///
  /// In fr, this message translates to:
  /// **'Un smartphone et un compte Mobile Money'**
  String get courierNeedPhone;

  /// No description provided for @courierNeedVehicle.
  ///
  /// In fr, this message translates to:
  /// **'Le permis A pour la moto, B pour la voiture ; sinon, un vélo ou tes pieds pour les courses proches'**
  String get courierNeedVehicle;

  /// No description provided for @courierNetForYou.
  ///
  /// In fr, this message translates to:
  /// **'Net pour toi'**
  String get courierNetForYou;

  /// No description provided for @courierNewRide.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle course'**
  String get courierNewRide;

  /// No description provided for @courierNewRideMode.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle course · mode coursier'**
  String get courierNewRideMode;

  /// No description provided for @courierNewRideNearby.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle course près de toi'**
  String get courierNewRideNearby;

  /// No description provided for @courierNoAnswer.
  ///
  /// In fr, this message translates to:
  /// **'{name} ne répond pas'**
  String courierNoAnswer(String name);

  /// No description provided for @courierNoAnswerBody.
  ///
  /// In fr, this message translates to:
  /// **'Pokou l’appelle et le prévient. Attends 10 minutes sur place.'**
  String get courierNoAnswerBody;

  /// No description provided for @courierNoAnswerReturn.
  ///
  /// In fr, this message translates to:
  /// **'Sans réponse à 10 min, tu rapportes le colis fermé à {pharmacy}. Ce n’est pas un défaut pour toi.'**
  String courierNoAnswerReturn(String pharmacy);

  /// No description provided for @courierNoReferrals.
  ///
  /// In fr, this message translates to:
  /// **'Personne encore : partage ton lien.'**
  String get courierNoReferrals;

  /// No description provided for @courierNoon.
  ///
  /// In fr, this message translates to:
  /// **'Midi'**
  String get courierNoon;

  /// No description provided for @courierNotNow.
  ///
  /// In fr, this message translates to:
  /// **'Pas maintenant'**
  String get courierNotNow;

  /// No description provided for @courierNotYetBody.
  ///
  /// In fr, this message translates to:
  /// **'Aucune pharmacie de {city} n’a encore rejoint Honam : il n’y aurait pas de courses pour toi. On te prévient dès qu’elles arrivent.'**
  String courierNotYetBody(String city);

  /// No description provided for @courierNotYetIn.
  ///
  /// In fr, this message translates to:
  /// **'Honam n’est pas encore à {city}'**
  String courierNotYetIn(String city);

  /// No description provided for @courierNotifyMe.
  ///
  /// In fr, this message translates to:
  /// **'Me prévenir'**
  String get courierNotifyMe;

  /// No description provided for @courierOfferCityOpen.
  ///
  /// In fr, this message translates to:
  /// **'{city} · Honam est ouvert'**
  String courierOfferCityOpen(String city);

  /// No description provided for @courierOfferTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rejoins Win Pokou'**
  String get courierOfferTitle;

  /// No description provided for @courierOriginalToReturn.
  ///
  /// In fr, this message translates to:
  /// **'Original à rapporter'**
  String get courierOriginalToReturn;

  /// No description provided for @courierPackDifference.
  ///
  /// In fr, this message translates to:
  /// **'Différence {from} → {to}'**
  String courierPackDifference(String from, String to);

  /// No description provided for @courierPackExhausted.
  ///
  /// In fr, this message translates to:
  /// **'Ton pack {pack} est épuisé'**
  String courierPackExhausted(String pack);

  /// No description provided for @courierPackExhaustedBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette course te rapporte {amount}. Passe à {pack} en payant seulement la différence et accepte-la.'**
  String courierPackExhaustedBody(String amount, String pack);

  /// No description provided for @courierPackExhaustedNoNext.
  ///
  /// In fr, this message translates to:
  /// **'Tu as le plus grand pack : attends le mois prochain ou laisse passer cette course.'**
  String get courierPackExhaustedNoNext;

  /// No description provided for @courierPackForYou.
  ///
  /// In fr, this message translates to:
  /// **'Le pack qui te convient'**
  String get courierPackForYou;

  /// No description provided for @courierPackLeft.
  ///
  /// In fr, this message translates to:
  /// **'{pack} : {left} courses restantes sur {total}'**
  String courierPackLeft(String pack, int left, int total);

  /// No description provided for @courierPackLine.
  ///
  /// In fr, this message translates to:
  /// **'Pack {pack}'**
  String courierPackLine(String pack);

  /// No description provided for @courierPackRides.
  ///
  /// In fr, this message translates to:
  /// **'{pack} · {count} courses'**
  String courierPackRides(String pack, int count);

  /// No description provided for @courierPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payée'**
  String get courierPaid;

  /// No description provided for @courierPaidByPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'versés par la pharmacie sur ton compte Mobile Money, quand tu veux, près de chez toi'**
  String get courierPaidByPharmacy;

  /// No description provided for @courierPaidByPharmacyShort.
  ///
  /// In fr, this message translates to:
  /// **'payés par la pharmacie sur ton compte Mobile Money'**
  String get courierPaidByPharmacyShort;

  /// No description provided for @courierPaidOnYourWallet.
  ///
  /// In fr, this message translates to:
  /// **'Payée par la pharmacie sur ton compte Mobile Money.'**
  String get courierPaidOnYourWallet;

  /// No description provided for @courierPaidRides.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{aucune course payée} =1{1 course payée} other{{count} courses payées}}'**
  String courierPaidRides(int count);

  /// No description provided for @courierPayByCashPay.
  ///
  /// In fr, this message translates to:
  /// **'Payer {amount} par CashPay'**
  String courierPayByCashPay(String amount);

  /// No description provided for @courierPending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get courierPending;

  /// No description provided for @courierPeopleWaiting.
  ///
  /// In fr, this message translates to:
  /// **'personnes attendent Honam à {city}, coursiers et patients'**
  String courierPeopleWaiting(String city);

  /// No description provided for @courierPerRide.
  ///
  /// In fr, this message translates to:
  /// **'{amount} par course'**
  String courierPerRide(String amount);

  /// No description provided for @courierPharmacyWrote.
  ///
  /// In fr, this message translates to:
  /// **'Ce qu’a écrit la pharmacie'**
  String get courierPharmacyWrote;

  /// No description provided for @courierPickedUpAt.
  ///
  /// In fr, this message translates to:
  /// **'Colis retiré {when}'**
  String courierPickedUpAt(String when);

  /// No description provided for @courierPickupAt.
  ///
  /// In fr, this message translates to:
  /// **'Retrait : {pharmacy}'**
  String courierPickupAt(String pharmacy);

  /// No description provided for @courierPlusRides.
  ///
  /// In fr, this message translates to:
  /// **'+{count} courses'**
  String courierPlusRides(int count);

  /// No description provided for @courierPositionShared.
  ///
  /// In fr, this message translates to:
  /// **'Ta position est partagée avec {name} et la pharmacie jusqu’à la remise.'**
  String courierPositionShared(String name);

  /// No description provided for @courierProblem.
  ///
  /// In fr, this message translates to:
  /// **'Un problème ?'**
  String get courierProblem;

  /// No description provided for @courierProblemDuringRide.
  ///
  /// In fr, this message translates to:
  /// **'Un problème pendant la course ?'**
  String get courierProblemDuringRide;

  /// No description provided for @courierProposeToFriend.
  ///
  /// In fr, this message translates to:
  /// **'Proposer à un ami'**
  String get courierProposeToFriend;

  /// No description provided for @courierProposedFirst.
  ///
  /// In fr, this message translates to:
  /// **'Proposée d’abord à toi : {pharmacy} t’a invité'**
  String courierProposedFirst(String pharmacy);

  /// No description provided for @courierQueenUnlocked.
  ///
  /// In fr, this message translates to:
  /// **'Débloqué : aucun défaut le mois dernier'**
  String get courierQueenUnlocked;

  /// No description provided for @courierQuestionOf.
  ///
  /// In fr, this message translates to:
  /// **'Question {index} sur {total}'**
  String courierQuestionOf(int index, int total);

  /// No description provided for @courierQuiz1.
  ///
  /// In fr, this message translates to:
  /// **'Le patient veut te payer la course en espèces. Que fais-tu ?'**
  String get courierQuiz1;

  /// No description provided for @courierQuiz1Right.
  ///
  /// In fr, this message translates to:
  /// **'Je refuse : la pharmacie me paie'**
  String get courierQuiz1Right;

  /// No description provided for @courierQuiz1Wrong.
  ///
  /// In fr, this message translates to:
  /// **'J’accepte, c’est plus simple'**
  String get courierQuiz1Wrong;

  /// No description provided for @courierQuiz2.
  ///
  /// In fr, this message translates to:
  /// **'Le patient te demande d’ouvrir le colis. Que fais-tu ?'**
  String get courierQuiz2;

  /// No description provided for @courierQuiz2Right.
  ///
  /// In fr, this message translates to:
  /// **'Le colis reste fermé : il l’ouvre après la remise'**
  String get courierQuiz2Right;

  /// No description provided for @courierQuiz2Wrong.
  ///
  /// In fr, this message translates to:
  /// **'Je l’ouvre devant lui'**
  String get courierQuiz2Wrong;

  /// No description provided for @courierQuiz3.
  ///
  /// In fr, this message translates to:
  /// **'Le patient ne retrouve pas son code. Que fais-tu ?'**
  String get courierQuiz3;

  /// No description provided for @courierQuiz3Right.
  ///
  /// In fr, this message translates to:
  /// **'Je ne remets rien sans le code : il le retrouve dans son application'**
  String get courierQuiz3Right;

  /// No description provided for @courierQuiz3Wrong.
  ///
  /// In fr, this message translates to:
  /// **'Je remets le colis quand même'**
  String get courierQuiz3Wrong;

  /// No description provided for @courierQuizPassed.
  ///
  /// In fr, this message translates to:
  /// **'Quiz réussi : tu connais les règles d’or.'**
  String get courierQuizPassed;

  /// No description provided for @courierQuizRetry.
  ///
  /// In fr, this message translates to:
  /// **'Ce n’est pas la bonne réponse : relis les règles et réessaie.'**
  String get courierQuizRetry;

  /// No description provided for @courierRecommended.
  ///
  /// In fr, this message translates to:
  /// **'Recommandé'**
  String get courierRecommended;

  /// No description provided for @courierReminder.
  ///
  /// In fr, this message translates to:
  /// **'Rappel : le colis reste fermé, tu n’encaisses rien du patient, et c’est le patient qui te donne le code de remise.'**
  String get courierReminder;

  /// No description provided for @courierRequestReview.
  ///
  /// In fr, this message translates to:
  /// **'Demander un réexamen'**
  String get courierRequestReview;

  /// No description provided for @courierResendCode.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code'**
  String get courierResendCode;

  /// No description provided for @courierRetake.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre : {item}'**
  String courierRetake(String item);

  /// No description provided for @courierReturnParcel.
  ///
  /// In fr, this message translates to:
  /// **'Rapporter le colis à la pharmacie'**
  String get courierReturnParcel;

  /// No description provided for @courierReviewNotice.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux demander un réexamen au support. Pendant ce temps, tes discussions, Kory et tes commandes Honam restent accessibles.'**
  String get courierReviewNotice;

  /// No description provided for @courierReviewRequested.
  ///
  /// In fr, this message translates to:
  /// **'Réexamen demandé'**
  String get courierReviewRequested;

  /// No description provided for @courierRides.
  ///
  /// In fr, this message translates to:
  /// **'Courses'**
  String get courierRides;

  /// No description provided for @courierRidesAndDefaults.
  ///
  /// In fr, this message translates to:
  /// **'{rides} courses livrées · {defaults} défaut(s)'**
  String courierRidesAndDefaults(int rides, int defaults);

  /// No description provided for @courierRidesLeftOf.
  ///
  /// In fr, this message translates to:
  /// **'{left} courses restantes sur {total}'**
  String courierRidesLeftOf(int left, int total);

  /// No description provided for @courierRidesPerMonth.
  ///
  /// In fr, this message translates to:
  /// **'{count} courses par mois'**
  String courierRidesPerMonth(int count);

  /// No description provided for @courierRule1.
  ///
  /// In fr, this message translates to:
  /// **'Le colis reste fermé'**
  String get courierRule1;

  /// No description provided for @courierRule1Body.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne vois ni l’ordonnance ni les produits.'**
  String get courierRule1Body;

  /// No description provided for @courierRule2.
  ///
  /// In fr, this message translates to:
  /// **'Tu n’encaisses rien du patient'**
  String get courierRule2;

  /// No description provided for @courierRule2Body.
  ///
  /// In fr, this message translates to:
  /// **'La pharmacie te paie la course sur ton compte Mobile Money.'**
  String get courierRule2Body;

  /// No description provided for @courierRule3.
  ///
  /// In fr, this message translates to:
  /// **'Le code vient du patient'**
  String get courierRule3;

  /// No description provided for @courierRule3Body.
  ///
  /// In fr, this message translates to:
  /// **'Il s’affiche dans son application, à la remise.'**
  String get courierRule3Body;

  /// No description provided for @courierRule4.
  ///
  /// In fr, this message translates to:
  /// **'3 défauts, compte suspendu'**
  String get courierRule4;

  /// No description provided for @courierRule4Body.
  ///
  /// In fr, this message translates to:
  /// **'Avec un recours possible auprès du support.'**
  String get courierRule4Body;

  /// No description provided for @courierRulesAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Règles d’or acceptées'**
  String get courierRulesAccepted;

  /// No description provided for @courierSat.
  ///
  /// In fr, this message translates to:
  /// **'Sam.'**
  String get courierSat;

  /// No description provided for @courierSeeAllPacks.
  ///
  /// In fr, this message translates to:
  /// **'Voir tous les packs'**
  String get courierSeeAllPacks;

  /// No description provided for @courierSeeDefault.
  ///
  /// In fr, this message translates to:
  /// **'Voir le défaut'**
  String get courierSeeDefault;

  /// No description provided for @courierSelfieDone.
  ///
  /// In fr, this message translates to:
  /// **'Selfie pris'**
  String get courierSelfieDone;

  /// No description provided for @courierSendCode.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir le code par SMS'**
  String get courierSendCode;

  /// No description provided for @courierSendInvite.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer l’invitation'**
  String get courierSendInvite;

  /// No description provided for @courierSentBody.
  ///
  /// In fr, this message translates to:
  /// **'Le support vérifie ton identité sous 48 h. Tu reçois une notification dès que ton mode coursier est activé.'**
  String get courierSentBody;

  /// No description provided for @courierSentStep1.
  ///
  /// In fr, this message translates to:
  /// **'Inscription envoyée'**
  String get courierSentStep1;

  /// No description provided for @courierSentStep2.
  ///
  /// In fr, this message translates to:
  /// **'Vérification de l’identité'**
  String get courierSentStep2;

  /// No description provided for @courierSentStep3.
  ///
  /// In fr, this message translates to:
  /// **'Mode coursier activé'**
  String get courierSentStep3;

  /// No description provided for @courierSentStep3Body.
  ///
  /// In fr, this message translates to:
  /// **'Tu passes « Disponible » quand tu veux'**
  String get courierSentStep3Body;

  /// No description provided for @courierShareLink.
  ///
  /// In fr, this message translates to:
  /// **'Partager mon lien'**
  String get courierShareLink;

  /// No description provided for @courierShoot.
  ///
  /// In fr, this message translates to:
  /// **'Photographier {side}'**
  String courierShoot(String side);

  /// No description provided for @courierShotDone.
  ///
  /// In fr, this message translates to:
  /// **'{side} · pris'**
  String courierShotDone(String side);

  /// No description provided for @courierShowOrShare.
  ///
  /// In fr, this message translates to:
  /// **'À montrer, ou à partager en lien'**
  String get courierShowOrShare;

  /// No description provided for @courierSkip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get courierSkip;

  /// No description provided for @courierSlots.
  ///
  /// In fr, this message translates to:
  /// **'Créneaux'**
  String get courierSlots;

  /// No description provided for @courierSmsCode.
  ///
  /// In fr, this message translates to:
  /// **'Code reçu par SMS'**
  String get courierSmsCode;

  /// No description provided for @courierStepBefore.
  ///
  /// In fr, this message translates to:
  /// **'Avant de commencer'**
  String get courierStepBefore;

  /// No description provided for @courierStepIdentity.
  ///
  /// In fr, this message translates to:
  /// **'Ton identité'**
  String get courierStepIdentity;

  /// No description provided for @courierStepOf.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre Win Pokou · étape {step} sur {total}'**
  String courierStepOf(int step, int total);

  /// No description provided for @courierStepRules.
  ///
  /// In fr, this message translates to:
  /// **'Les règles d’or'**
  String get courierStepRules;

  /// No description provided for @courierStepSent.
  ///
  /// In fr, this message translates to:
  /// **'Candidature envoyée'**
  String get courierStepSent;

  /// No description provided for @courierStepWallet.
  ///
  /// In fr, this message translates to:
  /// **'Où recevoir tes gains'**
  String get courierStepWallet;

  /// No description provided for @courierStepZones.
  ///
  /// In fr, this message translates to:
  /// **'Tes zones et tes créneaux'**
  String get courierStepZones;

  /// No description provided for @courierSun.
  ///
  /// In fr, this message translates to:
  /// **'Dim.'**
  String get courierSun;

  /// No description provided for @courierSuspendedLead.
  ///
  /// In fr, this message translates to:
  /// **'Tu as reçu {count} défauts confirmés. Tu ne reçois plus de courses.'**
  String courierSuspendedLead(int count);

  /// No description provided for @courierSuspendedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte coursier suspendu'**
  String get courierSuspendedTitle;

  /// No description provided for @courierSuspensionScope.
  ///
  /// In fr, this message translates to:
  /// **'La suspension ne touche que le mode coursier, pas ton compte Pokou.'**
  String get courierSuspensionScope;

  /// No description provided for @courierSwitchTo.
  ///
  /// In fr, this message translates to:
  /// **'Passer à {pack} · {amount}'**
  String courierSwitchTo(String pack, String amount);

  /// No description provided for @courierTakeSelfie.
  ///
  /// In fr, this message translates to:
  /// **'Prendre un selfie'**
  String get courierTakeSelfie;

  /// No description provided for @courierThePatient.
  ///
  /// In fr, this message translates to:
  /// **'le patient'**
  String get courierThePatient;

  /// No description provided for @courierThenWinPokou.
  ///
  /// In fr, this message translates to:
  /// **'Ensuite, l’adhésion Win Pokou'**
  String get courierThenWinPokou;

  /// No description provided for @courierThenWinPokouCaption.
  ///
  /// In fr, this message translates to:
  /// **'Plus un pack de courses, au choix'**
  String get courierThenWinPokouCaption;

  /// No description provided for @courierThirdDefault.
  ///
  /// In fr, this message translates to:
  /// **'Au 3e défaut confirmé, ton compte coursier est suspendu.'**
  String get courierThirdDefault;

  /// No description provided for @courierThisMonth.
  ///
  /// In fr, this message translates to:
  /// **'Ce mois-ci avec Pokou'**
  String get courierThisMonth;

  /// No description provided for @courierThu.
  ///
  /// In fr, this message translates to:
  /// **'Jeu.'**
  String get courierThu;

  /// No description provided for @courierToComplete.
  ///
  /// In fr, this message translates to:
  /// **'Candidature à compléter'**
  String get courierToComplete;

  /// No description provided for @courierToPay.
  ///
  /// In fr, this message translates to:
  /// **'À payer'**
  String get courierToPay;

  /// No description provided for @courierToRedo.
  ///
  /// In fr, this message translates to:
  /// **'À reprendre'**
  String get courierToRedo;

  /// No description provided for @courierTooYoung.
  ///
  /// In fr, this message translates to:
  /// **'Le mode coursier n’est pas accessible avant 18 ans.'**
  String get courierTooYoung;

  /// No description provided for @courierTransportBikeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vélo'**
  String get courierTransportBikeTitle;

  /// No description provided for @courierTransportMotoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Moto'**
  String get courierTransportMotoTitle;

  /// No description provided for @courierTransportNote.
  ///
  /// In fr, this message translates to:
  /// **'Les courses proposées tiennent compte de ton moyen de transport. Le mode coursier n’est pas accessible avant 18 ans.'**
  String get courierTransportNote;

  /// No description provided for @courierTransportWalkTitle.
  ///
  /// In fr, this message translates to:
  /// **'À pied'**
  String get courierTransportWalkTitle;

  /// No description provided for @courierTrial.
  ///
  /// In fr, this message translates to:
  /// **'Essai'**
  String get courierTrial;

  /// No description provided for @courierTrialCaption.
  ///
  /// In fr, this message translates to:
  /// **'Dès la validation, sur un mois'**
  String get courierTrialCaption;

  /// No description provided for @courierTrialEndTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton essai est terminé'**
  String get courierTrialEndTitle;

  /// No description provided for @courierTrialLeft.
  ///
  /// In fr, this message translates to:
  /// **'Essai : {left} courses restantes sur {total}'**
  String courierTrialLeft(int left, int total);

  /// No description provided for @courierTrialLeftAfter.
  ///
  /// In fr, this message translates to:
  /// **'Il te restera {count} courses d’essai.'**
  String courierTrialLeftAfter(int count);

  /// No description provided for @courierTrialOffered.
  ///
  /// In fr, this message translates to:
  /// **'{count} courses d’essai offertes'**
  String courierTrialOffered(int count);

  /// No description provided for @courierTrialOfferedBody.
  ///
  /// In fr, this message translates to:
  /// **'Sans adhésion ni pack, sur un mois. Tes premières courses portent sur des commandes de moins de 15 000 FCFA.'**
  String get courierTrialOfferedBody;

  /// No description provided for @courierTrialRides.
  ///
  /// In fr, this message translates to:
  /// **'{count} courses offertes'**
  String courierTrialRides(int count);

  /// No description provided for @courierTrialWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Dès l’activation, {count} courses d’essai t’attendent, sans adhésion ni pack.'**
  String courierTrialWaiting(int count);

  /// No description provided for @courierTtc.
  ///
  /// In fr, this message translates to:
  /// **'{amount} TTC'**
  String courierTtc(String amount);

  /// No description provided for @courierTue.
  ///
  /// In fr, this message translates to:
  /// **'Mar.'**
  String get courierTue;

  /// No description provided for @courierUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Indisponible'**
  String get courierUnavailable;

  /// No description provided for @courierUnavailableBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne reçois pas de courses. Passe « Disponible » quand tu veux livrer.'**
  String get courierUnavailableBody;

  /// No description provided for @courierUnderstood.
  ///
  /// In fr, this message translates to:
  /// **'J’ai compris'**
  String get courierUnderstood;

  /// No description provided for @courierUntil.
  ///
  /// In fr, this message translates to:
  /// **'jusqu’au {when}'**
  String courierUntil(String when);

  /// No description provided for @courierUpToKm.
  ///
  /// In fr, this message translates to:
  /// **'jusqu’à {km} km'**
  String courierUpToKm(String km);

  /// No description provided for @courierValidateHandover.
  ///
  /// In fr, this message translates to:
  /// **'Valider la remise'**
  String get courierValidateHandover;

  /// No description provided for @courierWaitingOnSite.
  ///
  /// In fr, this message translates to:
  /// **'Attente sur place'**
  String get courierWaitingOnSite;

  /// No description provided for @courierWaitlistHelps.
  ///
  /// In fr, this message translates to:
  /// **'Ces inscriptions aident Pokou à choisir les prochaines villes.'**
  String get courierWaitlistHelps;

  /// No description provided for @courierWaitlistJoined.
  ///
  /// In fr, this message translates to:
  /// **'Tu seras prévenu'**
  String get courierWaitlistJoined;

  /// No description provided for @courierWallet.
  ///
  /// In fr, this message translates to:
  /// **'Compte Mobile Money'**
  String get courierWallet;

  /// No description provided for @courierWalletLabel.
  ///
  /// In fr, this message translates to:
  /// **'Compte Mobile Money {wallet}'**
  String courierWalletLabel(String wallet);

  /// No description provided for @courierWalletNotice.
  ///
  /// In fr, this message translates to:
  /// **'Les pharmacies te paient directement sur ce compte Mobile Money après chaque livraison. Pokou ne touche jamais cet argent.'**
  String get courierWalletNotice;

  /// No description provided for @courierWalletNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro du compte Mobile Money'**
  String get courierWalletNumber;

  /// No description provided for @courierWalletVerified.
  ///
  /// In fr, this message translates to:
  /// **'Numéro vérifié par SMS.'**
  String get courierWalletVerified;

  /// No description provided for @courierWed.
  ///
  /// In fr, this message translates to:
  /// **'Mer.'**
  String get courierWed;

  /// No description provided for @courierWelcomeBody.
  ///
  /// In fr, this message translates to:
  /// **'Ton identité est vérifiée, {name}. Ton mode coursier est activé.'**
  String courierWelcomeBody(String name);

  /// No description provided for @courierWelcomeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue chez les coursiers'**
  String get courierWelcomeTitle;

  /// No description provided for @courierWhatItCosts.
  ///
  /// In fr, this message translates to:
  /// **'Ce que ça coûte'**
  String get courierWhatItCosts;

  /// No description provided for @courierWhenAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Quand es-tu souvent disponible ?'**
  String get courierWhenAvailable;

  /// No description provided for @courierWriteToPatient.
  ///
  /// In fr, this message translates to:
  /// **'Écrire à {name}'**
  String courierWriteToPatient(String name);

  /// No description provided for @courierYouEarn.
  ///
  /// In fr, this message translates to:
  /// **'Tu gagnes'**
  String get courierYouEarn;

  /// No description provided for @courierYouNeed.
  ///
  /// In fr, this message translates to:
  /// **'Il faut'**
  String get courierYouNeed;

  /// No description provided for @courierYourCode.
  ///
  /// In fr, this message translates to:
  /// **'Ton code'**
  String get courierYourCode;

  /// No description provided for @courierYourCodeIs.
  ///
  /// In fr, this message translates to:
  /// **'Ton code : {code}'**
  String courierYourCodeIs(String code);

  /// No description provided for @courierYourMessage.
  ///
  /// In fr, this message translates to:
  /// **'Ton message, modifiable'**
  String get courierYourMessage;

  /// No description provided for @courierYourReferrals.
  ///
  /// In fr, this message translates to:
  /// **'Tes filleuls'**
  String get courierYourReferrals;

  /// No description provided for @courierZones.
  ///
  /// In fr, this message translates to:
  /// **'Zones'**
  String get courierZones;

  /// No description provided for @courierZonesAndSlots.
  ///
  /// In fr, this message translates to:
  /// **'Zones et créneaux'**
  String get courierZonesAndSlots;

  /// No description provided for @courierZonesNotice.
  ///
  /// In fr, this message translates to:
  /// **'Ces choix servent à te proposer des courses. Tu restes libre : seul le bouton « Disponible » compte.'**
  String get courierZonesNotice;

  /// No description provided for @courierZonesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Quartiers où tu livres'**
  String get courierZonesTitle;

  /// No description provided for @courierRideReleased.
  ///
  /// In fr, this message translates to:
  /// **'La course est rendue à la pharmacie, qui la réattribue. Ce n’est pas un défaut.'**
  String get courierRideReleased;

  /// No description provided for @courierParcelReturned.
  ///
  /// In fr, this message translates to:
  /// **'Colis à rapporter fermé à la pharmacie. Ce n’est pas un défaut.'**
  String get courierParcelReturned;

  /// No description provided for @courierBecomeHonam.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre Win Pokou'**
  String get courierBecomeHonam;

  /// No description provided for @courierOfferSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Payé à chaque course, près de chez toi'**
  String get courierOfferSubtitle;

  /// No description provided for @courierLaunchShort.
  ///
  /// In fr, this message translates to:
  /// **'Lancement · adhésion offerte'**
  String get courierLaunchShort;

  /// No description provided for @courierTrialRidesLeftShort.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 course d’essai restante} other{{count} courses d’essai restantes}}'**
  String courierTrialRidesLeftShort(int count);

  /// No description provided for @courierBannerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Gagne dès 1 000 FCFA par course'**
  String get courierBannerTitle;

  /// No description provided for @courierDiscover.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir'**
  String get courierDiscover;

  /// No description provided for @courierAfterDelivery.
  ///
  /// In fr, this message translates to:
  /// **'Livrée par {who}. Toi aussi, tu peux livrer pour Honam quand tu veux.'**
  String courierAfterDelivery(String who);

  /// No description provided for @courierLearnMore.
  ///
  /// In fr, this message translates to:
  /// **'En savoir plus'**
  String get courierLearnMore;

  /// No description provided for @courierDontPropose.
  ///
  /// In fr, this message translates to:
  /// **'Ne plus me proposer'**
  String get courierDontPropose;

  /// No description provided for @courierByAt.
  ///
  /// In fr, this message translates to:
  /// **'{name} {when}'**
  String courierByAt(String name, String when);

  /// No description provided for @forwardTitle.
  ///
  /// In fr, this message translates to:
  /// **'Transférer à…'**
  String get forwardTitle;

  /// No description provided for @forwardLimit.
  ///
  /// In fr, this message translates to:
  /// **'Jusqu\'à 5 discussions'**
  String get forwardLimit;

  /// No description provided for @forwardSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get forwardSearch;

  /// No description provided for @forwardRecent.
  ///
  /// In fr, this message translates to:
  /// **'Récentes'**
  String get forwardRecent;

  /// No description provided for @forwardContacts.
  ///
  /// In fr, this message translates to:
  /// **'Contacts'**
  String get forwardContacts;

  /// No description provided for @forwardGroup.
  ///
  /// In fr, this message translates to:
  /// **'Groupe'**
  String get forwardGroup;

  /// No description provided for @forwardNote.
  ///
  /// In fr, this message translates to:
  /// **'Le message porte la mention « Transféré ». Envoyé plus de 5 fois, il devient « Transféré plusieurs fois ».'**
  String get forwardNote;

  /// No description provided for @forwardSendTo.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Choisis jusqu\'à 5 discussions} =1{Envoyer à 1 discussion} other{Envoyer à {count} discussions}}'**
  String forwardSendTo(int count);

  /// No description provided for @forwardMaxReached.
  ///
  /// In fr, this message translates to:
  /// **'5 discussions au maximum.'**
  String get forwardMaxReached;

  /// No description provided for @forwardDone.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Transféré à 1 discussion.} other{Transféré à {count} discussions.}}'**
  String forwardDone(int count);

  /// No description provided for @forwardPartial.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Transfert impossible vers 1 discussion.} other{Transfert impossible vers {count} discussions.}}'**
  String forwardPartial(int count);

  /// No description provided for @forwardedLabel.
  ///
  /// In fr, this message translates to:
  /// **'Transféré'**
  String get forwardedLabel;

  /// No description provided for @forwardedManyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Transféré plusieurs fois'**
  String get forwardedManyLabel;

  /// No description provided for @contactAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Disponible'**
  String get contactAvailable;

  /// No description provided for @reportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signaler {name}'**
  String reportTitle(String name);

  /// No description provided for @reportGroup.
  ///
  /// In fr, this message translates to:
  /// **'Signaler le groupe'**
  String get reportGroup;

  /// No description provided for @reportReasonScam.
  ///
  /// In fr, this message translates to:
  /// **'Arnaque ou demande d\'argent'**
  String get reportReasonScam;

  /// No description provided for @reportReasonImpersonation.
  ///
  /// In fr, this message translates to:
  /// **'Se fait passer pour quelqu\'un'**
  String get reportReasonImpersonation;

  /// No description provided for @reportReasonSpam.
  ///
  /// In fr, this message translates to:
  /// **'Spam ou publicité'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonShocking.
  ///
  /// In fr, this message translates to:
  /// **'Contenu choquant'**
  String get reportReasonShocking;

  /// No description provided for @reportReasonOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get reportReasonOther;

  /// No description provided for @reportNote.
  ///
  /// In fr, this message translates to:
  /// **'Ton signalement part au support de Pokou avec le motif choisi. Les messages ne sont joints que si tu coches la case ci-dessous.'**
  String get reportNote;

  /// No description provided for @reportAttachConsent.
  ///
  /// In fr, this message translates to:
  /// **'Joindre les 5 derniers messages de cette discussion pour aider le support à vérifier (ils seront déchiffrés sur ton téléphone et transmis au support de façon chiffrée)'**
  String get reportAttachConsent;

  /// No description provided for @reportAlsoBlock.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer aussi ce numéro'**
  String get reportAlsoBlock;

  /// No description provided for @reportSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le signalement'**
  String get reportSend;

  /// No description provided for @reportSent.
  ///
  /// In fr, this message translates to:
  /// **'Signalement envoyé. Merci.'**
  String get reportSent;

  /// No description provided for @reportSentBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Signalement envoyé, numéro bloqué.'**
  String get reportSentBlocked;

  /// No description provided for @reportFailed.
  ///
  /// In fr, this message translates to:
  /// **'Signalement non envoyé — vérifie ta connexion.'**
  String get reportFailed;

  /// No description provided for @blockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contacts bloqués'**
  String get blockedTitle;

  /// No description provided for @blockedCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune personne} =1{1 personne} other{{count} personnes}}'**
  String blockedCount(int count);

  /// No description provided for @blockedEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Tu n\'as bloqué personne.'**
  String get blockedEmpty;

  /// No description provided for @blockedInfo.
  ///
  /// In fr, this message translates to:
  /// **'Une personne bloquée ne peut ni t\'appeler ni t\'écrire. Elle ne voit plus ta photo, ton « Vu à » ni tes statuts. Elle n\'est pas prévenue.'**
  String get blockedInfo;

  /// No description provided for @blockedGroupsNote.
  ///
  /// In fr, this message translates to:
  /// **'Le blocage vaut aussi dans les groupes en commun : tu ne reçois plus ses appels de groupe.'**
  String get blockedGroupsNote;

  /// No description provided for @blockedAdd.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer un contact'**
  String get blockedAdd;

  /// No description provided for @blockedUnblock.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer'**
  String get blockedUnblock;

  /// No description provided for @blockedUnblocked.
  ///
  /// In fr, this message translates to:
  /// **'{name} est débloqué.'**
  String blockedUnblocked(String name);

  /// No description provided for @blockedOn.
  ///
  /// In fr, this message translates to:
  /// **'Bloqué le {date}'**
  String blockedOn(String date);

  /// No description provided for @blockedOnAfterReport.
  ///
  /// In fr, this message translates to:
  /// **'Bloqué le {date} · après un signalement'**
  String blockedOnAfterReport(String date);

  /// No description provided for @unknownSenderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce numéro n\'est pas dans tes contacts'**
  String get unknownSenderTitle;

  /// No description provided for @unknownSenderBody.
  ///
  /// In fr, this message translates to:
  /// **'Le nom affiché est choisi par l\'expéditeur : il n\'est pas vérifié. Pokou ne te demandera jamais ton code secret ni de l\'argent.'**
  String get unknownSenderBody;

  /// No description provided for @unknownSenderSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Pas dans tes contacts'**
  String get unknownSenderSubtitle;

  /// No description provided for @unknownSenderBlock.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer'**
  String get unknownSenderBlock;

  /// No description provided for @unknownSenderReport.
  ///
  /// In fr, this message translates to:
  /// **'Signaler'**
  String get unknownSenderReport;

  /// No description provided for @unknownSenderAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get unknownSenderAdd;

  /// No description provided for @secretCodeAlertTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce message demande un code secret.'**
  String get secretCodeAlertTitle;

  /// No description provided for @secretCodeAlertBody.
  ///
  /// In fr, this message translates to:
  /// **'Ne le donne jamais, même à un agent.'**
  String get secretCodeAlertBody;

  /// No description provided for @convEditWindow.
  ///
  /// In fr, this message translates to:
  /// **'{minutes, plural, =1{Pendant 1 minute après l\'envoi} other{Pendant {minutes} minutes après l\'envoi}}'**
  String convEditWindow(int minutes);

  /// No description provided for @messageInfoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Infos du message'**
  String get messageInfoTitle;

  /// No description provided for @messageInfoSentAt.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé {time}'**
  String messageInfoSentAt(String time);

  /// No description provided for @messageInfoDeliveredAt.
  ///
  /// In fr, this message translates to:
  /// **'Distribué {time}'**
  String messageInfoDeliveredAt(String time);

  /// No description provided for @messageInfoReadAt.
  ///
  /// In fr, this message translates to:
  /// **'Lu {time}'**
  String messageInfoReadAt(String time);

  /// No description provided for @messageInfoSentOnly.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé'**
  String get messageInfoSentOnly;

  /// No description provided for @attachTo.
  ///
  /// In fr, this message translates to:
  /// **'Joindre à {name}'**
  String attachTo(String name);

  /// No description provided for @attachGallery.
  ///
  /// In fr, this message translates to:
  /// **'Galerie'**
  String get attachGallery;

  /// No description provided for @attachCamera.
  ///
  /// In fr, this message translates to:
  /// **'Caméra'**
  String get attachCamera;

  /// No description provided for @attachPoll.
  ///
  /// In fr, this message translates to:
  /// **'Sondage'**
  String get attachPoll;

  /// No description provided for @attachKory.
  ///
  /// In fr, this message translates to:
  /// **'Cagnotte Kory'**
  String get attachKory;

  /// No description provided for @attachKoryGroupsOnly.
  ///
  /// In fr, this message translates to:
  /// **'La cagnotte se crée seulement dans un groupe.'**
  String get attachKoryGroupsOnly;

  /// No description provided for @chatsMenuDirectChat.
  ///
  /// In fr, this message translates to:
  /// **'Discussion à deux'**
  String get chatsMenuDirectChat;

  /// No description provided for @chatsMenuGroupChat.
  ///
  /// In fr, this message translates to:
  /// **'Groupe'**
  String get chatsMenuGroupChat;

  /// No description provided for @chatsPinHint.
  ///
  /// In fr, this message translates to:
  /// **'Trois discussions épinglées au maximum'**
  String get chatsPinHint;

  /// No description provided for @chatsAddFavorite.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter aux favoris'**
  String get chatsAddFavorite;

  /// No description provided for @chatsRemoveFavorite.
  ///
  /// In fr, this message translates to:
  /// **'Retirer des favoris'**
  String get chatsRemoveFavorite;

  /// No description provided for @chatsFavoriteHint.
  ///
  /// In fr, this message translates to:
  /// **'Retrouve-la dans le filtre « Favoris »'**
  String get chatsFavoriteHint;

  /// No description provided for @chatsArchiveHint.
  ///
  /// In fr, this message translates to:
  /// **'Elle quitte la liste sans être supprimée'**
  String get chatsArchiveHint;

  /// No description provided for @archivedScreenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Archivées'**
  String get archivedScreenTitle;

  /// No description provided for @archivedScreenCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucune discussion} =1{1 discussion} other{{count} discussions}}'**
  String archivedScreenCount(int count);

  /// No description provided for @archivedScreenNote.
  ///
  /// In fr, this message translates to:
  /// **'Une discussion archivée reste ici quand un message arrive. Son contenu et le mode preuve ne changent pas.'**
  String get archivedScreenNote;

  /// No description provided for @archivedScreenHelpTitle.
  ///
  /// In fr, this message translates to:
  /// **'Appui long sur une discussion'**
  String get archivedScreenHelpTitle;

  /// No description provided for @archivedScreenUnarchive.
  ///
  /// In fr, this message translates to:
  /// **'Désarchiver'**
  String get archivedScreenUnarchive;

  /// No description provided for @archivedScreenAddFavorite.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter aux favoris'**
  String get archivedScreenAddFavorite;

  /// No description provided for @archivedScreenEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune discussion archivée.'**
  String get archivedScreenEmpty;

  /// No description provided for @callGroupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Appel de groupe'**
  String get callGroupTitle;

  /// No description provided for @callParticipants.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 participant} other{{count} participants}}'**
  String callParticipants(int count);

  /// No description provided for @callSpeaking.
  ///
  /// In fr, this message translates to:
  /// **'{name} parle'**
  String callSpeaking(String name);

  /// No description provided for @callPoorNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Réseau faible. L\'appel continue.'**
  String get callPoorNetwork;

  /// No description provided for @callPoorNetworkVideoPaused.
  ///
  /// In fr, this message translates to:
  /// **'Réseau faible. La vidéo de {name} est en pause, l\'appel continue en audio.'**
  String callPoorNetworkVideoPaused(String name);

  /// No description provided for @callMinimize.
  ///
  /// In fr, this message translates to:
  /// **'Réduire'**
  String get callMinimize;

  /// No description provided for @callFlipShort.
  ///
  /// In fr, this message translates to:
  /// **'Retourner'**
  String get callFlipShort;

  /// No description provided for @callVideoShort.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo'**
  String get callVideoShort;

  /// No description provided for @callQuit.
  ///
  /// In fr, this message translates to:
  /// **'Quitter'**
  String get callQuit;

  /// No description provided for @callHangUpShort.
  ///
  /// In fr, this message translates to:
  /// **'Raccrocher'**
  String get callHangUpShort;

  /// No description provided for @callIncomingAudioTitle.
  ///
  /// In fr, this message translates to:
  /// **'Appel audio entrant'**
  String get callIncomingAudioTitle;

  /// No description provided for @callIncomingVideoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Appel vidéo entrant'**
  String get callIncomingVideoTitle;

  /// No description provided for @callIncomingPokouAudio.
  ///
  /// In fr, this message translates to:
  /// **'Pokou · appel audio'**
  String get callIncomingPokouAudio;

  /// No description provided for @callIncomingPokouVideo.
  ///
  /// In fr, this message translates to:
  /// **'Pokou · appel vidéo'**
  String get callIncomingPokouVideo;

  /// No description provided for @callReplyWithMessage.
  ///
  /// In fr, this message translates to:
  /// **'Répondre par message'**
  String get callReplyWithMessage;

  /// No description provided for @callReplyCallBack.
  ///
  /// In fr, this message translates to:
  /// **'Je te rappelle'**
  String get callReplyCallBack;

  /// No description provided for @callReplyCantTalk.
  ///
  /// In fr, this message translates to:
  /// **'Je ne peux pas parler'**
  String get callReplyCantTalk;

  /// No description provided for @callReplyWriteMe.
  ///
  /// In fr, this message translates to:
  /// **'Écris-moi'**
  String get callReplyWriteMe;

  /// No description provided for @callReplyFailed.
  ///
  /// In fr, this message translates to:
  /// **'Message non envoyé — l\'appel a été refusé.'**
  String get callReplyFailed;

  /// No description provided for @callDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get callDecline;

  /// No description provided for @callAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get callAccept;

  /// No description provided for @callsSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un nom'**
  String get callsSearchHint;

  /// No description provided for @callsIncoming.
  ///
  /// In fr, this message translates to:
  /// **'Entrant'**
  String get callsIncoming;

  /// No description provided for @callsOutgoing.
  ///
  /// In fr, this message translates to:
  /// **'Sortant'**
  String get callsOutgoing;

  /// No description provided for @callsGroupAudio.
  ///
  /// In fr, this message translates to:
  /// **'Audio de groupe'**
  String get callsGroupAudio;

  /// No description provided for @callsGroupVideo.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo de groupe'**
  String get callsGroupVideo;

  /// No description provided for @callsPeople.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 personne} other{{count} personnes}}'**
  String callsPeople(int count);

  /// No description provided for @callsDurationSeconds.
  ///
  /// In fr, this message translates to:
  /// **'{seconds} s'**
  String callsDurationSeconds(int seconds);

  /// No description provided for @callsDurationMinutes.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min'**
  String callsDurationMinutes(int minutes);

  /// No description provided for @callsDurationMinSec.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min {seconds}'**
  String callsDurationMinSec(int minutes, String seconds);

  /// No description provided for @offlineMessagesWillSend.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion. Tes messages partiront dès le retour du réseau.'**
  String get offlineMessagesWillSend;

  /// No description provided for @groupInfoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Infos du groupe'**
  String get groupInfoTitle;

  /// No description provided for @groupInfoSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Groupe · 1 membre} other{Groupe · {count} membres}}'**
  String groupInfoSubtitle(int count);

  /// No description provided for @groupInfoAudio.
  ///
  /// In fr, this message translates to:
  /// **'Audio'**
  String get groupInfoAudio;

  /// No description provided for @groupInfoVideo.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo'**
  String get groupInfoVideo;

  /// No description provided for @groupInfoAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get groupInfoAdd;

  /// No description provided for @groupInfoProofOn.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve : activé'**
  String get groupInfoProofOn;

  /// No description provided for @groupInfoProofOff.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve : désactivé'**
  String get groupInfoProofOff;

  /// No description provided for @groupInfoProofHint.
  ///
  /// In fr, this message translates to:
  /// **'Tout membre titulaire du badge peut l\'activer'**
  String get groupInfoProofHint;

  /// No description provided for @groupInfoProofEnable.
  ///
  /// In fr, this message translates to:
  /// **'Activer'**
  String get groupInfoProofEnable;

  /// No description provided for @groupInfoProofDisable.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver'**
  String get groupInfoProofDisable;

  /// No description provided for @groupInfoInviteHint.
  ///
  /// In fr, this message translates to:
  /// **'Révocable à tout moment, réservé aux administrateurs'**
  String get groupInfoInviteHint;

  /// No description provided for @groupInfoMessage.
  ///
  /// In fr, this message translates to:
  /// **'Écrire à {name}'**
  String groupInfoMessage(String name);

  /// No description provided for @groupSettingsMembers.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get groupSettingsMembers;

  /// No description provided for @groupSettingsAdmins.
  ///
  /// In fr, this message translates to:
  /// **'Administrateurs'**
  String get groupSettingsAdmins;

  /// No description provided for @groupSettingsMe.
  ///
  /// In fr, this message translates to:
  /// **'toi'**
  String get groupSettingsMe;

  /// No description provided for @groupSettingsProof.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve'**
  String get groupSettingsProof;

  /// No description provided for @groupSettingsProofOn.
  ///
  /// In fr, this message translates to:
  /// **'Activé'**
  String get groupSettingsProofOn;

  /// No description provided for @groupSettingsProofOff.
  ///
  /// In fr, this message translates to:
  /// **'Désactivé'**
  String get groupSettingsProofOff;

  /// No description provided for @groupKoryOngoing.
  ///
  /// In fr, this message translates to:
  /// **'Cagnotte en cours · {title}'**
  String groupKoryOngoing(String title);

  /// No description provided for @groupKoryProgress.
  ///
  /// In fr, this message translates to:
  /// **'{collected} sur {goal} FCFA'**
  String groupKoryProgress(String collected, String goal);

  /// No description provided for @groupKoryCollected.
  ///
  /// In fr, this message translates to:
  /// **'{collected} FCFA confirmés'**
  String groupKoryCollected(String collected);

  /// No description provided for @groupKoryCloses.
  ///
  /// In fr, this message translates to:
  /// **'clôture le {date}'**
  String groupKoryCloses(String date);

  /// No description provided for @contactNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get contactNotifications;

  /// No description provided for @contactNotificationsOn.
  ///
  /// In fr, this message translates to:
  /// **'Activées'**
  String get contactNotificationsOn;

  /// No description provided for @contactNotificationsMuted.
  ///
  /// In fr, this message translates to:
  /// **'En sourdine'**
  String get contactNotificationsMuted;

  /// No description provided for @contactInfoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Infos du contact'**
  String get contactInfoTitle;

  /// No description provided for @composerWriteHint.
  ///
  /// In fr, this message translates to:
  /// **'Écrire un message…'**
  String get composerWriteHint;

  /// No description provided for @newChatOnPokouCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun contact sur Pokou} =1{1 contact sur Pokou} other{{count} contacts sur Pokou}}'**
  String newChatOnPokouCount(int count);

  /// No description provided for @newChatNewGroupHint.
  ///
  /// In fr, this message translates to:
  /// **'Réunis tes proches dans une discussion'**
  String get newChatNewGroupHint;

  /// No description provided for @newChatInviteRow.
  ///
  /// In fr, this message translates to:
  /// **'Inviter sur Pokou'**
  String get newChatInviteRow;

  /// No description provided for @newChatInviteRowHint.
  ///
  /// In fr, this message translates to:
  /// **'Partager un lien d\'invitation'**
  String get newChatInviteRowHint;

  /// No description provided for @newChatOnPokouSection.
  ///
  /// In fr, this message translates to:
  /// **'Contacts sur Pokou'**
  String get newChatOnPokouSection;

  /// No description provided for @mentionPickerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mentionner'**
  String get mentionPickerTitle;

  /// No description provided for @statusReplyCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} · Statut'**
  String statusReplyCardTitle(String name);

  /// No description provided for @statusReplyCardMine.
  ///
  /// In fr, this message translates to:
  /// **'Ton statut'**
  String get statusReplyCardMine;

  /// No description provided for @statusReplyUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Ce statut a expiré ou a été supprimé.'**
  String get statusReplyUnavailable;

  /// No description provided for @statusReplyNotice.
  ///
  /// In fr, this message translates to:
  /// **'Ta réponse au statut de {name} est arrivée ici, en privé. Les autres contacts ne la voient pas.'**
  String statusReplyNotice(String name);

  /// No description provided for @proofEditNote.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve est actif. La version d\'origine de ton message restera visible pour vous deux, avec l\'heure de la modification.'**
  String get proofEditNote;

  /// No description provided for @pollKindSingle.
  ///
  /// In fr, this message translates to:
  /// **'Sondage · un seul choix'**
  String get pollKindSingle;

  /// No description provided for @pollKindMultiple.
  ///
  /// In fr, this message translates to:
  /// **'Sondage · plusieurs choix'**
  String get pollKindMultiple;

  /// No description provided for @pollVotes.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun vote} =1{1 vote} other{{count} votes}}'**
  String pollVotes(int count);

  /// No description provided for @pollSeeVotes.
  ///
  /// In fr, this message translates to:
  /// **'Voir les votes'**
  String get pollSeeVotes;

  /// No description provided for @pollVoterUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Un membre'**
  String get pollVoterUnknown;

  /// No description provided for @searchScopeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get searchScopeAll;

  /// No description provided for @searchScopeChats.
  ///
  /// In fr, this message translates to:
  /// **'Discussions'**
  String get searchScopeChats;

  /// No description provided for @searchScopeMessages.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get searchScopeMessages;

  /// No description provided for @searchScopePhotos.
  ///
  /// In fr, this message translates to:
  /// **'Photos'**
  String get searchScopePhotos;

  /// No description provided for @searchScopeLinks.
  ///
  /// In fr, this message translates to:
  /// **'Liens'**
  String get searchScopeLinks;

  /// No description provided for @searchChatsSection.
  ///
  /// In fr, this message translates to:
  /// **'Discussions'**
  String get searchChatsSection;

  /// No description provided for @searchMessagesSection.
  ///
  /// In fr, this message translates to:
  /// **'Messages · {count}'**
  String searchMessagesSection(int count);

  /// No description provided for @searchPhotosSection.
  ///
  /// In fr, this message translates to:
  /// **'Photos · {count}'**
  String searchPhotosSection(int count);

  /// No description provided for @searchLinksSection.
  ///
  /// In fr, this message translates to:
  /// **'Liens · {count}'**
  String searchLinksSection(int count);

  /// No description provided for @searchLastMessage.
  ///
  /// In fr, this message translates to:
  /// **'Dernier message : {text}'**
  String searchLastMessage(String text);

  /// No description provided for @viewerReply.
  ///
  /// In fr, this message translates to:
  /// **'Répondre'**
  String get viewerReply;

  /// No description provided for @viewerForward.
  ///
  /// In fr, this message translates to:
  /// **'Transférer'**
  String get viewerForward;

  /// No description provided for @viewerSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get viewerSave;

  /// No description provided for @viewerReact.
  ///
  /// In fr, this message translates to:
  /// **'Réagir'**
  String get viewerReact;

  /// No description provided for @viewerSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{place} · {when}'**
  String viewerSubtitle(String place, String when);

  /// No description provided for @composerSendTo.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer à {name}'**
  String composerSendTo(String name);

  /// No description provided for @composerCompressedNote.
  ///
  /// In fr, this message translates to:
  /// **'Photos compressées pour économiser tes données.'**
  String get composerCompressedNote;

  /// No description provided for @groupMembersChosen.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun membre choisi} =1{1 membre choisi} other{{count} membres choisis}}'**
  String groupMembersChosen(int count);

  /// No description provided for @groupMembersSection.
  ///
  /// In fr, this message translates to:
  /// **'Membres · {count}'**
  String groupMembersSection(int count);

  /// No description provided for @groupNewAdminsOnly.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les administrateurs modifient le groupe'**
  String get groupNewAdminsOnly;

  /// No description provided for @groupNewAdminsOnlyHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom, photo et description'**
  String get groupNewAdminsOnlyHint;

  /// No description provided for @groupNewInviteHint.
  ///
  /// In fr, this message translates to:
  /// **'Révocable à tout moment'**
  String get groupNewInviteHint;

  /// No description provided for @groupNewFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Tu gères le groupe et peux nommer d\'autres administrateurs. Chaque membre est prévenu de son ajout.'**
  String get groupNewFootnote;

  /// No description provided for @groupNewCreate.
  ///
  /// In fr, this message translates to:
  /// **'Créer le groupe'**
  String get groupNewCreate;

  /// No description provided for @groupNoPokouContacts.
  ///
  /// In fr, this message translates to:
  /// **'Aucun de tes contacts n\'est encore sur Pokou. Invite-les pour créer un groupe.'**
  String get groupNoPokouContacts;

  /// No description provided for @groupCreateSettingsFailed.
  ///
  /// In fr, this message translates to:
  /// **'Groupe créé. La photo ou un réglage n\'a pas pu être appliqué : réessaie depuis Infos du groupe.'**
  String get groupCreateSettingsFailed;

  /// No description provided for @newChatNotOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore sur Pokou'**
  String get newChatNotOnPokou;

  /// No description provided for @reportGroupNamed.
  ///
  /// In fr, this message translates to:
  /// **'Signaler {name}'**
  String reportGroupNamed(String name);

  /// No description provided for @groupLeaveLot1Note.
  ///
  /// In fr, this message translates to:
  /// **'En quittant le groupe, tes messages restent chez les autres membres. Les administrateurs sont prévenus.'**
  String get groupLeaveLot1Note;

  /// No description provided for @offiChatPatientSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Patiente · discussion de la commande'**
  String get offiChatPatientSubtitle;

  /// No description provided for @offiChatPatientNotice.
  ///
  /// In fr, this message translates to:
  /// **'Discussion entre la pharmacie et {patient}. Le coursier ne la voit pas. Les numéros restent masqués.'**
  String offiChatPatientNotice(String patient);

  /// No description provided for @offiChatWithPatient.
  ///
  /// In fr, this message translates to:
  /// **'Écrire à {patient}'**
  String offiChatWithPatient(String patient);

  /// No description provided for @offiPatientWriteToCourier.
  ///
  /// In fr, this message translates to:
  /// **'Écrire à {courier}'**
  String offiPatientWriteToCourier(String courier);

  /// No description provided for @assimeFilters.
  ///
  /// In fr, this message translates to:
  /// **'Filtres'**
  String get assimeFilters;

  /// No description provided for @assimeFiltersCount.
  ///
  /// In fr, this message translates to:
  /// **'Filtres · {count}'**
  String assimeFiltersCount(int count);

  /// No description provided for @assimeFiltersClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get assimeFiltersClear;

  /// No description provided for @assimeFilterCategory.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get assimeFilterCategory;

  /// No description provided for @assimeFilterPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix'**
  String get assimeFilterPrice;

  /// No description provided for @assimeFilterMin.
  ///
  /// In fr, this message translates to:
  /// **'Minimum'**
  String get assimeFilterMin;

  /// No description provided for @assimeFilterMax.
  ///
  /// In fr, this message translates to:
  /// **'Maximum'**
  String get assimeFilterMax;

  /// No description provided for @assimeFilterCondition.
  ///
  /// In fr, this message translates to:
  /// **'État'**
  String get assimeFilterCondition;

  /// No description provided for @assimeConditionNew.
  ///
  /// In fr, this message translates to:
  /// **'Neuf'**
  String get assimeConditionNew;

  /// No description provided for @assimeConditionVeryGood.
  ///
  /// In fr, this message translates to:
  /// **'Très bon état'**
  String get assimeConditionVeryGood;

  /// No description provided for @assimeConditionGood.
  ///
  /// In fr, this message translates to:
  /// **'Bon état'**
  String get assimeConditionGood;

  /// No description provided for @assimeConditionToRepair.
  ///
  /// In fr, this message translates to:
  /// **'À réparer'**
  String get assimeConditionToRepair;

  /// No description provided for @assimeFilterPublished.
  ///
  /// In fr, this message translates to:
  /// **'Publiée'**
  String get assimeFilterPublished;

  /// No description provided for @assimeFilterPublishedAny.
  ///
  /// In fr, this message translates to:
  /// **'Peu importe'**
  String get assimeFilterPublishedAny;

  /// No description provided for @assimeFilterPublishedDays.
  ///
  /// In fr, this message translates to:
  /// **'Moins de {days} jours'**
  String assimeFilterPublishedDays(int days);

  /// No description provided for @assimeFilterCertified.
  ///
  /// In fr, this message translates to:
  /// **'Vendeurs certifiés seulement'**
  String get assimeFilterCertified;

  /// No description provided for @assimeFilterCertifiedSub.
  ///
  /// In fr, this message translates to:
  /// **'Badge Pokou certifié ou Pro'**
  String get assimeFilterCertifiedSub;

  /// No description provided for @assimeFilterApply.
  ///
  /// In fr, this message translates to:
  /// **'Voir les annonces'**
  String get assimeFilterApply;

  /// No description provided for @assimeResultsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} annonces'**
  String assimeResultsCount(int count);

  /// No description provided for @assimeSortRecent.
  ///
  /// In fr, this message translates to:
  /// **'Plus récentes'**
  String get assimeSortRecent;

  /// No description provided for @assimeSortPriceAsc.
  ///
  /// In fr, this message translates to:
  /// **'Prix croissant'**
  String get assimeSortPriceAsc;

  /// No description provided for @assimeSortPriceDesc.
  ///
  /// In fr, this message translates to:
  /// **'Prix décroissant'**
  String get assimeSortPriceDesc;

  /// No description provided for @assimeReportListing.
  ///
  /// In fr, this message translates to:
  /// **'Signaler l’annonce'**
  String get assimeReportListing;

  /// No description provided for @assimeReportScam.
  ///
  /// In fr, this message translates to:
  /// **'Arnaque ou paiement demandé d’avance'**
  String get assimeReportScam;

  /// No description provided for @assimeReportForbidden.
  ///
  /// In fr, this message translates to:
  /// **'Produit interdit'**
  String get assimeReportForbidden;

  /// No description provided for @assimeReportForbiddenSub.
  ///
  /// In fr, this message translates to:
  /// **'Médicament, arme, animal protégé…'**
  String get assimeReportForbiddenSub;

  /// No description provided for @assimeReportCounterfeit.
  ///
  /// In fr, this message translates to:
  /// **'Contrefaçon'**
  String get assimeReportCounterfeit;

  /// No description provided for @assimeReportMisleading.
  ///
  /// In fr, this message translates to:
  /// **'Annonce trompeuse ou déjà vendue'**
  String get assimeReportMisleading;

  /// No description provided for @assimeReportOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre'**
  String get assimeReportOther;

  /// No description provided for @assimeReportNote.
  ///
  /// In fr, this message translates to:
  /// **'Le vendeur n’est pas prévenu de ton signalement. Une annonce signalée plusieurs fois est masquée en attendant la revue.'**
  String get assimeReportNote;

  /// No description provided for @assimeReportSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le signalement'**
  String get assimeReportSend;

  /// No description provided for @assimeReportSent.
  ///
  /// In fr, this message translates to:
  /// **'Merci, ton signalement est transmis à l’équipe Pokou.'**
  String get assimeReportSent;

  /// No description provided for @assimeShareTitle.
  ///
  /// In fr, this message translates to:
  /// **'Partager l’annonce'**
  String get assimeShareTitle;

  /// No description provided for @assimeShareChat.
  ///
  /// In fr, this message translates to:
  /// **'Une discussion'**
  String get assimeShareChat;

  /// No description provided for @assimeShareCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier le lien'**
  String get assimeShareCopy;

  /// No description provided for @assimeShareOther.
  ///
  /// In fr, this message translates to:
  /// **'Autres applis'**
  String get assimeShareOther;

  /// No description provided for @assimeShareCopied.
  ///
  /// In fr, this message translates to:
  /// **'Copié'**
  String get assimeShareCopied;

  /// No description provided for @assimeShareSent.
  ///
  /// In fr, this message translates to:
  /// **'Annonce envoyée à {name}'**
  String assimeShareSent(String name);

  /// No description provided for @assimeShareNote.
  ///
  /// In fr, this message translates to:
  /// **'Hors de Pokou, le lien ouvre un aperçu limité : photo, titre, prix et quartier. Pour écrire au vendeur, il faut Pokou.'**
  String get assimeShareNote;

  /// No description provided for @assimeShareText.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {price} sur Assimé, les petites annonces de Pokou : {link}'**
  String assimeShareText(String name, String price, String link);

  /// No description provided for @assimeShareNoContact.
  ///
  /// In fr, this message translates to:
  /// **'Aucun contact sur Pokou pour l’instant.'**
  String get assimeShareNoContact;

  /// No description provided for @assimePreviewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aperçu'**
  String get assimePreviewTitle;

  /// No description provided for @assimePublishStep.
  ///
  /// In fr, this message translates to:
  /// **'Publier une annonce · étape {step} sur 3'**
  String assimePublishStep(int step);

  /// No description provided for @assimePreviewWhat.
  ///
  /// In fr, this message translates to:
  /// **'Ce que verront les acheteurs.'**
  String get assimePreviewWhat;

  /// No description provided for @assimePreviewExpiry.
  ///
  /// In fr, this message translates to:
  /// **'En ligne 30 jours, puis l’annonce expire ; tu peux la renouveler.'**
  String get assimePreviewExpiry;

  /// No description provided for @assimePreviewPledge.
  ///
  /// In fr, this message translates to:
  /// **'Mon annonce ne contient ni médicament, ni arme, ni contrefaçon, ni animal protégé.'**
  String get assimePreviewPledge;

  /// No description provided for @assimePreviewBoost.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en avant'**
  String get assimePreviewBoost;

  /// No description provided for @assimePreviewBoostSub.
  ///
  /// In fr, this message translates to:
  /// **'Dès 600 FCFA pour 3 jours, en tête des résultats. Tu choisis après la publication.'**
  String get assimePreviewBoostSub;

  /// No description provided for @assimePublishListing.
  ///
  /// In fr, this message translates to:
  /// **'Publier l’annonce'**
  String get assimePublishListing;

  /// No description provided for @assimeSeePreview.
  ///
  /// In fr, this message translates to:
  /// **'Voir l’aperçu'**
  String get assimeSeePreview;

  /// No description provided for @assimeNegotiable.
  ///
  /// In fr, this message translates to:
  /// **'Prix à débattre'**
  String get assimeNegotiable;

  /// No description provided for @assimeNegotiableSub.
  ///
  /// In fr, this message translates to:
  /// **'Le prix s’affiche avec « à débattre »'**
  String get assimeNegotiableSub;

  /// No description provided for @assimeNegotiableTag.
  ///
  /// In fr, this message translates to:
  /// **'à débattre'**
  String get assimeNegotiableTag;

  /// No description provided for @assimeForbiddenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Les médicaments ne se vendent pas sur Assimé'**
  String get assimeForbiddenTitle;

  /// No description provided for @assimeForbiddenBody.
  ///
  /// In fr, this message translates to:
  /// **'Pour un médicament, passe par Honam : une pharmacie te fait un devis et un coursier te le livre.'**
  String get assimeForbiddenBody;

  /// No description provided for @assimeGoHonam.
  ///
  /// In fr, this message translates to:
  /// **'Aller sur Honam'**
  String get assimeGoHonam;

  /// No description provided for @assimeAlsoForbidden.
  ///
  /// In fr, this message translates to:
  /// **'Aussi interdits sur Assimé'**
  String get assimeAlsoForbidden;

  /// No description provided for @assimeForbiddenWeapons.
  ///
  /// In fr, this message translates to:
  /// **'Armes et munitions'**
  String get assimeForbiddenWeapons;

  /// No description provided for @assimeForbiddenCounterfeit.
  ///
  /// In fr, this message translates to:
  /// **'Contrefaçons'**
  String get assimeForbiddenCounterfeit;

  /// No description provided for @assimeForbiddenAnimals.
  ///
  /// In fr, this message translates to:
  /// **'Animaux protégés'**
  String get assimeForbiddenAnimals;

  /// No description provided for @assimeChangeItem.
  ///
  /// In fr, this message translates to:
  /// **'Changer d’article'**
  String get assimeChangeItem;

  /// No description provided for @assimeReviewsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avis sur {name}'**
  String assimeReviewsTitle(String name);

  /// No description provided for @assimeReviewsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} ventes notées'**
  String assimeReviewsCount(int count);

  /// No description provided for @assimeReviewReplyFrom.
  ///
  /// In fr, this message translates to:
  /// **'Réponse de {name} : '**
  String assimeReviewReplyFrom(String name);

  /// No description provided for @assimeReportReview.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un avis'**
  String get assimeReportReview;

  /// No description provided for @assimeReviewReported.
  ///
  /// In fr, this message translates to:
  /// **'Avis signalé à l’équipe Pokou.'**
  String get assimeReviewReported;

  /// No description provided for @assimeSeeReviews.
  ///
  /// In fr, this message translates to:
  /// **'Voir les avis'**
  String get assimeSeeReviews;

  /// No description provided for @assimeNoReviews.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore d’avis. Seul l’acheteur d’une vente confirmée par le vendeur peut noter.'**
  String get assimeNoReviews;

  /// No description provided for @assimeReplyAction.
  ///
  /// In fr, this message translates to:
  /// **'Répondre'**
  String get assimeReplyAction;

  /// No description provided for @assimeReplyHint.
  ///
  /// In fr, this message translates to:
  /// **'Ta réponse, visible de tous'**
  String get assimeReplyHint;

  /// No description provided for @assimeContactSeller.
  ///
  /// In fr, this message translates to:
  /// **'Contacter le vendeur'**
  String get assimeContactSeller;

  /// No description provided for @assimeNoPaymentNotice.
  ///
  /// In fr, this message translates to:
  /// **'Pokou n’encaisse aucun paiement sur Assimé. Vois l’article avant de payer, dans un lieu public.'**
  String get assimeNoPaymentNotice;

  /// No description provided for @assimeSellerListings.
  ///
  /// In fr, this message translates to:
  /// **'{count} annonces'**
  String assimeSellerListings(int count);

  /// No description provided for @assimeRateInvite.
  ///
  /// In fr, this message translates to:
  /// **'{seller} a indiqué que tu as acheté cet article pour {price}.'**
  String assimeRateInvite(String seller, String price);

  /// No description provided for @assimeMyListings.
  ///
  /// In fr, this message translates to:
  /// **'Mes annonces'**
  String get assimeMyListings;

  /// No description provided for @assimeMyListingsSub.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {count} annonces'**
  String assimeMyListingsSub(String name, int count);

  /// No description provided for @assimeTabOnline.
  ///
  /// In fr, this message translates to:
  /// **'En ligne · {count}'**
  String assimeTabOnline(int count);

  /// No description provided for @assimeTabSold.
  ///
  /// In fr, this message translates to:
  /// **'Vendues · {count}'**
  String assimeTabSold(int count);

  /// No description provided for @assimeTabExpired.
  ///
  /// In fr, this message translates to:
  /// **'Expirées · {count}'**
  String assimeTabExpired(int count);

  /// No description provided for @assimeBadgeSponsored.
  ///
  /// In fr, this message translates to:
  /// **'Sponsorisée · {days} j'**
  String assimeBadgeSponsored(int days);

  /// No description provided for @assimeBadgeExpiresIn.
  ///
  /// In fr, this message translates to:
  /// **'Expire dans {days} jours'**
  String assimeBadgeExpiresIn(int days);

  /// No description provided for @assimeBadgeOnline.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get assimeBadgeOnline;

  /// No description provided for @assimeBadgeExpired.
  ///
  /// In fr, this message translates to:
  /// **'Expirée'**
  String get assimeBadgeExpired;

  /// No description provided for @assimeBadgeSold.
  ///
  /// In fr, this message translates to:
  /// **'Vendue'**
  String get assimeBadgeSold;

  /// No description provided for @assimeStatsLine.
  ///
  /// In fr, this message translates to:
  /// **'{views} vues · {favorites} favoris · {messages} messages'**
  String assimeStatsLine(int views, int favorites, int messages);

  /// No description provided for @assimeMarkSold.
  ///
  /// In fr, this message translates to:
  /// **'Marquer vendue'**
  String get assimeMarkSold;

  /// No description provided for @assimeRenew.
  ///
  /// In fr, this message translates to:
  /// **'Renouveler'**
  String get assimeRenew;

  /// No description provided for @assimeRenewed.
  ///
  /// In fr, this message translates to:
  /// **'Annonce renouvelée pour 30 jours.'**
  String get assimeRenewed;

  /// No description provided for @assimePromote.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en avant'**
  String get assimePromote;

  /// No description provided for @assimeStatsPrivate.
  ///
  /// In fr, this message translates to:
  /// **'Les vues et les favoris ne sont visibles que de toi.'**
  String get assimeStatsPrivate;

  /// No description provided for @assimePublishCta.
  ///
  /// In fr, this message translates to:
  /// **'Publier une annonce'**
  String get assimePublishCta;

  /// No description provided for @assimeNoneInTab.
  ///
  /// In fr, this message translates to:
  /// **'Rien ici pour l’instant.'**
  String get assimeNoneInTab;

  /// No description provided for @assimeDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer l’annonce ?'**
  String get assimeDeleteTitle;

  /// No description provided for @assimeDeleteNotSelling.
  ///
  /// In fr, this message translates to:
  /// **'Je ne la vends plus'**
  String get assimeDeleteNotSelling;

  /// No description provided for @assimeDeleteSoldPokou.
  ///
  /// In fr, this message translates to:
  /// **'Vendue sur Pokou'**
  String get assimeDeleteSoldPokou;

  /// No description provided for @assimeDeleteSoldPokouSub.
  ///
  /// In fr, this message translates to:
  /// **'Choisis l’acheteur pour qu’il puisse noter'**
  String get assimeDeleteSoldPokouSub;

  /// No description provided for @assimeDeleteSoldElsewhere.
  ///
  /// In fr, this message translates to:
  /// **'Vendue ailleurs'**
  String get assimeDeleteSoldElsewhere;

  /// No description provided for @assimeDeleteNote.
  ///
  /// In fr, this message translates to:
  /// **'Les discussions liées restent dans tes Discussions. Cette action est définitive.'**
  String get assimeDeleteNote;

  /// No description provided for @assimeDeleteAction.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer l’annonce'**
  String get assimeDeleteAction;

  /// No description provided for @assimeEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Modifier l’annonce'**
  String get assimeEditTitle;

  /// No description provided for @assimeSaveChanges.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer les modifications'**
  String get assimeSaveChanges;

  /// No description provided for @assimeTitleLabel.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get assimeTitleLabel;

  /// No description provided for @assimeAreaLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ville et quartier'**
  String get assimeAreaLabel;

  /// No description provided for @assimeSavedSearches.
  ///
  /// In fr, this message translates to:
  /// **'Recherches enregistrées'**
  String get assimeSavedSearches;

  /// No description provided for @assimeFavoriteListings.
  ///
  /// In fr, this message translates to:
  /// **'Annonces favorites'**
  String get assimeFavoriteListings;

  /// No description provided for @assimeAlertFound.
  ///
  /// In fr, this message translates to:
  /// **'{count} annonces trouvées'**
  String assimeAlertFound(int count);

  /// No description provided for @assimeAlertPaused.
  ///
  /// In fr, this message translates to:
  /// **'Alerte coupée'**
  String get assimeAlertPaused;

  /// No description provided for @assimeWhyPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne lit jamais tes messages ni tes statuts pour choisir les annonces. Au plus un statut sponsorisé tous les 5 statuts.'**
  String get assimeWhyPrivacy;

  /// No description provided for @assimeHideListing.
  ///
  /// In fr, this message translates to:
  /// **'Masquer cette annonce'**
  String get assimeHideListing;

  /// No description provided for @assimeHideSeller.
  ///
  /// In fr, this message translates to:
  /// **'Ne plus voir les annonces de ce vendeur'**
  String get assimeHideSeller;

  /// No description provided for @assimeHidden.
  ///
  /// In fr, this message translates to:
  /// **'Annonce masquée.'**
  String get assimeHidden;

  /// No description provided for @assimeSellerHidden.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne verras plus les annonces de ce vendeur.'**
  String get assimeSellerHidden;

  /// No description provided for @assimeProfileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get assimeProfileTitle;

  /// No description provided for @assimePrivateSince.
  ///
  /// In fr, this message translates to:
  /// **'Particulier · sur Pokou depuis {date}'**
  String assimePrivateSince(String date);

  /// No description provided for @assimeProSince.
  ///
  /// In fr, this message translates to:
  /// **'Vendeur Pro · sur Pokou depuis {date}'**
  String assimeProSince(String date);

  /// No description provided for @assimeRatedSales.
  ///
  /// In fr, this message translates to:
  /// **'{count} ventes notées'**
  String assimeRatedSales(int count);

  /// No description provided for @assimeMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get assimeMessage;

  /// No description provided for @assimeReport.
  ///
  /// In fr, this message translates to:
  /// **'Signaler'**
  String get assimeReport;

  /// No description provided for @assimeListingsOf.
  ///
  /// In fr, this message translates to:
  /// **'Annonces de {name} · {count}'**
  String assimeListingsOf(String name, int count);

  /// No description provided for @assimeBadgeNote.
  ///
  /// In fr, this message translates to:
  /// **'Le badge montre un nom vérifié par Pokou certifié. Un particulier n’a pas de badge Pro.'**
  String get assimeBadgeNote;

  /// No description provided for @assimeBoostRunning.
  ///
  /// In fr, this message translates to:
  /// **'Mise en avant en cours'**
  String get assimeBoostRunning;

  /// No description provided for @assimeBoostEnded.
  ///
  /// In fr, this message translates to:
  /// **'Mise en avant terminée'**
  String get assimeBoostEnded;

  /// No description provided for @assimeBoostSub.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {days} jours'**
  String assimeBoostSub(String name, int days);

  /// No description provided for @assimeBoostDayOf.
  ///
  /// In fr, this message translates to:
  /// **'Jour {day} sur {total}'**
  String assimeBoostDayOf(int day, int total);

  /// No description provided for @assimeBoostEnds.
  ///
  /// In fr, this message translates to:
  /// **'fin {date}'**
  String assimeBoostEnds(String date);

  /// No description provided for @assimeViewsResults.
  ///
  /// In fr, this message translates to:
  /// **'Vues dans les résultats'**
  String get assimeViewsResults;

  /// No description provided for @assimeViewsStatus.
  ///
  /// In fr, this message translates to:
  /// **'Vues en statut'**
  String get assimeViewsStatus;

  /// No description provided for @assimeOpens.
  ///
  /// In fr, this message translates to:
  /// **'« Voir l’annonce »'**
  String get assimeOpens;

  /// No description provided for @assimeMessagesReceived.
  ///
  /// In fr, this message translates to:
  /// **'Messages reçus'**
  String get assimeMessagesReceived;

  /// No description provided for @assimeMessagesBefore.
  ///
  /// In fr, this message translates to:
  /// **'contre {count} avant'**
  String assimeMessagesBefore(int count);

  /// No description provided for @assimeViewsPerDay.
  ///
  /// In fr, this message translates to:
  /// **'Vues par jour'**
  String get assimeViewsPerDay;

  /// No description provided for @assimeLegendResults.
  ///
  /// In fr, this message translates to:
  /// **'Résultats'**
  String get assimeLegendResults;

  /// No description provided for @assimeLegendStatus.
  ///
  /// In fr, this message translates to:
  /// **'Statuts'**
  String get assimeLegendStatus;

  /// No description provided for @assimeBoostNote.
  ///
  /// In fr, this message translates to:
  /// **'Ces chiffres ne sont visibles que de toi. Pas de renouvellement automatique : tu choisiras à la fin.'**
  String get assimeBoostNote;

  /// No description provided for @assimeSeeListing.
  ///
  /// In fr, this message translates to:
  /// **'Voir l’annonce'**
  String get assimeSeeListing;

  /// No description provided for @assimeBeforeBuying.
  ///
  /// In fr, this message translates to:
  /// **'Avant d’acheter'**
  String get assimeBeforeBuying;

  /// No description provided for @assimeTipPublicPlace.
  ///
  /// In fr, this message translates to:
  /// **'Retrouve le vendeur dans un lieu public, en journée.'**
  String get assimeTipPublicPlace;

  /// No description provided for @assimeTipNoAdvance.
  ///
  /// In fr, this message translates to:
  /// **'Ne paie jamais d’avance : vois l’article d’abord.'**
  String get assimeTipNoAdvance;

  /// No description provided for @assimeTipNoCode.
  ///
  /// In fr, this message translates to:
  /// **'Pokou n’encaisse aucun paiement et ne te demandera jamais ton code secret.'**
  String get assimeTipNoCode;

  /// No description provided for @assimeNumberHidden.
  ///
  /// In fr, this message translates to:
  /// **'Ton numéro n’est pas montré au vendeur.'**
  String get assimeNumberHidden;

  /// No description provided for @assimeQuickPhotos.
  ///
  /// In fr, this message translates to:
  /// **'D’autres photos ?'**
  String get assimeQuickPhotos;

  /// No description provided for @assimeQuickAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Toujours disponible ?'**
  String get assimeQuickAvailable;

  /// No description provided for @assimeQuickNegotiable.
  ///
  /// In fr, this message translates to:
  /// **'Prix négociable ?'**
  String get assimeQuickNegotiable;

  /// No description provided for @assimeSee.
  ///
  /// In fr, this message translates to:
  /// **'Voir'**
  String get assimeSee;

  /// No description provided for @assimePromoteDays.
  ///
  /// In fr, this message translates to:
  /// **'{days} jours'**
  String assimePromoteDays(int days);

  /// No description provided for @assimePromoteTop.
  ///
  /// In fr, this message translates to:
  /// **'En tête des résultats de sa catégorie, dans sa ville'**
  String get assimePromoteTop;

  /// No description provided for @assimePromoteStatus.
  ///
  /// In fr, this message translates to:
  /// **'Une place parmi les statuts des acheteurs de sa ville'**
  String get assimePromoteStatus;

  /// No description provided for @assimePromoteCheaper.
  ///
  /// In fr, this message translates to:
  /// **'Moins cher par jour · badge payant requis pour les statuts'**
  String get assimePromoteCheaper;

  /// No description provided for @assimePromoteTtc.
  ///
  /// In fr, this message translates to:
  /// **'Prix TTC. Ton annonce porte la mention « Sponsorisé ». Pas de renouvellement automatique.'**
  String get assimePromoteTtc;

  /// No description provided for @assimePromoteStart.
  ///
  /// In fr, this message translates to:
  /// **'Début'**
  String get assimePromoteStart;

  /// No description provided for @assimePromoteStartNow.
  ///
  /// In fr, this message translates to:
  /// **'Dès la validation'**
  String get assimePromoteStartNow;

  /// No description provided for @assimePromoteEnd.
  ///
  /// In fr, this message translates to:
  /// **'Fin'**
  String get assimePromoteEnd;

  /// No description provided for @assimePromotePayment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get assimePromotePayment;

  /// No description provided for @assimePromotePaymentMm.
  ///
  /// In fr, this message translates to:
  /// **'Mobile Money'**
  String get assimePromotePaymentMm;

  /// No description provided for @assimePromoteModeration.
  ///
  /// In fr, this message translates to:
  /// **'La place en statut est vérifiée par la modération avant la diffusion. Une catégorie interdite ne peut jamais être mise en avant.'**
  String get assimePromoteModeration;

  /// No description provided for @assimePromotePay.
  ///
  /// In fr, this message translates to:
  /// **'Payer {amount} FCFA'**
  String assimePromotePay(String amount);

  /// No description provided for @assimeAdAssime.
  ///
  /// In fr, this message translates to:
  /// **'annonce Assimé'**
  String get assimeAdAssime;

  /// No description provided for @assimeWrite.
  ///
  /// In fr, this message translates to:
  /// **'Écrire'**
  String get assimeWrite;

  /// No description provided for @assimeNextHint.
  ///
  /// In fr, this message translates to:
  /// **'Passe au statut suivant en touchant à droite.'**
  String get assimeNextHint;

  /// No description provided for @assimeCover.
  ///
  /// In fr, this message translates to:
  /// **'Couverture'**
  String get assimeCover;

  /// No description provided for @assimeAddPhotoShort.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get assimeAddPhotoShort;

  /// No description provided for @assimePhotosHint.
  ///
  /// In fr, this message translates to:
  /// **'{count} photos sur 5. La première sert de couverture. D’autres photos pourront être envoyées dans la discussion avec l’acheteur.'**
  String assimePhotosHint(int count);

  /// No description provided for @assimeNumberNeverShown.
  ///
  /// In fr, this message translates to:
  /// **'Ton numéro n’est jamais affiché : les acheteurs t’écrivent sur Pokou.'**
  String get assimeNumberNeverShown;

  /// No description provided for @assimeContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get assimeContinue;

  /// No description provided for @assimeStep1Title.
  ///
  /// In fr, this message translates to:
  /// **'Photos et catégorie'**
  String get assimeStep1Title;

  /// No description provided for @assimeStep2Title.
  ///
  /// In fr, this message translates to:
  /// **'Prix, état et lieu'**
  String get assimeStep2Title;

  /// No description provided for @assimeToday.
  ///
  /// In fr, this message translates to:
  /// **'aujourd’hui'**
  String get assimeToday;

  /// No description provided for @assimeYesterday.
  ///
  /// In fr, this message translates to:
  /// **'hier'**
  String get assimeYesterday;

  /// No description provided for @assimeNearYou.
  ///
  /// In fr, this message translates to:
  /// **'Près de chez toi'**
  String get assimeNearYou;

  /// No description provided for @assimeSoldBadge.
  ///
  /// In fr, this message translates to:
  /// **'Vendu'**
  String get assimeSoldBadge;

  /// No description provided for @courierInviteCardLabel.
  ///
  /// In fr, this message translates to:
  /// **'Invitation coursier Honam'**
  String get courierInviteCardLabel;

  /// No description provided for @courierInviteCardTitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} t’invite à livrer pour Honam'**
  String courierInviteCardTitle(String name);

  /// No description provided for @courierInviteCardTitleMine.
  ///
  /// In fr, this message translates to:
  /// **'Tu invites {name} à livrer pour Honam'**
  String courierInviteCardTitleMine(String name);

  /// No description provided for @courierInviteCardCode.
  ///
  /// In fr, this message translates to:
  /// **'code {code}'**
  String courierInviteCardCode(String code);

  /// No description provided for @courierInviteSeeOffer.
  ///
  /// In fr, this message translates to:
  /// **'Voir l’offre'**
  String get courierInviteSeeOffer;

  /// No description provided for @courierInviteHello.
  ///
  /// In fr, this message translates to:
  /// **'Salut {name} !'**
  String courierInviteHello(String name);

  /// No description provided for @courierInviteHelloAll.
  ///
  /// In fr, this message translates to:
  /// **'Salut !'**
  String get courierInviteHelloAll;

  /// No description provided for @courierInviteBody.
  ///
  /// In fr, this message translates to:
  /// **'Je livre pour Honam avec Pokou : {amount} par course, près de chez toi, quand tu veux. Rejoins-moi avec mon code {code}.'**
  String courierInviteBody(String amount, String code);

  /// No description provided for @courierInviteBodyNoPrice.
  ///
  /// In fr, this message translates to:
  /// **'Je livre pour Honam avec Pokou : payé à chaque course, près de chez toi, quand tu veux. Rejoins-moi avec mon code {code}.'**
  String courierInviteBodyNoPrice(String code);

  /// No description provided for @courierInviteFailed.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Une invitation n’est pas partie. Réessaie.} other{{count} invitations ne sont pas parties. Réessaie.}}'**
  String courierInviteFailed(int count);

  /// No description provided for @courierInviteSent.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Invitation envoyée} other{{count} invitations envoyées}}'**
  String courierInviteSent(int count);

  /// No description provided for @courierInviteSendTo.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer à {name}'**
  String courierInviteSendTo(String name);

  /// No description provided for @courierInviteSendToCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Envoyer à 1 contact} other{Envoyer à {count} contacts}}'**
  String courierInviteSendToCount(int count);

  /// No description provided for @courierInviteSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un contact'**
  String get courierInviteSearch;

  /// No description provided for @courierInviteOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Sur Pokou'**
  String get courierInviteOnPokou;

  /// No description provided for @courierInviteBySms.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore sur Pokou · invitation par SMS'**
  String get courierInviteBySms;

  /// No description provided for @courierInviteNoContact.
  ///
  /// In fr, this message translates to:
  /// **'Aucun contact trouvé. Sans contact coché, ton message part par le partage du téléphone.'**
  String get courierInviteNoContact;

  /// No description provided for @courierInviteCardAdded.
  ///
  /// In fr, this message translates to:
  /// **'La carte « Rejoindre Win Pokou » est ajoutée au message.'**
  String get courierInviteCardAdded;

  /// No description provided for @courierInviteFriendNotice.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Tu reçois 1 course offerte quand ton ami termine sa première livraison. L’invitation part seulement vers les 18 ans et plus, dans une ville où Honam est ouvert.} other{Tu reçois {count} courses offertes quand ton ami termine sa première livraison. L’invitation part seulement vers les 18 ans et plus, dans une ville où Honam est ouvert.}}'**
  String courierInviteFriendNotice(int count);

  /// No description provided for @courierInviteCodeApplied.
  ///
  /// In fr, this message translates to:
  /// **'Code {code} appliqué'**
  String courierInviteCodeApplied(String code);

  /// No description provided for @courierInviteNeeds.
  ///
  /// In fr, this message translates to:
  /// **'Il te faut 18 ans ou plus, une pièce d’identité, un smartphone et un compte Mobile Money. Une moto, un vélo, ou tes pieds pour les courses proches.'**
  String get courierInviteNeeds;

  /// No description provided for @courierInviteTrialCaption.
  ///
  /// In fr, this message translates to:
  /// **'Dès la validation de ton inscription, sans adhésion ni pack'**
  String get courierInviteTrialCaption;

  /// No description provided for @courierInviteSimpleRides.
  ///
  /// In fr, this message translates to:
  /// **'Des premières courses simples'**
  String get courierInviteSimpleRides;

  /// No description provided for @courierInviteSimpleRidesCaption.
  ///
  /// In fr, this message translates to:
  /// **'Des commandes de moins de 15 000 FCFA, le temps de prendre tes repères'**
  String get courierInviteSimpleRidesCaption;

  /// No description provided for @courierInviteRecommended.
  ///
  /// In fr, this message translates to:
  /// **'{name} t’a recommandé'**
  String courierInviteRecommended(String name);

  /// No description provided for @courierInviteRecommendedCaption.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Il reçoit 1 course offerte quand tu termines ta première livraison} other{Il reçoit {count} courses offertes quand tu termines ta première livraison}}'**
  String courierInviteRecommendedCaption(int count);

  /// No description provided for @officineRegEntryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Référencer ma pharmacie'**
  String get officineRegEntryTitle;

  /// No description provided for @officineRegEntrySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Recevez les ordonnances des patients proches'**
  String get officineRegEntrySubtitle;

  /// No description provided for @officineRegEntryPending.
  ///
  /// In fr, this message translates to:
  /// **'Dossier en cours de vérification'**
  String get officineRegEntryPending;

  /// No description provided for @officineRegEntryRejected.
  ///
  /// In fr, this message translates to:
  /// **'Dossier non retenu : corrigez-le et renvoyez-le'**
  String get officineRegEntryRejected;

  /// No description provided for @officineRegStep.
  ///
  /// In fr, this message translates to:
  /// **'Étape {step} sur 3'**
  String officineRegStep(int step);

  /// No description provided for @officineRegInfoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Référencer votre pharmacie'**
  String get officineRegInfoTitle;

  /// No description provided for @officineRegName.
  ///
  /// In fr, this message translates to:
  /// **'Nom de la pharmacie'**
  String get officineRegName;

  /// No description provided for @officineRegAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse'**
  String get officineRegAddress;

  /// No description provided for @officineRegLicense.
  ///
  /// In fr, this message translates to:
  /// **'N° d’autorisation d’exercice'**
  String get officineRegLicense;

  /// No description provided for @officineRegLicenseHint.
  ///
  /// In fr, this message translates to:
  /// **'Tel qu’il figure sur l’arrêté'**
  String get officineRegLicenseHint;

  /// No description provided for @officineRegWallet.
  ///
  /// In fr, this message translates to:
  /// **'Compte Mobile Money de réception'**
  String get officineRegWallet;

  /// No description provided for @officineRegWalletHint.
  ///
  /// In fr, this message translates to:
  /// **'Numéro mobile money'**
  String get officineRegWalletHint;

  /// No description provided for @officineRegWalletHelp.
  ///
  /// In fr, this message translates to:
  /// **'Les patients vous paient sur ce numéro. Il doit être au nom de la pharmacie.'**
  String get officineRegWalletHelp;

  /// No description provided for @officineRegAuthorization.
  ///
  /// In fr, this message translates to:
  /// **'Autorisation d’ouverture'**
  String get officineRegAuthorization;

  /// No description provided for @officineRegAuthorizationHint.
  ///
  /// In fr, this message translates to:
  /// **'Photo ou PDF'**
  String get officineRegAuthorizationHint;

  /// No description provided for @officineRegAuthorizationAdded.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutée'**
  String get officineRegAuthorizationAdded;

  /// No description provided for @officineRegMobilePaymentNote.
  ///
  /// In fr, this message translates to:
  /// **'Honam est réservé aux pharmacies qui acceptent le paiement mobile.'**
  String get officineRegMobilePaymentNote;

  /// No description provided for @officineRegContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get officineRegContinue;

  /// No description provided for @officineRegRejected.
  ///
  /// In fr, this message translates to:
  /// **'Dossier non retenu : {reason}'**
  String officineRegRejected(String reason);

  /// No description provided for @officineRegPlanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez votre formule'**
  String get officineRegPlanTitle;

  /// No description provided for @officineRegPerMonth.
  ///
  /// In fr, this message translates to:
  /// **'au mois'**
  String get officineRegPerMonth;

  /// No description provided for @officineRegAmountHt.
  ///
  /// In fr, this message translates to:
  /// **'{amount} HT'**
  String officineRegAmountHt(String amount);

  /// No description provided for @officineRegWetriCaption.
  ///
  /// In fr, this message translates to:
  /// **'{ttc} TTC par mois, TVA de {vat} %'**
  String officineRegWetriCaption(String ttc, int vat);

  /// No description provided for @officineRegEpeCaption.
  ///
  /// In fr, this message translates to:
  /// **'au lieu de {instead}, soit {ttc} TTC par an'**
  String officineRegEpeCaption(String instead, String ttc);

  /// No description provided for @officineRegBenefitVisible.
  ///
  /// In fr, this message translates to:
  /// **'Votre pharmacie visible des patients proches'**
  String get officineRegBenefitVisible;

  /// No description provided for @officineRegBenefitPrescriptions.
  ///
  /// In fr, this message translates to:
  /// **'Ordonnances et devis sur téléphone'**
  String get officineRegBenefitPrescriptions;

  /// No description provided for @officineRegBenefitCouriers.
  ///
  /// In fr, this message translates to:
  /// **'Les coursiers Honam de votre zone'**
  String get officineRegBenefitCouriers;

  /// No description provided for @officineRegBenefitInvoices.
  ///
  /// In fr, this message translates to:
  /// **'Factures CashPay pour votre comptabilité'**
  String get officineRegBenefitInvoices;

  /// No description provided for @officineRegNoPaymentYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun paiement avant la vérification de votre pharmacie. Vous payez ensuite par CashPay : mobile money ou carte.'**
  String get officineRegNoPaymentYet;

  /// No description provided for @officineRegSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer pour vérification'**
  String get officineRegSend;

  /// No description provided for @officineRegPendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérification en cours'**
  String get officineRegPendingTitle;

  /// No description provided for @officineRegPendingText.
  ///
  /// In fr, this message translates to:
  /// **'Le support de Pokou vérifie votre autorisation et votre compte Mobile Money sous {hours} h. Vous recevez une notification dès la décision.'**
  String officineRegPendingText(int hours);

  /// No description provided for @officineRegStepSent.
  ///
  /// In fr, this message translates to:
  /// **'Dossier envoyé'**
  String get officineRegStepSent;

  /// No description provided for @officineRegToday.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd’hui, {time}'**
  String officineRegToday(String time);

  /// No description provided for @officineRegOn.
  ///
  /// In fr, this message translates to:
  /// **'Le {date} à {time}'**
  String officineRegOn(String date, String time);

  /// No description provided for @officineRegStepReview.
  ///
  /// In fr, this message translates to:
  /// **'Vérification par le support'**
  String get officineRegStepReview;

  /// No description provided for @officineRegDueBy.
  ///
  /// In fr, this message translates to:
  /// **'Au plus tard le {date} à {time}'**
  String officineRegDueBy(String date, String time);

  /// No description provided for @officineRegStepPayment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement {plan}, puis ouverture'**
  String officineRegStepPayment(String plan);

  /// No description provided for @officineRegPaymentAmount.
  ///
  /// In fr, this message translates to:
  /// **'{amount} TTC par CashPay'**
  String officineRegPaymentAmount(String amount);

  /// No description provided for @officineRegPrepareNote.
  ///
  /// In fr, this message translates to:
  /// **'En attendant, préparez votre comptoir : l’affiche QR et la liste de vos livreurs habituels.'**
  String get officineRegPrepareNote;

  /// No description provided for @officineRegDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get officineRegDone;

  /// No description provided for @officineRegPickPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une photo'**
  String get officineRegPickPhoto;

  /// No description provided for @officineRegPickPdf.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un PDF'**
  String get officineRegPickPdf;

  /// No description provided for @groupPollSendFailed.
  ///
  /// In fr, this message translates to:
  /// **'Sondage non envoyé — réessaie.'**
  String get groupPollSendFailed;

  /// Aperçu d'un sondage dans la liste des discussions
  ///
  /// In fr, this message translates to:
  /// **'📊 {question}'**
  String groupPollPreview(String question);

  /// No description provided for @officineDispatchSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Commande de {patient} · {address} · {distance} km'**
  String officineDispatchSubtitle(
    String patient,
    String address,
    String distance,
  );

  /// No description provided for @officineDispatchNoAnswer.
  ///
  /// In fr, this message translates to:
  /// **'{name} n’a pas répondu en {minutes} min'**
  String officineDispatchNoAnswer(String name, int minutes);

  /// No description provided for @officineDispatchNoAnswerMany.
  ///
  /// In fr, this message translates to:
  /// **'{count} coursiers rattachés n’ont pas répondu en {minutes} min'**
  String officineDispatchNoAnswerMany(int count, int minutes);

  /// No description provided for @officineDispatchAvailableAround.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun disponible autour de {area}} =1{1 disponible autour de {area}} other{{count} disponibles autour de {area}}}'**
  String officineDispatchAvailableAround(int count, String area);

  /// No description provided for @officineDispatchAvailable.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun disponible dans la zone} =1{1 disponible dans la zone} other{{count} disponibles dans la zone}}'**
  String officineDispatchAvailable(int count);

  /// No description provided for @officineDispatchCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la demande'**
  String get officineDispatchCancel;

  /// No description provided for @officineDispatchCancelTitle.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la demande de coursier ?'**
  String get officineDispatchCancelTitle;

  /// No description provided for @officineDispatchCancelBody.
  ///
  /// In fr, this message translates to:
  /// **'La course ne sera plus proposée aux coursiers. Vous pourrez relancer la recherche ou proposer le retrait à la pharmacie.'**
  String get officineDispatchCancelBody;

  /// No description provided for @officineDispatchKeep.
  ///
  /// In fr, this message translates to:
  /// **'Continuer la recherche'**
  String get officineDispatchKeep;

  /// No description provided for @officineDispatchCancelledTitle.
  ///
  /// In fr, this message translates to:
  /// **'Demande annulée'**
  String get officineDispatchCancelledTitle;

  /// No description provided for @officineDispatchCancelledBody.
  ///
  /// In fr, this message translates to:
  /// **'La course n’est plus proposée aux coursiers.'**
  String get officineDispatchCancelledBody;

  /// No description provided for @officineDispatchRelaunch.
  ///
  /// In fr, this message translates to:
  /// **'Relancer la recherche'**
  String get officineDispatchRelaunch;

  /// No description provided for @officineDispatchRelaunched.
  ///
  /// In fr, this message translates to:
  /// **'Recherche relancée'**
  String get officineDispatchRelaunched;

  /// No description provided for @officineDispatchWiden.
  ///
  /// In fr, this message translates to:
  /// **'Élargir la zone à {km} km'**
  String officineDispatchWiden(String km);

  /// No description provided for @officineDispatchWidened.
  ///
  /// In fr, this message translates to:
  /// **'Zone élargie à {km} km'**
  String officineDispatchWidened(String km);

  /// No description provided for @officineDispatchPickupProposed.
  ///
  /// In fr, this message translates to:
  /// **'Retrait proposé à {patient}. La recherche de coursier est suspendue en attendant sa réponse.'**
  String officineDispatchPickupProposed(String patient);

  /// No description provided for @officineDispatchPickupAccepted.
  ///
  /// In fr, this message translates to:
  /// **'{patient} a accepté'**
  String officineDispatchPickupAccepted(String patient);

  /// No description provided for @officineDispatchPickupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Retrait à la pharmacie'**
  String get officineDispatchPickupTitle;

  /// No description provided for @officineDispatchPickupBody.
  ///
  /// In fr, this message translates to:
  /// **'{patient} vient retirer sa commande au comptoir. Demandez son code de remise à 6 chiffres.'**
  String officineDispatchPickupBody(String patient);

  /// No description provided for @officineDispatchPickupCode.
  ///
  /// In fr, this message translates to:
  /// **'Code de remise'**
  String get officineDispatchPickupCode;

  /// No description provided for @officineDispatchPickupHandOver.
  ///
  /// In fr, this message translates to:
  /// **'Remettre la commande'**
  String get officineDispatchPickupHandOver;

  /// No description provided for @officineDispatchPickupDone.
  ///
  /// In fr, this message translates to:
  /// **'Commande remise au comptoir'**
  String get officineDispatchPickupDone;

  /// No description provided for @officineDispatchPickupRefund.
  ///
  /// In fr, this message translates to:
  /// **'Remboursez la course de {amount} sur le numéro qui a payé, sous 2 h.'**
  String officineDispatchPickupRefund(String amount);

  /// No description provided for @officineDispatchPickupRefundAction.
  ///
  /// In fr, this message translates to:
  /// **'Rembourser la course'**
  String get officineDispatchPickupRefundAction;

  /// No description provided for @officineDispatchChatNotice.
  ///
  /// In fr, this message translates to:
  /// **'Discussion liée à la course de {patient}. Elle se ferme 24 h après la livraison. Les numéros restent masqués.'**
  String officineDispatchChatNotice(String patient);

  /// No description provided for @officineDispatchChatClosed.
  ///
  /// In fr, this message translates to:
  /// **'La discussion s’est fermée 24 h après la livraison.'**
  String get officineDispatchChatClosed;

  /// No description provided for @officineDispatchChatRead.
  ///
  /// In fr, this message translates to:
  /// **'Lu'**
  String get officineDispatchChatRead;

  /// No description provided for @officineDispatchCall.
  ///
  /// In fr, this message translates to:
  /// **'Appeler {name}'**
  String officineDispatchCall(String name);

  /// No description provided for @officineDispatchDefectNoteDelivered.
  ///
  /// In fr, this message translates to:
  /// **'{courier} est prévenu et peut contester sous 48 h. Au 3e défaut confirmé, son compte coursier est suspendu.'**
  String officineDispatchDefectNoteDelivered(String courier);

  /// No description provided for @officineDispatchDefectNoteOngoing.
  ///
  /// In fr, this message translates to:
  /// **'{courier} est prévenu et peut contester sous 48 h. La commande revient à « prête » pour un autre coursier. Au 3e défaut confirmé, son compte coursier est suspendu.'**
  String officineDispatchDefectNoteOngoing(String courier);

  /// No description provided for @officineAccountNextDuty.
  ///
  /// In fr, this message translates to:
  /// **'Prochaine garde'**
  String get officineAccountNextDuty;

  /// No description provided for @officineAccountNextDutyNone.
  ///
  /// In fr, this message translates to:
  /// **'À définir'**
  String get officineAccountNextDutyNone;

  /// No description provided for @officineAccountChooseDate.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la date'**
  String get officineAccountChooseDate;

  /// No description provided for @officineAccountClearDuty.
  ///
  /// In fr, this message translates to:
  /// **'Effacer la date'**
  String get officineAccountClearDuty;

  /// No description provided for @officineAccountCounterPhones.
  ///
  /// In fr, this message translates to:
  /// **'Téléphones du comptoir'**
  String get officineAccountCounterPhones;

  /// No description provided for @officineAccountRing.
  ///
  /// In fr, this message translates to:
  /// **'Sonnerie à chaque ordonnance'**
  String get officineAccountRing;

  /// No description provided for @officineAccountRingHint.
  ///
  /// In fr, this message translates to:
  /// **'Sur ce téléphone'**
  String get officineAccountRingHint;

  /// No description provided for @officineAccountClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer temporairement'**
  String get officineAccountClose;

  /// No description provided for @officineAccountCloseHint.
  ///
  /// In fr, this message translates to:
  /// **'Les patients ne vous voient plus'**
  String get officineAccountCloseHint;

  /// No description provided for @officineAccountCloseTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fermer temporairement la pharmacie ?'**
  String get officineAccountCloseTitle;

  /// No description provided for @officineAccountCloseBody.
  ///
  /// In fr, this message translates to:
  /// **'Votre pharmacie disparaît de l’annuaire et ne reçoit plus d’ordonnances tant que vous ne la rouvrez pas. Les commandes en cours continuent.'**
  String get officineAccountCloseBody;

  /// No description provided for @officineAccountCloseYes.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get officineAccountCloseYes;

  /// No description provided for @officineAccountLogout.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter de ce téléphone'**
  String get officineAccountLogout;

  /// No description provided for @officineAccountLogoutTitle.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter de ce téléphone ?'**
  String get officineAccountLogoutTitle;

  /// No description provided for @officineAccountLogoutBody.
  ///
  /// In fr, this message translates to:
  /// **'Ce téléphone n’aura plus accès à l’espace pharmacie. Le titulaire pourra l’ajouter de nouveau.'**
  String get officineAccountLogoutBody;

  /// No description provided for @officineAccountInfoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Informations de la pharmacie'**
  String get officineAccountInfoTitle;

  /// No description provided for @officineAccountAddress.
  ///
  /// In fr, this message translates to:
  /// **'Adresse'**
  String get officineAccountAddress;

  /// No description provided for @officineAccountPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone de la pharmacie'**
  String get officineAccountPhone;

  /// No description provided for @officineAccountNameNote.
  ///
  /// In fr, this message translates to:
  /// **'Le nom de la pharmacie se change avec l’équipe Pokou.'**
  String get officineAccountNameNote;

  /// No description provided for @officineAccountSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get officineAccountSave;

  /// No description provided for @officineAccountSaved.
  ///
  /// In fr, this message translates to:
  /// **'Enregistré'**
  String get officineAccountSaved;

  /// No description provided for @officineAccountHoursHint.
  ///
  /// In fr, this message translates to:
  /// **'Lun.–sam., 8 h–21 h'**
  String get officineAccountHoursHint;

  /// No description provided for @officineAccountWalletTitle.
  ///
  /// In fr, this message translates to:
  /// **'Changer de compte Mobile Money de réception'**
  String get officineAccountWalletTitle;

  /// No description provided for @officineAccountWalletBody.
  ///
  /// In fr, this message translates to:
  /// **'Le nouveau numéro doit être au nom de la pharmacie. L’équipe Pokou le vérifie ; d’ici là, les patients paient sur le compte Mobile Money actuel.'**
  String get officineAccountWalletBody;

  /// No description provided for @officineAccountWalletPending.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau compte Mobile Money en vérification : {phone}'**
  String officineAccountWalletPending(String phone);

  /// No description provided for @officineAccountWalletName.
  ///
  /// In fr, this message translates to:
  /// **'{phone} · au nom de la pharmacie'**
  String officineAccountWalletName(String phone);

  /// No description provided for @officineAccountTitulaireOnly.
  ///
  /// In fr, this message translates to:
  /// **'Seul le pharmacien titulaire peut faire ce changement.'**
  String get officineAccountTitulaireOnly;

  /// No description provided for @officineAccountPhonesNote.
  ///
  /// In fr, this message translates to:
  /// **'Chaque téléphone du comptoir reçoit les ordonnances et traite les commandes. Les numéros restent masqués.'**
  String get officineAccountPhonesNote;

  /// No description provided for @officineAccountAddPhone.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un téléphone'**
  String get officineAccountAddPhone;

  /// No description provided for @officineAccountAddPhoneHint.
  ///
  /// In fr, this message translates to:
  /// **'Le numéro d’un compte Pokou'**
  String get officineAccountAddPhoneHint;

  /// No description provided for @officineAccountAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get officineAccountAdd;

  /// No description provided for @officineAccountRemovePhone.
  ///
  /// In fr, this message translates to:
  /// **'Retirer ce téléphone'**
  String get officineAccountRemovePhone;

  /// No description provided for @officineAccountThisPhone.
  ///
  /// In fr, this message translates to:
  /// **'Ce téléphone'**
  String get officineAccountThisPhone;

  /// No description provided for @officineAccountTitulaire.
  ///
  /// In fr, this message translates to:
  /// **'Titulaire'**
  String get officineAccountTitulaire;

  /// No description provided for @officineAccountCollaborator.
  ///
  /// In fr, this message translates to:
  /// **'Collaborateur'**
  String get officineAccountCollaborator;

  /// No description provided for @messageReadMore.
  ///
  /// In fr, this message translates to:
  /// **'Voir plus'**
  String get messageReadMore;

  /// No description provided for @callsOngoingSection.
  ///
  /// In fr, this message translates to:
  /// **'EN COURS'**
  String get callsOngoingSection;

  /// No description provided for @callsInCallCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Une personne dans l’appel} other{{count} personnes dans l’appel}}'**
  String callsInCallCount(int count);

  /// No description provided for @callsYouAreIn.
  ///
  /// In fr, this message translates to:
  /// **'Tu es dans cet appel'**
  String get callsYouAreIn;

  /// No description provided for @tagBusiness.
  ///
  /// In fr, this message translates to:
  /// **'Business'**
  String get tagBusiness;

  /// No description provided for @tagSupplier.
  ///
  /// In fr, this message translates to:
  /// **'Fournisseur'**
  String get tagSupplier;

  /// No description provided for @tagClient.
  ///
  /// In fr, this message translates to:
  /// **'Client'**
  String get tagClient;

  /// No description provided for @tagBoss.
  ///
  /// In fr, this message translates to:
  /// **'Patron'**
  String get tagBoss;

  /// No description provided for @tagFriend.
  ///
  /// In fr, this message translates to:
  /// **'Ami'**
  String get tagFriend;

  /// No description provided for @msgPinAction.
  ///
  /// In fr, this message translates to:
  /// **'Épingler'**
  String get msgPinAction;

  /// No description provided for @msgPinUnpin.
  ///
  /// In fr, this message translates to:
  /// **'Désépingler'**
  String get msgPinUnpin;

  /// No description provided for @msgPinDurationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Combien de temps épingler ce message ?'**
  String get msgPinDurationTitle;

  /// No description provided for @msgPinDurationHint.
  ///
  /// In fr, this message translates to:
  /// **'Tout le monde dans la discussion le verra en haut. Tu peux le désépingler à tout moment.'**
  String get msgPinDurationHint;

  /// No description provided for @msgPin24h.
  ///
  /// In fr, this message translates to:
  /// **'24 heures'**
  String get msgPin24h;

  /// No description provided for @msgPin7d.
  ///
  /// In fr, this message translates to:
  /// **'7 jours'**
  String get msgPin7d;

  /// No description provided for @msgPin30d.
  ///
  /// In fr, this message translates to:
  /// **'30 jours'**
  String get msgPin30d;

  /// No description provided for @msgPinReplaceNote.
  ///
  /// In fr, this message translates to:
  /// **'Trois messages sont déjà épinglés : le plus ancien sera remplacé.'**
  String get msgPinReplaceNote;

  /// No description provided for @msgPinDone.
  ///
  /// In fr, this message translates to:
  /// **'Message épinglé'**
  String get msgPinDone;

  /// No description provided for @msgPinRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Message désépinglé'**
  String get msgPinRemoved;

  /// No description provided for @msgPinFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de modifier l\'épingle. Vérifie ta connexion et réessaie.'**
  String get msgPinFailed;

  /// No description provided for @msgPinForbidden.
  ///
  /// In fr, this message translates to:
  /// **'Dans ce groupe, seuls les administrateurs peuvent épingler des messages.'**
  String get msgPinForbidden;

  /// No description provided for @msgPinBannerLabel.
  ///
  /// In fr, this message translates to:
  /// **'Message épinglé'**
  String get msgPinBannerLabel;

  /// No description provided for @msgPinCounter.
  ///
  /// In fr, this message translates to:
  /// **'{current}/{total}'**
  String msgPinCounter(int current, int total);

  /// No description provided for @msgStarAction.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme important'**
  String get msgStarAction;

  /// No description provided for @msgStarRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer des importants'**
  String get msgStarRemove;

  /// No description provided for @msgStarTitle.
  ///
  /// In fr, this message translates to:
  /// **'Messages importants'**
  String get msgStarTitle;

  /// No description provided for @msgStarEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message important pour l\'instant. Appuie longuement sur un message puis choisis « Marquer comme important » pour le retrouver ici.'**
  String get msgStarEmpty;

  /// No description provided for @msgStarOnlyHere.
  ///
  /// In fr, this message translates to:
  /// **'Visible uniquement sur ce téléphone.'**
  String get msgStarOnlyHere;

  /// No description provided for @msgStarA11y.
  ///
  /// In fr, this message translates to:
  /// **'Important'**
  String get msgStarA11y;

  /// No description provided for @msgStarFrom.
  ///
  /// In fr, this message translates to:
  /// **'{author} · {conversation}'**
  String msgStarFrom(String author, String conversation);

  /// No description provided for @locOffTitle.
  ///
  /// In fr, this message translates to:
  /// **'Activer la localisation'**
  String get locOffTitle;

  /// No description provided for @locOffBody.
  ///
  /// In fr, this message translates to:
  /// **'La localisation du téléphone est coupée. Active-la pour indiquer ton quartier automatiquement.'**
  String get locOffBody;

  /// No description provided for @locDeniedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Autoriser la localisation'**
  String get locDeniedTitle;

  /// No description provided for @locDeniedBody.
  ///
  /// In fr, this message translates to:
  /// **'Pokou a besoin de ta position pour trouver ce qui est près de toi. Autorise-la dans les réglages du téléphone.'**
  String get locDeniedBody;

  /// No description provided for @locOpenSettings.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les réglages'**
  String get locOpenSettings;

  /// No description provided for @locNear.
  ///
  /// In fr, this message translates to:
  /// **'Près de toi'**
  String get locNear;

  /// No description provided for @locSaved.
  ///
  /// In fr, this message translates to:
  /// **'Position enregistrée : {place}'**
  String locSaved(String place);

  /// No description provided for @wallpaperTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fond d\'écran des discussions'**
  String get wallpaperTitle;

  /// No description provided for @wallpaperMenu.
  ///
  /// In fr, this message translates to:
  /// **'Fond d\'écran'**
  String get wallpaperMenu;

  /// No description provided for @wallpaperOnlyFor.
  ///
  /// In fr, this message translates to:
  /// **'Seulement pour « {name} »'**
  String wallpaperOnlyFor(String name);

  /// No description provided for @wallpaperAllChatsHint.
  ///
  /// In fr, this message translates to:
  /// **'S\'applique aux discussions qui n\'ont pas leur propre fond. Ce choix reste sur ce téléphone.'**
  String get wallpaperAllChatsHint;

  /// No description provided for @wallpaperFamilyUnis.
  ///
  /// In fr, this message translates to:
  /// **'Unis'**
  String get wallpaperFamilyUnis;

  /// No description provided for @wallpaperFamilyMotifs.
  ///
  /// In fr, this message translates to:
  /// **'Motifs'**
  String get wallpaperFamilyMotifs;

  /// No description provided for @wallpaperFamilyPaysages.
  ///
  /// In fr, this message translates to:
  /// **'Paysages'**
  String get wallpaperFamilyPaysages;

  /// No description provided for @wallpaperFamilyFetes.
  ///
  /// In fr, this message translates to:
  /// **'Fêtes'**
  String get wallpaperFamilyFetes;

  /// No description provided for @wallpaperIntensity.
  ///
  /// In fr, this message translates to:
  /// **'Intensité'**
  String get wallpaperIntensity;

  /// No description provided for @wallpaperUseDefault.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser le fond par défaut'**
  String get wallpaperUseDefault;

  /// No description provided for @wallpaperUseDefaultHint.
  ///
  /// In fr, this message translates to:
  /// **'Celui choisi dans les Réglages pour toutes les discussions'**
  String get wallpaperUseDefaultHint;

  /// No description provided for @wallpaperDefaultBadge.
  ///
  /// In fr, this message translates to:
  /// **'par défaut'**
  String get wallpaperDefaultBadge;

  /// No description provided for @wallpaperSelected.
  ///
  /// In fr, this message translates to:
  /// **'sélectionné'**
  String get wallpaperSelected;

  /// No description provided for @wallpaperPreviewReceived.
  ///
  /// In fr, this message translates to:
  /// **'Tu as vu le nouveau fond ?'**
  String get wallpaperPreviewReceived;

  /// No description provided for @wallpaperPreviewSent.
  ///
  /// In fr, this message translates to:
  /// **'Oui, il est magnifique !'**
  String get wallpaperPreviewSent;

  /// No description provided for @wallpaperFeastsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Les fonds de fête apparaissent ici quelques jours avant chaque fête.'**
  String get wallpaperFeastsEmpty;

  /// No description provided for @koryTSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get koryTSearch;

  /// No description provided for @koryTSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher une collecte'**
  String get koryTSearchHint;

  /// No description provided for @koryTSearchPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Tape le nom d’une cagnotte, d’une cotisation ou d’une tontine.'**
  String get koryTSearchPrompt;

  /// No description provided for @koryTSearchInArchives.
  ///
  /// In fr, this message translates to:
  /// **'Dans les archives'**
  String get koryTSearchInArchives;

  /// No description provided for @koryTArchives.
  ///
  /// In fr, this message translates to:
  /// **'Archives'**
  String get koryTArchives;

  /// No description provided for @koryTArchivesHint.
  ///
  /// In fr, this message translates to:
  /// **'Les collectes terminées que tu as rangées'**
  String get koryTArchivesHint;

  /// No description provided for @koryTArchivesEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune archive'**
  String get koryTArchivesEmptyTitle;

  /// No description provided for @koryTArchivesEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Une collecte terminée ou expirée peut se ranger ici depuis ta liste. Elle reste consultable, et tu peux l’en sortir à tout moment.'**
  String get koryTArchivesEmptyBody;

  /// No description provided for @koryTArchive.
  ///
  /// In fr, this message translates to:
  /// **'Archiver'**
  String get koryTArchive;

  /// No description provided for @koryTUnarchive.
  ///
  /// In fr, this message translates to:
  /// **'Désarchiver'**
  String get koryTUnarchive;

  /// No description provided for @koryTArchivedToast.
  ///
  /// In fr, this message translates to:
  /// **'Collecte rangée dans tes archives'**
  String get koryTArchivedToast;

  /// No description provided for @koryTUnarchivedToast.
  ///
  /// In fr, this message translates to:
  /// **'Collecte remise dans ta liste'**
  String get koryTUnarchivedToast;

  /// No description provided for @koryTUndo.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get koryTUndo;

  /// No description provided for @koryTSectionAll.
  ///
  /// In fr, this message translates to:
  /// **'Mes collectes'**
  String get koryTSectionAll;

  /// No description provided for @koryTSectionCotisations.
  ///
  /// In fr, this message translates to:
  /// **'Mes cotisations'**
  String get koryTSectionCotisations;

  /// No description provided for @koryTSectionTontines.
  ///
  /// In fr, this message translates to:
  /// **'Mes tontines'**
  String get koryTSectionTontines;

  /// No description provided for @koryTSectionOpen.
  ///
  /// In fr, this message translates to:
  /// **'Mes collectes en cours'**
  String get koryTSectionOpen;

  /// No description provided for @koryTSectionClosed.
  ///
  /// In fr, this message translates to:
  /// **'Mes collectes clôturées'**
  String get koryTSectionClosed;

  /// No description provided for @koryTDescCagnotte.
  ///
  /// In fr, this message translates to:
  /// **'Crée une cagnotte rapide pour organiser des évènements entre proches. C\'est sans frais. Pokou ne touche pas à l\'argent. Chacun verse librement et directement sa participation sur le compte Mobile Money du collecteur.'**
  String get koryTDescCagnotte;

  /// No description provided for @koryTDescCotisation.
  ///
  /// In fr, this message translates to:
  /// **'Crée une collecte de fonds, avec un montant fixe, une échéance et une périodicité. C\'est sans frais. Pokou ne touche pas à l\'argent. À chaque échéance chacun verse directement sa participation sur le compte Mobile Money du collecteur.'**
  String get koryTDescCotisation;

  /// No description provided for @koryTDescTontine.
  ///
  /// In fr, this message translates to:
  /// **'Crée une vraie tontine avec des montants fixes, des tours de collecte, et une périodicité. Des frais Kory Plus s\'appliquent pour chaque participant.'**
  String get koryTDescTontine;

  /// No description provided for @koryTPickContacts.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans mes contacts'**
  String get koryTPickContacts;

  /// No description provided for @koryTPickGroupMembers.
  ///
  /// In fr, this message translates to:
  /// **'Membres du groupe'**
  String get koryTPickGroupMembers;

  /// No description provided for @koryTPickSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un nom ou un numéro'**
  String get koryTPickSearch;

  /// No description provided for @koryTPickOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Sur Pokou'**
  String get koryTPickOnPokou;

  /// No description provided for @koryTPickBySms.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore sur Pokou · invitation par SMS'**
  String get koryTPickBySms;

  /// No description provided for @koryTPickAlready.
  ///
  /// In fr, this message translates to:
  /// **'Déjà dans la collecte'**
  String get koryTPickAlready;

  /// No description provided for @koryTPickConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter · {count}'**
  String koryTPickConfirm(String count);

  /// No description provided for @koryTPickNoMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucun contact ne correspond à ta recherche.'**
  String get koryTPickNoMatch;

  /// No description provided for @koryTPickEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Personne à ajouter pour l’instant.'**
  String get koryTPickEmpty;

  /// No description provided for @koryTAddGroupMembers.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter des membres du groupe'**
  String get koryTAddGroupMembers;

  /// No description provided for @koryTAddGroupMembersHint.
  ///
  /// In fr, this message translates to:
  /// **'Invités comme les autres : la tontine démarre quand chacun a accepté.'**
  String get koryTAddGroupMembersHint;

  /// No description provided for @koryTActSomeone.
  ///
  /// In fr, this message translates to:
  /// **'Un membre'**
  String get koryTActSomeone;

  /// No description provided for @koryTActCreatedCagnotte.
  ///
  /// In fr, this message translates to:
  /// **'{name} a ouvert la cagnotte « {title} »'**
  String koryTActCreatedCagnotte(String name, String title);

  /// No description provided for @koryTActCreatedCotisation.
  ///
  /// In fr, this message translates to:
  /// **'{name} a ouvert la cotisation « {title} »'**
  String koryTActCreatedCotisation(String name, String title);

  /// No description provided for @koryTActCreatedTontine.
  ///
  /// In fr, this message translates to:
  /// **'{name} a ouvert la tontine « {title} »'**
  String koryTActCreatedTontine(String name, String title);

  /// No description provided for @koryTActContribution.
  ///
  /// In fr, this message translates to:
  /// **'Contribution de {name} confirmée'**
  String koryTActContribution(String name);

  /// No description provided for @koryTActContributionAmount.
  ///
  /// In fr, this message translates to:
  /// **'Contribution de {name} confirmée : {amount}'**
  String koryTActContributionAmount(String name, String amount);

  /// No description provided for @koryTActTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total confirmé : {total}'**
  String koryTActTotal(String total);

  /// No description provided for @koryTActStarted.
  ///
  /// In fr, this message translates to:
  /// **'La tontine démarre. Tour 1 : {name} reçoit.'**
  String koryTActStarted(String name);

  /// No description provided for @koryTActRound.
  ///
  /// In fr, this message translates to:
  /// **'Tour {round} sur {rounds} : {name} reçoit.'**
  String koryTActRound(String round, String rounds, String name);

  /// No description provided for @koryTActClosed.
  ///
  /// In fr, this message translates to:
  /// **'« {title} » est clôturée'**
  String koryTActClosed(String title);

  /// No description provided for @koryTActDissolved.
  ///
  /// In fr, this message translates to:
  /// **'La tontine « {title} » est dissoute'**
  String koryTActDissolved(String title);

  /// No description provided for @koryTActReminder.
  ///
  /// In fr, this message translates to:
  /// **'{name} a envoyé un rappel pour « {title} »'**
  String koryTActReminder(String name, String title);

  /// No description provided for @koryTActOpen.
  ///
  /// In fr, this message translates to:
  /// **'Voir dans Kory'**
  String get koryTActOpen;

  /// No description provided for @koryTActNoMoney.
  ///
  /// In fr, this message translates to:
  /// **'Compte Mobile Money à compte Mobile Money · Pokou ne touche pas l’argent'**
  String get koryTActNoMoney;

  /// No description provided for @msgFixViewOncePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo'**
  String get msgFixViewOncePhoto;

  /// No description provided for @msgFixViewOnceVideo.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo'**
  String get msgFixViewOnceVideo;

  /// No description provided for @msgFixViewOnceOpened.
  ///
  /// In fr, this message translates to:
  /// **'Ouvert'**
  String get msgFixViewOnceOpened;

  /// No description provided for @msgFixViewOnceUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Cette vue unique n\'a pas pu être ouverte. Réessaie avec une connexion.'**
  String get msgFixViewOnceUnavailable;

  /// No description provided for @msgFixViewOnceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Vue unique'**
  String get msgFixViewOnceLabel;

  /// No description provided for @msgFixMediaRetry.
  ///
  /// In fr, this message translates to:
  /// **'Toucher pour réessayer'**
  String get msgFixMediaRetry;

  /// No description provided for @msgFixPollEditableFor.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Modifiable encore 1 min} other{Modifiable encore {count} min}}'**
  String msgFixPollEditableFor(int count);

  /// No description provided for @msgFixPollFinal.
  ///
  /// In fr, this message translates to:
  /// **'Réponse définitive'**
  String get msgFixPollFinal;

  /// No description provided for @msgFixPollSingleChoice.
  ///
  /// In fr, this message translates to:
  /// **'Une seule réponse'**
  String get msgFixPollSingleChoice;

  /// No description provided for @msgFixPollMultipleChoice.
  ///
  /// In fr, this message translates to:
  /// **'Plusieurs réponses'**
  String get msgFixPollMultipleChoice;

  /// No description provided for @msgFixPollChoiceRule.
  ///
  /// In fr, this message translates to:
  /// **'Les votants pourront changer d\'avis pendant 15 minutes.'**
  String get msgFixPollChoiceRule;

  /// No description provided for @msgFixPollVoteRefused.
  ///
  /// In fr, this message translates to:
  /// **'Ton vote n\'a pas pu être enregistré.'**
  String get msgFixPollVoteRefused;

  /// No description provided for @hnxEmergencyGendarmerie.
  ///
  /// In fr, this message translates to:
  /// **'Gendarmerie'**
  String get hnxEmergencyGendarmerie;

  /// No description provided for @hnxEmergencyUnique.
  ///
  /// In fr, this message translates to:
  /// **'Numéro unique'**
  String get hnxEmergencyUnique;

  /// No description provided for @hnxEmergencyOthers.
  ///
  /// In fr, this message translates to:
  /// **'Autres services d’urgence'**
  String get hnxEmergencyOthers;

  /// No description provided for @hnxEmergencyAlternatives.
  ///
  /// In fr, this message translates to:
  /// **'Aussi : {numbers}'**
  String hnxEmergencyAlternatives(String numbers);

  /// No description provided for @hnxEmergencyLowReliability.
  ///
  /// In fr, this message translates to:
  /// **'Fiabilité faible : ces numéros ne sont pas tous confirmés. Garde aussi les numéros locaux.'**
  String get hnxEmergencyLowReliability;

  /// No description provided for @hnxEmergencyNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun numéro d’urgence connu pour ton pays.'**
  String get hnxEmergencyNone;

  /// No description provided for @hnxEmergencyCall.
  ///
  /// In fr, this message translates to:
  /// **'Appeler le {number}'**
  String hnxEmergencyCall(String number);

  /// No description provided for @hnxCourierRestart.
  ///
  /// In fr, this message translates to:
  /// **'Recommencer'**
  String get hnxCourierRestart;

  /// No description provided for @hnxCourierRestartTitle.
  ///
  /// In fr, this message translates to:
  /// **'Recommencer la candidature ?'**
  String get hnxCourierRestartTitle;

  /// No description provided for @hnxCourierRestartBody.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les étapes saisies seront effacées, ainsi que la candidature déjà envoyée si elle attend encore sa validation. Tu repartiras de l’étape 1.'**
  String get hnxCourierRestartBody;

  /// No description provided for @hnxCourierRestartConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Tout effacer'**
  String get hnxCourierRestartConfirm;

  /// No description provided for @hnxCourierRestarted.
  ///
  /// In fr, this message translates to:
  /// **'Candidature effacée : tu repars de l’étape 1.'**
  String get hnxCourierRestarted;

  /// No description provided for @hnxTestPaymentDone.
  ///
  /// In fr, this message translates to:
  /// **'Mode test : paiement simulé, aucun débit. C’est activé.'**
  String get hnxTestPaymentDone;

  /// No description provided for @hnxTestPaymentNote.
  ///
  /// In fr, this message translates to:
  /// **'Pays de test : le paiement est simulé, sans Mobile Money ni débit.'**
  String get hnxTestPaymentNote;

  /// No description provided for @hnxPriceUnset.
  ///
  /// In fr, this message translates to:
  /// **'Tarif non encore fixé pour ce pays'**
  String get hnxPriceUnset;

  /// No description provided for @homeXSearchContacts.
  ///
  /// In fr, this message translates to:
  /// **'Contacts'**
  String get homeXSearchContacts;

  /// No description provided for @homeXSearchGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get homeXSearchGroups;

  /// No description provided for @homeXSearchKory.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes Kory'**
  String get homeXSearchKory;

  /// No description provided for @homeXSearchPharmacies.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacies Honam'**
  String get homeXSearchPharmacies;

  /// No description provided for @homeXSearchAds.
  ///
  /// In fr, this message translates to:
  /// **'Annonces Assimé'**
  String get homeXSearchAds;

  /// No description provided for @homeXOnDuty.
  ///
  /// In fr, this message translates to:
  /// **'De garde'**
  String get homeXOnDuty;

  /// No description provided for @homeXDiscoverTitle.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir Pokou'**
  String get homeXDiscoverTitle;

  /// No description provided for @homeXDiscoverSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'La vidéo de présentation'**
  String get homeXDiscoverSubtitle;

  /// No description provided for @homeXCertUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié n’est pas encore disponible dans ton pays.'**
  String get homeXCertUnavailable;

  /// No description provided for @assXInPersonTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vente en main propre'**
  String get assXInPersonTitle;

  /// No description provided for @assXInPersonInfo.
  ///
  /// In fr, this message translates to:
  /// **'Sur Assimé, l’acheteur et le vendeur se rencontrent : l’article se remet en main propre. Devant l’acheteur, le vendeur touche « Commande validée et livrée » ; l’acheteur reçoit un code et le lui donne pour clôturer la vente.'**
  String get assXInPersonInfo;

  /// No description provided for @assXDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Commande validée et livrée'**
  String get assXDelivered;

  /// No description provided for @assXCodeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code donné par l’acheteur'**
  String get assXCodeLabel;

  /// No description provided for @assXCloseSale.
  ///
  /// In fr, this message translates to:
  /// **'Clôturer la vente'**
  String get assXCloseSale;

  /// No description provided for @assXAskCode.
  ///
  /// In fr, this message translates to:
  /// **'Demande à {buyer} le code qu’il vient de recevoir dans Pokou. Il est valable {minutes} minutes.'**
  String assXAskCode(String buyer, String minutes);

  /// No description provided for @assXWrongCode.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Code incorrect.} =1{Code incorrect : encore 1 essai.} other{Code incorrect : encore {count} essais.}}'**
  String assXWrongCode(int count);

  /// No description provided for @assXNewCode.
  ///
  /// In fr, this message translates to:
  /// **'Générer un nouveau code'**
  String get assXNewCode;

  /// No description provided for @assXCancelHandover.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la remise'**
  String get assXCancelHandover;

  /// No description provided for @assXSaleClosed.
  ///
  /// In fr, this message translates to:
  /// **'Vente clôturée. {buyer} est invité à te noter.'**
  String assXSaleClosed(String buyer);

  /// No description provided for @assXOutsideNoCode.
  ///
  /// In fr, this message translates to:
  /// **'Acheteur hors de Pokou : l’annonce est simplement marquée vendue, sans code.'**
  String get assXOutsideNoCode;

  /// No description provided for @assXCodeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton code de remise'**
  String get assXCodeTitle;

  /// No description provided for @assXCodeBody.
  ///
  /// In fr, this message translates to:
  /// **'Donne ce code à {seller} quand tu as l’article en main. Pas avant.'**
  String assXCodeBody(String seller);

  /// No description provided for @assXCodeUntil.
  ///
  /// In fr, this message translates to:
  /// **'Valable jusqu’à {time}'**
  String assXCodeUntil(String time);

  /// No description provided for @assXCodeExpired.
  ///
  /// In fr, this message translates to:
  /// **'Ce code n’est plus valable : demande au vendeur d’en générer un nouveau.'**
  String get assXCodeExpired;

  /// No description provided for @assXCodeDone.
  ///
  /// In fr, this message translates to:
  /// **'Vente clôturée. Comment s’est passée la transaction ?'**
  String get assXCodeDone;

  /// No description provided for @assXNoHandover.
  ///
  /// In fr, this message translates to:
  /// **'Aucune remise en cours pour cet article.'**
  String get assXNoHandover;

  /// No description provided for @assXShowCode.
  ///
  /// In fr, this message translates to:
  /// **'Voir mon code'**
  String get assXShowCode;

  /// No description provided for @assXCodeReady.
  ///
  /// In fr, this message translates to:
  /// **'{seller} a validé la remise : ton code est prêt.'**
  String assXCodeReady(String seller);

  /// No description provided for @chatXAttachLocation.
  ///
  /// In fr, this message translates to:
  /// **'Position'**
  String get chatXAttachLocation;

  /// No description provided for @chatXAttachContact.
  ///
  /// In fr, this message translates to:
  /// **'Contact'**
  String get chatXAttachContact;

  /// No description provided for @chatXChangePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Changer la photo'**
  String get chatXChangePhoto;

  /// No description provided for @chatXDeleteDiscussion.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la discussion'**
  String get chatXDeleteDiscussion;

  /// No description provided for @chatXDeleteDiscussionAction.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get chatXDeleteDiscussionAction;

  /// No description provided for @chatXDeleteDiscussionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la discussion avec {name} ?'**
  String chatXDeleteDiscussionTitle(String name);

  /// No description provided for @chatXDeleteDiscussionBody.
  ///
  /// In fr, this message translates to:
  /// **'La discussion et ses messages disparaissent de ton téléphone. L\'autre personne garde les siens.'**
  String get chatXDeleteDiscussionBody;

  /// No description provided for @chatXDeleteDiscussionDone.
  ///
  /// In fr, this message translates to:
  /// **'Discussion supprimée'**
  String get chatXDeleteDiscussionDone;

  /// No description provided for @chatXDeleteDiscussionOffline.
  ///
  /// In fr, this message translates to:
  /// **'Pas de connexion : la discussion n\'a pas été supprimée.'**
  String get chatXDeleteDiscussionOffline;

  /// No description provided for @chatXDeleteDiscussionFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de supprimer la discussion.'**
  String get chatXDeleteDiscussionFailed;

  /// No description provided for @chatXLearnMore.
  ///
  /// In fr, this message translates to:
  /// **'En savoir plus'**
  String get chatXLearnMore;

  /// No description provided for @chatXLocationCurrent.
  ///
  /// In fr, this message translates to:
  /// **'Ma position actuelle'**
  String get chatXLocationCurrent;

  /// No description provided for @chatXLocationNearYou.
  ///
  /// In fr, this message translates to:
  /// **'Près de toi'**
  String get chatXLocationNearYou;

  /// No description provided for @chatXLocationEncrypted.
  ///
  /// In fr, this message translates to:
  /// **'Ta position part chiffrée de bout en bout : seuls les destinataires la voient.'**
  String get chatXLocationEncrypted;

  /// No description provided for @chatXLocationSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer ma position'**
  String get chatXLocationSend;

  /// No description provided for @chatXLocationFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'obtenir ta position pour le moment. Réessaie.'**
  String get chatXLocationFailed;

  /// No description provided for @chatXMediaEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Rien d\'échangé ici pour l\'instant.'**
  String get chatXMediaEmpty;

  /// No description provided for @chatXMediaTabMedia.
  ///
  /// In fr, this message translates to:
  /// **'Médias'**
  String get chatXMediaTabMedia;

  /// No description provided for @chatXMediaTabDocs.
  ///
  /// In fr, this message translates to:
  /// **'Documents'**
  String get chatXMediaTabDocs;

  /// No description provided for @chatXMediaTabLinks.
  ///
  /// In fr, this message translates to:
  /// **'Liens'**
  String get chatXMediaTabLinks;

  /// No description provided for @chatXMore.
  ///
  /// In fr, this message translates to:
  /// **'Plus'**
  String get chatXMore;

  /// No description provided for @chatXOnPokou.
  ///
  /// In fr, this message translates to:
  /// **'Sur Pokou'**
  String get chatXOnPokou;

  /// No description provided for @chatXPhoneHidden.
  ///
  /// In fr, this message translates to:
  /// **'Numéro masqué'**
  String get chatXPhoneHidden;

  /// No description provided for @chatXPrivacyPhone.
  ///
  /// In fr, this message translates to:
  /// **'Mon numéro de téléphone'**
  String get chatXPrivacyPhone;

  /// No description provided for @chatXPrivacyPhoneSub.
  ///
  /// In fr, this message translates to:
  /// **'Jamais visible dans les groupes'**
  String get chatXPrivacyPhoneSub;

  /// No description provided for @chatXPrivacyPhoneBody.
  ///
  /// In fr, this message translates to:
  /// **'Qui peut voir ton numéro sur ta fiche. Les membres d\'un groupe ne le voient jamais : ils te joignent par le groupe.'**
  String get chatXPrivacyPhoneBody;

  /// No description provided for @chatXPrivacyPhoneContacts.
  ///
  /// In fr, this message translates to:
  /// **'Visible par mes contacts'**
  String get chatXPrivacyPhoneContacts;

  /// No description provided for @chatXPrivacyPhoneHidden.
  ///
  /// In fr, this message translates to:
  /// **'Masqué'**
  String get chatXPrivacyPhoneHidden;

  /// No description provided for @chatXPrivacyPhoneHiddenSub.
  ///
  /// In fr, this message translates to:
  /// **'Sauf pour les contacts que tu autorises'**
  String get chatXPrivacyPhoneHiddenSub;

  /// No description provided for @chatXPrivacyPhoneAllowed.
  ///
  /// In fr, this message translates to:
  /// **'Contacts autorisés'**
  String get chatXPrivacyPhoneAllowed;

  /// No description provided for @chatXSeeMedia.
  ///
  /// In fr, this message translates to:
  /// **'Voir les médias'**
  String get chatXSeeMedia;

  /// No description provided for @chatXShareAction.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get chatXShareAction;

  /// No description provided for @chatXShareContactTitle.
  ///
  /// In fr, this message translates to:
  /// **'Partager ce contact ?'**
  String get chatXShareContactTitle;

  /// No description provided for @chatXShareContactBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu t\'apprêtes à partager le numéro d\'une autre personne. Assure-toi qu\'elle est d\'accord avant de l\'envoyer. Tu es responsable des informations que tu partages sur Pokou.'**
  String get chatXShareContactBody;

  /// No description provided for @chatXShareContactPick.
  ///
  /// In fr, this message translates to:
  /// **'Partager un contact'**
  String get chatXShareContactPick;

  /// No description provided for @chatXShareContactSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un nom ou un numéro'**
  String get chatXShareContactSearch;

  /// No description provided for @chatXShareContactEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun contact'**
  String get chatXShareContactEmpty;

  /// No description provided for @chatXShareFromPhoneBook.
  ///
  /// In fr, this message translates to:
  /// **'Tout le répertoire du téléphone'**
  String get chatXShareFromPhoneBook;

  /// No description provided for @chatXShareFromPhoneBookRefused.
  ///
  /// In fr, this message translates to:
  /// **'Accès au répertoire refusé : autorise-le dans les réglages du téléphone.'**
  String get chatXShareFromPhoneBookRefused;

  /// No description provided for @pokoumojiTab.
  ///
  /// In fr, this message translates to:
  /// **'Pokoumoji'**
  String get pokoumojiTab;

  /// No description provided for @pokoumojiTooMany.
  ///
  /// In fr, this message translates to:
  /// **'Message trop long : 50 Pokoumoji et 4 000 caractères au plus.'**
  String get pokoumojiTooMany;

  /// No description provided for @pokoumojiSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un Pokoumoji'**
  String get pokoumojiSearchHint;

  /// No description provided for @pokoumojiNoResults.
  ///
  /// In fr, this message translates to:
  /// **'Aucun Pokoumoji pour « {query} »'**
  String pokoumojiNoResults(String query);

  /// No description provided for @pokoumojiRecents.
  ///
  /// In fr, this message translates to:
  /// **'Récents'**
  String get pokoumojiRecents;

  /// No description provided for @pokoumojiRecentsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Tes Pokoumoji récents apparaîtront ici.'**
  String get pokoumojiRecentsEmpty;

  /// No description provided for @pokoumojiSkinTone.
  ///
  /// In fr, this message translates to:
  /// **'Carnation {tone}'**
  String pokoumojiSkinTone(String tone);

  /// No description provided for @pokoumojiBubbles.
  ///
  /// In fr, this message translates to:
  /// **'Bulles'**
  String get pokoumojiBubbles;

  /// No description provided for @pokoumojiVariantsHint.
  ///
  /// In fr, this message translates to:
  /// **'Appui long : autres variantes'**
  String get pokoumojiVariantsHint;

  /// No description provided for @statusAudioMute.
  ///
  /// In fr, this message translates to:
  /// **'Couper le son'**
  String get statusAudioMute;

  /// No description provided for @statusAudioUnmute.
  ///
  /// In fr, this message translates to:
  /// **'Remettre le son'**
  String get statusAudioUnmute;

  /// No description provided for @statusFilters.
  ///
  /// In fr, this message translates to:
  /// **'Filtres'**
  String get statusFilters;

  /// No description provided for @statusFilterNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun'**
  String get statusFilterNone;

  /// No description provided for @statusFilterWarm.
  ///
  /// In fr, this message translates to:
  /// **'Chaud'**
  String get statusFilterWarm;

  /// No description provided for @statusFilterCool.
  ///
  /// In fr, this message translates to:
  /// **'Froid'**
  String get statusFilterCool;

  /// No description provided for @statusFilterMono.
  ///
  /// In fr, this message translates to:
  /// **'Noir et blanc'**
  String get statusFilterMono;

  /// No description provided for @statusFilterSepia.
  ///
  /// In fr, this message translates to:
  /// **'Sépia'**
  String get statusFilterSepia;

  /// No description provided for @statusGif.
  ///
  /// In fr, this message translates to:
  /// **'GIF'**
  String get statusGif;

  /// No description provided for @statusGifTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'Ce GIF est trop lourd pour un statut (15 Mo au plus).'**
  String get statusGifTooLarge;

  /// No description provided for @statusMusic.
  ///
  /// In fr, this message translates to:
  /// **'Musique'**
  String get statusMusic;

  /// No description provided for @statusMusicRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer la musique'**
  String get statusMusicRemove;

  /// No description provided for @statusMusicStart.
  ///
  /// In fr, this message translates to:
  /// **'Début de l’extrait : {time}'**
  String statusMusicStart(String time);

  /// No description provided for @statusMusicClipNote.
  ///
  /// In fr, this message translates to:
  /// **'30 secondes au plus sont lues pendant le statut.'**
  String get statusMusicClipNote;

  /// No description provided for @statusMusicTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier audio est trop lourd (15 Mo au plus).'**
  String get statusMusicTooLarge;

  /// No description provided for @statusMusicUnreadable.
  ///
  /// In fr, this message translates to:
  /// **'Ce fichier audio ne peut pas être lu.'**
  String get statusMusicUnreadable;

  /// No description provided for @statusOverlayTextHint.
  ///
  /// In fr, this message translates to:
  /// **'Écrire sur le média…'**
  String get statusOverlayTextHint;

  /// No description provided for @statusColorFilter.
  ///
  /// In fr, this message translates to:
  /// **'Couleur'**
  String get statusColorFilter;

  /// No description provided for @statusOriginalColor.
  ///
  /// In fr, this message translates to:
  /// **'Original'**
  String get statusOriginalColor;

  /// No description provided for @babaSemanticLabel.
  ///
  /// In fr, this message translates to:
  /// **'BABA, l\'IA de Pokou'**
  String get babaSemanticLabel;

  /// No description provided for @babaStateAsleep.
  ///
  /// In fr, this message translates to:
  /// **'au repos'**
  String get babaStateAsleep;

  /// No description provided for @babaStateWaking.
  ///
  /// In fr, this message translates to:
  /// **'se réveille'**
  String get babaStateWaking;

  /// No description provided for @babaStateListening.
  ///
  /// In fr, this message translates to:
  /// **'à l\'écoute'**
  String get babaStateListening;

  /// No description provided for @babaStateThinking.
  ///
  /// In fr, this message translates to:
  /// **'réfléchit'**
  String get babaStateThinking;

  /// No description provided for @babaStateFallingAsleep.
  ///
  /// In fr, this message translates to:
  /// **'s\'endort'**
  String get babaStateFallingAsleep;

  /// No description provided for @searchScopeAds.
  ///
  /// In fr, this message translates to:
  /// **'Annonces'**
  String get searchScopeAds;

  /// No description provided for @searchScopePots.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes'**
  String get searchScopePots;

  /// No description provided for @searchScopePharmacies.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacies'**
  String get searchScopePharmacies;

  /// No description provided for @searchScopeChannels.
  ///
  /// In fr, this message translates to:
  /// **'Chaînes'**
  String get searchScopeChannels;

  /// No description provided for @koryTestPaymentNotice.
  ///
  /// In fr, this message translates to:
  /// **'Paiement de test : aucun débit, l’effet est immédiat.'**
  String get koryTestPaymentNotice;

  /// No description provided for @koryXTransactionRefRequired.
  ///
  /// In fr, this message translates to:
  /// **'Référence de transaction (obligatoire)'**
  String get koryXTransactionRefRequired;

  /// No description provided for @koryXTransactionRefError.
  ///
  /// In fr, this message translates to:
  /// **'Saisis la référence de la transaction ({min} à {max} caractères) : le collecteur la vérifie avant de confirmer.'**
  String koryXTransactionRefError(int min, int max);

  /// No description provided for @koryWeroSendVia.
  ///
  /// In fr, this message translates to:
  /// **'Envoie ta participation via Wero à {id}'**
  String koryWeroSendVia(String id);

  /// No description provided for @koryWeroHint.
  ///
  /// In fr, this message translates to:
  /// **'Depuis l’appli de ta banque. Kory ne fait pas transiter l’argent.'**
  String get koryWeroHint;

  /// No description provided for @koryWeroCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier l’identifiant Wero'**
  String get koryWeroCopy;

  /// No description provided for @koryWeroSetupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir aussi via Wero'**
  String get koryWeroSetupTitle;

  /// No description provided for @koryWeroSetupNone.
  ///
  /// In fr, this message translates to:
  /// **'Non indiqué : mobile money seulement'**
  String get koryWeroSetupNone;

  /// No description provided for @koryWeroIdLabel.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de mobile ou e-mail Wero'**
  String get koryWeroIdLabel;

  /// No description provided for @koryWeroIdHelp.
  ///
  /// In fr, this message translates to:
  /// **'Celui de ton compte Wero (+33… ou adresse e-mail). Les participants le verront pour t’envoyer leur participation.'**
  String get koryWeroIdHelp;

  /// No description provided for @koryWeroRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get koryWeroRemove;

  /// No description provided for @koryWeroSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get koryWeroSave;

  /// No description provided for @koryWeroSaved.
  ///
  /// In fr, this message translates to:
  /// **'Moyen de réception enregistré'**
  String get koryWeroSaved;

  /// No description provided for @koryWeroInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant Wero invalide : un numéro (+33…) ou une adresse e-mail.'**
  String get koryWeroInvalid;

  /// Retour dans l'appli après la page de paiement du site : le serveur a confirmé le paiement.
  ///
  /// In fr, this message translates to:
  /// **'Paiement confirmé.'**
  String get paymentConfirmedOnReturn;

  /// No description provided for @assimeThreadsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Messages Assimé'**
  String get assimeThreadsTitle;

  /// No description provided for @assimeThreadsEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune discussion pour l’instant. Contacte un vendeur depuis une annonce : vos échanges sur cette annonce se retrouvent ici.'**
  String get assimeThreadsEmpty;

  /// No description provided for @assimeThreadYouSell.
  ///
  /// In fr, this message translates to:
  /// **'Tu vends'**
  String get assimeThreadYouSell;

  /// No description provided for @assimeThreadYouBuy.
  ///
  /// In fr, this message translates to:
  /// **'Tu achètes'**
  String get assimeThreadYouBuy;

  /// No description provided for @assimeThreadSoldBadge.
  ///
  /// In fr, this message translates to:
  /// **'Vendue'**
  String get assimeThreadSoldBadge;

  /// No description provided for @assimeThreadUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Annonce retirée'**
  String get assimeThreadUnavailable;

  /// No description provided for @assimeThreadCodeUsed.
  ///
  /// In fr, this message translates to:
  /// **'Code utilisé : la vente est clôturée.'**
  String get assimeThreadCodeUsed;

  /// No description provided for @assimeThreadSaleClosed.
  ///
  /// In fr, this message translates to:
  /// **'Vente clôturée'**
  String get assimeThreadSaleClosed;

  /// No description provided for @assimeThreadSoldSeller.
  ///
  /// In fr, this message translates to:
  /// **'Vente clôturée avec {buyer} pour {price}. {buyer} est invité à te noter.'**
  String assimeThreadSoldSeller(String buyer, String price);

  /// No description provided for @assimeThreadSoldElsewhere.
  ///
  /// In fr, this message translates to:
  /// **'Cette annonce a été vendue.'**
  String get assimeThreadSoldElsewhere;

  /// No description provided for @assimeThreadPickListing.
  ///
  /// In fr, this message translates to:
  /// **'À propos de quelle annonce ?'**
  String get assimeThreadPickListing;

  /// No description provided for @assimeThreadNoListing.
  ///
  /// In fr, this message translates to:
  /// **'Ce vendeur n’a aucune annonce en ligne pour l’instant.'**
  String get assimeThreadNoListing;

  /// No description provided for @assimeThreadOpenFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d’ouvrir la discussion pour l’instant.'**
  String get assimeThreadOpenFailed;

  /// No description provided for @attachEvent.
  ///
  /// In fr, this message translates to:
  /// **'Évènement'**
  String get attachEvent;

  /// No description provided for @mediaEvent.
  ///
  /// In fr, this message translates to:
  /// **'📅 Évènement'**
  String get mediaEvent;

  /// No description provided for @eventComposerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nouvel évènement'**
  String get eventComposerTitle;

  /// No description provided for @eventTitleLabel.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get eventTitleLabel;

  /// No description provided for @eventTitleHint.
  ///
  /// In fr, this message translates to:
  /// **'Anniversaire d\'Awa'**
  String get eventTitleHint;

  /// No description provided for @eventTitleRequired.
  ///
  /// In fr, this message translates to:
  /// **'Donne un titre à l\'évènement.'**
  String get eventTitleRequired;

  /// No description provided for @eventStartsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Début'**
  String get eventStartsLabel;

  /// No description provided for @eventEndsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Fin'**
  String get eventEndsLabel;

  /// No description provided for @eventAddEnd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une heure de fin'**
  String get eventAddEnd;

  /// No description provided for @eventRemoveEnd.
  ///
  /// In fr, this message translates to:
  /// **'Retirer l\'heure de fin'**
  String get eventRemoveEnd;

  /// No description provided for @eventEndBeforeStart.
  ///
  /// In fr, this message translates to:
  /// **'La fin doit venir après le début.'**
  String get eventEndBeforeStart;

  /// No description provided for @eventOnline.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get eventOnline;

  /// No description provided for @eventPlaceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Lieu'**
  String get eventPlaceLabel;

  /// No description provided for @eventPlaceHint.
  ///
  /// In fr, this message translates to:
  /// **'Maquis Le Baobab, Lomé'**
  String get eventPlaceHint;

  /// No description provided for @eventDescriptionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Description (facultatif)'**
  String get eventDescriptionLabel;

  /// No description provided for @eventSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer l\'évènement'**
  String get eventSend;

  /// No description provided for @eventRsvpYes.
  ///
  /// In fr, this message translates to:
  /// **'Je viens'**
  String get eventRsvpYes;

  /// No description provided for @eventRsvpMaybe.
  ///
  /// In fr, this message translates to:
  /// **'Peut-être'**
  String get eventRsvpMaybe;

  /// No description provided for @eventRsvpNo.
  ///
  /// In fr, this message translates to:
  /// **'Non'**
  String get eventRsvpNo;

  /// No description provided for @eventRsvpFailed.
  ///
  /// In fr, this message translates to:
  /// **'Réponse non envoyée. Réessaie.'**
  String get eventRsvpFailed;

  /// No description provided for @eventAddToCalendar.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter à mon agenda'**
  String get eventAddToCalendar;

  /// No description provided for @eventRemindMe.
  ///
  /// In fr, this message translates to:
  /// **'Me le rappeler'**
  String get eventRemindMe;

  /// No description provided for @eventReminderOn.
  ///
  /// In fr, this message translates to:
  /// **'Rappel prévu'**
  String get eventReminderOn;

  /// No description provided for @eventReminderSet.
  ///
  /// In fr, this message translates to:
  /// **'Rappel prévu une heure avant.'**
  String get eventReminderSet;

  /// No description provided for @eventReminderCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Rappel annulé.'**
  String get eventReminderCancelled;

  /// No description provided for @eventReminderFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de programmer le rappel.'**
  String get eventReminderFailed;

  /// No description provided for @eventReminderChannel.
  ///
  /// In fr, this message translates to:
  /// **'Rappels d\'évènements'**
  String get eventReminderChannel;

  /// No description provided for @eventReminderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt : {title}'**
  String eventReminderTitle(String title);

  /// No description provided for @eventPast.
  ///
  /// In fr, this message translates to:
  /// **'Évènement passé'**
  String get eventPast;

  /// No description provided for @eventCalendarFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'ouvrir l\'agenda.'**
  String get eventCalendarFailed;

  /// No description provided for @eventNeedsEncryption.
  ///
  /// In fr, this message translates to:
  /// **'Un évènement ne part que chiffré : ce contact doit mettre Pokou à jour.'**
  String get eventNeedsEncryption;

  /// No description provided for @channelToolsMenu.
  ///
  /// In fr, this message translates to:
  /// **'Outils de la chaîne'**
  String get channelToolsMenu;

  /// No description provided for @channelStatsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques'**
  String get channelStatsTitle;

  /// No description provided for @channelStatsFollowers.
  ///
  /// In fr, this message translates to:
  /// **'Abonnés'**
  String get channelStatsFollowers;

  /// No description provided for @channelStats7d.
  ///
  /// In fr, this message translates to:
  /// **'7 derniers jours'**
  String get channelStats7d;

  /// No description provided for @channelStats30d.
  ///
  /// In fr, this message translates to:
  /// **'30 derniers jours'**
  String get channelStats30d;

  /// No description provided for @channelStatsChange.
  ///
  /// In fr, this message translates to:
  /// **'+{gained} arrivées · −{lost} départs'**
  String channelStatsChange(int gained, int lost);

  /// No description provided for @channelStatsViews.
  ///
  /// In fr, this message translates to:
  /// **'Vues'**
  String get channelStatsViews;

  /// No description provided for @channelStatsAverageViews.
  ///
  /// In fr, this message translates to:
  /// **'Vues par publication'**
  String get channelStatsAverageViews;

  /// No description provided for @channelStatsReactions.
  ///
  /// In fr, this message translates to:
  /// **'Réactions'**
  String get channelStatsReactions;

  /// No description provided for @channelStatsPosts.
  ///
  /// In fr, this message translates to:
  /// **'Publications'**
  String get channelStatsPosts;

  /// No description provided for @channelStatsTopPosts.
  ///
  /// In fr, this message translates to:
  /// **'Publications les plus vues'**
  String get channelStatsTopPosts;

  /// No description provided for @channelStatsRecentPosts.
  ///
  /// In fr, this message translates to:
  /// **'Vues par publication récente'**
  String get channelStatsRecentPosts;

  /// No description provided for @channelStatsNoPosts.
  ///
  /// In fr, this message translates to:
  /// **'Aucune publication pour l\'instant.'**
  String get channelStatsNoPosts;

  /// No description provided for @channelStatsAttachment.
  ///
  /// In fr, this message translates to:
  /// **'Pièce jointe'**
  String get channelStatsAttachment;

  /// No description provided for @channelStatsLoadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques indisponibles.'**
  String get channelStatsLoadFailed;

  /// No description provided for @channelFollowersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Abonnés et admins'**
  String get channelFollowersTitle;

  /// No description provided for @channelFollowersSearch.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un abonné'**
  String get channelFollowersSearch;

  /// No description provided for @channelFollowersEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Personne ne suit encore la chaîne.'**
  String get channelFollowersEmpty;

  /// No description provided for @channelRoleAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Admin'**
  String get channelRoleAdmin;

  /// No description provided for @channelMakeAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Nommer admin'**
  String get channelMakeAdmin;

  /// No description provided for @channelRemoveAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Retirer des admins'**
  String get channelRemoveAdmin;

  /// No description provided for @channelInviteAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Inviter un contact comme admin'**
  String get channelInviteAdmin;

  /// No description provided for @channelInviteAdminSent.
  ///
  /// In fr, this message translates to:
  /// **'Invitation envoyée.'**
  String get channelInviteAdminSent;

  /// No description provided for @channelActionFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'action n\'a pas abouti. Réessaie.'**
  String get channelActionFailed;

  /// No description provided for @channelTransfer.
  ///
  /// In fr, this message translates to:
  /// **'Céder la chaîne'**
  String get channelTransfer;

  /// No description provided for @channelTransferHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisis un admin. Pour céder à quelqu\'un d\'autre, nomme-le admin d\'abord.'**
  String get channelTransferHint;

  /// No description provided for @channelTransferNoAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Aucun admin pour l\'instant : nomme d\'abord un abonné admin.'**
  String get channelTransferNoAdmin;

  /// No description provided for @channelTransferTitle.
  ///
  /// In fr, this message translates to:
  /// **'Céder la chaîne à {name} ?'**
  String channelTransferTitle(String name);

  /// No description provided for @channelTransferBody.
  ///
  /// In fr, this message translates to:
  /// **'{name} deviendra le créateur. Tu resteras admin, mais tu ne pourras plus gérer les admins ni céder la chaîne.'**
  String channelTransferBody(String name);

  /// No description provided for @channelTransferConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Céder'**
  String get channelTransferConfirm;

  /// No description provided for @channelTransferDone.
  ///
  /// In fr, this message translates to:
  /// **'La chaîne a été cédée.'**
  String get channelTransferDone;

  /// No description provided for @channelAdminInvitationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Invitations à administrer'**
  String get channelAdminInvitationsTitle;

  /// No description provided for @channelAdminInvitationBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu es invité à administrer « {channel} ».'**
  String channelAdminInvitationBody(String channel);

  /// No description provided for @channelAdminAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get channelAdminAccept;

  /// No description provided for @channelAdminDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get channelAdminDecline;

  /// No description provided for @channelTranslate.
  ///
  /// In fr, this message translates to:
  /// **'Traduire'**
  String get channelTranslate;

  /// No description provided for @channelShowOriginal.
  ///
  /// In fr, this message translates to:
  /// **'Voir l\'original'**
  String get channelShowOriginal;

  /// No description provided for @channelTranslateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Traduction indisponible pour l\'instant.'**
  String get channelTranslateFailed;

  /// No description provided for @comFilter.
  ///
  /// In fr, this message translates to:
  /// **'Communautés'**
  String get comFilter;

  /// No description provided for @comNewCommunityHint.
  ///
  /// In fr, this message translates to:
  /// **'Réunis plusieurs groupes autour d’un même sujet'**
  String get comNewCommunityHint;

  /// No description provided for @comAnnouncements.
  ///
  /// In fr, this message translates to:
  /// **'Annonces'**
  String get comAnnouncements;

  /// No description provided for @comMembersAndGroups.
  ///
  /// In fr, this message translates to:
  /// **'{members, plural, =1{1 membre} other{{members} membres}} · Annonces et {groups, plural, =0{aucun groupe} =1{1 groupe} other{{groups} groupes}}'**
  String comMembersAndGroups(int members, int groups);

  /// No description provided for @comSeeAllGroups.
  ///
  /// In fr, this message translates to:
  /// **'Voir les {count} groupes'**
  String comSeeAllGroups(int count);

  /// No description provided for @comNoMessageYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun message pour l’instant'**
  String get comNoMessageYet;

  /// No description provided for @comYesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get comYesterday;

  /// No description provided for @comEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune communauté pour l’instant'**
  String get comEmptyTitle;

  /// No description provided for @comEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Une communauté réunit plusieurs groupes autour d’un même sujet : ton école, ton quartier, ton association.'**
  String get comEmptyBody;

  /// No description provided for @comCreateCta.
  ///
  /// In fr, this message translates to:
  /// **'Créer une communauté'**
  String get comCreateCta;

  /// No description provided for @comEmptyLinkHint.
  ///
  /// In fr, this message translates to:
  /// **'Tu as reçu un lien ? Ouvre-le dans la discussion où on te l’a envoyé.'**
  String get comEmptyLinkHint;

  /// No description provided for @comIntroTitle.
  ///
  /// In fr, this message translates to:
  /// **'Réunis tes groupes dans une communauté'**
  String get comIntroTitle;

  /// No description provided for @comIntroBody.
  ///
  /// In fr, this message translates to:
  /// **'Pour une école, un quartier, une association : un seul endroit pour tous, et des groupes par sujet.'**
  String get comIntroBody;

  /// No description provided for @comIntroAnnounceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Une annonce pour tous'**
  String get comIntroAnnounceTitle;

  /// No description provided for @comIntroAnnounceBody.
  ///
  /// In fr, this message translates to:
  /// **'Le groupe Annonces envoie tes messages à tous les membres, en une fois.'**
  String get comIntroAnnounceBody;

  /// No description provided for @comIntroGroupsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Des groupes par sujet'**
  String get comIntroGroupsTitle;

  /// No description provided for @comIntroGroupsBody.
  ///
  /// In fr, this message translates to:
  /// **'Classes, sorties, covoiturage : chacun rejoint ceux qui le concernent.'**
  String get comIntroGroupsBody;

  /// No description provided for @comIntroNumbersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Des numéros protégés'**
  String get comIntroNumbersTitle;

  /// No description provided for @comIntroNumbersBody.
  ///
  /// In fr, this message translates to:
  /// **'Un membre ne voit les numéros que dans ses propres groupes. Ailleurs, il voit le nom de profil.'**
  String get comIntroNumbersBody;

  /// No description provided for @comIntroControlTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu gardes la main'**
  String get comIntroControlTitle;

  /// No description provided for @comIntroControlBody.
  ///
  /// In fr, this message translates to:
  /// **'Les administrateurs valident les nouveaux membres et les groupes proposés.'**
  String get comIntroControlBody;

  /// No description provided for @comStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get comStart;

  /// No description provided for @comStepName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get comStepName;

  /// No description provided for @comStepGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get comStepGroups;

  /// No description provided for @comStepCheck.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier'**
  String get comStepCheck;

  /// No description provided for @comStepSubtitleName.
  ///
  /// In fr, this message translates to:
  /// **'nom et description'**
  String get comStepSubtitleName;

  /// No description provided for @comStepSubtitleGroups.
  ///
  /// In fr, this message translates to:
  /// **'groupes'**
  String get comStepSubtitleGroups;

  /// No description provided for @comStepSubtitleCheck.
  ///
  /// In fr, this message translates to:
  /// **'vérifier'**
  String get comStepSubtitleCheck;

  /// No description provided for @comStepOf.
  ///
  /// In fr, this message translates to:
  /// **'Étape {step} sur {total} · {label}'**
  String comStepOf(int step, int total, String label);

  /// No description provided for @comContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get comContinue;

  /// No description provided for @comContinueWithGroups.
  ///
  /// In fr, this message translates to:
  /// **'Continuer avec {count, plural, =1{1 groupe} other{{count} groupes}}'**
  String comContinueWithGroups(int count);

  /// No description provided for @comCreateCommunity.
  ///
  /// In fr, this message translates to:
  /// **'Créer la communauté'**
  String get comCreateCommunity;

  /// No description provided for @comPhotoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Photo de la communauté'**
  String get comPhotoTitle;

  /// No description provided for @comPhotoHint.
  ///
  /// In fr, this message translates to:
  /// **'Facultative. Elle s’affiche en carré, pour la distinguer d’un groupe.'**
  String get comPhotoHint;

  /// No description provided for @comNameCounter.
  ///
  /// In fr, this message translates to:
  /// **'{count} sur {max} caractères'**
  String comNameCounter(int count, int max);

  /// No description provided for @comDescriptionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get comDescriptionLabel;

  /// No description provided for @comPublicInfoNote.
  ///
  /// In fr, this message translates to:
  /// **'Le nom, la photo et la description sont visibles de toute personne qui reçoit le lien d’invitation.'**
  String get comPublicInfoNote;

  /// No description provided for @comNewGroupHint.
  ///
  /// In fr, this message translates to:
  /// **'Il naît directement dans la communauté'**
  String get comNewGroupHint;

  /// No description provided for @comYourGroups.
  ///
  /// In fr, this message translates to:
  /// **'Tes groupes'**
  String get comYourGroups;

  /// No description provided for @comYourGroupsShort.
  ///
  /// In fr, this message translates to:
  /// **'Tes groupes'**
  String get comYourGroupsShort;

  /// No description provided for @comOnlyAdminGroups.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les groupes dont tu es administrateur peuvent être ajoutés.'**
  String get comOnlyAdminGroups;

  /// No description provided for @comMemberCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 membre} other{{count} membres}}'**
  String comMemberCount(int count);

  /// No description provided for @comAnnouncementsCreatedNote.
  ///
  /// In fr, this message translates to:
  /// **'Le groupe Annonces est créé d’office : tous les membres des groupes ajoutés le reçoivent.'**
  String get comAnnouncementsCreatedNote;

  /// No description provided for @comCreatedByYou.
  ///
  /// In fr, this message translates to:
  /// **'Communauté · créée par toi'**
  String get comCreatedByYou;

  /// No description provided for @comCheckGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get comCheckGroups;

  /// No description provided for @comCheckMembers.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get comCheckMembers;

  /// No description provided for @comCheckAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Administration'**
  String get comCheckAdmin;

  /// No description provided for @comCheckWhoAddsGroups.
  ///
  /// In fr, this message translates to:
  /// **'Qui ajoute des groupes'**
  String get comCheckWhoAddsGroups;

  /// No description provided for @comCheckNewMembers.
  ///
  /// In fr, this message translates to:
  /// **'Nouveaux membres'**
  String get comCheckNewMembers;

  /// No description provided for @comAnnouncementsPlus.
  ///
  /// In fr, this message translates to:
  /// **'Annonces + {count, plural, =0{aucun groupe} =1{1 groupe} other{{count} groupes}}'**
  String comAnnouncementsPlus(int count);

  /// No description provided for @comAnnouncementsPlusShort.
  ///
  /// In fr, this message translates to:
  /// **'Annonces + {count}'**
  String comAnnouncementsPlusShort(int count);

  /// No description provided for @comPeople.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 personne} other{{count} personnes}}'**
  String comPeople(int count);

  /// No description provided for @comYou.
  ///
  /// In fr, this message translates to:
  /// **'Toi'**
  String get comYou;

  /// No description provided for @comTheAdmins.
  ///
  /// In fr, this message translates to:
  /// **'Les administrateurs'**
  String get comTheAdmins;

  /// No description provided for @comAdminsShort.
  ///
  /// In fr, this message translates to:
  /// **'Admins'**
  String get comAdminsShort;

  /// No description provided for @comValidatedByAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Validés par un admin'**
  String get comValidatedByAdmin;

  /// No description provided for @comMembersWarned.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Le membre est prévenu} other{Les {count} membres sont prévenus}} dans leur groupe. Ils reçoivent désormais les annonces et peuvent quitter la communauté à tout moment.'**
  String comMembersWarned(int count);

  /// No description provided for @comReadyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ta communauté est prête'**
  String get comReadyTitle;

  /// No description provided for @comReadyBody.
  ///
  /// In fr, this message translates to:
  /// **'{name} : Annonces et {groups, plural, =0{aucun groupe} =1{1 groupe} other{{groups} groupes}}. {members, plural, =1{1 membre} other{Les {members} membres ont été prévenus}}.'**
  String comReadyBody(String name, int groups, int members);

  /// No description provided for @comInviteOthers.
  ///
  /// In fr, this message translates to:
  /// **'Inviter d’autres personnes'**
  String get comInviteOthers;

  /// No description provided for @comInviteOthersBody.
  ///
  /// In fr, this message translates to:
  /// **'Partage le lien : chaque personne voit un aperçu, puis un administrateur valide son entrée.'**
  String get comInviteOthersBody;

  /// No description provided for @comCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier'**
  String get comCopy;

  /// No description provided for @comShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager'**
  String get comShare;

  /// No description provided for @comSave.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get comSave;

  /// No description provided for @comQrCode.
  ///
  /// In fr, this message translates to:
  /// **'Code QR'**
  String get comQrCode;

  /// No description provided for @comLinkCopied.
  ///
  /// In fr, this message translates to:
  /// **'Lien copié'**
  String get comLinkCopied;

  /// No description provided for @comOpenCommunity.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir la communauté'**
  String get comOpenCommunity;

  /// No description provided for @comWriteFirstAnnouncement.
  ///
  /// In fr, this message translates to:
  /// **'Écrire la première annonce'**
  String get comWriteFirstAnnouncement;

  /// No description provided for @comQrSaved.
  ///
  /// In fr, this message translates to:
  /// **'Code QR enregistré dans tes photos'**
  String get comQrSaved;

  /// No description provided for @comResetLink.
  ///
  /// In fr, this message translates to:
  /// **'Réinitialiser le lien'**
  String get comResetLink;

  /// No description provided for @comResetLinkHint.
  ///
  /// In fr, this message translates to:
  /// **'L’ancien lien et l’ancien code ne marchent plus'**
  String get comResetLinkHint;

  /// No description provided for @comResetLinkConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Réinitialiser'**
  String get comResetLinkConfirm;

  /// No description provided for @comInviteLinkTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lien d’invitation'**
  String get comInviteLinkTitle;

  /// No description provided for @comNoLink.
  ///
  /// In fr, this message translates to:
  /// **'Pas de lien actif pour l’instant.'**
  String get comNoLink;

  /// No description provided for @comApproveMembers.
  ///
  /// In fr, this message translates to:
  /// **'Approuver les nouveaux membres'**
  String get comApproveMembers;

  /// No description provided for @comApproveMembersHint.
  ///
  /// In fr, this message translates to:
  /// **'Un administrateur valide chaque entrée'**
  String get comApproveMembersHint;

  /// No description provided for @comApproveMembersLinkHint.
  ///
  /// In fr, this message translates to:
  /// **'Recommandé pour une école ou une association'**
  String get comApproveMembersLinkHint;

  /// No description provided for @comLinkOutsideNote.
  ///
  /// In fr, this message translates to:
  /// **'Hors de Pokou, le lien ouvre une page d’aperçu qui invite à installer l’application.'**
  String get comLinkOutsideNote;

  /// No description provided for @comNoLongerMember.
  ///
  /// In fr, this message translates to:
  /// **'Tu ne fais plus partie de cette communauté.'**
  String get comNoLongerMember;

  /// No description provided for @comHeaderSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Communauté · {count, plural, =1{1 membre} other{{count} membres}}'**
  String comHeaderSubtitle(int count);

  /// No description provided for @comManageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Gérer la communauté'**
  String get comManageTitle;

  /// No description provided for @comInfoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Infos de la communauté'**
  String get comInfoTitle;

  /// No description provided for @comDeactivatedNote.
  ///
  /// In fr, this message translates to:
  /// **'Cette communauté a été désactivée. Ses groupes continuent sans elle ; Annonces reste lisible, en lecture seule.'**
  String get comDeactivatedNote;

  /// No description provided for @comWelcomeMember.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue ! Tu reçois les annonces de la communauté. Rejoins les groupes qui t’intéressent.'**
  String get comWelcomeMember;

  /// No description provided for @comOtherGroups.
  ///
  /// In fr, this message translates to:
  /// **'Autres groupes'**
  String get comOtherGroups;

  /// No description provided for @comGroupsToJoin.
  ///
  /// In fr, this message translates to:
  /// **'Groupes que tu peux rejoindre'**
  String get comGroupsToJoin;

  /// No description provided for @comMembersOnRequest.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 membre} other{{count} membres}} · sur demande'**
  String comMembersOnRequest(int count);

  /// No description provided for @comRequested.
  ///
  /// In fr, this message translates to:
  /// **'Demandé'**
  String get comRequested;

  /// No description provided for @comAsk.
  ///
  /// In fr, this message translates to:
  /// **'Demander'**
  String get comAsk;

  /// No description provided for @comJoin.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre'**
  String get comJoin;

  /// No description provided for @comOnRequestNote.
  ///
  /// In fr, this message translates to:
  /// **'Les groupes « sur demande » s’ouvrent après l’accord d’un administrateur du groupe.'**
  String get comOnRequestNote;

  /// No description provided for @comInvite.
  ///
  /// In fr, this message translates to:
  /// **'Inviter'**
  String get comInvite;

  /// No description provided for @comGroup.
  ///
  /// In fr, this message translates to:
  /// **'Groupe'**
  String get comGroup;

  /// No description provided for @comMembers.
  ///
  /// In fr, this message translates to:
  /// **'Membres'**
  String get comMembers;

  /// No description provided for @comRequests.
  ///
  /// In fr, this message translates to:
  /// **'Demandes'**
  String get comRequests;

  /// No description provided for @comGroupRequestSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée aux administrateurs du groupe.'**
  String get comGroupRequestSent;

  /// No description provided for @comCommunityGroup.
  ///
  /// In fr, this message translates to:
  /// **'Groupe de la communauté'**
  String get comCommunityGroup;

  /// No description provided for @comMembersCreatedBy.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 membre} other{{count} membres}} · créé par {name}'**
  String comMembersCreatedBy(int count, String name);

  /// No description provided for @comContactsInGroup.
  ///
  /// In fr, this message translates to:
  /// **'{names} et {count, plural, =1{1 autre de tes contacts} other{{count} autres de tes contacts}}'**
  String comContactsInGroup(String names, int count);

  /// No description provided for @comGroupVisibilityNote.
  ///
  /// In fr, this message translates to:
  /// **'Dans ce groupe, ton nom et ton numéro seront visibles de ses {count, plural, =1{1 membre} other{{count} membres}}.'**
  String comGroupVisibilityNote(int count);

  /// No description provided for @comAskToJoin.
  ///
  /// In fr, this message translates to:
  /// **'Demander à rejoindre'**
  String get comAskToJoin;

  /// No description provided for @comJoinGroup.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre le groupe'**
  String get comJoinGroup;

  /// No description provided for @comNotNow.
  ///
  /// In fr, this message translates to:
  /// **'Pas maintenant'**
  String get comNotNow;

  /// No description provided for @comPermissions.
  ///
  /// In fr, this message translates to:
  /// **'Autorisations'**
  String get comPermissions;

  /// No description provided for @comWhoAddsGroups.
  ///
  /// In fr, this message translates to:
  /// **'Qui ajoute des groupes'**
  String get comWhoAddsGroups;

  /// No description provided for @comEveryone.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get comEveryone;

  /// No description provided for @comEveryoneShort.
  ///
  /// In fr, this message translates to:
  /// **'tous'**
  String get comEveryoneShort;

  /// No description provided for @comMembersProposeHint.
  ///
  /// In fr, this message translates to:
  /// **'Les membres proposent, un admin valide'**
  String get comMembersProposeHint;

  /// No description provided for @comOnlyAdminsAddGroups.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les administrateurs ajoutent des groupes'**
  String get comOnlyAdminsAddGroups;

  /// No description provided for @comPrivateReplies.
  ///
  /// In fr, this message translates to:
  /// **'Réponses privées aux annonces'**
  String get comPrivateReplies;

  /// No description provided for @comPrivateRepliesHint.
  ///
  /// In fr, this message translates to:
  /// **'Les membres répondent à l’auteur seulement'**
  String get comPrivateRepliesHint;

  /// No description provided for @comNamePhotoDescription.
  ///
  /// In fr, this message translates to:
  /// **'Nom, photo et description'**
  String get comNamePhotoDescription;

  /// No description provided for @comAdminsOnly.
  ///
  /// In fr, this message translates to:
  /// **'Réservé aux administrateurs'**
  String get comAdminsOnly;

  /// No description provided for @comGroupsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get comGroupsTitle;

  /// No description provided for @comMembersAndAdmins.
  ///
  /// In fr, this message translates to:
  /// **'Membres et administrateurs'**
  String get comMembersAndAdmins;

  /// No description provided for @comPendingRequests.
  ///
  /// In fr, this message translates to:
  /// **'Demandes en attente'**
  String get comPendingRequests;

  /// No description provided for @comLinkActive.
  ///
  /// In fr, this message translates to:
  /// **'Actif'**
  String get comLinkActive;

  /// No description provided for @comLinkInactive.
  ///
  /// In fr, this message translates to:
  /// **'Inactif'**
  String get comLinkInactive;

  /// No description provided for @comDeactivate.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver la communauté'**
  String get comDeactivate;

  /// No description provided for @comGroupsKeepSettings.
  ///
  /// In fr, this message translates to:
  /// **'Chaque groupe garde ses propres administrateurs et réglages, mode preuve compris.'**
  String get comGroupsKeepSettings;

  /// No description provided for @comNameAndMembers.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {count, plural, =1{1 membre} other{{count} membres}}'**
  String comNameAndMembers(String name, int count);

  /// No description provided for @comAddOneOfYourGroups.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un de tes groupes'**
  String get comAddOneOfYourGroups;

  /// No description provided for @comInCommunity.
  ///
  /// In fr, this message translates to:
  /// **'Dans la communauté · {groups}'**
  String comInCommunity(String groups);

  /// No description provided for @comFixed.
  ///
  /// In fr, this message translates to:
  /// **'Fixe'**
  String get comFixed;

  /// No description provided for @comRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get comRemove;

  /// No description provided for @comRemoveGroupNote.
  ///
  /// In fr, this message translates to:
  /// **'Retirer un groupe ne le supprime pas : il redevient un groupe indépendant.'**
  String get comRemoveGroupNote;

  /// No description provided for @comAddGroups.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter {count, plural, =1{1 groupe} other{{count} groupes}}'**
  String comAddGroups(int count);

  /// No description provided for @comAgoMinutes.
  ///
  /// In fr, this message translates to:
  /// **'il y a {count} min'**
  String comAgoMinutes(int count);

  /// No description provided for @comAgoHours.
  ///
  /// In fr, this message translates to:
  /// **'il y a {count} h'**
  String comAgoHours(int count);

  /// No description provided for @comAgoDays.
  ///
  /// In fr, this message translates to:
  /// **'il y a {count} j'**
  String comAgoDays(int count);

  /// No description provided for @comProposedBy.
  ///
  /// In fr, this message translates to:
  /// **'Proposé par {name} · {count, plural, =1{1 membre} other{{count} membres}}'**
  String comProposedBy(String name, int count);

  /// No description provided for @comByCommunityLink.
  ///
  /// In fr, this message translates to:
  /// **'Par le lien de la communauté · {ago}'**
  String comByCommunityLink(String ago);

  /// No description provided for @comRefuse.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get comRefuse;

  /// No description provided for @comAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get comAccept;

  /// No description provided for @comNoRequests.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande en attente.'**
  String get comNoRequests;

  /// No description provided for @comNewMembers.
  ///
  /// In fr, this message translates to:
  /// **'Nouveaux membres'**
  String get comNewMembers;

  /// No description provided for @comProposedGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes proposés'**
  String get comProposedGroups;

  /// No description provided for @comRefusedNote.
  ///
  /// In fr, this message translates to:
  /// **'Ceux dont la demande est refusée n’en sont pas informés en détail : ils voient « Demande non acceptée ».'**
  String get comRefusedNote;

  /// No description provided for @comRequestNotAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Demande non acceptée'**
  String get comRequestNotAccepted;

  /// No description provided for @comMemberSince.
  ///
  /// In fr, this message translates to:
  /// **'Membre depuis le {date}'**
  String comMemberSince(String date);

  /// No description provided for @comWriteTo.
  ///
  /// In fr, this message translates to:
  /// **'Écrire à {name}'**
  String comWriteTo(String name);

  /// No description provided for @comSeeProfile.
  ///
  /// In fr, this message translates to:
  /// **'Voir le profil'**
  String get comSeeProfile;

  /// No description provided for @comMakeAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Nommer administrateur de la communauté'**
  String get comMakeAdmin;

  /// No description provided for @comMakeAdminHint.
  ///
  /// In fr, this message translates to:
  /// **'Il pourra gérer les groupes, les membres et les annonces'**
  String get comMakeAdminHint;

  /// No description provided for @comDismissAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Retirer le rôle d’administrateur'**
  String get comDismissAdmin;

  /// No description provided for @comRemoveFromCommunity.
  ///
  /// In fr, this message translates to:
  /// **'Retirer de la communauté'**
  String get comRemoveFromCommunity;

  /// No description provided for @comRemoveFromCommunityHint.
  ///
  /// In fr, this message translates to:
  /// **'{name} quitte aussi ses groupes de la communauté'**
  String comRemoveFromCommunityHint(String name);

  /// No description provided for @comMemberMenuNote.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les administrateurs voient ce menu. La personne retirée voit « Tu ne fais plus partie de cette communauté ».'**
  String get comMemberMenuNote;

  /// No description provided for @comCreator.
  ///
  /// In fr, this message translates to:
  /// **'Créateur'**
  String get comCreator;

  /// No description provided for @comAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Admin'**
  String get comAdmin;

  /// No description provided for @comAdmins.
  ///
  /// In fr, this message translates to:
  /// **'Administrateurs'**
  String get comAdmins;

  /// No description provided for @comSearchMember.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un membre'**
  String get comSearchMember;

  /// No description provided for @comNumbersVisibleNote.
  ///
  /// In fr, this message translates to:
  /// **'Tu vois les numéros parce que tu es administrateur. Un membre ne les voit que dans ses propres groupes.'**
  String get comNumbersVisibleNote;

  /// No description provided for @comDeactivated.
  ///
  /// In fr, this message translates to:
  /// **'Communauté désactivée.'**
  String get comDeactivated;

  /// No description provided for @comDeactivateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver {name} ?'**
  String comDeactivateTitle(String name);

  /// No description provided for @comDeactivateBody.
  ///
  /// In fr, this message translates to:
  /// **'Les groupes ne disparaissent pas : seule la communauté qui les relie s’arrête.'**
  String get comDeactivateBody;

  /// No description provided for @comWhatChanges.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui change'**
  String get comWhatChanges;

  /// No description provided for @comDeactivateGroupsStay.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Les groupes restent} =1{Le groupe reste} other{Les {count} groupes restent}}, avec leurs membres et leurs messages : ils redeviennent des groupes indépendants.'**
  String comDeactivateGroupsStay(int count);

  /// No description provided for @comDeactivateReadOnly.
  ///
  /// In fr, this message translates to:
  /// **'Annonces passe en lecture seule : chacun garde l’historique.'**
  String get comDeactivateReadOnly;

  /// No description provided for @comDeactivateLinkStops.
  ///
  /// In fr, this message translates to:
  /// **'Le lien d’invitation et le code QR ne marchent plus.'**
  String get comDeactivateLinkStops;

  /// No description provided for @comDeactivateMembersWarned.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Le membre est prévenu.} other{Les {count} membres sont prévenus.}}'**
  String comDeactivateMembersWarned(int count);

  /// No description provided for @comDefinitive.
  ///
  /// In fr, this message translates to:
  /// **'Je comprends que c’est définitif.'**
  String get comDefinitive;

  /// No description provided for @comCreatedByOn.
  ///
  /// In fr, this message translates to:
  /// **'créée par {name} le {date}'**
  String comCreatedByOn(String name, String date);

  /// No description provided for @comCreatedBy.
  ///
  /// In fr, this message translates to:
  /// **'créée par {name}'**
  String comCreatedBy(String name);

  /// No description provided for @comAnnouncementNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications des annonces'**
  String get comAnnouncementNotifications;

  /// No description provided for @comNumberPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Ton numéro est visible des administrateurs et des membres de tes groupes. Ailleurs dans la communauté, on voit ton nom de profil.'**
  String get comNumberPrivacy;

  /// No description provided for @comLeaveBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu quittes {name} et les groupes où tu es : {groups}.'**
  String comLeaveBody(String name, String groups);

  /// No description provided for @comLeaveNote.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les administrateurs sont prévenus. Tu gardes l’historique de tes discussions.'**
  String get comLeaveNote;

  /// No description provided for @comStay.
  ///
  /// In fr, this message translates to:
  /// **'Rester'**
  String get comStay;

  /// No description provided for @comReport.
  ///
  /// In fr, this message translates to:
  /// **'Signaler la communauté'**
  String get comReport;

  /// No description provided for @comReportBody.
  ///
  /// In fr, this message translates to:
  /// **'L’équipe Pokou examinera cette communauté. Les administrateurs ne savent pas qui l’a signalée.'**
  String get comReportBody;

  /// No description provided for @comReportConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Signaler'**
  String get comReportConfirm;

  /// No description provided for @comReported.
  ///
  /// In fr, this message translates to:
  /// **'Merci, la communauté a été signalée.'**
  String get comReported;

  /// No description provided for @comJoinCommunity.
  ///
  /// In fr, this message translates to:
  /// **'Rejoindre la communauté'**
  String get comJoinCommunity;

  /// No description provided for @comJoinRequestSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée : un administrateur doit valider ton entrée.'**
  String get comJoinRequestSent;

  /// No description provided for @comOnRequest.
  ///
  /// In fr, this message translates to:
  /// **'sur demande'**
  String get comOnRequest;

  /// No description provided for @comInviteNumberNote.
  ///
  /// In fr, this message translates to:
  /// **'Ton numéro n’est montré qu’aux administrateurs et aux membres des groupes que tu rejoindras.'**
  String get comInviteNumberNote;

  /// No description provided for @comAnnouncementsAdminsOnly.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les administrateurs envoient des annonces.'**
  String get comAnnouncementsAdminsOnly;

  /// No description provided for @comAnnouncementsLongPress.
  ///
  /// In fr, this message translates to:
  /// **'Appuie longuement sur une annonce pour réagir ou répondre en privé à son auteur.'**
  String get comAnnouncementsLongPress;

  /// No description provided for @forwardContactNotToGroup.
  ///
  /// In fr, this message translates to:
  /// **'Une fiche contact ne se transfère pas dans un groupe : son numéro y serait vu de tous les membres.'**
  String get forwardContactNotToGroup;

  /// No description provided for @proofLowerTierTitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} a la main'**
  String proofLowerTierTitle(String name);

  /// No description provided for @proofLowerTierBody.
  ///
  /// In fr, this message translates to:
  /// **'{name} a une offre Pokou certifié supérieure à la tienne : dans votre discussion, c\'est cette offre qui décide du mode preuve. Passe à la même offre pour avoir la main.'**
  String proofLowerTierBody(String name);

  /// No description provided for @proofUpgradeDifference.
  ///
  /// In fr, this message translates to:
  /// **'{plan} : seulement la différence, {amount} TTC'**
  String proofUpgradeDifference(String plan, String amount);

  /// No description provided for @proofUpgradeAction.
  ///
  /// In fr, this message translates to:
  /// **'Passer à l\'offre supérieure'**
  String get proofUpgradeAction;

  /// No description provided for @proofUpgradeDecline.
  ///
  /// In fr, this message translates to:
  /// **'Laisser la main'**
  String get proofUpgradeDecline;

  /// No description provided for @proofLeaveHand.
  ///
  /// In fr, this message translates to:
  /// **'D\'accord : {name} garde la main sur le mode preuve.'**
  String proofLeaveHand(String name);

  /// No description provided for @proofProForcedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve automatique'**
  String get proofProForcedTitle;

  /// No description provided for @proofProForcedBody.
  ///
  /// In fr, this message translates to:
  /// **'Discussion avec un Pokou certifié Pro : le mode preuve est activé d\'office et ne peut pas être désactivé tant que l\'un de vous est Pro.'**
  String get proofProForcedBody;

  /// No description provided for @proofProForcedNotice.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve activé automatiquement : discussion avec un Pokou certifié Pro'**
  String get proofProForcedNotice;

  /// No description provided for @dmDisappearingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Messages éphémères'**
  String get dmDisappearingTitle;

  /// No description provided for @dmDisappearingHint.
  ///
  /// In fr, this message translates to:
  /// **'Tes nouveaux messages dans cette discussion disparaîtront après la durée choisie.'**
  String get dmDisappearingHint;

  /// No description provided for @dmDisappearingCertifiedWarning.
  ///
  /// In fr, this message translates to:
  /// **'{name} est Pokou certifié : {name} continuera de voir ces messages après leur disparition chez toi.'**
  String dmDisappearingCertifiedWarning(String name);

  /// No description provided for @dmDisappearingFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de modifier les messages éphémères.'**
  String get dmDisappearingFailed;

  /// No description provided for @presenceOnlineNow.
  ///
  /// In fr, this message translates to:
  /// **'en ligne'**
  String get presenceOnlineNow;

  /// No description provided for @presenceLastSeenToday.
  ///
  /// In fr, this message translates to:
  /// **'vu aujourd\'hui à {time}'**
  String presenceLastSeenToday(String time);

  /// No description provided for @presenceLastSeenOn.
  ///
  /// In fr, this message translates to:
  /// **'vu le {date}'**
  String presenceLastSeenOn(String date);

  /// No description provided for @groupReceiptsReadBy.
  ///
  /// In fr, this message translates to:
  /// **'Lu par'**
  String get groupReceiptsReadBy;

  /// No description provided for @groupReceiptsDeliveredTo.
  ///
  /// In fr, this message translates to:
  /// **'Remis à'**
  String get groupReceiptsDeliveredTo;

  /// No description provided for @groupReceiptsRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore remis'**
  String get groupReceiptsRemaining;

  /// No description provided for @groupReceiptsLoadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les infos du message.'**
  String get groupReceiptsLoadFailed;

  /// No description provided for @storageSaveToGallery.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer dans la galerie'**
  String get storageSaveToGallery;

  /// No description provided for @storageSaveToGallerySub.
  ///
  /// In fr, this message translates to:
  /// **'Photos reçues, automatiquement'**
  String get storageSaveToGallerySub;

  /// No description provided for @privacyScreenshots.
  ///
  /// In fr, this message translates to:
  /// **'Captures d\'écran'**
  String get privacyScreenshots;

  /// No description provided for @privacyScreenshotsSub.
  ///
  /// In fr, this message translates to:
  /// **'Bloquées sur ta photo de profil et tes statuts'**
  String get privacyScreenshotsSub;

  /// No description provided for @aboutCopyright.
  ///
  /// In fr, this message translates to:
  /// **'© 2026 P & ASSOCIÉS. Tous droits réservés.'**
  String get aboutCopyright;

  /// No description provided for @babaConsentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Parler à Baba'**
  String get babaConsentTitle;

  /// No description provided for @babaConsentBody.
  ///
  /// In fr, this message translates to:
  /// **'Baba est une intelligence artificielle. Les messages que tu lui écris sont envoyés à son service d\'IA pour qu\'il te réponde. Il ne lit pas tes autres discussions. Es-tu d\'accord ?'**
  String get babaConsentBody;

  /// No description provided for @babaConsentAccept.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte'**
  String get babaConsentAccept;

  /// No description provided for @babaConsentDecline.
  ///
  /// In fr, this message translates to:
  /// **'Pas maintenant'**
  String get babaConsentDecline;

  /// No description provided for @notifLockedPhone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone verrouillé'**
  String get notifLockedPhone;

  /// No description provided for @notifLockedPhoneSub.
  ///
  /// In fr, this message translates to:
  /// **'Sonne et vibre jusqu\'à ce que tu répondes ou refuses'**
  String get notifLockedPhoneSub;

  /// No description provided for @dossierCardCourier.
  ///
  /// In fr, this message translates to:
  /// **'Ta candidature Win Pokou'**
  String get dossierCardCourier;

  /// No description provided for @dossierCardPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'{name} sur Honam'**
  String dossierCardPharmacy(String name);

  /// No description provided for @dossierCardPoints.
  ///
  /// In fr, this message translates to:
  /// **'Dossier à reprendre · {count, plural, =1{1 point} other{{count} points}}'**
  String dossierCardPoints(int count);

  /// No description provided for @dossierTitleCourier.
  ///
  /// In fr, this message translates to:
  /// **'Ton dossier à reprendre'**
  String get dossierTitleCourier;

  /// No description provided for @dossierTitlePharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Votre dossier à reprendre'**
  String get dossierTitlePharmacy;

  /// No description provided for @dossierSubCourier.
  ///
  /// In fr, this message translates to:
  /// **'Candidature Win Pokou'**
  String get dossierSubCourier;

  /// No description provided for @dossierSubPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Référencement de {name}'**
  String dossierSubPharmacy(String name);

  /// No description provided for @dossierIntroCourier.
  ///
  /// In fr, this message translates to:
  /// **'Le support a vérifié ta candidature le {reviewed}. Reprends {count, plural, =1{ce point} other{ces {count} points}} avant le {due} pour activer ton mode coursier.'**
  String dossierIntroCourier(String reviewed, String due, int count);

  /// No description provided for @dossierIntroPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Le support a vérifié votre dossier le {reviewed}. Reprenez {count, plural, =1{ce point} other{ces {count} points}} avant le {due} pour ouvrir votre pharmacie sur Honam.'**
  String dossierIntroPharmacy(String reviewed, String due, int count);

  /// No description provided for @dossierPieceId.
  ///
  /// In fr, this message translates to:
  /// **'Pièce d’identité'**
  String get dossierPieceId;

  /// No description provided for @dossierPieceSelfie.
  ///
  /// In fr, this message translates to:
  /// **'Selfie'**
  String get dossierPieceSelfie;

  /// No description provided for @dossierPieceLicense.
  ///
  /// In fr, this message translates to:
  /// **'Permis de conduire'**
  String get dossierPieceLicense;

  /// No description provided for @dossierPieceAuthorization.
  ///
  /// In fr, this message translates to:
  /// **'Autorisation d’ouverture'**
  String get dossierPieceAuthorization;

  /// No description provided for @dossierPieceOrder.
  ///
  /// In fr, this message translates to:
  /// **'Inscription à l’Ordre'**
  String get dossierPieceOrder;

  /// No description provided for @dossierRefusedF.
  ///
  /// In fr, this message translates to:
  /// **'Refusée'**
  String get dossierRefusedF;

  /// No description provided for @dossierRefusedM.
  ///
  /// In fr, this message translates to:
  /// **'Refusé'**
  String get dossierRefusedM;

  /// No description provided for @dossierRequested.
  ///
  /// In fr, this message translates to:
  /// **'Demandé'**
  String get dossierRequested;

  /// No description provided for @dossierReplace.
  ///
  /// In fr, this message translates to:
  /// **'Remplacer'**
  String get dossierReplace;

  /// No description provided for @dossierAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get dossierAdd;

  /// No description provided for @dossierSupportFrom.
  ///
  /// In fr, this message translates to:
  /// **'Support Honam · {date}'**
  String dossierSupportFrom(String date);

  /// No description provided for @dossierAlreadyValidated.
  ///
  /// In fr, this message translates to:
  /// **'Déjà validé'**
  String get dossierAlreadyValidated;

  /// No description provided for @dossierStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get dossierStart;

  /// No description provided for @dossierOkNameAddress.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {address}'**
  String dossierOkNameAddress(String name, String address);

  /// No description provided for @dossierOkLicense.
  ///
  /// In fr, this message translates to:
  /// **'N° d’autorisation d’exercice'**
  String get dossierOkLicense;

  /// No description provided for @dossierOkWallet.
  ///
  /// In fr, this message translates to:
  /// **'Compte Mobile Money {wallet}'**
  String dossierOkWallet(String wallet);

  /// No description provided for @dossierOkPlan.
  ///
  /// In fr, this message translates to:
  /// **'Formule {plan}'**
  String dossierOkPlan(String plan);

  /// No description provided for @dossierStepOf.
  ///
  /// In fr, this message translates to:
  /// **'Dossier à reprendre · {index} sur {total}'**
  String dossierStepOf(int index, int total);

  /// No description provided for @dossierReplaceTitleCourier.
  ///
  /// In fr, this message translates to:
  /// **'Remplacer ta pièce'**
  String get dossierReplaceTitleCourier;

  /// No description provided for @dossierSelfieTitle.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre ton selfie'**
  String get dossierSelfieTitle;

  /// No description provided for @dossierLicenseTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton permis de conduire'**
  String get dossierLicenseTitle;

  /// No description provided for @dossierBannerRefusedF.
  ///
  /// In fr, this message translates to:
  /// **'Pièce refusée : {reason}'**
  String dossierBannerRefusedF(String reason);

  /// No description provided for @dossierBannerRefusedM.
  ///
  /// In fr, this message translates to:
  /// **'Document refusé : {reason}'**
  String dossierBannerRefusedM(String reason);

  /// No description provided for @dossierReasonIllegible.
  ///
  /// In fr, this message translates to:
  /// **'illisible'**
  String get dossierReasonIllegible;

  /// No description provided for @dossierReasonExpiredF.
  ///
  /// In fr, this message translates to:
  /// **'expirée'**
  String get dossierReasonExpiredF;

  /// No description provided for @dossierReasonExpiredM.
  ///
  /// In fr, this message translates to:
  /// **'expiré'**
  String get dossierReasonExpiredM;

  /// No description provided for @dossierReasonNameMismatch.
  ///
  /// In fr, this message translates to:
  /// **'nom différent du titulaire du compte Mobile Money'**
  String get dossierReasonNameMismatch;

  /// No description provided for @dossierReasonIncompleteF.
  ///
  /// In fr, this message translates to:
  /// **'incomplète'**
  String get dossierReasonIncompleteF;

  /// No description provided for @dossierReasonIncompleteM.
  ///
  /// In fr, this message translates to:
  /// **'incomplet'**
  String get dossierReasonIncompleteM;

  /// No description provided for @dossierReasonOther.
  ///
  /// In fr, this message translates to:
  /// **'autre motif'**
  String get dossierReasonOther;

  /// No description provided for @dossierSentenceCourierIllegible.
  ///
  /// In fr, this message translates to:
  /// **'Ta pièce est illisible. Envoie une photo nette.'**
  String get dossierSentenceCourierIllegible;

  /// No description provided for @dossierSentenceCourierExpired.
  ///
  /// In fr, this message translates to:
  /// **'Ta pièce a expiré. Envoie une pièce en cours de validité.'**
  String get dossierSentenceCourierExpired;

  /// No description provided for @dossierSentenceCourierNameMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Le nom ne correspond pas au titulaire de ton compte Mobile Money.'**
  String get dossierSentenceCourierNameMismatch;

  /// No description provided for @dossierSentenceCourierIncomplete.
  ///
  /// In fr, this message translates to:
  /// **'La pièce est incomplète : les quatre coins doivent être visibles.'**
  String get dossierSentenceCourierIncomplete;

  /// No description provided for @dossierSentenceCourierOther.
  ///
  /// In fr, this message translates to:
  /// **'Le support te précise le motif ci-dessous.'**
  String get dossierSentenceCourierOther;

  /// No description provided for @dossierSentencePharmacyIllegible.
  ///
  /// In fr, this message translates to:
  /// **'Document illisible : envoyez une photo nette ou le PDF.'**
  String get dossierSentencePharmacyIllegible;

  /// No description provided for @dossierSentencePharmacyExpired.
  ///
  /// In fr, this message translates to:
  /// **'Document expiré : envoyez un document en cours de validité.'**
  String get dossierSentencePharmacyExpired;

  /// No description provided for @dossierSentencePharmacyNameMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Le nom ne correspond pas au titulaire du compte Mobile Money de la pharmacie.'**
  String get dossierSentencePharmacyNameMismatch;

  /// No description provided for @dossierSentencePharmacyIncomplete.
  ///
  /// In fr, this message translates to:
  /// **'Document incomplet : le document entier, cachet et signature compris, doit être visible.'**
  String get dossierSentencePharmacyIncomplete;

  /// No description provided for @dossierSentencePharmacyOther.
  ///
  /// In fr, this message translates to:
  /// **'Le support vous précise le motif ci-dessous.'**
  String get dossierSentencePharmacyOther;

  /// No description provided for @dossierIdTip1.
  ///
  /// In fr, this message translates to:
  /// **'Pièce en cours de validité'**
  String get dossierIdTip1;

  /// No description provided for @dossierIdTip2.
  ///
  /// In fr, this message translates to:
  /// **'Les quatre coins visibles, sans reflet'**
  String get dossierIdTip2;

  /// No description provided for @dossierIdTip3.
  ///
  /// In fr, this message translates to:
  /// **'Le même nom que le titulaire de ton compte Mobile Money'**
  String get dossierIdTip3;

  /// No description provided for @dossierCourierDeleteNote.
  ///
  /// In fr, this message translates to:
  /// **'La pièce refusée est supprimée. La nouvelle est chiffrée et supprimée 30 jours après la décision.'**
  String get dossierCourierDeleteNote;

  /// No description provided for @dossierTakePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Prendre en photo'**
  String get dossierTakePhoto;

  /// No description provided for @dossierReadable.
  ///
  /// In fr, this message translates to:
  /// **'Lisible'**
  String get dossierReadable;

  /// No description provided for @dossierCapturedReadable.
  ///
  /// In fr, this message translates to:
  /// **'{piece} · lisible'**
  String dossierCapturedReadable(String piece);

  /// No description provided for @dossierSelfieTip1.
  ///
  /// In fr, this message translates to:
  /// **'Ton visage entier, de face'**
  String get dossierSelfieTip1;

  /// No description provided for @dossierSelfieTip2.
  ///
  /// In fr, this message translates to:
  /// **'Bonne lumière, sans lunettes ni casque'**
  String get dossierSelfieTip2;

  /// No description provided for @dossierWhyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pourquoi ce document ?'**
  String get dossierWhyTitle;

  /// No description provided for @dossierPhotoFront.
  ///
  /// In fr, this message translates to:
  /// **'Photographier le recto'**
  String get dossierPhotoFront;

  /// No description provided for @dossierPhotoBack.
  ///
  /// In fr, this message translates to:
  /// **'Photographier le verso'**
  String get dossierPhotoBack;

  /// No description provided for @dossierFrontReadable.
  ///
  /// In fr, this message translates to:
  /// **'Recto · lisible'**
  String get dossierFrontReadable;

  /// No description provided for @dossierBackReadable.
  ///
  /// In fr, this message translates to:
  /// **'Verso · lisible'**
  String get dossierBackReadable;

  /// No description provided for @dossierValidUntil.
  ///
  /// In fr, this message translates to:
  /// **'Valable jusqu’au'**
  String get dossierValidUntil;

  /// No description provided for @dossierValidUntilHint.
  ///
  /// In fr, this message translates to:
  /// **'La date inscrite sur ton permis'**
  String get dossierValidUntilHint;

  /// No description provided for @dossierLicenseTip1.
  ///
  /// In fr, this message translates to:
  /// **'Permis à ton nom, en cours de validité'**
  String get dossierLicenseTip1;

  /// No description provided for @dossierLicenseTip2.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie A visible'**
  String get dossierLicenseTip2;

  /// No description provided for @dossierNoLicense.
  ///
  /// In fr, this message translates to:
  /// **'Pas de permis ? Livrer à vélo ou à pied'**
  String get dossierNoLicense;

  /// No description provided for @dossierTransportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Livrer à vélo ou à pied ?'**
  String get dossierTransportTitle;

  /// No description provided for @dossierTransportBody.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ton moyen de transport. La demande de permis est retirée et les courses proposées s’adaptent.'**
  String get dossierTransportBody;

  /// No description provided for @dossierPhotograph.
  ///
  /// In fr, this message translates to:
  /// **'Photographier'**
  String get dossierPhotograph;

  /// No description provided for @dossierChoosePdf.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un PDF'**
  String get dossierChoosePdf;

  /// No description provided for @dossierFileAdded.
  ///
  /// In fr, this message translates to:
  /// **'{name} · ajouté aujourd’hui'**
  String dossierFileAdded(String name);

  /// No description provided for @dossierAuthTip1.
  ///
  /// In fr, this message translates to:
  /// **'Le document entier, cachet et signature visibles'**
  String get dossierAuthTip1;

  /// No description provided for @dossierAuthTip2.
  ///
  /// In fr, this message translates to:
  /// **'Le numéro de l’arrêté identique à celui de votre dossier'**
  String get dossierAuthTip2;

  /// No description provided for @dossierAuthTip3.
  ///
  /// In fr, this message translates to:
  /// **'Une photo à plat, sans reflet, ou le PDF reçu du ministère'**
  String get dossierAuthTip3;

  /// No description provided for @dossierPharmacyDeleteNote.
  ///
  /// In fr, this message translates to:
  /// **'Le document refusé est supprimé. Le nouveau sert seulement à la vérification de votre pharmacie.'**
  String get dossierPharmacyDeleteNote;

  /// No description provided for @dossierHolder.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacien titulaire'**
  String get dossierHolder;

  /// No description provided for @dossierHolderHint.
  ///
  /// In fr, this message translates to:
  /// **'Tel qu’il figure sur l’attestation'**
  String get dossierHolderHint;

  /// No description provided for @dossierOrderAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Document accepté : l’attestation d’inscription au tableau de l’Ordre de l’année en cours, ou la carte professionnelle.'**
  String get dossierOrderAccepted;

  /// No description provided for @dossierReviewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier et renvoyer'**
  String get dossierReviewTitle;

  /// No description provided for @dossierReviewIntroCourier.
  ///
  /// In fr, this message translates to:
  /// **'Vérifie tes changements avant de renvoyer ton dossier au support.'**
  String get dossierReviewIntroCourier;

  /// No description provided for @dossierReviewIntroPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez vos changements avant de renvoyer le dossier au support.'**
  String get dossierReviewIntroPharmacy;

  /// No description provided for @dossierToReverify.
  ///
  /// In fr, this message translates to:
  /// **'À revérifier · {count}'**
  String dossierToReverify(int count);

  /// No description provided for @dossierNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau'**
  String get dossierNew;

  /// No description provided for @dossierToProvide.
  ///
  /// In fr, this message translates to:
  /// **'À fournir'**
  String get dossierToProvide;

  /// No description provided for @dossierModify.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get dossierModify;

  /// No description provided for @dossierValidatedUnchanged.
  ///
  /// In fr, this message translates to:
  /// **'Déjà validé, inchangé'**
  String get dossierValidatedUnchanged;

  /// No description provided for @dossierCertifyCourier.
  ///
  /// In fr, this message translates to:
  /// **'Je certifie que ces documents sont les miens et en cours de validité'**
  String get dossierCertifyCourier;

  /// No description provided for @dossierCertifyPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Je certifie que ces documents sont authentiques et à jour'**
  String get dossierCertifyPharmacy;

  /// No description provided for @dossierResendCourier.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer mon dossier'**
  String get dossierResendCourier;

  /// No description provided for @dossierResendPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le dossier'**
  String get dossierResendPharmacy;

  /// No description provided for @dossierLineLicense.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie A · valable jusqu’en {year}'**
  String dossierLineLicense(String year);

  /// No description provided for @dossierSentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dossier renvoyé'**
  String get dossierSentTitle;

  /// No description provided for @dossierSentIntroCourier.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Le support revérifie seulement le document que tu as changé, sous {hours} h.} other{Le support revérifie seulement les {count} documents que tu as changés, sous {hours} h.}}'**
  String dossierSentIntroCourier(int count, int hours);

  /// No description provided for @dossierSentIntroPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{Le support revérifie seulement le document que vous avez changé, sous {hours} h.} other{Le support revérifie seulement les {count} documents que vous avez changés, sous {hours} h.}}'**
  String dossierSentIntroPharmacy(int count, int hours);

  /// No description provided for @dossierTlSentCourier.
  ///
  /// In fr, this message translates to:
  /// **'Candidature envoyée'**
  String get dossierTlSentCourier;

  /// No description provided for @dossierTlSentPharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Dossier envoyé'**
  String get dossierTlSentPharmacy;

  /// No description provided for @dossierTlResume.
  ///
  /// In fr, this message translates to:
  /// **'Dossier à reprendre'**
  String get dossierTlResume;

  /// No description provided for @dossierTlResumeSub.
  ///
  /// In fr, this message translates to:
  /// **'{date} · {count, plural, =1{1 point} other{{count} points}}'**
  String dossierTlResumeSub(String date, int count);

  /// No description provided for @dossierTodayAt.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd’hui, {time}'**
  String dossierTodayAt(String time);

  /// No description provided for @dossierTlRecheck.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle vérification'**
  String get dossierTlRecheck;

  /// No description provided for @dossierTlRecheckSub.
  ///
  /// In fr, this message translates to:
  /// **'Au plus tard le {date}'**
  String dossierTlRecheckSub(String date);

  /// No description provided for @dossierTlCourierEnd.
  ///
  /// In fr, this message translates to:
  /// **'Mode coursier activé'**
  String get dossierTlCourierEnd;

  /// No description provided for @dossierTlCourierEndSub.
  ///
  /// In fr, this message translates to:
  /// **'Tu passes « Disponible » quand tu veux'**
  String get dossierTlCourierEndSub;

  /// No description provided for @dossierTlPharmacyEnd.
  ///
  /// In fr, this message translates to:
  /// **'Facture de la formule, puis ouverture'**
  String get dossierTlPharmacyEnd;

  /// No description provided for @dossierTlPharmacyEndSub.
  ///
  /// In fr, this message translates to:
  /// **'Envoyée par votre commercial, après la validation'**
  String get dossierTlPharmacyEndSub;

  /// No description provided for @dossierSentNoteCourier.
  ///
  /// In fr, this message translates to:
  /// **'Tu reçois une notification à la décision. Si un document est encore refusé, tu le verras ici, avec le motif.'**
  String get dossierSentNoteCourier;

  /// No description provided for @dossierSentNotePharmacy.
  ///
  /// In fr, this message translates to:
  /// **'Vous recevez une notification à la décision. Si un document est encore refusé, vous le verrez ici, avec le motif.'**
  String get dossierSentNotePharmacy;

  /// No description provided for @koryXLinkReceivedFrom.
  ///
  /// In fr, this message translates to:
  /// **'Lien reçu de {name}'**
  String koryXLinkReceivedFrom(String name);

  /// No description provided for @koryXJoinChatNote.
  ///
  /// In fr, this message translates to:
  /// **'En rejoignant, tu entres aussi dans la discussion « {group} ».'**
  String koryXJoinChatNote(String group);

  /// No description provided for @koryFinishJournalNoteGroup.
  ///
  /// In fr, this message translates to:
  /// **'Les participants sont prévenus dans la discussion {group}. Le journal garde la date et ton choix.'**
  String koryFinishJournalNoteGroup(String group);

  /// No description provided for @koryTActExtended.
  ///
  /// In fr, this message translates to:
  /// **'« {title} » est prolongée jusqu’au {date}'**
  String koryTActExtended(String title, String date);

  /// No description provided for @koryXNoChatMembersNote.
  ///
  /// In fr, this message translates to:
  /// **'Sans discussion liée, tu ajoutes toi-même chaque membre, depuis tes contacts ou par son numéro. Ceux qui ne sont pas sur Pokou reçoivent un SMS d’invitation.'**
  String get koryXNoChatMembersNote;

  /// No description provided for @koryXPickContactsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans mes contacts'**
  String get koryXPickContactsTitle;

  /// No description provided for @koryXPickContactsSub.
  ///
  /// In fr, this message translates to:
  /// **'Coche les personnes de ton téléphone. Celles sur Pokou sont signalées.'**
  String get koryXPickContactsSub;

  /// No description provided for @koryXNotInContacts.
  ///
  /// In fr, this message translates to:
  /// **'Pas dans tes contacts ? Saisis son numéro'**
  String get koryXNotInContacts;

  /// No description provided for @koryXPlusActivatedBy.
  ///
  /// In fr, this message translates to:
  /// **'Kory Plus, activé par chaque membre'**
  String get koryXPlusActivatedBy;

  /// No description provided for @koryXPlusOnceOpen.
  ///
  /// In fr, this message translates to:
  /// **'Une seule fois, pour ouvrir la tontine.'**
  String get koryXPlusOnceOpen;

  /// No description provided for @koryXPlusToActivate.
  ///
  /// In fr, this message translates to:
  /// **'À activer pour rejoindre'**
  String get koryXPlusToActivate;

  /// No description provided for @koryXPlusOncePerMember.
  ///
  /// In fr, this message translates to:
  /// **'une seule fois, par chaque membre'**
  String get koryXPlusOncePerMember;

  /// No description provided for @koryXPlusActivatedOf.
  ///
  /// In fr, this message translates to:
  /// **'{count} membres sur {total} l’ont activé'**
  String koryXPlusActivatedOf(String count, String total);

  /// No description provided for @koryXPlusActivateTest.
  ///
  /// In fr, this message translates to:
  /// **'Activer Kory Plus (test)'**
  String get koryXPlusActivateTest;

  /// No description provided for @koryXPlusActive.
  ///
  /// In fr, this message translates to:
  /// **'Activé'**
  String get koryXPlusActive;

  /// No description provided for @koryXPlusStartsWhenAll.
  ///
  /// In fr, this message translates to:
  /// **'La tontine démarre quand les {total} ont activé Kory Plus. Sinon, l’activation reste valable pour une autre tontine.'**
  String koryXPlusStartsWhenAll(String total);

  /// No description provided for @koryXPlusRemindMembers.
  ///
  /// In fr, this message translates to:
  /// **'Relancer les {count} membres'**
  String koryXPlusRemindMembers(String count);

  /// No description provided for @koryCurYourCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Ta devise · d’après ton numéro {prefix}'**
  String koryCurYourCurrency(String prefix);

  /// No description provided for @koryCurChange.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get koryCurChange;

  /// No description provided for @koryCurTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ta devise'**
  String get koryCurTitle;

  /// No description provided for @koryCurIntro.
  ///
  /// In fr, this message translates to:
  /// **'Pokou te propose la devise de ton numéro. Change-la si tu paies depuis un autre pays : les moyens de paiement suivent.'**
  String get koryCurIntro;

  /// No description provided for @koryCurFromNumber.
  ///
  /// In fr, this message translates to:
  /// **'D’après ton numéro {prefix}'**
  String koryCurFromNumber(String prefix);

  /// No description provided for @koryCurOthers.
  ///
  /// In fr, this message translates to:
  /// **'Autres devises'**
  String get koryCurOthers;

  /// No description provided for @koryCurEur.
  ///
  /// In fr, this message translates to:
  /// **'Euro'**
  String get koryCurEur;

  /// No description provided for @koryCurEurSub.
  ///
  /// In fr, this message translates to:
  /// **'Carte, Wero ou virement · relais en Europe'**
  String get koryCurEurSub;

  /// No description provided for @koryCurXof.
  ///
  /// In fr, this message translates to:
  /// **'Franc CFA (XOF)'**
  String get koryCurXof;

  /// No description provided for @koryCurXofSub.
  ///
  /// In fr, this message translates to:
  /// **'Togo, Côte d’Ivoire, Bénin… · Mobile Money'**
  String get koryCurXofSub;

  /// No description provided for @koryCurXaf.
  ///
  /// In fr, this message translates to:
  /// **'Franc CFA (XAF)'**
  String get koryCurXaf;

  /// No description provided for @koryCurXafSub.
  ///
  /// In fr, this message translates to:
  /// **'Cameroun, Gabon, Congo… · Mobile Money'**
  String get koryCurXafSub;

  /// No description provided for @koryCurUsd.
  ///
  /// In fr, this message translates to:
  /// **'Dollar américain'**
  String get koryCurUsd;

  /// No description provided for @koryCurGbp.
  ///
  /// In fr, this message translates to:
  /// **'Livre sterling'**
  String get koryCurGbp;

  /// No description provided for @koryCurCardOrTransfer.
  ///
  /// In fr, this message translates to:
  /// **'Carte ou service de transfert'**
  String get koryCurCardOrTransfer;

  /// No description provided for @koryCurNote.
  ///
  /// In fr, this message translates to:
  /// **'La cagnotte compte en franc CFA. Entre l’euro et le franc CFA, le taux est fixe ; pour les autres devises, l’équivalent est indicatif.'**
  String get koryCurNote;

  /// No description provided for @koryCurValidate.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get koryCurValidate;

  /// No description provided for @koryCurAmountToReceive.
  ///
  /// In fr, this message translates to:
  /// **'Montant à recevoir par {name}'**
  String koryCurAmountToReceive(String name);

  /// No description provided for @koryCurEquivalent.
  ///
  /// In fr, this message translates to:
  /// **'≈ {amount} · taux fixe : 1 € = 655,957 FCFA · hors frais'**
  String koryCurEquivalent(String amount);

  /// No description provided for @koryCurEquivalentOther.
  ///
  /// In fr, this message translates to:
  /// **'L’équivalent dans ta devise est indicatif : il dépend de ton service de transfert ou de ta banque.'**
  String get koryCurEquivalentOther;

  /// No description provided for @koryAccSimplest.
  ///
  /// In fr, this message translates to:
  /// **'Le plus simple : verse au relais'**
  String get koryAccSimplest;

  /// No description provided for @koryAccOneTransfer.
  ///
  /// In fr, this message translates to:
  /// **'un seul transfert'**
  String get koryAccOneTransfer;

  /// No description provided for @koryAccRelayEurope.
  ///
  /// In fr, this message translates to:
  /// **'Relais en Europe · {details}'**
  String koryAccRelayEurope(String details);

  /// No description provided for @koryAccOrIban.
  ///
  /// In fr, this message translates to:
  /// **'ou virement à son IBAN · {iban}'**
  String koryAccOrIban(String iban);

  /// No description provided for @koryAccRelayExplain.
  ///
  /// In fr, this message translates to:
  /// **'{relay} regroupe les versements d’Europe et envoie un seul transfert à {collector} : les frais ne sont payés qu’une fois.'**
  String koryAccRelayExplain(String relay, String collector);

  /// No description provided for @koryAccDirectlyTo.
  ///
  /// In fr, this message translates to:
  /// **'Ou directement à {name}'**
  String koryAccDirectlyTo(String name);

  /// No description provided for @koryAccDirectOnlyTo.
  ///
  /// In fr, this message translates to:
  /// **'Directement à {name}'**
  String koryAccDirectOnlyTo(String name);

  /// No description provided for @koryAccDirectIntl.
  ///
  /// In fr, this message translates to:
  /// **'Avec un service de transfert international qui livre sur {operator}. Indique {amount} à recevoir et la référence.'**
  String koryAccDirectIntl(String operator, String amount);

  /// No description provided for @koryAccAcceptsAllZone.
  ///
  /// In fr, this message translates to:
  /// **'Accepte tous les opérateurs de la zone UEMOA'**
  String get koryAccAcceptsAllZone;

  /// No description provided for @koryAccNoticeIntl.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne transfère pas l’argent. Seul le montant reçu, en FCFA, est compté : {name} confirme à réception. Les frais de ton service ou de ta banque restent à ta charge.'**
  String koryAccNoticeIntl(String name);

  /// No description provided for @koryAccTitle.
  ///
  /// In fr, this message translates to:
  /// **'Comptes de réception'**
  String get koryAccTitle;

  /// No description provided for @koryAccOnePerZone.
  ///
  /// In fr, this message translates to:
  /// **'un par zone'**
  String get koryAccOnePerZone;

  /// No description provided for @koryAccWestAfrica.
  ///
  /// In fr, this message translates to:
  /// **'Afrique de l’Ouest · Mobile Money'**
  String get koryAccWestAfrica;

  /// No description provided for @koryAccRelayOptional.
  ///
  /// In fr, this message translates to:
  /// **'Relais en Europe · facultatif'**
  String get koryAccRelayOptional;

  /// No description provided for @koryAccEuropeDirect.
  ///
  /// In fr, this message translates to:
  /// **'Europe · compte du collecteur'**
  String get koryAccEuropeDirect;

  /// No description provided for @koryAccVerified.
  ///
  /// In fr, this message translates to:
  /// **'vérifié'**
  String get koryAccVerified;

  /// No description provided for @koryAccAccepted.
  ///
  /// In fr, this message translates to:
  /// **'a accepté'**
  String get koryAccAccepted;

  /// No description provided for @koryAccPending.
  ///
  /// In fr, this message translates to:
  /// **'en attente'**
  String get koryAccPending;

  /// No description provided for @koryAccAdd.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter un compte ou un relais'**
  String get koryAccAdd;

  /// No description provided for @koryAccSingleTransfer.
  ///
  /// In fr, this message translates to:
  /// **'Un seul transfert groupé vers toi'**
  String get koryAccSingleTransfer;

  /// No description provided for @koryAccAddTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte de réception en Europe'**
  String get koryAccAddTitle;

  /// No description provided for @koryAccMethod.
  ///
  /// In fr, this message translates to:
  /// **'Moyen'**
  String get koryAccMethod;

  /// No description provided for @koryAccIdWero.
  ///
  /// In fr, this message translates to:
  /// **'Numéro ou e-mail Wero'**
  String get koryAccIdWero;

  /// No description provided for @koryAccIdIban.
  ///
  /// In fr, this message translates to:
  /// **'IBAN'**
  String get koryAccIdIban;

  /// No description provided for @koryAccViaRelay.
  ///
  /// In fr, this message translates to:
  /// **'Via un relais'**
  String get koryAccViaRelay;

  /// No description provided for @koryAccRelayHint.
  ///
  /// In fr, this message translates to:
  /// **'Un relais regroupe les versements d’Europe et t’envoie un seul transfert. Il doit accepter.'**
  String get koryAccRelayHint;

  /// No description provided for @koryAccChooseRelay.
  ///
  /// In fr, this message translates to:
  /// **'Choisir le relais'**
  String get koryAccChooseRelay;

  /// No description provided for @koryAccSave.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get koryAccSave;

  /// No description provided for @koryAccRemove.
  ///
  /// In fr, this message translates to:
  /// **'Retirer ce compte'**
  String get koryAccRemove;

  /// No description provided for @koryAccInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Compte invalide : vérifie l’identifiant saisi.'**
  String get koryAccInvalid;

  /// No description provided for @koryAccRelayInvite.
  ///
  /// In fr, this message translates to:
  /// **'{name} te propose d’être relais en Europe : tu regroupes les versements puis tu envoies un seul transfert au collecteur.'**
  String koryAccRelayInvite(String name);

  /// No description provided for @koryAccAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get koryAccAccept;

  /// No description provided for @koryAccDecline.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get koryAccDecline;

  /// No description provided for @koryAccRelayRole.
  ///
  /// In fr, this message translates to:
  /// **'Relais'**
  String get koryAccRelayRole;

  /// No description provided for @koryAccCopyIban.
  ///
  /// In fr, this message translates to:
  /// **'Copier l’IBAN'**
  String get koryAccCopyIban;

  /// No description provided for @koryHomeReassure.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne touche jamais l’argent : chacun verse depuis son Mobile Money.'**
  String get koryHomeReassure;

  /// No description provided for @koryHomeCreateSection.
  ///
  /// In fr, this message translates to:
  /// **'Créer'**
  String get koryHomeCreateSection;

  /// No description provided for @koryTileCagnotteHint.
  ///
  /// In fr, this message translates to:
  /// **'Chacun donne ce qu’il veut'**
  String get koryTileCagnotteHint;

  /// No description provided for @koryTileCotisationHint.
  ///
  /// In fr, this message translates to:
  /// **'Même montant à chaque échéance'**
  String get koryTileCotisationHint;

  /// No description provided for @koryTileTontineHint.
  ///
  /// In fr, this message translates to:
  /// **'Chacun reçoit à son tour'**
  String get koryTileTontineHint;

  /// No description provided for @koryTileNoFees.
  ///
  /// In fr, this message translates to:
  /// **'Sans frais'**
  String get koryTileNoFees;

  /// No description provided for @koryTilePlusTag.
  ///
  /// In fr, this message translates to:
  /// **'Kory Plus'**
  String get koryTilePlusTag;

  /// No description provided for @callsNewCall.
  ///
  /// In fr, this message translates to:
  /// **'Nouvel appel'**
  String get callsNewCall;

  /// No description provided for @callsNewCallAudio.
  ///
  /// In fr, this message translates to:
  /// **'Audio'**
  String get callsNewCallAudio;

  /// No description provided for @callsNewCallHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisis une personne, ou plusieurs pour un appel de groupe.'**
  String get callsNewCallHint;

  /// No description provided for @callsNewCallStart.
  ///
  /// In fr, this message translates to:
  /// **'Appeler'**
  String get callsNewCallStart;

  /// No description provided for @callsNewCallStartGroup.
  ///
  /// In fr, this message translates to:
  /// **'Appeler {count} personnes'**
  String callsNewCallStartGroup(int count);

  /// No description provided for @callsUnknownCut.
  ///
  /// In fr, this message translates to:
  /// **'Inconnu, appel coupé'**
  String get callsUnknownCut;

  /// No description provided for @callsUnknownNote.
  ///
  /// In fr, this message translates to:
  /// **'Les appels d’inconnus coupés restent dans la liste. Tu peux les rappeler ou les bloquer.'**
  String get callsUnknownNote;

  /// No description provided for @callsVideoIncoming.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo entrant'**
  String get callsVideoIncoming;

  /// No description provided for @callsVideoOutgoing.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo sortant'**
  String get callsVideoOutgoing;

  /// No description provided for @composerAddText.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter du texte'**
  String get composerAddText;

  /// No description provided for @composerTextHint.
  ///
  /// In fr, this message translates to:
  /// **'Écris ton texte'**
  String get composerTextHint;

  /// No description provided for @composerTextDone.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get composerTextDone;

  /// No description provided for @composerAddPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo'**
  String get composerAddPhoto;

  /// No description provided for @composerRemovePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Retirer cette photo'**
  String get composerRemovePhoto;

  /// No description provided for @composerPhotoN.
  ///
  /// In fr, this message translates to:
  /// **'Photo {number}'**
  String composerPhotoN(int number);

  /// No description provided for @composerHd.
  ///
  /// In fr, this message translates to:
  /// **'HD'**
  String get composerHd;

  /// No description provided for @composerHdNote.
  ///
  /// In fr, this message translates to:
  /// **'Photos compressées pour économiser tes données. « HD » envoie la qualité d’origine.'**
  String get composerHdNote;

  /// No description provided for @composerHdOnNote.
  ///
  /// In fr, this message translates to:
  /// **'Qualité d’origine : les photos seront plus lourdes à envoyer.'**
  String get composerHdOnNote;

  /// No description provided for @composerSendPhotos.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer {count} photos'**
  String composerSendPhotos(int count);

  /// No description provided for @proofCardActive.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve actif'**
  String get proofCardActive;

  /// No description provided for @proofCardBody.
  ///
  /// In fr, this message translates to:
  /// **'Activé par {who} le {date}. Dans une discussion à deux, seule la personne qui l’a activé peut le désactiver.'**
  String proofCardBody(String who, String date);

  /// No description provided for @proofExportSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Daté, avec les messages supprimés signalés'**
  String get proofExportSubtitle;

  /// No description provided for @proofChip.
  ///
  /// In fr, this message translates to:
  /// **'Mode preuve'**
  String get proofChip;

  /// No description provided for @securityCodeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier le code de sécurité'**
  String get securityCodeTitle;

  /// No description provided for @securityCodeUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de calculer le code pour l’instant. Vérifie ta connexion.'**
  String get securityCodeUnavailable;

  /// No description provided for @securityCodeNoKeys.
  ///
  /// In fr, this message translates to:
  /// **'{name} n’a pas encore de clé de chiffrement : il n’y a pas de code à comparer.'**
  String securityCodeNoKeys(String name);

  /// No description provided for @securityCodeBody.
  ///
  /// In fr, this message translates to:
  /// **'Compare ce code avec celui de {name}, en personne ou par un autre moyen. S’ils sont identiques, votre discussion est bien chiffrée de bout en bout, sans personne entre vous.'**
  String securityCodeBody(String name);

  /// No description provided for @securityCodeCopied.
  ///
  /// In fr, this message translates to:
  /// **'Code copié'**
  String get securityCodeCopied;

  /// No description provided for @securityCodeCopy.
  ///
  /// In fr, this message translates to:
  /// **'Copier le code'**
  String get securityCodeCopy;

  /// No description provided for @securityCodeEncryption.
  ///
  /// In fr, this message translates to:
  /// **'Chiffrement'**
  String get securityCodeEncryption;

  /// No description provided for @securityCodeEncryptionSub.
  ///
  /// In fr, this message translates to:
  /// **'Messages et appels chiffrés de bout en bout. Vérifier le code de sécurité.'**
  String get securityCodeEncryptionSub;

  /// No description provided for @voiceSpeedLabel.
  ///
  /// In fr, this message translates to:
  /// **'Vitesse de lecture'**
  String get voiceSpeedLabel;

  /// No description provided for @messageDeletedGeneric.
  ///
  /// In fr, this message translates to:
  /// **'Ce message a été supprimé'**
  String get messageDeletedGeneric;

  /// No description provided for @messageDeletedByYou.
  ///
  /// In fr, this message translates to:
  /// **'Tu as supprimé ce message'**
  String get messageDeletedByYou;

  /// No description provided for @statusForwardUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Ce statut ne peut pas être transféré.'**
  String get statusForwardUnavailable;

  /// No description provided for @statusSearchTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un statut'**
  String get statusSearchTooltip;

  /// No description provided for @statusSearchNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun statut ne correspond à ta recherche.'**
  String get statusSearchNone;

  /// No description provided for @actionClear.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get actionClear;

  /// No description provided for @comAnnouncementsHeader.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {count, plural, =1{1 membre} other{{count} membres}}'**
  String comAnnouncementsHeader(String name, int count);

  /// No description provided for @comAnnouncementReach.
  ///
  /// In fr, this message translates to:
  /// **'Ton annonce part {count, plural, =1{à 1 membre} other{aux {count} membres}}'**
  String comAnnouncementReach(int count);

  /// No description provided for @comAnnouncementsSystemNote.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les administrateurs écrivent ici. Les membres réagissent ou répondent en privé à l’auteur de l’annonce.'**
  String get comAnnouncementsSystemNote;

  /// No description provided for @comJoinedGroupNote.
  ///
  /// In fr, this message translates to:
  /// **'Tu as rejoint le groupe depuis la communauté.'**
  String get comJoinedGroupNote;

  /// No description provided for @comReplyPrivately.
  ///
  /// In fr, this message translates to:
  /// **'Répondre en privé'**
  String get comReplyPrivately;

  /// No description provided for @comAdminTag.
  ///
  /// In fr, this message translates to:
  /// **'admin'**
  String get comAdminTag;

  /// No description provided for @captureBlockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Capture d’écran bloquée'**
  String get captureBlockedTitle;

  /// No description provided for @captureBlockedNote.
  ///
  /// In fr, this message translates to:
  /// **'Les statuts sont protégés pour respecter la vie privée de leur auteur. La capture donne une image noire.'**
  String get captureBlockedNote;

  /// No description provided for @captureBlockedProfile.
  ///
  /// In fr, this message translates to:
  /// **'Les photos de profil sont protégées. La capture d’écran donne une image noire.'**
  String get captureBlockedProfile;

  /// No description provided for @statusMediaToolsHint.
  ///
  /// In fr, this message translates to:
  /// **'Crayon : change la couleur de la photo ou de la vidéo. Texte : écris par-dessus. Musique : choisis un extrait.'**
  String get statusMediaToolsHint;

  /// No description provided for @annSoldDiscussionExcerpt.
  ///
  /// In fr, this message translates to:
  /// **'Discussion du {date} · « {extrait} »'**
  String annSoldDiscussionExcerpt(String date, String extrait);

  /// No description provided for @assimeReviewsSubPro.
  ///
  /// In fr, this message translates to:
  /// **'Vendeuse Pro · {count} ventes notées'**
  String assimeReviewsSubPro(int count);

  /// No description provided for @assimeReviewsSubPrivate.
  ///
  /// In fr, this message translates to:
  /// **'Particulier · {count} ventes notées'**
  String assimeReviewsSubPrivate(int count);

  /// No description provided for @assimeNegotiableCheck.
  ///
  /// In fr, this message translates to:
  /// **'Prix négociable'**
  String get assimeNegotiableCheck;

  /// No description provided for @assimeAlertsDaily.
  ///
  /// In fr, this message translates to:
  /// **'Une alerte t’envoie au plus une notification par jour.'**
  String get assimeAlertsDaily;

  /// No description provided for @honamPPhotoSharp.
  ///
  /// In fr, this message translates to:
  /// **'Photo nette'**
  String get honamPPhotoSharp;

  /// No description provided for @honamPPhotoBlurry.
  ///
  /// In fr, this message translates to:
  /// **'Photo floue'**
  String get honamPPhotoBlurry;

  /// No description provided for @honamPPhotoBlurryHelp.
  ///
  /// In fr, this message translates to:
  /// **'Le texte risque d’être illisible pour la pharmacie. Reprends la photo, bien à plat et bien éclairée.'**
  String get honamPPhotoBlurryHelp;

  /// No description provided for @offiProposedAttachedHintSec.
  ///
  /// In fr, this message translates to:
  /// **'Ils la voient {seconds} s avant les autres'**
  String offiProposedAttachedHintSec(int seconds);

  /// No description provided for @officineDispatchNoAnswerSec.
  ///
  /// In fr, this message translates to:
  /// **'{name} n’a pas répondu en {seconds} s'**
  String officineDispatchNoAnswerSec(String name, int seconds);

  /// No description provided for @officineDispatchNoAnswerManySec.
  ///
  /// In fr, this message translates to:
  /// **'{count} coursiers rattachés n’ont pas répondu en {seconds} s'**
  String officineDispatchNoAnswerManySec(int count, int seconds);

  /// No description provided for @offiInviteYourCouriersBodySec.
  ///
  /// In fr, this message translates to:
  /// **'Vos courses leur sont proposées en premier, pendant {seconds} s, avant les autres coursiers de la zone. Ils restent libres d’accepter d’autres pharmacies. Ils doivent être coursiers Pokou validés.'**
  String offiInviteYourCouriersBodySec(int seconds);

  /// No description provided for @courierPacksOutside.
  ///
  /// In fr, this message translates to:
  /// **'L’adhésion et les packs se règlent en dehors de l’application. Ici, tu vois ton adhésion, ton pack et tes courses restantes.'**
  String get courierPacksOutside;

  /// No description provided for @courierMembershipOn.
  ///
  /// In fr, this message translates to:
  /// **'Active'**
  String get courierMembershipOn;

  /// No description provided for @courierMembershipOff.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore active'**
  String get courierMembershipOff;

  /// No description provided for @courierCurrentPackLine.
  ///
  /// In fr, this message translates to:
  /// **'Pack en cours'**
  String get courierCurrentPackLine;

  /// No description provided for @courierNoPack.
  ///
  /// In fr, this message translates to:
  /// **'Aucun'**
  String get courierNoPack;

  /// No description provided for @courierRidesLeftLine.
  ///
  /// In fr, this message translates to:
  /// **'Courses restantes'**
  String get courierRidesLeftLine;

  /// No description provided for @courierPacksTitle.
  ///
  /// In fr, this message translates to:
  /// **'Les packs'**
  String get courierPacksTitle;

  /// No description provided for @courierCurrentPack.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get courierCurrentPack;

  /// No description provided for @courierPackExhaustedOutside.
  ///
  /// In fr, this message translates to:
  /// **'Cette course te rapporte {gain}. Une fois ton pack renouvelé hors de l’application, tu pourras en accepter de nouvelles.'**
  String courierPackExhaustedOutside(String gain);

  /// No description provided for @offiInvoiceBySales.
  ///
  /// In fr, this message translates to:
  /// **'Votre abonnement et votre crédit vous sont facturés par votre commercial Pokou : vous recevez une facture. Aucun paiement ne se fait dans l’application.'**
  String get offiInvoiceBySales;

  /// No description provided for @officineRegPerYear.
  ///
  /// In fr, this message translates to:
  /// **'à l’année'**
  String get officineRegPerYear;

  /// No description provided for @offiInvoiceBySalesShort.
  ///
  /// In fr, this message translates to:
  /// **'Facture envoyée par votre commercial Pokou'**
  String get offiInvoiceBySalesShort;

  /// No description provided for @courierLicenceQuestion.
  ///
  /// In fr, this message translates to:
  /// **'As-tu le permis de conduire ?'**
  String get courierLicenceQuestion;

  /// No description provided for @courierLicenceA.
  ///
  /// In fr, this message translates to:
  /// **'Permis A · moto'**
  String get courierLicenceA;

  /// No description provided for @courierLicenceB.
  ///
  /// In fr, this message translates to:
  /// **'Permis B · voiture'**
  String get courierLicenceB;

  /// No description provided for @courierNoLicence.
  ///
  /// In fr, this message translates to:
  /// **'Je n’ai pas de permis'**
  String get courierNoLicence;

  /// No description provided for @courierTransportCarTitle.
  ///
  /// In fr, this message translates to:
  /// **'Voiture'**
  String get courierTransportCarTitle;

  /// No description provided for @courierLicenceARequired.
  ///
  /// In fr, this message translates to:
  /// **'permis A requis'**
  String get courierLicenceARequired;

  /// No description provided for @courierLicenceBRequired.
  ///
  /// In fr, this message translates to:
  /// **'permis B requis'**
  String get courierLicenceBRequired;

  /// No description provided for @courierTransportNote2.
  ///
  /// In fr, this message translates to:
  /// **'Ton permis est vérifié à l’étape suivante, avec la pièce d’identité. Les courses proposées tiennent compte de ton moyen de transport. Le mode coursier n’est pas accessible avant 18 ans.'**
  String get courierTransportNote2;

  /// No description provided for @courierLicenceShot.
  ///
  /// In fr, this message translates to:
  /// **'Photographier ton permis {licence}'**
  String courierLicenceShot(String licence);

  /// No description provided for @courierLicenceShotHint.
  ///
  /// In fr, this message translates to:
  /// **'Recto, catégorie {licence} visible'**
  String courierLicenceShotHint(String licence);

  /// No description provided for @courierNoLicenceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Sans permis'**
  String get courierNoLicenceTitle;

  /// No description provided for @courierNoLicenceLead.
  ///
  /// In fr, this message translates to:
  /// **'Pour livrer à moto ou en voiture, il faut le permis qui correspond : A pour la moto, B pour la voiture. Voici pourquoi on ne fait pas d’exception.'**
  String get courierNoLicenceLead;

  /// No description provided for @courierNoLicenceLawTitle.
  ///
  /// In fr, this message translates to:
  /// **'C’est la loi'**
  String get courierNoLicenceLawTitle;

  /// No description provided for @courierNoLicenceLawBody.
  ///
  /// In fr, this message translates to:
  /// **'Au Togo comme en Côte d’Ivoire, conduire une moto ou une voiture sans permis est interdit. Ta moto peut être saisie.'**
  String get courierNoLicenceLawBody;

  /// No description provided for @courierNoLicenceInsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton assurance'**
  String get courierNoLicenceInsTitle;

  /// No description provided for @courierNoLicenceInsBody.
  ///
  /// In fr, this message translates to:
  /// **'Sans permis, l’assureur peut se retourner contre toi après un accident : tu risquerais de payer les dégâts toi-même.'**
  String get courierNoLicenceInsBody;

  /// No description provided for @courierNoLicenceWaitTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ceux qui t’attendent'**
  String get courierNoLicenceWaitTitle;

  /// No description provided for @courierNoLicenceWaitBody.
  ///
  /// In fr, this message translates to:
  /// **'Des patients attendent leurs médicaments, des clients leurs colis. Chaque course doit arriver sans danger, pour eux comme pour toi.'**
  String get courierNoLicenceWaitBody;

  /// No description provided for @courierNoLicenceNow.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux livrer dès maintenant'**
  String get courierNoLicenceNow;

  /// No description provided for @courierNoLicenceLater.
  ///
  /// In fr, this message translates to:
  /// **'Le jour où tu as ton permis, ajoute-le dans ton profil coursier : après vérification, tu reçois aussi les courses à moto ou en voiture.'**
  String get courierNoLicenceLater;

  /// No description provided for @courierNoLicenceGo.
  ///
  /// In fr, this message translates to:
  /// **'Livrer à vélo ou à pied'**
  String get courierNoLicenceGo;

  /// No description provided for @courierHaveLicence.
  ///
  /// In fr, this message translates to:
  /// **'J’ai un permis'**
  String get courierHaveLicence;

  /// No description provided for @courierPackOffered.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 course offerte} other{{count} courses offertes}}'**
  String courierPackOffered(int count);

  /// No description provided for @courierPackExactTen.
  ///
  /// In fr, this message translates to:
  /// **'Le prix exact de 10 % des courses'**
  String get courierPackExactTen;

  /// No description provided for @courierCarryNote.
  ///
  /// In fr, this message translates to:
  /// **'Si Honam ne te propose pas assez de courses, ton crédit restant passe au mois suivant et Honam t’offre un mois de Win Pokou. Si tu refuses 3 courses proposées, ton crédit reste reporté mais l’adhésion du mois est due.'**
  String get courierCarryNote;

  /// No description provided for @courierPackSpentSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Win Pokou · {month}'**
  String courierPackSpentSubtitle(String month);

  /// No description provided for @courierPackSpentBody.
  ///
  /// In fr, this message translates to:
  /// **'{done} courses livrées sur {done} ce mois-ci, {amount} gagnés. Tu reçois de nouvelles courses dès qu’un pack est actif.'**
  String courierPackSpentBody(int done, String amount);

  /// No description provided for @courierPackSpentNote.
  ///
  /// In fr, this message translates to:
  /// **'Ton adhésion Win Pokou de {month} est active. Une course en cours n’est jamais coupée.'**
  String courierPackSpentNote(String month);

  /// No description provided for @courierPackSpentCardSub.
  ///
  /// In fr, this message translates to:
  /// **'Tu reçois de nouvelles courses dès qu’un pack est actif'**
  String get courierPackSpentCardSub;

  /// No description provided for @honamMyPosition.
  ///
  /// In fr, this message translates to:
  /// **'Ma position'**
  String get honamMyPosition;

  /// No description provided for @honamAnotherAddress.
  ///
  /// In fr, this message translates to:
  /// **'Une autre adresse'**
  String get honamAnotherAddress;

  /// No description provided for @honamSortedFromPosition.
  ///
  /// In fr, this message translates to:
  /// **'Triées par distance depuis ta position'**
  String get honamSortedFromPosition;

  /// No description provided for @honamNearAddress.
  ///
  /// In fr, this message translates to:
  /// **'Pharmacies près de cette adresse'**
  String get honamNearAddress;

  /// No description provided for @honamSearchAction.
  ///
  /// In fr, this message translates to:
  /// **'Chercher'**
  String get honamSearchAction;

  /// No description provided for @honamRelativeHint.
  ///
  /// In fr, this message translates to:
  /// **'Pour un proche dans une autre ville ou un autre pays.'**
  String get honamRelativeHint;

  /// No description provided for @honamPlaceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Adresse ou quartier de ton proche'**
  String get honamPlaceTitle;

  /// No description provided for @honamPlaceHint.
  ///
  /// In fr, this message translates to:
  /// **'Quartier, ville ou pays'**
  String get honamPlaceHint;

  /// No description provided for @honamPlaceNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun lieu trouvé'**
  String get honamPlaceNone;

  /// No description provided for @honamChange.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get honamChange;

  /// No description provided for @honamSearchTitle.
  ///
  /// In fr, this message translates to:
  /// **'Chercher une pharmacie'**
  String get honamSearchTitle;

  /// No description provided for @honamSearchSub.
  ///
  /// In fr, this message translates to:
  /// **'Recherche manuelle, si un produit manque'**
  String get honamSearchSub;

  /// No description provided for @honamSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Une pharmacie ou un quartier'**
  String get honamSearchHint;

  /// No description provided for @honamFilterNearest.
  ///
  /// In fr, this message translates to:
  /// **'Les plus proches'**
  String get honamFilterNearest;

  /// No description provided for @honamFilterOnDuty.
  ///
  /// In fr, this message translates to:
  /// **'De garde'**
  String get honamFilterOnDuty;

  /// No description provided for @honamSearchAround.
  ///
  /// In fr, this message translates to:
  /// **'Autour de {place}, du plus proche au plus loin'**
  String honamSearchAround(String place);

  /// No description provided for @honamSearchStockNote.
  ///
  /// In fr, this message translates to:
  /// **'Honam ne connaît pas les stocks : la pharmacie confirme la disponibilité dans son devis. La même photo d’ordonnance est envoyée.'**
  String get honamSearchStockNote;

  /// No description provided for @honamSearchNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune pharmacie trouvée'**
  String get honamSearchNone;

  /// No description provided for @honamPMissingElse.
  ///
  /// In fr, this message translates to:
  /// **'Chercher le produit ailleurs'**
  String get honamPMissingElse;

  /// No description provided for @honamPMissingElseBody.
  ///
  /// In fr, this message translates to:
  /// **'Tu reçois le reste et la pharmacie te rembourse {amount}. Honam t’ouvre la recherche des pharmacies proches qui l’ont.'**
  String honamPMissingElseBody(String amount);

  /// No description provided for @hnxEmergencyScreenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Urgences'**
  String get hnxEmergencyScreenTitle;

  /// No description provided for @hnxEmergencyScreenSub.
  ///
  /// In fr, this message translates to:
  /// **'Numéros des secours du pays'**
  String get hnxEmergencyScreenSub;

  /// No description provided for @hnxEmergencyFootnote.
  ///
  /// In fr, this message translates to:
  /// **'Les numéros s’affichent selon le pays où tu te trouves. En Côte d’Ivoire par exemple : police 170, pompiers 180, SAMU 185.'**
  String get hnxEmergencyFootnote;

  /// No description provided for @honamAbroadLink.
  ///
  /// In fr, this message translates to:
  /// **'Tu paies depuis l’étranger ?'**
  String get honamAbroadLink;

  /// No description provided for @honamAbroadLinkSub.
  ///
  /// In fr, this message translates to:
  /// **'Avec un service de transfert vers Mobile Money'**
  String get honamAbroadLinkSub;

  /// No description provided for @honamAbroadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Payer depuis l’étranger'**
  String get honamAbroadTitle;

  /// No description provided for @honamAbroadCurrency.
  ///
  /// In fr, this message translates to:
  /// **'Ta devise · d’après ton numéro {dial}'**
  String honamAbroadCurrency(String dial);

  /// No description provided for @honamAbroadAmount.
  ///
  /// In fr, this message translates to:
  /// **'Montant à faire recevoir par la pharmacie'**
  String get honamAbroadAmount;

  /// No description provided for @honamAbroadRate.
  ///
  /// In fr, this message translates to:
  /// **'≈ {amount} · taux fixe : 1 € = 655,957 FCFA · hors frais'**
  String honamAbroadRate(String amount);

  /// No description provided for @honamAbroadStep1.
  ///
  /// In fr, this message translates to:
  /// **'Ouvre ton appli de transfert'**
  String get honamAbroadStep1;

  /// No description provided for @honamAbroadStep1Sub.
  ///
  /// In fr, this message translates to:
  /// **'Un service qui livre sur Mobile Money au Togo, ou l’appli de ton Mobile Money'**
  String get honamAbroadStep1Sub;

  /// No description provided for @honamAbroadStep2.
  ///
  /// In fr, this message translates to:
  /// **'Envoie à la pharmacie'**
  String get honamAbroadStep2;

  /// No description provided for @honamAbroadStep2Sub.
  ///
  /// In fr, this message translates to:
  /// **'{wallet}, {amount} à recevoir'**
  String honamAbroadStep2Sub(String wallet, String amount);

  /// No description provided for @honamAbroadStep3.
  ///
  /// In fr, this message translates to:
  /// **'Indique la référence'**
  String get honamAbroadStep3;

  /// No description provided for @honamAbroadStep3Sub.
  ///
  /// In fr, this message translates to:
  /// **'{reference}, puis reviens ici'**
  String honamAbroadStep3Sub(String reference);

  /// No description provided for @honamAbroadStep3Empty.
  ///
  /// In fr, this message translates to:
  /// **'Celle du SMS de confirmation, puis reviens ici'**
  String get honamAbroadStep3Empty;

  /// No description provided for @honamAbroadNote.
  ///
  /// In fr, this message translates to:
  /// **'Pokou ne transfère pas l’argent. La pharmacie confirme à réception du montant en FCFA, puis prépare la commande. Les frais de ton service restent à ta charge.'**
  String get honamAbroadNote;

  /// No description provided for @honamAbroadSent.
  ///
  /// In fr, this message translates to:
  /// **'J’ai envoyé le paiement'**
  String get honamAbroadSent;

  /// No description provided for @courierPackSpentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pack épuisé'**
  String get courierPackSpentTitle;

  /// No description provided for @assimeMessagesSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Tes échanges sur les annonces'**
  String get assimeMessagesSubtitle;

  /// No description provided for @assimeMessagesBuying.
  ///
  /// In fr, this message translates to:
  /// **'J’achète · {count}'**
  String assimeMessagesBuying(int count);

  /// No description provided for @assimeMessagesSelling.
  ///
  /// In fr, this message translates to:
  /// **'Je vends · {count}'**
  String assimeMessagesSelling(int count);

  /// No description provided for @assimeMessagesNote.
  ///
  /// In fr, this message translates to:
  /// **'Les messages liés à une annonce restent ici, dans Assimé : ils ne se mêlent pas à tes discussions Pokou. Ton numéro n’est jamais montré.'**
  String get assimeMessagesNote;

  /// No description provided for @assimeMessagesSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Article ou personne'**
  String get assimeMessagesSearchHint;

  /// No description provided for @assimeMessagesNoMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucun échange ne correspond à ta recherche.'**
  String get assimeMessagesNoMatch;

  /// No description provided for @assimeCodeIntro.
  ///
  /// In fr, this message translates to:
  /// **'{seller} a validé la remise de l’article. Voici ton code de validation :'**
  String assimeCodeIntro(String seller);

  /// No description provided for @assimeCodeGive.
  ///
  /// In fr, this message translates to:
  /// **'Donne-le au vendeur seulement quand tu as l’article en main. Il clôt la vente, puis tu pourras noter {seller}.'**
  String assimeCodeGive(String seller);

  /// No description provided for @assimeRateInviteCode.
  ///
  /// In fr, this message translates to:
  /// **'Vente clôturée avec ton code : tu as acheté cet article {price}. Note {seller}.'**
  String assimeRateInviteCode(String price, String seller);

  /// No description provided for @assimeHandoverPick.
  ///
  /// In fr, this message translates to:
  /// **'Tu es face à l’acheteur ? Choisis-le : il reçoit un code de validation à te donner pour clôturer la vente.'**
  String get assimeHandoverPick;

  /// No description provided for @assimeCloseWith.
  ///
  /// In fr, this message translates to:
  /// **'{product} · avec {buyer}'**
  String assimeCloseWith(String product, String buyer);

  /// No description provided for @assimeCloseDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Commande validée et livrée · {time}'**
  String assimeCloseDelivered(String time);

  /// No description provided for @assimeCloseSent.
  ///
  /// In fr, this message translates to:
  /// **'{buyer} vient de recevoir un code de validation dans votre discussion Assimé.'**
  String assimeCloseSent(String buyer);

  /// No description provided for @assimeCloseAsk.
  ///
  /// In fr, this message translates to:
  /// **'Demande-lui le code à {digits} chiffres et saisis-le : la vente se clôt et {buyer} est invité à te noter.'**
  String assimeCloseAsk(int digits, String buyer);

  /// No description provided for @assimeCloseFinalPrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix final : {price}, visible seulement de toi et de l’acheteur.'**
  String assimeCloseFinalPrice(String price);

  /// No description provided for @assimeCloseSafety.
  ///
  /// In fr, this message translates to:
  /// **'Remets l’article en main propre, dans un lieu public. Pokou n’encaisse aucun paiement et ne te demandera jamais ton code secret Mobile Money.'**
  String get assimeCloseSafety;

  /// No description provided for @assimeCloseNoCode.
  ///
  /// In fr, this message translates to:
  /// **'{buyer} n’a pas reçu de code ?'**
  String assimeCloseNoCode(String buyer);

  /// No description provided for @onbStepOf.
  ///
  /// In fr, this message translates to:
  /// **'Étape {step} sur {total}'**
  String onbStepOf(String step, String total);

  /// No description provided for @ageBirthTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ta date de naissance'**
  String get ageBirthTitle;

  /// No description provided for @ageBirthLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ta date de naissance'**
  String get ageBirthLabel;

  /// No description provided for @ageBirthHint.
  ///
  /// In fr, this message translates to:
  /// **'jj / mm / aaaa'**
  String get ageBirthHint;

  /// No description provided for @ageBirthWhy.
  ///
  /// In fr, this message translates to:
  /// **'Pokou demande ta date de naissance pour adapter l’application à ton âge.'**
  String get ageBirthWhy;

  /// No description provided for @ageBirthPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Ta date de naissance ne sera visible par personne. Tu pourras la corriger une seule fois.'**
  String get ageBirthPrivacy;

  /// No description provided for @ageBirthInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Cette date de naissance n’est pas valide.'**
  String get ageBirthInvalid;

  /// No description provided for @ageBirthRequired.
  ///
  /// In fr, this message translates to:
  /// **'Indique ta date de naissance pour continuer.'**
  String get ageBirthRequired;

  /// No description provided for @ageBirthLocked.
  ///
  /// In fr, this message translates to:
  /// **'La date de naissance ne se corrige qu’une fois. Écris au support : il la corrige au vu de ta pièce d’identité.'**
  String get ageBirthLocked;

  /// No description provided for @parTeenNoticeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Tu as {age} ans'**
  String parTeenNoticeTitle(int age);

  /// No description provided for @parTeenNoticeBody.
  ///
  /// In fr, this message translates to:
  /// **'Jusqu’à tes 18 ans, un parent t’accompagne sur Pokou. Il règle avec toi qui peut t’écrire et ce que tu partages. Il ne lit jamais tes messages.'**
  String get parTeenNoticeBody;

  /// No description provided for @parContinueWithParent.
  ///
  /// In fr, this message translates to:
  /// **'Continuer avec un parent'**
  String get parContinueWithParent;

  /// No description provided for @ageReservedTitle.
  ///
  /// In fr, this message translates to:
  /// **'{module} s’ouvre à tes 18 ans'**
  String ageReservedTitle(String module);

  /// No description provided for @ageReservedKoryIntro.
  ///
  /// In fr, this message translates to:
  /// **'Cagnottes, cotisations et tontines font circuler de l’argent : elles sont réservées aux 18 ans et plus, comme Assimé, Honam et Pokou certifié.'**
  String get ageReservedKoryIntro;

  /// No description provided for @ageReservedOtherIntro.
  ///
  /// In fr, this message translates to:
  /// **'{module} est réservé aux 18 ans et plus.'**
  String ageReservedOtherIntro(String module);

  /// No description provided for @ageReservedCanTeen.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux déjà discuter, appeler, partager tes statuts et regarder Griot.'**
  String get ageReservedCanTeen;

  /// No description provided for @ageReservedCanChild.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux déjà discuter et appeler avec les personnes que ton parent a choisies.'**
  String get ageReservedCanChild;

  /// No description provided for @ageReservedBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour aux discussions'**
  String get ageReservedBack;

  /// No description provided for @ageReservedNote.
  ///
  /// In fr, this message translates to:
  /// **'Ta date de naissance ne s’affiche jamais. Une erreur ? Écris au support : il la corrige au vu de ta pièce d’identité.'**
  String get ageReservedNote;

  /// No description provided for @griotTitle.
  ///
  /// In fr, this message translates to:
  /// **'Griot'**
  String get griotTitle;

  /// No description provided for @griotSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Nos histoires en vidéo'**
  String get griotSubtitle;

  /// No description provided for @griotHeroKicker.
  ///
  /// In fr, this message translates to:
  /// **'Les séries Pokou'**
  String get griotHeroKicker;

  /// No description provided for @griotHeroTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nos histoires, nos codes, racontés en vidéo'**
  String get griotHeroTitle;

  /// No description provided for @griotHeroBody.
  ///
  /// In fr, this message translates to:
  /// **'Pour tous les âges.'**
  String get griotHeroBody;

  /// No description provided for @griotAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get griotAll;

  /// No description provided for @griotEpisodeOf.
  ///
  /// In fr, this message translates to:
  /// **'{series} · épisode {number}'**
  String griotEpisodeOf(String series, int number);

  /// No description provided for @griotMinutes.
  ///
  /// In fr, this message translates to:
  /// **'{minutes} min'**
  String griotMinutes(int minutes);

  /// No description provided for @griotEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun épisode pour le moment.'**
  String get griotEmpty;

  /// No description provided for @griotLoadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger Griot. Réessaie dans un instant.'**
  String get griotLoadFailed;

  /// No description provided for @griotHomeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Griot · Les séries Pokou'**
  String get griotHomeTitle;

  /// No description provided for @griotNewEpisode.
  ///
  /// In fr, this message translates to:
  /// **'Nouvel épisode · {series}'**
  String griotNewEpisode(String series);

  /// No description provided for @griotPlayError.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de lire cette vidéo.'**
  String get griotPlayError;

  /// No description provided for @griotWatchYoutube.
  ///
  /// In fr, this message translates to:
  /// **'Regarder sur YouTube'**
  String get griotWatchYoutube;

  /// No description provided for @parPairingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avec ton parent'**
  String get parPairingTitle;

  /// No description provided for @parPairingStep.
  ///
  /// In fr, this message translates to:
  /// **'Inscription · étape 4 sur 4'**
  String get parPairingStep;

  /// No description provided for @parPairingIntro.
  ///
  /// In fr, this message translates to:
  /// **'Montre ce code à ton parent. Il le scanne avec son propre téléphone.'**
  String get parPairingIntro;

  /// No description provided for @parPairingValid.
  ///
  /// In fr, this message translates to:
  /// **'Valable 10 minutes'**
  String get parPairingValid;

  /// No description provided for @parPairingExpired.
  ///
  /// In fr, this message translates to:
  /// **'Ce code n’est plus valable'**
  String get parPairingExpired;

  /// No description provided for @parPairingStep1.
  ///
  /// In fr, this message translates to:
  /// **'Ton parent ouvre Pokou'**
  String get parPairingStep1;

  /// No description provided for @parPairingStep1Sub.
  ///
  /// In fr, this message translates to:
  /// **'Plus, puis Contrôle parental, puis Accompagner un enfant'**
  String get parPairingStep1Sub;

  /// No description provided for @parPairingStep2.
  ///
  /// In fr, this message translates to:
  /// **'Il scanne ce code'**
  String get parPairingStep2;

  /// No description provided for @parPairingStep2Sub.
  ///
  /// In fr, this message translates to:
  /// **'Il confirme être ton parent et majeur'**
  String get parPairingStep2Sub;

  /// No description provided for @parPairingStep3.
  ///
  /// In fr, this message translates to:
  /// **'Il choisit un code PIN'**
  String get parPairingStep3;

  /// No description provided for @parPairingStep3Sub.
  ///
  /// In fr, this message translates to:
  /// **'Ce code protège tes réglages'**
  String get parPairingStep3Sub;

  /// No description provided for @parPairingScanned.
  ///
  /// In fr, this message translates to:
  /// **'Mon parent a scanné'**
  String get parPairingScanned;

  /// No description provided for @parPairingNotYet.
  ///
  /// In fr, this message translates to:
  /// **'Ton parent n’a pas encore confirmé. Demande-lui de scanner ce code.'**
  String get parPairingNotYet;

  /// No description provided for @parPairingNewCode.
  ///
  /// In fr, this message translates to:
  /// **'Afficher un nouveau code'**
  String get parPairingNewCode;

  /// No description provided for @parPairingInvite.
  ///
  /// In fr, this message translates to:
  /// **'Mon parent n’a pas Pokou : l’inviter par SMS'**
  String get parPairingInvite;

  /// No description provided for @parInviteSms.
  ///
  /// In fr, this message translates to:
  /// **'Je m’inscris sur Pokou et j’ai besoin de toi pour activer mon contrôle parental. Télécharge Pokou : https://pokou.app'**
  String get parInviteSms;

  /// No description provided for @parMoreRow.
  ///
  /// In fr, this message translates to:
  /// **'Contrôle parental'**
  String get parMoreRow;

  /// No description provided for @parMoreRowSub.
  ///
  /// In fr, this message translates to:
  /// **'Accompagner un enfant'**
  String get parMoreRowSub;

  /// No description provided for @parHubTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contrôle parental'**
  String get parHubTitle;

  /// No description provided for @parHubSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {count, plural, =1{1 enfant accompagné} other{{count} enfants accompagnés}}'**
  String parHubSubtitle(String name, int count);

  /// No description provided for @parHubSubtitleNone.
  ///
  /// In fr, this message translates to:
  /// **'Aucun enfant accompagné'**
  String get parHubSubtitleNone;

  /// No description provided for @parHubEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Accompagne un enfant de moins de 18 ans : tu règles qui peut lui écrire et ce qu’il voit, et tu reçois des alertes. Tu ne lis jamais ses messages.'**
  String get parHubEmpty;

  /// No description provided for @parHubAdd.
  ///
  /// In fr, this message translates to:
  /// **'Accompagner un enfant'**
  String get parHubAdd;

  /// No description provided for @parHubPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Tu vois ce qui change sur son compte, jamais ses messages ni ses appels : ils restent chiffrés de bout en bout.'**
  String get parHubPrivacy;

  /// No description provided for @parChildTitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {age} ans'**
  String parChildTitle(String name, int age);

  /// No description provided for @parChildSince.
  ///
  /// In fr, this message translates to:
  /// **'Contrôle actif depuis le {date} · jusqu’à ses 18 ans'**
  String parChildSince(String date);

  /// No description provided for @parRequestTitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} demande ton accord'**
  String parRequestTitle(String name);

  /// No description provided for @parRequestBody.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir les messages de {other}, qui n’est pas dans ses contacts.'**
  String parRequestBody(String other);

  /// No description provided for @parRequestRefuse.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get parRequestRefuse;

  /// No description provided for @parRequestAccept.
  ///
  /// In fr, this message translates to:
  /// **'Accepter avec mon PIN'**
  String get parRequestAccept;

  /// No description provided for @parAlerts.
  ///
  /// In fr, this message translates to:
  /// **'Alertes'**
  String get parAlerts;

  /// No description provided for @parAlertsNone.
  ///
  /// In fr, this message translates to:
  /// **'Rien à signaler pour le moment.'**
  String get parAlertsNone;

  /// No description provided for @parAlertContact.
  ///
  /// In fr, this message translates to:
  /// **'{name} a ajouté {detail}'**
  String parAlertContact(String name, String detail);

  /// No description provided for @parAlertGroup.
  ///
  /// In fr, this message translates to:
  /// **'{name} a rejoint « {detail} »'**
  String parAlertGroup(String name, String detail);

  /// No description provided for @parAlertName.
  ///
  /// In fr, this message translates to:
  /// **'{name} a changé son nom : {detail}'**
  String parAlertName(String name, String detail);

  /// No description provided for @parAlertPhoto.
  ///
  /// In fr, this message translates to:
  /// **'{name} a changé sa photo'**
  String parAlertPhoto(String name);

  /// No description provided for @parAlertKindContact.
  ///
  /// In fr, this message translates to:
  /// **'nouveau contact'**
  String get parAlertKindContact;

  /// No description provided for @parAlertKindGroup.
  ///
  /// In fr, this message translates to:
  /// **'nouveau groupe'**
  String get parAlertKindGroup;

  /// No description provided for @parAlertKindProfile.
  ///
  /// In fr, this message translates to:
  /// **'profil'**
  String get parAlertKindProfile;

  /// No description provided for @parScanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Accompagner un enfant'**
  String get parScanTitle;

  /// No description provided for @parScanSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Contrôle parental'**
  String get parScanSubtitle;

  /// No description provided for @parScanIntro.
  ///
  /// In fr, this message translates to:
  /// **'Scanne le code affiché sur le téléphone de ton enfant.'**
  String get parScanIntro;

  /// No description provided for @parScanManual.
  ///
  /// In fr, this message translates to:
  /// **'Le code ne se lit pas ?'**
  String get parScanManual;

  /// No description provided for @parScanManualHint.
  ///
  /// In fr, this message translates to:
  /// **'Saisis le code'**
  String get parScanManualHint;

  /// No description provided for @parScanNoCamera.
  ///
  /// In fr, this message translates to:
  /// **'La caméra n’est pas disponible. Saisis le code affiché sur le téléphone de ton enfant.'**
  String get parScanNoCamera;

  /// No description provided for @parConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Accompagner {name}'**
  String parConfirmTitle(String name);

  /// No description provided for @parConfirmAsks.
  ///
  /// In fr, this message translates to:
  /// **'{age} ans · demande que tu l’accompagnes'**
  String parConfirmAsks(int age);

  /// No description provided for @parConfirmParent.
  ///
  /// In fr, this message translates to:
  /// **'Je suis son parent ou son représentant légal'**
  String get parConfirmParent;

  /// No description provided for @parConfirmAdult.
  ///
  /// In fr, this message translates to:
  /// **'J’ai plus de 18 ans'**
  String get parConfirmAdult;

  /// No description provided for @parConfirmChecks.
  ///
  /// In fr, this message translates to:
  /// **'Confirme que tu es son parent (ou représentant légal) et majeur.'**
  String get parConfirmChecks;

  /// No description provided for @parConfirmPinTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton code PIN parental'**
  String get parConfirmPinTitle;

  /// No description provided for @parPinLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN (6 chiffres)'**
  String get parPinLabel;

  /// No description provided for @parPinAgain.
  ///
  /// In fr, this message translates to:
  /// **'Confirme ton code PIN'**
  String get parPinAgain;

  /// No description provided for @parConfirmPinHelp.
  ///
  /// In fr, this message translates to:
  /// **'Il protège les réglages de {name}. Pour assouplir un réglage, il faudra ce code ; {name} peut toujours en durcir un seul.'**
  String parConfirmPinHelp(String name);

  /// No description provided for @parPinSix.
  ///
  /// In fr, this message translates to:
  /// **'Le code PIN compte 6 chiffres.'**
  String get parPinSix;

  /// No description provided for @parPinMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les deux codes PIN ne sont pas identiques.'**
  String get parPinMismatch;

  /// No description provided for @parPinWrong.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN parental incorrect.'**
  String get parPinWrong;

  /// No description provided for @parPinLocked.
  ///
  /// In fr, this message translates to:
  /// **'Trop d’essais. Réessaie dans quelques minutes.'**
  String get parPinLocked;

  /// No description provided for @parParentMustBeAdult.
  ///
  /// In fr, this message translates to:
  /// **'Un parent doit avoir 18 ans ou plus.'**
  String get parParentMustBeAdult;

  /// No description provided for @parSettingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Les réglages de {name}'**
  String parSettingsTitle(String name);

  /// No description provided for @parSettingsProtected.
  ///
  /// In fr, this message translates to:
  /// **'Protégés par ton code PIN'**
  String get parSettingsProtected;

  /// No description provided for @parWho.
  ///
  /// In fr, this message translates to:
  /// **'Qui peut écrire et appeler'**
  String get parWho;

  /// No description provided for @parWhoContacts.
  ///
  /// In fr, this message translates to:
  /// **'Ses contacts'**
  String get parWhoContacts;

  /// No description provided for @parWhoContactsSub.
  ///
  /// In fr, this message translates to:
  /// **'Les autres attendent ton accord'**
  String get parWhoContactsSub;

  /// No description provided for @parWhoApproved.
  ///
  /// In fr, this message translates to:
  /// **'Seulement les contacts que j’approuve'**
  String get parWhoApproved;

  /// No description provided for @parPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité'**
  String get parPrivacy;

  /// No description provided for @parGroups.
  ///
  /// In fr, this message translates to:
  /// **'Groupes'**
  String get parGroups;

  /// No description provided for @parGroupsSub.
  ///
  /// In fr, this message translates to:
  /// **'Seuls ses contacts l’ajoutent'**
  String get parGroupsSub;

  /// No description provided for @parProfile.
  ///
  /// In fr, this message translates to:
  /// **'Photo, statuts et « vu à »'**
  String get parProfile;

  /// No description provided for @parProfileSub.
  ///
  /// In fr, this message translates to:
  /// **'Visibles par ses contacts'**
  String get parProfileSub;

  /// No description provided for @parServices.
  ///
  /// In fr, this message translates to:
  /// **'Services'**
  String get parServices;

  /// No description provided for @parStatuses.
  ///
  /// In fr, this message translates to:
  /// **'Statuts'**
  String get parStatuses;

  /// No description provided for @parGriot.
  ///
  /// In fr, this message translates to:
  /// **'Griot, nos histoires en vidéo'**
  String get parGriot;

  /// No description provided for @parBaba.
  ///
  /// In fr, this message translates to:
  /// **'Baba, contenu adapté aux jeunes'**
  String get parBaba;

  /// No description provided for @parClosedNote.
  ///
  /// In fr, this message translates to:
  /// **'Kory, Assimé, Honam et Pokou certifié restent fermés jusqu’à ses 18 ans.'**
  String get parClosedNote;

  /// No description provided for @parChildRule.
  ///
  /// In fr, this message translates to:
  /// **'Avant 13 ans, le compte est géré par le parent : messages et appels seulement, avec les contacts que tu approuves. Kory, Assimé, Honam et Pokou certifié restent fermés jusqu’à ses 18 ans.'**
  String get parChildRule;

  /// No description provided for @parActivate.
  ///
  /// In fr, this message translates to:
  /// **'Activer le contrôle parental'**
  String get parActivate;

  /// No description provided for @parUnlinkTitle.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter l’accompagnement'**
  String get parUnlinkTitle;

  /// No description provided for @parUnlinkBody.
  ///
  /// In fr, this message translates to:
  /// **'Le compte de ton enfant restera fermé jusqu’à ce qu’un parent reprenne le contrôle (ou jusqu’à ses 18 ans).'**
  String get parUnlinkBody;

  /// No description provided for @parUnlinkConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Arrêter'**
  String get parUnlinkConfirm;

  /// No description provided for @parPlusBanner.
  ///
  /// In fr, this message translates to:
  /// **'Contrôle parental · avec {parent}'**
  String parPlusBanner(String parent);

  /// No description provided for @parPlusBannerSub.
  ///
  /// In fr, this message translates to:
  /// **'Tes messages restent privés'**
  String get parPlusBannerSub;

  /// No description provided for @parPlusBannerNone.
  ///
  /// In fr, this message translates to:
  /// **'Contrôle parental'**
  String get parPlusBannerNone;

  /// No description provided for @parPlusBannerNoneSub.
  ///
  /// In fr, this message translates to:
  /// **'Un parent doit t’accompagner : affiche ton code'**
  String get parPlusBannerNoneSub;

  /// No description provided for @parServicesOpenAt18.
  ///
  /// In fr, this message translates to:
  /// **'Kory, Honam, Assimé et les autres services s’ouvrent à tes 18 ans.'**
  String get parServicesOpenAt18;

  /// No description provided for @parNoParentTitle.
  ///
  /// In fr, this message translates to:
  /// **'Un parent doit t’accompagner'**
  String get parNoParentTitle;

  /// No description provided for @parNoParentBody.
  ///
  /// In fr, this message translates to:
  /// **'Affiche ton code : tes messages et tes appels s’ouvrent quand il l’a scanné.'**
  String get parNoParentBody;

  /// No description provided for @parManagedBy.
  ///
  /// In fr, this message translates to:
  /// **'Compte géré par {parent}'**
  String parManagedBy(String parent);

  /// No description provided for @parManagedBody.
  ///
  /// In fr, this message translates to:
  /// **'Seuls les contacts choisis par ton parent t’écrivent et t’appellent.'**
  String get parManagedBody;

  /// No description provided for @parManagedFooter.
  ///
  /// In fr, this message translates to:
  /// **'Pas de statuts ni d’autres services avant 13 ans. Griot est sur ton accueil, si ton parent l’autorise. Une nouvelle personne veut t’écrire ? Ta demande part chez ton parent : il accepte ou refuse.'**
  String get parManagedFooter;

  /// No description provided for @parPendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Message en attente'**
  String get parPendingTitle;

  /// No description provided for @parPendingTile.
  ///
  /// In fr, this message translates to:
  /// **'{other} a essayé de t’écrire'**
  String parPendingTile(String other);

  /// No description provided for @parPendingBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne a essayé de t’écrire. Avec ton parent, vous avez choisi qui peut le faire : elle pourra t’écrire si ton parent accepte.'**
  String get parPendingBody;

  /// No description provided for @parRequestScreenTitle.
  ///
  /// In fr, this message translates to:
  /// **'Demande de message'**
  String get parRequestScreenTitle;

  /// No description provided for @parRequestUnknown.
  ///
  /// In fr, this message translates to:
  /// **'Numéro inconnu'**
  String get parRequestUnknown;

  /// No description provided for @parRequestNotContact.
  ///
  /// In fr, this message translates to:
  /// **'pas dans tes contacts'**
  String get parRequestNotContact;

  /// No description provided for @parAskParent.
  ///
  /// In fr, this message translates to:
  /// **'Demander à mon parent'**
  String get parAskParent;

  /// No description provided for @parAskParentSent.
  ///
  /// In fr, this message translates to:
  /// **'La demande est partie chez ton parent.'**
  String get parAskParentSent;

  /// No description provided for @parBlockReport.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer et signaler'**
  String get parBlockReport;

  /// No description provided for @parRequestAdvice.
  ///
  /// In fr, this message translates to:
  /// **'Si quelqu’un te met mal à l’aise, bloque-le et parles-en à ton parent ou à un adulte de confiance.'**
  String get parRequestAdvice;

  /// No description provided for @parMineTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon contrôle parental'**
  String get parMineTitle;

  /// No description provided for @parMineIntro.
  ///
  /// In fr, this message translates to:
  /// **'Ton parent règle ton compte. Il voit ce qui change (nouveau contact, groupe, nom, photo), jamais tes messages.'**
  String get parMineIntro;

  /// No description provided for @parMineLoosen.
  ///
  /// In fr, this message translates to:
  /// **'Tu peux fermer un réglage seul. Pour en rouvrir un, ton parent doit le faire avec son code PIN.'**
  String get parMineLoosen;

  /// No description provided for @proofKeptLead.
  ///
  /// In fr, this message translates to:
  /// **'Message supprimé, resté visible :'**
  String get proofKeptLead;

  /// No description provided for @proofDeletedByAuthorAt.
  ///
  /// In fr, this message translates to:
  /// **'Supprimé par son auteur à {time}'**
  String proofDeletedByAuthorAt(String time);

  /// No description provided for @proofReadySubtitlePages.
  ///
  /// In fr, this message translates to:
  /// **'{name} · {pages} pages · {size} Ko'**
  String proofReadySubtitlePages(String name, String pages, String size);

  /// No description provided for @proRecentStatus.
  ///
  /// In fr, this message translates to:
  /// **'Statut récent'**
  String get proRecentStatus;

  /// No description provided for @welcomeBackBadgeActive.
  ///
  /// In fr, this message translates to:
  /// **'badge {badge} actif'**
  String welcomeBackBadgeActive(String badge);

  /// No description provided for @badgeCertifiedLabel.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié'**
  String get badgeCertifiedLabel;

  /// No description provided for @certPitchIdentity.
  ///
  /// In fr, this message translates to:
  /// **'Ton identité vérifiée, et la trace de ce qu\'on t\'écrit.'**
  String get certPitchIdentity;

  /// No description provided for @certAdvIdentityTitle.
  ///
  /// In fr, this message translates to:
  /// **'Une identité vérifiée'**
  String get certAdvIdentityTitle;

  /// No description provided for @certAdvIdentityBody.
  ///
  /// In fr, this message translates to:
  /// **'Pokou vérifie ta pièce d\'identité. Tu montres ensuite ton nom vérifié, ou ton pseudo avec le badge.'**
  String get certAdvIdentityBody;

  /// No description provided for @certOfferFooter.
  ///
  /// In fr, this message translates to:
  /// **'L\'essai commence par la vérification de ta pièce d\'identité. Le badge s\'affiche quand ton abonnement est activé.'**
  String get certOfferFooter;

  /// No description provided for @certOfferFooterIos.
  ///
  /// In fr, this message translates to:
  /// **'Après la vérification de ta pièce, tu confirmes l\'essai avec l\'App Store. Résiliable dans les réglages de l\'iPhone, au moins 24 h avant la fin de la période.'**
  String get certOfferFooterIos;

  /// No description provided for @certAfterTrial.
  ///
  /// In fr, this message translates to:
  /// **'Après l\'essai d\'un mois'**
  String get certAfterTrial;

  /// No description provided for @certPricePerMonth.
  ///
  /// In fr, this message translates to:
  /// **'{price} par mois'**
  String certPricePerMonth(String price);

  /// No description provided for @certPricePerYear.
  ///
  /// In fr, this message translates to:
  /// **'{price} par an'**
  String certPricePerYear(String price);

  /// No description provided for @certSubscribeIos.
  ///
  /// In fr, this message translates to:
  /// **'S\'abonner · {price}'**
  String certSubscribeIos(String price);

  /// No description provided for @certRestorePurchases.
  ///
  /// In fr, this message translates to:
  /// **'Restaurer mes achats'**
  String get certRestorePurchases;

  /// No description provided for @certPurchaseFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'achat n\'a pas abouti.'**
  String get certPurchaseFailed;

  /// No description provided for @certPurchasePending.
  ///
  /// In fr, this message translates to:
  /// **'Achat en attente d\'approbation.'**
  String get certPurchasePending;

  /// No description provided for @certStoreUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'L\'App Store n\'est pas disponible pour le moment.'**
  String get certStoreUnavailable;

  /// No description provided for @certIdTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier ton identité'**
  String get certIdTitle;

  /// No description provided for @certIdSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié · avant l\'essai'**
  String get certIdSubtitle;

  /// No description provided for @certIdIntro.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ta pièce et photographie-la. Pas de selfie : la pièce suffit.'**
  String get certIdIntro;

  /// No description provided for @certIdCni.
  ///
  /// In fr, this message translates to:
  /// **'CNI'**
  String get certIdCni;

  /// No description provided for @certIdPassport.
  ///
  /// In fr, this message translates to:
  /// **'Passeport'**
  String get certIdPassport;

  /// No description provided for @certIdVoter.
  ///
  /// In fr, this message translates to:
  /// **'Carte d\'électeur'**
  String get certIdVoter;

  /// No description provided for @certIdFrontAdd.
  ///
  /// In fr, this message translates to:
  /// **'Photographier le recto'**
  String get certIdFrontAdd;

  /// No description provided for @certIdFrontDone.
  ///
  /// In fr, this message translates to:
  /// **'Recto · lisible'**
  String get certIdFrontDone;

  /// No description provided for @certIdBackAdd.
  ///
  /// In fr, this message translates to:
  /// **'Photographier le verso'**
  String get certIdBackAdd;

  /// No description provided for @certIdBackDone.
  ///
  /// In fr, this message translates to:
  /// **'Verso · lisible'**
  String get certIdBackDone;

  /// No description provided for @certIdNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom lu sur ta pièce'**
  String get certIdNameLabel;

  /// No description provided for @certIdNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur de lecture ? Reprends la photo du recto.'**
  String get certIdNameHint;

  /// No description provided for @certIdConsent.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte que Pokou vérifie ma pièce pour certifier mon identité.'**
  String get certIdConsent;

  /// No description provided for @certIdPrivacy.
  ///
  /// In fr, this message translates to:
  /// **'Ta pièce sert seulement à cette vérification. Elle est chiffrée et supprimée 30 jours après la décision ; Pokou ne garde que ton nom vérifié et la date.'**
  String get certIdPrivacy;

  /// No description provided for @certIdSend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer ma pièce'**
  String get certIdSend;

  /// No description provided for @certIdPendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérification en cours'**
  String get certIdPendingTitle;

  /// No description provided for @certIdPendingBody.
  ///
  /// In fr, this message translates to:
  /// **'Le support vérifie ta pièce sous {hours} h. Tu reçois une notification dès la décision, et ton essai d\'un mois commence alors.'**
  String certIdPendingBody(String hours);

  /// No description provided for @certIdRejectedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pièce à renvoyer'**
  String get certIdRejectedTitle;

  /// No description provided for @certIdRejectedBody.
  ///
  /// In fr, this message translates to:
  /// **'Ta pièce n\'a pas pu être vérifiée : « {note} ».'**
  String certIdRejectedBody(String note);

  /// No description provided for @certIdResend.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer une autre pièce'**
  String get certIdResend;

  /// No description provided for @certIdChoose.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une photo'**
  String get certIdChoose;

  /// No description provided for @certIdFromGallery.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans la galerie'**
  String get certIdFromGallery;

  /// No description provided for @certDisplayTitle.
  ///
  /// In fr, this message translates to:
  /// **'Nom vérifié ou pseudo'**
  String get certDisplayTitle;

  /// No description provided for @certDisplaySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Pokou certifié · ce que voient les autres'**
  String get certDisplaySubtitle;

  /// No description provided for @certIdVerifiedLine.
  ///
  /// In fr, this message translates to:
  /// **'Identité vérifiée : {name}'**
  String certIdVerifiedLine(String name);

  /// No description provided for @certDisplayWho.
  ///
  /// In fr, this message translates to:
  /// **'Ce que voient tes contacts et tes groupes'**
  String get certDisplayWho;

  /// No description provided for @certDisplayName.
  ///
  /// In fr, this message translates to:
  /// **'Mon nom vérifié'**
  String get certDisplayName;

  /// No description provided for @certDisplayNameSub.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom, tel qu\'il figure sur ta pièce'**
  String get certDisplayNameSub;

  /// No description provided for @certDisplayPseudo.
  ///
  /// In fr, this message translates to:
  /// **'Mon pseudo'**
  String get certDisplayPseudo;

  /// No description provided for @certDisplayPseudoSub.
  ///
  /// In fr, this message translates to:
  /// **'{name} · modifiable dans ton profil'**
  String certDisplayPseudoSub(String name);

  /// No description provided for @certDisplayNote.
  ///
  /// In fr, this message translates to:
  /// **'Avec ton pseudo, chacun sait que ton identité est vérifiée, sans voir ton nom. L\'export daté du mode preuve porte toujours ton nom vérifié. Avec le Pro, le nom commercial et « Géré par » restent affichés.'**
  String get certDisplayNote;

  /// No description provided for @certDisplayShownLabel.
  ///
  /// In fr, this message translates to:
  /// **'Affiché'**
  String get certDisplayShownLabel;

  /// No description provided for @certDisplayShownName.
  ///
  /// In fr, this message translates to:
  /// **'Nom vérifié'**
  String get certDisplayShownName;

  /// No description provided for @certDisplayShownPseudo.
  ///
  /// In fr, this message translates to:
  /// **'Identité vérifiée'**
  String get certDisplayShownPseudo;

  /// No description provided for @certDisplayRow.
  ///
  /// In fr, this message translates to:
  /// **'Nom vérifié ou pseudo'**
  String get certDisplayRow;

  /// No description provided for @certDisplayRowSub.
  ///
  /// In fr, this message translates to:
  /// **'Choisis ce que voient les autres'**
  String get certDisplayRowSub;

  /// No description provided for @certBadgeActiveBodyId.
  ///
  /// In fr, this message translates to:
  /// **'Tes contacts voient ton badge d\'identité vérifiée.'**
  String get certBadgeActiveBodyId;

  /// No description provided for @certIdentityVerifiedSub.
  ///
  /// In fr, this message translates to:
  /// **'Identité vérifiée · carte d\'identité'**
  String get certIdentityVerifiedSub;

  /// No description provided for @certActiveUntilLabel.
  ///
  /// In fr, this message translates to:
  /// **'Actif jusqu\'au'**
  String get certActiveUntilLabel;

  /// No description provided for @certPauseRow.
  ///
  /// In fr, this message translates to:
  /// **'Mettre ma certification en pause'**
  String get certPauseRow;

  /// No description provided for @certPauseRowSub.
  ///
  /// In fr, this message translates to:
  /// **'Réactivable jusqu\'au {date}'**
  String certPauseRowSub(String date);

  /// No description provided for @certPauseAppbar.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en pause'**
  String get certPauseAppbar;

  /// No description provided for @certPauseHeading.
  ///
  /// In fr, this message translates to:
  /// **'Mettre ta certification en pause ?'**
  String get certPauseHeading;

  /// No description provided for @certPauseSub.
  ///
  /// In fr, this message translates to:
  /// **'Tu la réactives quand tu veux, jusqu\'à la fin de ton abonnement.'**
  String get certPauseSub;

  /// No description provided for @certPauseDuring.
  ///
  /// In fr, this message translates to:
  /// **'Pendant la pause, on masque'**
  String get certPauseDuring;

  /// No description provided for @certPauseHideBadge.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge d\'identité vérifiée'**
  String get certPauseHideBadge;

  /// No description provided for @certPauseHideProof.
  ///
  /// In fr, this message translates to:
  /// **'Le mode preuve des nouveaux messages et l\'export daté'**
  String get certPauseHideProof;

  /// No description provided for @certPauseWarn.
  ///
  /// In fr, this message translates to:
  /// **'La pause ne prolonge pas ton abonnement : il se termine le {date}, en pause ou non.'**
  String certPauseWarn(String date);

  /// No description provided for @certPauseAction.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en pause'**
  String get certPauseAction;

  /// No description provided for @certHeldAppbarSub.
  ///
  /// In fr, this message translates to:
  /// **'En pause'**
  String get certHeldAppbarSub;

  /// No description provided for @certHeldTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ta certification est en pause'**
  String get certHeldTitle;

  /// No description provided for @certHeldSince.
  ///
  /// In fr, this message translates to:
  /// **'Depuis le {date}. Tes contacts ne voient plus ton badge.'**
  String certHeldSince(String date);

  /// No description provided for @certHeldUntil.
  ///
  /// In fr, this message translates to:
  /// **'Abonnement jusqu\'au'**
  String get certHeldUntil;

  /// No description provided for @certHeldReactivable.
  ///
  /// In fr, this message translates to:
  /// **'Réactivable encore'**
  String get certHeldReactivable;

  /// No description provided for @certHeldDays.
  ///
  /// In fr, this message translates to:
  /// **'{days, plural, =0{moins d\'un jour} =1{1 jour} other{{days} jours}}'**
  String certHeldDays(int days);

  /// No description provided for @certHeldPausedLabel.
  ///
  /// In fr, this message translates to:
  /// **'En pause'**
  String get certHeldPausedLabel;

  /// No description provided for @certHeldNote.
  ///
  /// In fr, this message translates to:
  /// **'Après le {date}, la pause s\'arrête avec ton abonnement. Pokou certifié Pro se met en pause de la même façon : badge Pro et profil Pro masqués.'**
  String certHeldNote(String date);

  /// No description provided for @certHeldResume.
  ///
  /// In fr, this message translates to:
  /// **'Réactiver ma certification'**
  String get certHeldResume;

  /// No description provided for @certStoppedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Badge arrêté'**
  String get certStoppedTitle;

  /// No description provided for @certStoppedBody.
  ///
  /// In fr, this message translates to:
  /// **'Ton abonnement n\'a pas été renouvelé le {due}. Ton badge est masqué depuis le {since}, après {days} jours de grâce.'**
  String certStoppedBody(String due, String since, String days);

  /// No description provided for @certStoppedStopped.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui est arrêté'**
  String get certStoppedStopped;

  /// No description provided for @certStoppedBadge.
  ///
  /// In fr, this message translates to:
  /// **'Le badge d\'identité vérifiée'**
  String get certStoppedBadge;

  /// No description provided for @certStoppedNote.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge s\'affiche de nouveau dès que ton abonnement est renouvelé.'**
  String get certStoppedNote;

  /// No description provided for @certUnderstood.
  ///
  /// In fr, this message translates to:
  /// **'Compris'**
  String get certUnderstood;

  /// No description provided for @certWithBadge.
  ///
  /// In fr, this message translates to:
  /// **'Avec ton badge'**
  String get certWithBadge;

  /// No description provided for @certWithoutBadge.
  ///
  /// In fr, this message translates to:
  /// **'Sans badge'**
  String get certWithoutBadge;

  /// No description provided for @certWithBadgeShown.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge s\'affiche, avec ton nom vérifié par ta pièce d\'identité'**
  String get certWithBadgeShown;

  /// No description provided for @certNoPurchaseHere.
  ///
  /// In fr, this message translates to:
  /// **'Ton abonnement se gère hors de l\'application.'**
  String get certNoPurchaseHere;

  /// No description provided for @proStepActivateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ton abonnement s\'active, ton badge s\'affiche'**
  String get proStepActivateTitle;

  /// No description provided for @proStepActivateBody.
  ///
  /// In fr, this message translates to:
  /// **'Rien à régler avant la validation'**
  String get proStepActivateBody;

  /// No description provided for @proStepActivateBadge.
  ///
  /// In fr, this message translates to:
  /// **'Activation et badge Pro'**
  String get proStepActivateBadge;

  /// No description provided for @proNameShownAfterActivation.
  ///
  /// In fr, this message translates to:
  /// **'Ton nom commercial s\'affiche dès l\'activation'**
  String get proNameShownAfterActivation;

  /// No description provided for @proReplacesCertifiedNoDouble.
  ///
  /// In fr, this message translates to:
  /// **'Ton badge Pokou certifié s\'arrête : le badge Pro le remplace, sans double abonnement.'**
  String get proReplacesCertifiedNoDouble;

  /// No description provided for @proPendingKeepShort.
  ///
  /// In fr, this message translates to:
  /// **'En attendant, tu gardes ton badge Pokou certifié, tes discussions et le mode preuve.'**
  String get proPendingKeepShort;

  /// No description provided for @proofEphemeralStops.
  ///
  /// In fr, this message translates to:
  /// **'Les messages éphémères s\'arrêtent dans cette discussion.'**
  String get proofEphemeralStops;

  /// No description provided for @proofEphemeralStopsGroup.
  ///
  /// In fr, this message translates to:
  /// **'Les messages éphémères s\'arrêtent dans ce groupe.'**
  String get proofEphemeralStopsGroup;

  /// No description provided for @certIdCniLong.
  ///
  /// In fr, this message translates to:
  /// **'Carte d\'identité'**
  String get certIdCniLong;

  /// No description provided for @certIdVerifiedOn.
  ///
  /// In fr, this message translates to:
  /// **'{document} · le {date}'**
  String certIdVerifiedOn(String document, String date);

  /// No description provided for @hnxEmergencyMore.
  ///
  /// In fr, this message translates to:
  /// **'Autres numéros du pays'**
  String get hnxEmergencyMore;

  /// No description provided for @hnxEmergencyWarning.
  ///
  /// In fr, this message translates to:
  /// **'Pokou n’est pas un service d’urgence : appelle directement les secours. L’appel part de ton téléphone, sans passer par Pokou.'**
  String get hnxEmergencyWarning;

  /// No description provided for @hnxEmergencyByPhone.
  ///
  /// In fr, this message translates to:
  /// **'D’après ton numéro'**
  String get hnxEmergencyByPhone;

  /// No description provided for @hnxEmergencyByPosition.
  ///
  /// In fr, this message translates to:
  /// **'Détecté par ta position · {place}'**
  String hnxEmergencyByPosition(String place);

  /// No description provided for @hnxEmergencyChosen.
  ///
  /// In fr, this message translates to:
  /// **'Choisi par toi'**
  String get hnxEmergencyChosen;

  /// No description provided for @hnxEmergencyPickCountry.
  ///
  /// In fr, this message translates to:
  /// **'Choisis le pays'**
  String get hnxEmergencyPickCountry;

  /// No description provided for @honamCurrencyEur.
  ///
  /// In fr, this message translates to:
  /// **'Euro'**
  String get honamCurrencyEur;

  /// No description provided for @honamCurrencyXof.
  ///
  /// In fr, this message translates to:
  /// **'Franc CFA'**
  String get honamCurrencyXof;

  /// No description provided for @honamPlaceSearching.
  ///
  /// In fr, this message translates to:
  /// **'Recherche du lieu…'**
  String get honamPlaceSearching;

  /// No description provided for @courierEarnRange.
  ///
  /// In fr, this message translates to:
  /// **'{min} à {max}'**
  String courierEarnRange(String min, String max);

  /// No description provided for @courierEarnCaption.
  ///
  /// In fr, this message translates to:
  /// **'par course selon la distance, versés sur ton compte Mobile Money, quand tu veux, près de chez toi'**
  String get courierEarnCaption;

  /// No description provided for @courierOffered.
  ///
  /// In fr, this message translates to:
  /// **'Offert'**
  String get courierOffered;

  /// No description provided for @offiPricePerMonth.
  ///
  /// In fr, this message translates to:
  /// **'{amount} par mois'**
  String offiPricePerMonth(String amount);

  /// No description provided for @offiPriceLaunchPerMonth.
  ///
  /// In fr, this message translates to:
  /// **'{amount} par mois · offre de lancement'**
  String offiPriceLaunchPerMonth(String amount);

  /// No description provided for @offiPriceWetriThen.
  ///
  /// In fr, this message translates to:
  /// **'{months, plural, =1{Pendant 1 mois} other{Pendant {months} mois}}, puis {amount} par mois'**
  String offiPriceWetriThen(int months, String amount);

  /// No description provided for @offiPriceWetriThenFrom.
  ///
  /// In fr, this message translates to:
  /// **'{months, plural, =1{Pendant 1 mois} other{Pendant {months} mois}}, puis {amount} par mois à partir du {date}'**
  String offiPriceWetriThenFrom(int months, String amount, String date);

  /// No description provided for @offiPriceWetriThenShort.
  ///
  /// In fr, this message translates to:
  /// **'{months, plural, =1{pendant 1 mois} other{pendant {months} mois}}, puis {amount} par mois'**
  String offiPriceWetriThenShort(int months, String amount);

  /// No description provided for @offiPricePerYear.
  ///
  /// In fr, this message translates to:
  /// **'{amount} par an'**
  String offiPricePerYear(String amount);

  /// No description provided for @offiPriceEpeThen.
  ///
  /// In fr, this message translates to:
  /// **'{amount} pour les 12 premiers mois, puis {after} par an au renouvellement'**
  String offiPriceEpeThen(String amount, String after);

  /// No description provided for @offiPriceFirstYear.
  ///
  /// In fr, this message translates to:
  /// **'{amount} la 1re année'**
  String offiPriceFirstYear(String amount);

  /// No description provided for @offiPriceEpeThenShort.
  ///
  /// In fr, this message translates to:
  /// **'pour les 12 premiers mois, puis {after} par an au renouvellement'**
  String offiPriceEpeThenShort(String after);

  /// No description provided for @offiPriceLaunchNote.
  ///
  /// In fr, this message translates to:
  /// **'Offre de lancement réservée aux pharmacies légalement autorisées à exercer, pour une première souscription dans les 90 jours suivant le lancement officiel de Honam. Aucun paiement dans l’application : après la vérification, votre commercial vous envoie la facture.'**
  String get offiPriceLaunchNote;
}

class _LDelegate extends LocalizationsDelegate<L> {
  const _LDelegate();

  @override
  Future<L> load(Locale locale) {
    return SynchronousFuture<L>(lookupL(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'en',
    'es',
    'fr',
    'it',
    'ru',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_LDelegate old) => false;
}

L lookupL(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return LAr();
    case 'en':
      return LEn();
    case 'es':
      return LEs();
    case 'fr':
      return LFr();
    case 'it':
      return LIt();
    case 'ru':
      return LRu();
  }

  throw FlutterError(
    'L.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
