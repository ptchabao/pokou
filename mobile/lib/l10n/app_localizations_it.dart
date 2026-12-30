// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class LIt extends L {
  LIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Pokou';

  @override
  String get actionCancel => 'Annulla';

  @override
  String get actionConfirm => 'Conferma';

  @override
  String get actionSave => 'Salva';

  @override
  String get actionDelete => 'Elimina';

  @override
  String get actionRetry => 'Riprova';

  @override
  String get actionContinue => 'Continua';

  @override
  String get actionClose => 'Chiudi';

  @override
  String get actionShare => 'Condividi';

  @override
  String get actionSearch => 'Cerca';

  @override
  String get actionAdd => 'Aggiungi';

  @override
  String get actionRemove => 'Rimuovi';

  @override
  String get actionSend => 'Invia';

  @override
  String get actionJoin => 'Unisciti';

  @override
  String get actionCreate => 'Crea';

  @override
  String get navChats => 'Chat';

  @override
  String get navStatus => 'Stati';

  @override
  String get navCalls => 'Chiamate';

  @override
  String get navMarket => 'Mercato';

  @override
  String get chatsEmptyTitle => 'Nessuna chat';

  @override
  String get chatsEmptyBody => 'Le tue conversazioni appariranno qui.';

  @override
  String get chatsSearchHint => 'Cerca';

  @override
  String get chatsTyping => 'sta scrivendo…';

  @override
  String chatsTypingNamed(String name) {
    return '$name sta scrivendo…';
  }

  @override
  String get chatsUnknownContact => 'non è nei tuoi contatti';

  @override
  String get chatsNoMessageYet => 'Ancora nessun messaggio';

  @override
  String chatsYouPrefix(String message) {
    return 'Tu: $message';
  }

  @override
  String chatsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gruppi',
      one: '1 gruppo',
      zero: 'Nessun gruppo',
    );
    return '$_temp0';
  }

  @override
  String get newChatTitle => 'Nuova chat';

  @override
  String get newChatSearchHint => 'Cerca un contatto';

  @override
  String get newChatNewGroup => 'Nuovo gruppo';

  @override
  String get newChatNewCommunity => 'Nuova comunità';

  @override
  String get newChatJoinByLink => 'Entra con un link';

  @override
  String get newChatOnPokou => 'Su Pokou Messenger';

  @override
  String get newChatInvite => 'Invita su Pokou Messenger';

  @override
  String get newChatNoMatch => 'Nessun contatto corrisponde.';

  @override
  String get newChatNoRegisteredContact =>
      'Nessuno dei tuoi contatti usa ancora Pokou.';

  @override
  String conversationSayHello(String name) {
    return 'Saluta $name.';
  }

  @override
  String get conversationMessageHint => 'Messaggio';

  @override
  String get conversationEdit => 'Modifica';

  @override
  String get conversationForward => 'Inoltra';

  @override
  String get conversationReply => 'Rispondi';

  @override
  String get conversationEditWindowOver =>
      'Questo messaggio non può più essere modificato.';

  @override
  String get mediaPhoto => 'Foto';

  @override
  String get mediaVideo => 'Video';

  @override
  String get mediaVoice => 'Messaggio vocale';

  @override
  String get mediaDocument => 'Documento';

  @override
  String get mediaLocation => 'Posizione';

  @override
  String get offlineTitle => 'Offline';

  @override
  String get offlineBody =>
      'Vedrai ciò che è già su questo dispositivo. Il resto arriverà al ritorno della rete.';

  @override
  String get offlineNothingCached =>
      'Non c\'è ancora nulla salvato su questo dispositivo.';

  @override
  String get offlineSending => 'In attesa di invio';

  @override
  String get errorNetwork => 'Connessione impossibile. Controlla la rete.';

  @override
  String get twoStepTitle => 'Verifica in due passaggi';

  @override
  String get twoStepBody =>
      'Questo account è protetto da un codice. Inseriscilo per completare l\'accesso.';

  @override
  String get twoStepHint => 'Codice dell\'account';

  @override
  String get errorGeneric => 'Qualcosa non ha funzionato.';

  @override
  String get profileTitle => 'Profilo';

  @override
  String get profileLanguage => 'Lingua';

  @override
  String get profileLanguageSystem => 'Lingua del telefono';

  @override
  String get profileLanguageSubtitle => 'Scegli la lingua dell\'applicazione';

  @override
  String get languageFrench => 'Francese';

  @override
  String get languageEnglish => 'Inglese';

  @override
  String get languageSpanish => 'Spagnolo';

  @override
  String get languageRussian => 'Russo';

  @override
  String get languageArabic => 'Arabo';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get sparkTitle => 'Spark';

  @override
  String get sparkSubtitle => 'L\'appuntamento di oggi';

  @override
  String get sparkTabDiscover => 'Scopri';

  @override
  String get sparkTabMatches => 'Match';

  @override
  String get sparkTabDates => 'Uscite';

  @override
  String get sparkTabMe => 'Io';

  @override
  String get sparkAddPhoto => 'Aggiungi una foto';

  @override
  String get sparkNoPhotoWarning =>
      'Aggiungi una foto — senza, quasi nessuno mette like';

  @override
  String sparkPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foto',
      one: '1 foto',
    );
    return '$_temp0';
  }

  @override
  String get sparkLike => 'Mi piace';

  @override
  String get sparkPass => 'Passa';

  @override
  String get sparkAgeRestricted => 'Spark è riservato ai maggiori di 18 anni.';

  @override
  String get navProfile => 'Profilo';

  @override
  String get authWelcome => 'Benvenuto su Pokou';

  @override
  String get authSubtitle =>
      'Inserisci il tuo numero: ti inviamo un codice. Nuovo su Pokou? Il tuo account si crea in questo passaggio.';

  @override
  String get authPhoneHint => 'Il tuo numero';

  @override
  String get authPrivacyNote =>
      'Accesso sicuro. Il tuo numero serve solo a verificare la tua identità.';

  @override
  String get authVerifyTitle => 'Verifica';

  @override
  String authCodeSentTo(String phone) {
    return 'Inserisci il codice a 6 cifre inviato al $phone';
  }

  @override
  String get authChangeNumber => 'Cambia numero';

  @override
  String authResendIn(String time) {
    return 'Reinvia il codice tra $time';
  }

  @override
  String get authResendSms => 'Reinvia via SMS';

  @override
  String get authResendWhatsapp => 'Reinvia via WhatsApp';

  @override
  String get authCodeSentSms => 'Nuovo codice inviato via SMS.';

  @override
  String get authCodeSentWhatsapp => 'Nuovo codice inviato su WhatsApp.';

  @override
  String get otpCallByPhone => 'Ricevi il codice con una chiamata';

  @override
  String otpCallByPhoneIn(String time) {
    return 'Ricevi il codice con una chiamata (tra $time)';
  }

  @override
  String get otpCallSent => 'Riceverai una chiamata che ti leggerà il codice.';

  @override
  String get chatsPin => 'Fissa';

  @override
  String get chatsUnpin => 'Rimuovi';

  @override
  String get chatsArchive => 'Archivia';

  @override
  String get chatsUnarchive => 'Rimuovi dall\'archivio';

  @override
  String get chatsMute => 'Silenzia';

  @override
  String get chatsUnmute => 'Riattiva audio';

  @override
  String get chatsTag => 'Etichetta';

  @override
  String chatsTagNamed(String name) {
    return 'Etichetta $name';
  }

  @override
  String get chatsBlock => 'Blocca';

  @override
  String chatsBlockTitle(String name) {
    return 'Bloccare $name?';
  }

  @override
  String get chatsBlockBody =>
      'Questa persona non potrà più scriverti né chiamarti. Non le verrà detto.';

  @override
  String get chatsPinLimit => 'Ci sono già tre chat fissate, il massimo.';

  @override
  String get chatsMute8h => '8 ore';

  @override
  String get chatsMute1w => '1 settimana';

  @override
  String get chatsMuteAlways => 'Sempre';

  @override
  String get chatsAddContact => 'Aggiungi ai contatti';

  @override
  String get chatsActionFailed => 'Operazione non riuscita al momento.';

  @override
  String get chatsNoResult => 'Nessun risultato.';

  @override
  String get chatsConnectFailed => 'Connessione impossibile.';

  @override
  String get navModules => 'Moduli';

  @override
  String get navBroadcasts => 'Liste broadcast';

  @override
  String get navYou => 'Tu';

  @override
  String get convProductFallback => 'Prodotto';

  @override
  String get convOrderUpdated => 'Ordine aggiornato';

  @override
  String get convReactionFailed => 'Reazione non riuscita.';

  @override
  String get convPermissionDenied => 'Autorizzazione negata.';

  @override
  String get convAttachDocument => 'Documento';

  @override
  String get convAttachGallery => 'Foto (galleria)';

  @override
  String get convAttachVideo => 'Video (galleria)';

  @override
  String get convAttachCamera => 'Fotocamera';

  @override
  String get convEditTitle => 'Modifica messaggio';

  @override
  String get convEditHint => 'Il tuo messaggio';

  @override
  String convForwarded(String name) {
    return 'Messaggio inoltrato a $name.';
  }

  @override
  String get convForwardFailed => 'Inoltro non riuscito.';

  @override
  String get convRecordVoice => 'Registra una nota vocale';

  @override
  String get mediaVoiceNote => 'Nota vocale';

  @override
  String get mediaMessage => 'Messaggio';

  @override
  String get newChatInviteAction => 'Invita';

  @override
  String get profileGallery => 'Galleria';

  @override
  String get profileCamera => 'Fotocamera';

  @override
  String get profileEdit => 'Modifica profilo';

  @override
  String get profileFullName => 'Nome completo';

  @override
  String get profileAbout => 'Informazioni';

  @override
  String get profileUpdateFailed => 'Aggiornamento non riuscito.';

  @override
  String get profileVerifiedPhone => 'Identità verificata tramite telefono';

  @override
  String get profilePrivacySecurity => 'Privacy e sicurezza';

  @override
  String get profileShieldMode => 'Modalità Scudo';

  @override
  String get profileShieldOn => 'Modalità Scudo attiva';

  @override
  String get profileShieldOff => 'Modalità Scudo disattivata';

  @override
  String get profileConnection => 'Connessione';

  @override
  String get profileEncryptedTls => 'Cifrata (TLS)';

  @override
  String get profileStatusVisibility => 'Visibilità degli stati';

  @override
  String get commonEnabled => 'Attivo';

  @override
  String get commonDisabled => 'Disattivo';

  @override
  String get commonLoading => 'Caricamento…';

  @override
  String get profileDevices => 'Dispositivi collegati';

  @override
  String get profileNotifications => 'Notifiche';

  @override
  String get profileStorage => 'Spazio e dati';

  @override
  String get profileDataSaver => 'Risparmio dati';

  @override
  String get profileSystemPrefs => 'Preferenze di sistema';

  @override
  String get profileSignOut => 'Esci';

  @override
  String modulesActivated(String name) {
    return '$name è attivo.';
  }

  @override
  String get modulesUnavailable => 'Moduli non disponibili';

  @override
  String get modulesCheckNetwork => 'Controlla la connessione e riprova.';

  @override
  String get modulesEmptyTitle => 'Niente da aggiungere per ora';

  @override
  String get modulesEmptyBody =>
      'I nuovi moduli appariranno qui. Nel frattempo non devi fare nulla.';

  @override
  String get modulesMine => 'Le mie app';

  @override
  String get modulesRecommended => 'Consigliati';

  @override
  String get modulesRecommendedBy => 'Scelti dal nostro team';

  @override
  String get modulesPopular => 'Popolari';

  @override
  String get modulesPopularSub => 'I più attivati in questo momento';

  @override
  String get modulesEnable => 'Attiva';

  @override
  String get modulesDisable => 'Disattiva';

  @override
  String get modulesEnableFailed => 'Attivazione non riuscita.';

  @override
  String modulesComingSoon(String name) {
    return '$name arriva presto. Aggiorna l\'app per averlo appena esce.';
  }

  @override
  String modulesUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone lo usano',
      one: '1 persona lo usa',
    );
    return '$_temp0';
  }

  @override
  String get sparkEnableLocation => 'Attiva la posizione sul telefono.';

  @override
  String get sparkLocationNeeded =>
      'Senza posizione, Spark non può sapere chi ti sta intorno.';

  @override
  String get sparkLocationFailed => 'Impossibile rilevare la posizione.';

  @override
  String get sparkFeedUnavailable => 'Flusso non disponibile';

  @override
  String get sparkPickIntentTitle => 'Scegli la tua carta del momento';

  @override
  String get sparkPickIntentBody =>
      'Di\' cosa cerchi oggi per vedere chi cerca lo stesso.';

  @override
  String get sparkLocationStale => 'La tua posizione non è aggiornata';

  @override
  String get sparkLocationStaleBody =>
      'Spark mostra solo persone entro 5 km. Senza una posizione recente non può mostrare nulla.';

  @override
  String get sparkShareLocation => 'Condividi la mia posizione';

  @override
  String get sparkQuotaTitle => 'Hai visto i profili di oggi';

  @override
  String get sparkQuotaBody =>
      'Torna domani, o prendi Spark+ per guardare senza limiti.';

  @override
  String get sparkNobodyTitle => 'Nessuno per ora';

  @override
  String get sparkNobodyBody =>
      'Poche persone cercano la stessa cosa qui e ora. Riprova più tardi o cambia carta.';

  @override
  String get sparkPickCard => 'Scegli la tua carta';

  @override
  String get sparkTodayLooking => 'Cosa cerchi oggi';

  @override
  String get sparkCardExpired => 'La tua carta è scaduta';

  @override
  String sparkHoursLeft(int hours) {
    return 'Ancora $hours h';
  }

  @override
  String sparkMinutesLeft(int minutes) {
    return 'Ancora $minutes min';
  }

  @override
  String get sparkIntentSheetTitle => 'Oggi cerco';

  @override
  String get sparkIntentSheetBody =>
      'La tua carta scade tra 24 h. Vedrai solo persone che hanno scelto lo stesso.';

  @override
  String get sparkLikesExhausted =>
      'Hai finito i like di oggi. Prendi un pacchetto in «Io».';

  @override
  String get sparkMatchesUnavailable => 'Match non disponibili';

  @override
  String get sparkNoMatchTitle => 'Ancora nessun match';

  @override
  String get sparkNoMatchBody =>
      'Quando vi piacete a vicenda, si apre una stanza di dieci minuti. È lì che si decide.';

  @override
  String get sparkOpenRooms => 'Stanze aperte';

  @override
  String get sparkRoomsClose => 'Si chiudono da sole';

  @override
  String get sparkMyMatches => 'I miei match';

  @override
  String get sparkNext => 'Seguito';

  @override
  String get sparkPhotoFailed => 'Impossibile aggiungere la foto.';

  @override
  String get sparkGoFaster => 'Andare più veloce';

  @override
  String get sparkNoExpiry => 'Senza scadenza';

  @override
  String get sparkPlusActive => 'Attivo — prolunga l\'abbonamento';

  @override
  String get sparkPlusPitch => 'Profili illimitati, un mese';

  @override
  String get sparkBoost => 'Profilo in cima';

  @override
  String get sparkBoostPitch => 'In cima al flusso per un\'ora';

  @override
  String get sparkAroundMe => 'Intorno a me';

  @override
  String get sparkSafety => 'Sicurezza';

  @override
  String get sparkSafetyPitch => 'Allerta discreta e cerchia di fiducia';

  @override
  String get sparkWingman => 'Il parere dei miei amici';

  @override
  String get sparkWingmanPitch => 'Profili su cui ti chiedono un parere';

  @override
  String get sparkUploading => 'Invio…';

  @override
  String get sparkKarma => 'Street Cred';

  @override
  String get sparkCanInvite => 'Puoi invitare';

  @override
  String get sparkCannotInvite =>
      'Troppo basso per invitare. Onora i tuoi appuntamenti.';

  @override
  String sparkLikersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone ti hanno messo like',
      one: 'Una persona ti ha messo like',
    );
    return '$_temp0';
  }

  @override
  String get sparkSeeWho => 'Vedi chi';

  @override
  String get sparkFindInDiscover => 'Li trovi in Scopri.';

  @override
  String get sparkPaymentPendingLikers =>
      'La lista si aprirà appena il pagamento sarà confermato.';

  @override
  String get sparkPaymentPendingLikes =>
      'I tuoi like arriveranno appena il pagamento sarà confermato.';

  @override
  String get sparkPaymentPendingPlus =>
      'Spark+ si attiverà appena il pagamento sarà confermato.';

  @override
  String get sparkPaymentPendingBoost =>
      'Il tuo profilo salirà appena il pagamento sarà confermato.';

  @override
  String get sparkBirthDateLabel => 'La tua data di nascita';

  @override
  String get sparkNameAndBirthNeeded =>
      'Un nome e una data di nascita, come minimo.';

  @override
  String get sparkProfileFailed => 'Impossibile creare il profilo.';

  @override
  String get sparkCreateProfile => 'Crea il tuo profilo';

  @override
  String get sparkStep1Title => 'Dici cosa cerchi, oggi';

  @override
  String get sparkStep1Body =>
      'La tua carta scade in 24 h. Vedi solo persone che cercano lo stesso, entro 5 km.';

  @override
  String get sparkStep2Title => 'Dieci minuti di vocale prima di scrivere';

  @override
  String get sparkStep2Body =>
      'Dopo un match si apre una stanza: solo vocali e sticker. I profili falsi non la superano.';

  @override
  String get sparkStep3Title => 'I tuoi cari sanno dove sei';

  @override
  String get sparkStep3Body =>
      'Un gesto discreto avvisa la tua cerchia con la tua posizione. Ti chiediamo anche se va tutto bene durante l\'incontro.';

  @override
  String get sparkSeparateTitle => 'Il tuo profilo è separato da Pokou';

  @override
  String get sparkSeparateBody =>
      'Il tuo nome e numero Pokou non sono mai mostrati qui. Scegli cosa mostrare.';

  @override
  String get sparkDisplayName => 'Nome visualizzato';

  @override
  String get sparkNameExample => 'Es. Ama';

  @override
  String get sparkBirthDate => 'Data di nascita';

  @override
  String get sparkBirthDateLocked => 'Non potrà più essere modificata.';

  @override
  String get sparkChoose => 'Scegli';

  @override
  String get sparkYouAre => 'Sei';

  @override
  String get sparkWoman => 'Una donna';

  @override
  String get sparkMan => 'Un uomo';

  @override
  String get sparkOther => 'Altro';

  @override
  String get sparkBioLabel => 'Due parole su di te (facoltativo)';

  @override
  String get sparkBioHint => 'Cosa vale la pena sapere prima di incontrarti';

  @override
  String get sparkCreateAction => 'Crea il mio profilo';

  @override
  String get truthSubtitle => 'Una domanda pagata, una risposta libera';

  @override
  String get truthAsk => 'Fai una domanda';

  @override
  String get truthForMe => 'Per me';

  @override
  String get truthMine => 'Le mie domande';

  @override
  String get truthUnavailable => 'Domande non disponibili';

  @override
  String get truthEmptyTitle => 'Ancora nessuna domanda';

  @override
  String get truthEmptyBody =>
      'Quando qualcuno pagherà per farti una domanda, apparirà qui. Resti libero di rifiutare.';

  @override
  String get truthYourAnswer => 'La tua risposta';

  @override
  String get truthAnswerPrivacy =>
      'Va solo a chi ha pagato. Pokou non la ripubblica da nessuna parte.';

  @override
  String get truthWhatToSay => 'Cosa vuoi dire';

  @override
  String get truthSendAnswer => 'Invia la mia risposta';

  @override
  String get truthAskedAnon => 'Chiesto in forma anonima';

  @override
  String get truthDecline => 'Rifiuta';

  @override
  String get truthAnswer => 'Rispondi';

  @override
  String get truthDeclineFree =>
      'Rifiutare non ti costa nulla. Sei pagato solo se rispondi.';

  @override
  String get truthHistoryUnavailable => 'Cronologia non disponibile';

  @override
  String get truthNothingAsked => 'Non hai ancora chiesto nulla';

  @override
  String get truthNothingAskedBody =>
      'Fai una domanda a qualcuno: vedrà l\'importo e la domanda, mai il tuo nome.';

  @override
  String get truthAnswered => 'Risposta';

  @override
  String get truthDeclined => 'Rifiutata';

  @override
  String get truthPending => 'In attesa';

  @override
  String truthToSomeone(String name) {
    return 'A $name';
  }

  @override
  String get truthSomeone => 'qualcuno';

  @override
  String get truthPreferredNot => 'Ha preferito non rispondere.';

  @override
  String get truthAwaitingAnswer => 'In attesa di una risposta.';

  @override
  String get truthToWhom => 'A chi?';

  @override
  String truthQuestionTo(String name) {
    return 'Una domanda per $name';
  }

  @override
  String get truthAnonTitle => 'Il tuo nome non viene mostrato';

  @override
  String get truthAnonBody =>
      'Vede l\'importo e la domanda, mai chi li ha inviati.';

  @override
  String get truthFreeTitle => 'Resta libera di rifiutare';

  @override
  String get truthFreeBody =>
      'Rifiutare non le frutta nulla: è pagata solo rispondendo.';

  @override
  String get truthPrivateTitle => 'La risposta va solo a te';

  @override
  String get truthPrivateBody =>
      'Pokou non la ripubblica da nessuna parte e scade dopo sette giorni senza risposta.';

  @override
  String get truthYourQuestion => 'La tua domanda';

  @override
  String get truthQuestionHint => 'Quello che vorresti davvero sapere';

  @override
  String get truthHowMuch => 'Quanto offri';

  @override
  String truthAskForAmount(int amount) {
    return 'Fai la domanda — $amount FCFA';
  }

  @override
  String get truthWriteFirst => 'Scrivi prima la tua domanda.';

  @override
  String get truthPaymentPending =>
      'La tua domanda partirà appena il pagamento sarà confermato.';

  @override
  String get hypeFinished => 'Concluso';

  @override
  String get hypeSubtitle => 'Un obiettivo, tutta la sala';

  @override
  String get hypeLaunch => 'Lancia un obiettivo';

  @override
  String get hypeOngoing => 'In corso';

  @override
  String get hypeMine => 'I miei';

  @override
  String get hypeNoneTitle => 'Nessun obiettivo in corso';

  @override
  String get hypeNoneBody =>
      'Quando un creatore lancia un obiettivo, appare qui finché non viene raggiunto.';

  @override
  String get hypeMineEmpty => 'Niente per ora';

  @override
  String get hypeMineEmptyBody =>
      'I tuoi obiettivi e quelli che hai sostenuto appariranno qui.';

  @override
  String get hypeUnavailable => 'Obiettivi non disponibili';

  @override
  String get hypeCreator => 'Creatore';

  @override
  String get hypeTierReached => 'Traguardo raggiunto';

  @override
  String get hypeGoal => 'Obiettivo';

  @override
  String get hypeNotFound => 'Obiettivo non trovato';

  @override
  String get hypeMaybeRemoved => 'Potrebbe essere stato rimosso.';

  @override
  String get hypeUnlocked =>
      'Il traguardo è raggiunto. La promessa è sbloccata.';

  @override
  String get hypeContribute => 'Fai avanzare la barra';

  @override
  String get hypePushers => 'Chi spinge';

  @override
  String get hypeBeFirst => 'Ancora nessuno. Sii il primo.';

  @override
  String get hypeContributor => 'Sostenitore';

  @override
  String commonDueToYou(int amount) {
    return 'Ti spetta: $amount FCFA';
  }

  @override
  String get commonManualPayout =>
      'Il versamento è effettuato dal team Pokou, su richiesta.';

  @override
  String get hypeStepTogetherTitle => 'Tutti spingono insieme';

  @override
  String get hypeStepTogetherBody =>
      'Ogni contributo alza la barra, e tutti vedono il traguardo cadere insieme.';

  @override
  String get hypeStepPromiseTitle => 'Cosa prometti';

  @override
  String get hypeStepPromiseBody =>
      'Visibile prima che qualcuno paghi. È il tuo impegno se l\'obiettivo è raggiunto.';

  @override
  String get hypeStepOneTitle => 'Un solo obiettivo alla volta';

  @override
  String get hypeStepOneBody =>
      'Due obiettivi insieme metterebbero i tuoi sostenitori in concorrenza con sé stessi.';

  @override
  String get commonTitle => 'Titolo';

  @override
  String get hypeTitleExample => 'Es. 100.000 e canto';

  @override
  String get hypePromiseLabel => 'Cosa sblocchi se l\'obiettivo è raggiunto';

  @override
  String get hypePromiseHint =>
      'Sii preciso: è ciò che i tuoi sostenitori comprano.';

  @override
  String get hypeGoalAmount => 'Obiettivo in FCFA';

  @override
  String get commonDuration => 'Durata';

  @override
  String get hypeLaunchAction => 'Lancia';

  @override
  String get hypeFieldsNeeded => 'Titolo, promessa e obiettivo sono necessari.';

  @override
  String get hypeAlreadyRunning => 'Hai già un obiettivo in corso.';

  @override
  String get hypeContributeNote =>
      'Il tuo contributo fa avanzare la barra e sblocca un contenuto. Non è rimborsabile.';

  @override
  String get commonAmount => 'Importo';

  @override
  String hypeJoinForAmount(int amount) {
    return 'Partecipa — $amount FCFA';
  }

  @override
  String get hypePaymentPending =>
      'La barra avanzerà appena il pagamento sarà confermato.';

  @override
  String get ceremonyWedding => 'Matrimonio';

  @override
  String get ceremonyBaptism => 'Battesimo';

  @override
  String get ceremonyFuneral => 'Lutto';

  @override
  String get ceremonyOther => 'Altro';

  @override
  String get ceremonyTitle => 'Raccolte';

  @override
  String get ceremonySubtitle => 'Le quote, senza solleciti';

  @override
  String get ceremonyNew => 'Nuova raccolta';

  @override
  String get ceremonyUnavailable => 'Raccolte non disponibili';

  @override
  String get ceremonyNone => 'Nessuna raccolta';

  @override
  String get ceremonyNoneBody =>
      'Matrimonio, battesimo, lutto: crea la raccolta, invita, e ognuno dà quel che può.';

  @override
  String ceremonyGoalHint(int amount) {
    return 'Obiettivo indicativo: $amount FCFA';
  }

  @override
  String get ceremonyOne => 'Raccolta';

  @override
  String get ceremonyNotFound => 'Raccolta non trovata';

  @override
  String get ceremonyMaybeClosed => 'Potrebbe essere stata chiusa.';

  @override
  String get ceremonyJoin => 'Partecipa';

  @override
  String get ceremonyClose => 'Chiudi la raccolta';

  @override
  String get ceremonyContributions => 'Contributi';

  @override
  String get ceremonyNobodyYet => 'Nessuno ha ancora contribuito.';

  @override
  String get ceremonyAnonGift => 'Contributo anonimo';

  @override
  String get ceremonyContributor => 'Contributore';

  @override
  String get ceremonyCollected => 'raccolti';

  @override
  String get ceremonyYouOrganize => 'organizzi tu';

  @override
  String get ceremonyNewSubtitle =>
      'Segui i contributi. Pokou non sollecita chi non ha dato.';

  @override
  String get ceremonyOccasion => 'Occasione';

  @override
  String get ceremonyTitleExample => 'Es. Matrimonio di Kossi e Ama';

  @override
  String get ceremonyFewWords => 'Qualche parola (facoltativo)';

  @override
  String get ceremonyFewWordsHint =>
      'La data, il luogo, a cosa servirà il denaro.';

  @override
  String get ceremonyGoalOptional => 'Obiettivo in FCFA (facoltativo)';

  @override
  String get ceremonyGoalNote =>
      'Indicativo: la raccolta continua ad accettare oltre.';

  @override
  String get ceremonyCreate => 'Crea la raccolta';

  @override
  String get ceremonyNeedTitle => 'Dai un titolo alla raccolta.';

  @override
  String ceremonyJoinTo(String title) {
    return 'Partecipa — $title';
  }

  @override
  String get ceremonyOtherAmount => 'O un altro importo';

  @override
  String get ceremonyWordOptional => 'Un messaggio (facoltativo)';

  @override
  String get ceremonyWordHint => 'Cosa vuoi dire loro';

  @override
  String get ceremonyAnonToggle => 'Contribuisci in forma anonima';

  @override
  String get ceremonyAnonNote =>
      'Il tuo nome è nascosto. L\'importo resta nel totale.';

  @override
  String ceremonyJoinAmount(int amount) {
    return 'Partecipa — $amount FCFA';
  }

  @override
  String get ceremonyMinimum => 'Il minimo è 100 FCFA.';

  @override
  String get ceremonyPaymentPending =>
      'Il tuo contributo apparirà appena il pagamento sarà confermato.';

  @override
  String get vipSubtitle => 'I tuoi abbonati, il tuo spazio';

  @override
  String get vipDiscover => 'Scopri';

  @override
  String get vipMySubs => 'I miei abbonamenti';

  @override
  String get vipMyRoom => 'La mia stanza';

  @override
  String get vipNoRoomOpen => 'Nessuna stanza aperta';

  @override
  String get vipNoRoomOpenBody =>
      'Le stanze aperte dai creatori appariranno qui.';

  @override
  String get vipNoSub => 'Nessun abbonamento';

  @override
  String get vipNoSubBody =>
      'Abbonati a una stanza per trovare qui tutto ciò che pubblica il creatore.';

  @override
  String get vipUnavailable => 'Stanze non disponibili';

  @override
  String get vipCreator => 'Creatore';

  @override
  String vipUntil(String date) {
    return 'Fino al $date';
  }

  @override
  String get vipPaymentPending =>
      'La stanza si aprirà appena il pagamento sarà confermato.';

  @override
  String get vipRoom => 'Stanza';

  @override
  String get vipNotFound => 'Stanza non trovata';

  @override
  String get vipMaybeClosed => 'Potrebbe essere stata chiusa.';

  @override
  String get vipStepAllTitle => 'Tutto ciò che è pubblicato qui';

  @override
  String get vipStepAllBody =>
      'Vedi subito ciò che è già pubblicato, e tutto ciò che seguirà.';

  @override
  String get vipStepDaysTitle => 'Trenta giorni';

  @override
  String get vipStepDaysBody =>
      'L\'accesso finisce da solo alla scadenza. Nulla continua senza la tua decisione.';

  @override
  String get vipStepNoRenewTitle => 'Nessun rinnovo automatico';

  @override
  String get vipStepNoRenewBody =>
      'Pokou non conserva il tuo metodo di pagamento. Per continuare, paghi di nuovo, una volta.';

  @override
  String vipSubscribeFor(int amount) {
    return 'Abbonati — $amount FCFA';
  }

  @override
  String get vipLockedTitle => 'Contenuto riservato agli abbonati';

  @override
  String get vipLockedBody =>
      'Il resto della stanza si apre appena il pagamento sarà confermato.';

  @override
  String get vipNothingYet => 'Ancora nulla';

  @override
  String get vipNothingYetBody => 'Questa stanza non ha ancora post.';

  @override
  String get vipPosts => 'Pubblicazioni';

  @override
  String get vipRoomUnavailable => 'Stanza non disponibile';

  @override
  String get vipOpenYourRoom => 'Apri la tua stanza';

  @override
  String get vipOpenYourRoomBody =>
      'I tuoi abbonati pagano una volta per trenta giorni e vedono tutto ciò che pubblichi. Decidi tu il prezzo.';

  @override
  String get vipOpenAction => 'Apri la mia stanza';

  @override
  String get vipPublish => 'Pubblica';

  @override
  String get vipSeeMyRoom => 'Vedi la mia stanza';

  @override
  String get vipOpen => 'Aperta';

  @override
  String get vipClosed => 'Chiusa';

  @override
  String get vipEarnings => 'I tuoi guadagni';

  @override
  String vipCollected(int amount) {
    return '$amount FCFA raccolti';
  }

  @override
  String get vipDueNote =>
      'L\'importo che ti spetta. Il versamento è effettuato dal team Pokou, su richiesta.';

  @override
  String get vipEditRoom => 'Modifica la mia stanza';

  @override
  String get vipPriceNote =>
      'Un nuovo prezzo vale solo per gli abbonamenti successivi: ognuno ha pagato il suo in anticipo.';

  @override
  String get vipRoomName => 'Nome della stanza';

  @override
  String get vipRoomNameHint => 'Es. Il dietro le quinte';

  @override
  String get vipPitchLabel => 'Cosa vi troveranno i tuoi abbonati';

  @override
  String get vipPitchNote =>
      'Visibile prima di pagare — è ciò che invoglia ad abbonarsi.';

  @override
  String get vipPitchHint => 'Foto, annunci, messaggi vocali…';

  @override
  String get vipMonthlyPrice => 'Prezzo mensile in FCFA';

  @override
  String get vipAcceptNew => 'Accetta nuovi abbonati';

  @override
  String get vipAcceptNewNote =>
      'Gli abbonati attuali mantengono l\'accesso fino alla scadenza.';

  @override
  String get vipFieldsNeeded => 'Nome, descrizione e prezzo sono necessari.';

  @override
  String get vipPublishTitle => 'Pubblica nella mia stanza';

  @override
  String get vipPublishNote => 'Visibile solo ai tuoi abbonati attuali.';

  @override
  String get vipYourMessage => 'Il tuo messaggio';

  @override
  String get vipShareHint => 'Cosa vuoi condividere';

  @override
  String vipEarningsSummary(int count, int amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abbonamenti',
      one: '1 abbonamento',
    );
    return '$_temp0 • $amount FCFA raccolti';
  }

  @override
  String get datesUnavailable => 'Uscite non disponibili';

  @override
  String get datesNone => 'Nessuna uscita prevista';

  @override
  String get datesNoneBody =>
      'Passata la stanza, proponi un posto. Paghi in anticipo, e il denaro esce solo quando confermate entrambi.';

  @override
  String get datesNotNow => 'Non è il momento per questo.';

  @override
  String get datesCancelTitle => 'Annullare l\'uscita?';

  @override
  String get datesCancelFree =>
      'Mancano più di 24 h: sarai rimborsato per intero.';

  @override
  String get datesCancelLate =>
      'Mancano meno di 24 h. Il locale ha già prenotato; il pagamento resta suo.';

  @override
  String get datesKeep => 'Mantieni';

  @override
  String get datesCancelAction => 'Annulla l\'uscita';

  @override
  String get datesAwaitingPayment => 'In attesa di pagamento';

  @override
  String get datesPaidToConfirm => 'Pagato — da confermare';

  @override
  String get datesDone => 'Concluso';

  @override
  String get datesRefunded => 'Rimborsato';

  @override
  String get datesNoShow => 'Assenza segnalata';

  @override
  String get datesCancelled => 'Annullato';

  @override
  String get datesOne => 'Uscita';

  @override
  String datesWithPeer(String venue, String name) {
    return '$venue • con $name';
  }

  @override
  String get datesYourMatch => 'il tuo match';

  @override
  String get datesWentWell => 'È andata bene';

  @override
  String get datesYouConfirmed =>
      'Hai confermato. Aspettiamo la conferma dell\'altro.';

  @override
  String get datesNoShowAction => 'Non si è presentato';

  @override
  String get datesVoucher => 'Il tuo buono, da dare sul posto';

  @override
  String get datesPickBoth => 'Scegli una formula e un orario.';

  @override
  String get datesVoucherPending =>
      'Il tuo buono sarà emesso appena il pagamento sarà confermato.';

  @override
  String get datesBookingFailed => 'La prenotazione non è andata a buon fine.';

  @override
  String get datesWhereTo => 'Dove andate?';

  @override
  String get datesStepPayTitle => 'Paghi in anticipo, nulla viene versato';

  @override
  String get datesStepPayBody =>
      'Il denaro è bloccato. Arriva al locale solo se confermate entrambi.';

  @override
  String get datesStepCancelTitle => 'Cancellazione libera oltre 24 h';

  @override
  String get datesStepCancelBody =>
      'Rimborso totale. Sotto, il locale ha già prenotato e trattiene il pagamento.';

  @override
  String get datesStepNoShowTitle => 'Se l\'altro non viene';

  @override
  String get datesStepNoShowBody =>
      'Metà torna a te. L\'app non trattiene nulla su un appuntamento mancato.';

  @override
  String get datesThePackage => 'La formula';

  @override
  String get datesPacksUnavailable =>
      'Le formule non sono disponibili al momento.';

  @override
  String get datesNoPackNearby =>
      'Nessuna formula proposta vicino a te per ora.';

  @override
  String get datesWhen => 'Quando?';

  @override
  String get datesPickWhen => 'Scegli data e ora';

  @override
  String get datesBook => 'Prenota';

  @override
  String datesBookAmount(int amount) {
    return 'Prenota — $amount FCFA';
  }

  @override
  String get roomNeedMic =>
      'Senza microfono restano solo gli sticker — la stanza è vocale.';

  @override
  String get roomVoiceFailed => 'Il vocale non è partito.';

  @override
  String get roomBothYes => 'Ci siamo. Ora puoi proporre un\'uscita.';

  @override
  String get roomWaitingOther =>
      'Annotato. Aspettiamo la sua risposta prima della fine del conto alla rovescia.';

  @override
  String get roomExtendPending =>
      'Dieci minuti in più appena il pagamento sarà confermato.';

  @override
  String get roomTitle => 'Stanza d\'ingresso';

  @override
  String get roomNotFound => 'Stanza non trovata';

  @override
  String get roomMaybeClosed => 'Potrebbe essersi chiusa.';

  @override
  String get roomVoiceOnly => 'Solo vocali e sticker';

  @override
  String get roomTimeUp => 'Il tempo è scaduto.';

  @override
  String roomTimeLeft(String clock) {
    return 'Restano $clock per decidere insieme';
  }

  @override
  String get roomSaySomething => 'Di\' qualcosa';

  @override
  String get roomNoTextBody =>
      'Niente testo qui: un vocale o uno sticker. È ciò che distingue una persona vera da un messaggio copiato.';

  @override
  String get roomVoice => 'Vocale';

  @override
  String get roomWaitingReply => 'In attesa della sua risposta';

  @override
  String roomExtendFor(int amount) {
    return 'Dieci minuti in più — $amount FCFA';
  }

  @override
  String get roomBothSaidYes => 'Avete detto sì entrambi.';

  @override
  String get roomSaved => 'Il match è salvo. Puoi proporre un\'uscita.';

  @override
  String get roomClosedNoAnswer => 'La stanza si è chiusa senza risposta.';

  @override
  String get roomSuggestDate => 'Proponi un\'uscita';

  @override
  String get safetyCheckin => 'Tutto bene?';

  @override
  String get safetyCheckinBody =>
      'Senza una tua risposta entro cinque minuti, la tua cerchia di sicurezza sarà avvisata con la tua posizione.';

  @override
  String get safetyAllGood => 'Sì, tutto bene';

  @override
  String get safetyCircleAlerted => 'La tua cerchia è stata avvisata.';

  @override
  String get safetyNoCircle =>
      'Allerta registrata. Aggiungi persone care perché siano avvisate la prossima volta.';

  @override
  String get safetyWhoToAlert => 'Chi avvisare?';

  @override
  String get safetyWhoToAlertBody =>
      'Queste persone riceveranno la tua posizione in diretta se lanci un\'allerta.';

  @override
  String get safetyTitle => 'Sicurezza';

  @override
  String get safetySubtitle => 'Chi viene avvisato se qualcosa va storto';

  @override
  String get safetyQuietAlert => 'Allerta discreta';

  @override
  String get safetyQuietAlertBody =>
      'Avvisa la tua cerchia con la tua posizione. Sullo schermo del telefono non appare nulla.';

  @override
  String get safetyTrigger => 'Lancia un\'allerta';

  @override
  String get safetyMyCircle => 'La mia cerchia';

  @override
  String get safetyThreeEnough => 'Tre persone bastano';

  @override
  String get safetyNobodyYet =>
      'Nessuno per ora. Senza cerchia, un\'allerta viene registrata ma non avvisa nessuno.';

  @override
  String get safetyAddSomeone => 'Aggiungi qualcuno';

  @override
  String get wingmanTitle => 'Parere degli amici';

  @override
  String get wingmanAnon => 'Il tuo parere resta anonimo';

  @override
  String get wingmanUnavailable => 'Richieste non disponibili';

  @override
  String get wingmanNothing => 'Niente da valutare';

  @override
  String get wingmanNothingBody =>
      'Quando un amico ti chiederà cosa pensi di un profilo, apparirà qui.';

  @override
  String wingmanAsksYou(String name) {
    return '$name chiede il tuo parere';
  }

  @override
  String get wingmanMeh => 'Mah';

  @override
  String get wingmanWorthIt => 'Ne vale la pena';

  @override
  String get wingmanPrivacy =>
      'Il tuo amico vedrà solo se il gruppo approva, mai chi ha detto cosa.';

  @override
  String get marketLocationOff =>
      'Il servizio di localizzazione è disattivato.';

  @override
  String get marketGpsDenied => 'Autorizzazione GPS negata.';

  @override
  String get marketGpsApplied => 'Posizione GPS applicata.';

  @override
  String get marketGpsFailed => 'Impossibile ottenere la posizione.';

  @override
  String get marketYourArea => 'La tua zona';

  @override
  String get marketCityOrArea => 'Città o quartiere';

  @override
  String get marketLocationCleared => 'Localizzazione disattivata.';

  @override
  String get marketUseGps => 'Usa la mia posizione GPS';

  @override
  String get marketApply => 'Applica';

  @override
  String marketRemoveProduct(String name) {
    return 'Rimuovere «$name»?';
  }

  @override
  String get marketProductUnavailable => 'Prodotto non disponibile.';

  @override
  String get marketPaymentUnavailable =>
      'Pagamento Mobile Money non disponibile.';

  @override
  String get marketCheckoutUnreachable =>
      'Checkout Mobile Money irraggiungibile.';

  @override
  String get marketBoostDone => 'Pagamento effettuato: annuncio sponsorizzato.';

  @override
  String get marketBoostPending => 'Pagamento della promozione in attesa.';

  @override
  String get marketBoostFailed => 'Promozione non possibile al momento.';

  @override
  String get marketTitle => 'Assimé';

  @override
  String get marketBecomeSeller => 'Diventa venditore verificato';

  @override
  String get marketAddProduct => 'Aggiungi un prodotto';

  @override
  String get marketAroundYou => 'Intorno a te';

  @override
  String get marketMyGps => 'La mia posizione GPS';

  @override
  String get marketPickArea => 'Scegli una zona';

  @override
  String get marketNearYou => 'Prodotti vicino a te';

  @override
  String get marketUnavailable => 'Marketplace non disponibile.';

  @override
  String get marketNoProduct => 'Nessun prodotto pubblicato.';

  @override
  String get marketNoMatch => 'Nessun prodotto corrisponde a questa ricerca.';

  @override
  String get marketAllShown => 'Tutti i prodotti sono mostrati';

  @override
  String get marketMyCatalogue => 'Il mio catalogo';

  @override
  String get marketSwipeCatalogue => 'Scorri per vedere tutti i tuoi prodotti';

  @override
  String get marketCatalogueEmpty => 'Il tuo catalogo è vuoto';

  @override
  String get marketCatalogueEmptyBody =>
      'Aggiungi il tuo primo prodotto per iniziare a vendere!';

  @override
  String get marketBoosted => 'Sponsorizzato';

  @override
  String get vitrineSeeProduct => 'Vedi articolo';

  @override
  String get vitrineHint => 'Tocca l\'articolo per aprirlo';

  @override
  String get vitrineTitle => 'Vetrina del Mercato';

  @override
  String get versesMorning => 'Versetto del mattino';

  @override
  String get versesEvening => 'Versetto della sera';

  @override
  String get versesChannel => 'Versetti del giorno';

  @override
  String get versesChannelDesc => 'I versetti delle 6 e delle 18';

  @override
  String get versesSchedule => 'Ogni giorno alle 6 e alle 18';

  @override
  String get versesThisMorning => 'Stamattina';

  @override
  String get versesThisEvening => 'Stasera';

  @override
  String get versesBibleTitle => 'Versetti biblici';

  @override
  String get versesQuranTitle => 'Versetti coranici';

  @override
  String get versesShare => 'Condividi';

  @override
  String get versesOfflineHint =>
      'I versetti arrivano anche senza connessione: sono già sul tuo telefono.';

  @override
  String get marketBoosted48h => 'Sponsorizzato';

  @override
  String get marketBoost => 'Metti in evidenza';

  @override
  String get marketRemove => 'Rimuovi';

  @override
  String get marketGpsSaved => 'Posizione GPS salvata.';

  @override
  String get marketNameAndPrice => 'Servono un nome e un prezzo.';

  @override
  String get marketEditProduct => 'Modifica prodotto';

  @override
  String get marketMainPhoto => 'Foto principale';

  @override
  String get marketOtherPhotos => 'Altre foto';

  @override
  String get marketDescription => 'Descrizione';

  @override
  String get marketCurrency => 'Valuta';

  @override
  String get marketCategory => 'Categoria';

  @override
  String get marketPickCategory => 'Scegli una categoria';

  @override
  String get marketSpecifyCategory => 'Specifica la categoria';

  @override
  String marketGpsCoords(String lat, String lon) {
    return 'Coordinate GPS: $lat, $lon';
  }

  @override
  String get marketUploadingPhoto => 'Invio della foto…';

  @override
  String get marketAddPhoto => 'Aggiungi una foto';

  @override
  String get groupEditName => 'Modifica nome';

  @override
  String get groupAddPhoto => 'Aggiungi una foto';

  @override
  String get groupChangePhoto => 'Cambia foto';

  @override
  String get groupRemovePhoto => 'Rimuovi foto';

  @override
  String get groupNoLink => 'Nessun link attivo';

  @override
  String get groupLinkActive => 'Un link è attivo';

  @override
  String get groupCreator => 'Creatore';

  @override
  String get groupAdmin => 'Amministratore';

  @override
  String get groupAddMembers => 'Aggiungi partecipanti';

  @override
  String get groupLeave => 'Esci dal gruppo';

  @override
  String get groupName => 'Nome del gruppo';

  @override
  String get groupCopyLink => 'Copia il link';

  @override
  String get groupRegenLink => 'Rigenera il link';

  @override
  String get groupDisableLink => 'Disattiva il link';

  @override
  String get groupLinkCopied => 'Link copiato.';

  @override
  String get groupLinkDisabled => 'Link disattivato.';

  @override
  String get groupAllContactsIn =>
      'Tutti i tuoi contatti Pokou sono già in questo gruppo.';

  @override
  String get groupAddToGroup => 'Aggiungi al gruppo';

  @override
  String groupMembersAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partecipanti aggiunti.',
      one: 'Partecipante aggiunto.',
    );
    return '$_temp0';
  }

  @override
  String get groupLeaveTitle => 'Uscire dal gruppo?';

  @override
  String groupLeaveBody(String name) {
    return 'Non riceverai più i messaggi di «$name».';
  }

  @override
  String get groupLeaveAction => 'Esci';

  @override
  String get groupNoMessage => 'Nessun messaggio. Avvia la conversazione.';

  @override
  String get groupNotEncryptedNotice =>
      'Crittografia end-to-end: solo i membri possono leggerli.';

  @override
  String get botLabel => 'Bot';

  @override
  String get botConversationNotice =>
      'Stai scrivendo al bot di un\'azienda. Questi messaggi non sono crittografati end-to-end: l\'azienda legge ciò che invii.';

  @override
  String get groupAdminsOnly => 'Solo amministratori';

  @override
  String get groupCallOngoing => 'Chiamata in corso';

  @override
  String get communityEdit => 'Modifica la comunità';

  @override
  String get commonName => 'Nome';

  @override
  String get communityEditFailed => 'Modifica non riuscita.';

  @override
  String get communityAddGroup => 'Aggiungi un gruppo';

  @override
  String get communityNewGroup => 'Crea un nuovo gruppo';

  @override
  String get communityAttachGroup => 'Collega un gruppo esistente';

  @override
  String communityDetachTitle(String name) {
    return 'Scollegare «$name»?';
  }

  @override
  String get communityDetachBody =>
      'Il gruppo lascia la comunità ma continua a esistere: chat e partecipanti non cambiano.';

  @override
  String get communityDetach => 'Scollega';

  @override
  String get communityDetachFailed => 'Impossibile scollegare questo gruppo.';

  @override
  String get communityLinkNote =>
      'Chi ha questo link entra nella comunità e nel gruppo Annunci — non negli altri, che si uniscono uno a uno.';

  @override
  String get communityActionFailed => 'Operazione non riuscita.';

  @override
  String get communityLeaveTitle => 'Uscire dalla comunità?';

  @override
  String get communityLeaveBody =>
      'Non riceverai più i suoi annunci. I gruppi a cui ti sei unito restano tuoi.';

  @override
  String get communityLeave => 'Esci dalla comunità';

  @override
  String get communityLeaveFailed => 'Impossibile uscire dalla comunità.';

  @override
  String get communityOne => 'Comunità';

  @override
  String get communityUnavailable =>
      'Comunità non disponibile — controlla la connessione.';

  @override
  String get communityGroups => 'GRUPPI';

  @override
  String get communityAnnouncements => 'Annunci · solo amministratori';

  @override
  String get communityOnlyAdminGroups =>
      'Solo i gruppi che amministri possono unirsi a una comunità.';

  @override
  String get channelPostsUnavailable => 'Pubblicazioni non disponibili.';

  @override
  String get channelReactionFailed => 'Reazione non registrata.';

  @override
  String get channelPostFailed => 'Pubblicazione non riuscita.';

  @override
  String get channelEditPost => 'Modifica la pubblicazione';

  @override
  String get channelEditTooOld =>
      'Modifica impossibile — pubblicazione troppo vecchia.';

  @override
  String get channelDeletePost => 'Eliminare la pubblicazione?';

  @override
  String get channelDeleteBody => 'Sparirà per tutti gli abbonati.';

  @override
  String get channelDeleteFailed => 'Eliminazione non riuscita.';

  @override
  String get channelLinkCopied => 'Link del canale copiato.';

  @override
  String get channelLinkUnavailable => 'Link non disponibile.';

  @override
  String get channelEdit => 'Modifica il canale';

  @override
  String get channelPublish => 'Pubblica';

  @override
  String channelFollowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abbonati',
      one: '1 abbonato',
    );
    return '$_temp0';
  }

  @override
  String get channelFollowing => 'Seguito';

  @override
  String get channelEdited => '· modificato';

  @override
  String get channelImageFailed => 'Immagine non inviata.';

  @override
  String get channelNewPost => 'Nuova pubblicazione';

  @override
  String get channelPostHint => 'Il tuo annuncio…';

  @override
  String pollAnswerN(int index) {
    return 'Risposta $index';
  }

  @override
  String get pollAddAnswer => 'Aggiungi una risposta';

  @override
  String get pollMultiple => 'Più risposte possibili';

  @override
  String get pollAddImage => 'Aggiungi un\'immagine';

  @override
  String get pollRemove => 'Rimuovi il sondaggio';

  @override
  String get pollOne => 'Sondaggio';

  @override
  String get pollQuestion => 'La tua domanda';

  @override
  String get commonSending => 'Invio…';

  @override
  String channelPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count post',
      one: '1 post',
    );
    return '$_temp0';
  }

  @override
  String get lockChooseCode => 'Scegli un codice';

  @override
  String get lockCodeRule =>
      'Da 4 a 8 cifre. Il codice non lascia mai questo dispositivo e non può essere recuperato: se lo dimentichi, il blocco si toglie verificando il tuo numero di telefono.';

  @override
  String get lockCode => 'Codice';

  @override
  String get lockConfirmCode => 'Conferma il codice';

  @override
  String get lockTooShort => 'Il codice deve avere almeno 4 cifre.';

  @override
  String get lockMismatch => 'I due codici non corrispondono.';

  @override
  String get lockCurrentCode => 'Codice attuale';

  @override
  String get lockValidate => 'Conferma';

  @override
  String get lockEnabledToast => 'Blocco attivato.';

  @override
  String get lockSaveFailed => 'Impossibile salvare il codice.';

  @override
  String get lockEnterCurrent => 'Inserisci il codice attuale';

  @override
  String get lockWrongCode => 'Codice errato.';

  @override
  String get lockCodeChanged => 'Codice modificato.';

  @override
  String get lockEnterToDisable => 'Inserisci il codice per disattivare';

  @override
  String get lockDisabledToast => 'Blocco disattivato.';

  @override
  String get lockTitle => 'Blocco dell\'app';

  @override
  String get lockByCode => 'Blocca con un codice';

  @override
  String get lockOn => 'Attivo';

  @override
  String get lockOff => 'Disattivo';

  @override
  String get lockChangeCode => 'Cambia il codice';

  @override
  String get lockFootnoteKeystore =>
      'Pokou chiede il codice ogni volta che torna in primo piano. Il codice è conservato nell\'archivio sicuro del sistema (Keystore), non inviato al server: protegge lo schermo, non i dati del dispositivo.';

  @override
  String get lockFootnoteBiometrics =>
      'L\'impronta digitale non è ancora disponibile: richiede una modifica alla configurazione Android (FlutterFragmentActivity e il permesso USE_BIOMETRIC).';

  @override
  String get lockScreenTitle => 'Pokou è bloccato';

  @override
  String get lockEnterToContinue => 'Inserisci il codice per continuare.';

  @override
  String get lockUnlock => 'Sblocca';

  @override
  String get lockForgotQuestion => 'Codice dimenticato?';

  @override
  String get lockSendFailed => 'Invio impossibile: controlla la connessione.';

  @override
  String get lockRemovedToast =>
      'Blocco rimosso. Puoi scegliere un nuovo codice nel Profilo.';

  @override
  String get lockVerifyFailed =>
      'Verifica impossibile: controlla la connessione.';

  @override
  String get lockLogoutQuestion => 'Disconnettersi?';

  @override
  String get lockLogoutBody =>
      'Da usare se non hai più accesso a questo numero. Le conversazioni restano sul server, ma servirà un numero raggiungibile per rientrare.';

  @override
  String get lockLogout => 'Disconnetti';

  @override
  String get lockForgotTitle => 'Codice dimenticato';

  @override
  String get lockNoPhoneOnDevice =>
      'Impossibile trovare il tuo numero su questo dispositivo.';

  @override
  String lockEnterSentCode(String phone) {
    return 'Inserisci il codice inviato a $phone via SMS e WhatsApp.';
  }

  @override
  String lockForgotExplain(String phone) {
    return 'Il codice di blocco è memorizzato solo su questo dispositivo e non può essere recuperato. Per togliere il blocco, verifica il tuo numero $phone.';
  }

  @override
  String get lockLift => 'Togli il blocco';

  @override
  String get lockSendCode => 'Invia un codice';

  @override
  String get lockResendCode => 'Invia di nuovo il codice';

  @override
  String get lockNoAccessToNumber => 'Non ho più accesso a questo numero';

  @override
  String get notifInApp => 'Nell\'app';

  @override
  String get notifMessages => 'Messaggi';

  @override
  String get notifMessagesSub => 'Conversazioni individuali';

  @override
  String get notifMessagesSemantic => 'Notifiche dei messaggi';

  @override
  String get notifGroups => 'Gruppi';

  @override
  String get notifGroupsSub => 'Conversazioni di gruppo';

  @override
  String get notifGroupsSemantic => 'Notifiche dei gruppi';

  @override
  String get notifCallsSub => 'Chiamate audio e video in arrivo';

  @override
  String get notifCallsSemantic => 'Notifiche delle chiamate';

  @override
  String get notifSound => 'Suono e vibrazione';

  @override
  String get notifSoundSemantic => 'Suono delle notifiche';

  @override
  String get notifCallsFootnote =>
      'Disattivare le chiamate qui rimuove solo il banner mostrato quando Pokou è aperto: una chiamata in arrivo continua a squillare a schermo intero, altrimenti perderesti chiamate senza saperlo.';

  @override
  String get notifSystem => 'Sistema';

  @override
  String get notifWebEnable => 'Attiva le notifiche del browser';

  @override
  String get notifWebEnableSub =>
      'Consenti a questo browser di ricevere le notifiche di Pokou.';

  @override
  String get notifWebEnabled => 'Notifiche del browser attivate.';

  @override
  String get notifWebEnableFailed =>
      'Impossibile attivarle. Controlla le impostazioni del sito nel browser.';

  @override
  String get notifAndroidSettings => 'Impostazioni Android';

  @override
  String get notifAndroidSettingsSub =>
      'Autorizzazione, canali, suono per canale';

  @override
  String get notifSystemFootnote =>
      'Quando Pokou è chiuso, è Android a mostrare le notifiche ricevute, senza passare dall\'app: solo le impostazioni di sistema qui sopra possono modificarle.';

  @override
  String get devicesRemoveTitle => 'Rimuovere questo dispositivo?';

  @override
  String get devicesRemoveCurrentBody =>
      'Questo dispositivo non riceverà più notifiche finché non riaprirai Pokou.';

  @override
  String get devicesRemoveOtherBody =>
      'Questo dispositivo non riceverà più notifiche. Resta connesso fino alla prossima disconnessione.';

  @override
  String get devicesRemove => 'Rimuovi';

  @override
  String get devicesRemoveFailed => 'Impossibile rimuovere questo dispositivo.';

  @override
  String get devicesTitle => 'Dispositivi connessi';

  @override
  String get devicesUnavailable =>
      'Elenco non disponibile: controlla la connessione, poi tira per aggiornare.';

  @override
  String get devicesEmpty =>
      'Nessun dispositivo registrato per le notifiche. Si attivano alla prima apertura di Pokou su un dispositivo.';

  @override
  String get devicesThisDevice => ' · questo dispositivo';

  @override
  String devicesLastSeen(String date, String hint) {
    return 'Attivo il $date · …$hint';
  }

  @override
  String get devicesFootnote =>
      'Un dispositivo compare qui non appena si registra per le notifiche push. Rimuoverlo interrompe le sue notifiche; non chiude la sessione, che scade da sola.';

  @override
  String get devicesBrowser => 'Browser';

  @override
  String devicesTodayAt(String time) {
    return 'oggi alle $time';
  }

  @override
  String get storageNoCachedMedia => 'Nessun media in cache.';

  @override
  String storageFilesCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file rimossi dalla cache.',
      one: '1 file rimosso dalla cache.',
    );
    return '$_temp0';
  }

  @override
  String get storageTitle => 'Archiviazione e dati';

  @override
  String get storageCachedMedia => 'Media in cache';

  @override
  String get storageMediaLabel => 'Foto, video e note vocali';

  @override
  String get storageComputing => 'Calcolo in corso…';

  @override
  String get storageNoFile => 'Nessun file';

  @override
  String storageFileCount(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0 · $size';
  }

  @override
  String get storageClearCache => 'Svuota la cache';

  @override
  String get storageClearFootnote =>
      'I file svuotati vengono riscaricati su richiesta quando riapri la conversazione: non si perde nulla, si libera solo spazio.';

  @override
  String get storageMobileData => 'Dati mobili';

  @override
  String get storageDataSaver => 'Risparmio dati';

  @override
  String get storageDataSaverSub => 'Non scaricare i media automaticamente';

  @override
  String get storageDataSaverFootnote =>
      'Se attivo, foto e video ricevuti aspettano che tu li tocchi per scaricarsi, e le foto che invii vengono compresse di più.';

  @override
  String get profileAvatarFailed =>
      'Impossibile aggiornare la foto del profilo.';

  @override
  String get profileChooseMonitor => 'Scegli un monitor';

  @override
  String get profileBabaMessaging => 'Messaggeria Baba';

  @override
  String profileMonitorAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Avvisi di $count monitor',
      one: 'Avvisi di 1 monitor',
    );
    return '$_temp0';
  }

  @override
  String get profileBabaAssistant => 'Assistente Baba';

  @override
  String get profileShieldModeBody =>
      'Mette in attesa le chiamate e attenua le conversazioni non prioritarie mentre sei concentrato. I contatti etichettati Business, Cliente, Fornitore o Capo passano sempre.';

  @override
  String get contactConnectFailed => 'Connessione impossibile.';

  @override
  String get contactCallFailed => 'Chiamata non possibile al momento.';

  @override
  String contactBlockTitle(String name) {
    return 'Bloccare $name?';
  }

  @override
  String get contactBlockBody =>
      'Questa persona non potrà più scriverti né chiamarti. Non ne sarà informata.';

  @override
  String get contactActionFailed => 'Azione non possibile al momento.';

  @override
  String get contactSavedToast => 'Contatto salvato';

  @override
  String get contactCall => 'Chiamata';

  @override
  String get contactSharedTitle => 'Elementi condivisi';

  @override
  String get contactSharedMedia => 'Media';

  @override
  String get contactSharedDocuments => 'Documenti';

  @override
  String get contactSharedLinks => 'Link';

  @override
  String get contactNoMedia => 'Nessuna foto o video condivisi.';

  @override
  String get contactNoDocuments => 'Nessun documento condiviso.';

  @override
  String get contactNoLinks => 'Nessun link condiviso.';

  @override
  String contactCommonGroups(int count) {
    return 'Gruppi in comune ($count)';
  }

  @override
  String contactCatalog(int count) {
    return 'Catalogo ($count)';
  }

  @override
  String contactUnblockName(String name) {
    return 'Sblocca $name';
  }

  @override
  String contactBlockName(String name) {
    return 'Blocca $name';
  }

  @override
  String get contactUnblockHint =>
      'Questa persona può scriverti e chiamarti di nuovo.';

  @override
  String get contactBlockHint =>
      'Non potrà più scriverti né chiamarti, e non ne sarà informata.';

  @override
  String get adNeedTitleBody =>
      'Dai un titolo e un messaggio alla tua pubblicità.';

  @override
  String get adSendFailed => 'Impossibile inviare la richiesta.';

  @override
  String get adCreateTitle => 'Crea una pubblicità';

  @override
  String get adWhoSeesTitle => 'Chi la vedrà';

  @override
  String get adWhoSeesBody =>
      'Tutti gli utenti di Pokou Messenger nella scheda Mercato, o tra due stati: scegli tu.';

  @override
  String get adReviewTitle => 'Una revisione prima della diffusione';

  @override
  String get adReviewBody =>
      'Il nostro team legge ogni campagna prima che parta. Calcola qualche ora.';

  @override
  String get adCountdownTitle =>
      'Il conto alla rovescia parte dall\'approvazione';

  @override
  String get adCountdownBody =>
      'I giorni di diffusione iniziano quando la campagna è accettata, non al pagamento.';

  @override
  String get adRefundTitle => 'Rifiutata? Ti rimborsiamo';

  @override
  String get adRefundBody =>
      'Se la campagna non può essere diffusa, contattaci: l\'importo ti viene restituito.';

  @override
  String get adTitleHint => 'Es.: Cemento CIMTOGO in promozione';

  @override
  String get adBodyHint => 'Cosa proponi e come contattarti.';

  @override
  String get adMediaLabel => 'Foto o video (facoltativo)';

  @override
  String get adMediaHint =>
      'Un video di massimo 30 secondi. Senza immagine, viene diffuso solo il testo.';

  @override
  String get adVideo30s => 'Video 30 s';

  @override
  String get adPlacement => 'Posizionamento';

  @override
  String get adPlacementMarket => 'Scheda Mercato';

  @override
  String get adPlacementStatus => 'Tra gli stati';

  @override
  String get adDuration => 'Durata';

  @override
  String get adOneWeek => '1 settimana';

  @override
  String get adTwoWeeks => '2 settimane';

  @override
  String get adOneMonth => '1 mese';

  @override
  String get adPayCaption => 'Pagamento Mobile Money';

  @override
  String get adPayAction => 'Paga e invia';

  @override
  String productInterestedMessage(String name, String price, String currency) {
    return 'Buongiorno, sono interessato al tuo $name a $price $currency. È disponibile?';
  }

  @override
  String get productWriteFailed =>
      'Impossibile scrivere al venditore al momento.';

  @override
  String get productCallFirstWrite => 'Chiamata impossibile: scrivigli prima.';

  @override
  String get productRateSeller => 'Valuta questo venditore';

  @override
  String get productEditReview => 'Modifica la mia recensione';

  @override
  String get productReviewScope =>
      'La recensione riguarda il VENDITORE, non un prodotto: conta la fiducia nella persona, e resta anche se l\'articolo lascia il catalogo.';

  @override
  String get productReviewHint => 'Il tuo commento (facoltativo)';

  @override
  String get productDeleteReview => 'Elimina la mia recensione';

  @override
  String get productReviewFailed => 'Recensione non salvata.';

  @override
  String get productTitle => 'Prodotto';

  @override
  String get productOpening => 'Apertura…';

  @override
  String get productDiscuss => 'Chatta';

  @override
  String get productCallAction => 'Chiama';

  @override
  String get productReviews => 'Recensioni';

  @override
  String get productNoReviewYet => 'Ancora nessuna recensione';

  @override
  String productRatingSummary(String rating, int reviews) {
    String _temp0 = intl.Intl.pluralLogic(
      reviews,
      locale: localeName,
      other: '$reviews recensioni',
      one: '1 recensione',
    );
    return '$rating ★ · $_temp0';
  }

  @override
  String productCountSuffix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti',
      one: '1 prodotto',
    );
    return ' · $_temp0';
  }

  @override
  String get productCertified => 'Account verificato dal team Pokou.';

  @override
  String get productReviewMine => 'Tu';

  @override
  String get verifNeedDocument =>
      'Aggiungi una foto del tuo documento d\'identità.';

  @override
  String get verifTitle => 'Diventa venditore verificato';

  @override
  String get verifBadgeTitle => 'Un badge blu sui tuoi annunci';

  @override
  String get verifBadgeBody =>
      'Gli acquirenti vedono che la tua identità è stata verificata dal nostro team.';

  @override
  String get verifWhyTitle => 'Perché cambia tutto';

  @override
  String get verifWhyBody =>
      'Un acquirente invia denaro Mobile Money più volentieri a qualcuno con identità confermata che a uno sconosciuto.';

  @override
  String get verifNeedTitle => 'Cosa devi fornire';

  @override
  String get verifNeedBody =>
      'Una foto nitida della carta d\'identità, del passaporto o della patente. Il nome deve essere leggibile.';

  @override
  String get verifUseTitle => 'Cosa ne facciamo';

  @override
  String get verifUseBody =>
      'È letta dal nostro team solo per la verifica, non compare mai sul tuo profilo e non viene mostrata a nessun acquirente.';

  @override
  String get verifOneYearTitle => 'Valido un anno';

  @override
  String get verifOneYearBody =>
      'Il badge dura dodici mesi. Calcola qualche giorno per l\'esame della richiesta.';

  @override
  String get verifDocumentLabel => 'Il tuo documento d\'identità';

  @override
  String get verifPayCaption => 'Pagamento Mobile Money · 1 anno';

  @override
  String get verifChoosePhoto => 'Scegli una foto';

  @override
  String get verifChange => 'Cambia';

  @override
  String get marketRemoveBody =>
      'L\'annuncio sparisce dal mercato. Le conversazioni a riguardo restano leggibili e gli acquirenti che l\'hanno già ricevuto mantengono la cronologia.';

  @override
  String get marketRemoveFailed => 'Impossibile rimuovere l\'annuncio.';

  @override
  String get marketImageFailed => 'Immagine non inviata: riprova.';

  @override
  String get marketMainPhotoHint =>
      'È quella che illustra il prodotto nell\'elenco.';

  @override
  String get marketName => 'Nome';

  @override
  String get marketPrice => 'Prezzo';

  @override
  String get marketNoReviewYet => 'ancora nessuna recensione';

  @override
  String get marketSearchHint => 'Cerca un prodotto…';

  @override
  String get callLogEmpty => 'Ancora nessuna chiamata.';

  @override
  String get callLogUnknownUser => 'Utente';

  @override
  String get callStatusMissed => 'Persa';

  @override
  String get callStatusNoAnswer => 'Senza risposta';

  @override
  String get callStatusDeclined => 'Rifiutata';

  @override
  String get callStatusReceived => 'Ricevuta';

  @override
  String get callStatusEnded => 'Terminata';

  @override
  String get callStatusOngoing => 'In corso';

  @override
  String get callStatusOutgoing => 'Chiamata';

  @override
  String get callVideoTitle => 'Videochiamata';

  @override
  String get callAudioTitle => 'Chiamata audio';

  @override
  String callRedialQuestion(String name) {
    return 'Richiamare $name?';
  }

  @override
  String get callJoinFailed => 'Impossibile connettersi alla chiamata.';

  @override
  String get callNobodyToAdd => 'Nessun altro da aggiungere.';

  @override
  String get callAddToCall => 'Aggiungi alla chiamata';

  @override
  String get callAdd => 'Aggiungi';

  @override
  String get callAddFailed => 'Impossibile aggiungere questo partecipante.';

  @override
  String get callReactionFailed => 'Impossibile inviare questa reazione.';

  @override
  String get callLeaveConfirmTitle => 'Uscire dalla chiamata?';

  @override
  String get callLeaveConfirmBody =>
      'Gli altri partecipanti potrebbero stare ancora parlando. Puoi chiudere questa schermata senza riagganciare e tornare dall\'avviso della chiamata.';

  @override
  String get callYou => 'Tu';

  @override
  String get callContact => 'Contatto';

  @override
  String get callConnecting => 'Connessione alla chiamata…';

  @override
  String get callPreparing => 'La chiamata è in preparazione';

  @override
  String get callWaiting => 'In attesa…';

  @override
  String get callJoinImpossible => 'Impossibile unirsi alla chiamata.';

  @override
  String get callEncryptedJoinFailed =>
      'Questa chiamata cifrata non può essere aperta su questo telefono. Chi chiama è stato avvisato.';

  @override
  String get callIncoming => 'Chiamata in arrivo';

  @override
  String callIncomingFrom(String name) {
    return '$name ti sta chiamando';
  }

  @override
  String get callIncomingGroup => 'Chiamata di gruppo in arrivo';

  @override
  String get streakSubtitle =>
      'Un giorno saltato, pochi minuti per recuperarlo';

  @override
  String get streakUnavailable => 'Serie non disponibili';

  @override
  String get streakCheckConnection => 'Controlla la connessione e riprova.';

  @override
  String get streakEmptyTitle => 'Ancora nessuna serie';

  @override
  String get streakEmptyBody =>
      'Scambia un messaggio ogni giorno con la stessa persona: la serie parte dal primo scambio.';

  @override
  String get streakToRescue => 'Da salvare ora';

  @override
  String get streakToRescueSub =>
      'Scaduto il termine, la serie riparte da zero';

  @override
  String get streakMine => 'Le mie serie';

  @override
  String get streakRunning => 'In corso';

  @override
  String streakRecord(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return 'Record: $_temp0';
  }

  @override
  String get streakLongest => 'La tua serie più lunga';

  @override
  String get streakRestorePending =>
      'La tua serie riprenderà non appena il pagamento sarà confermato.';

  @override
  String get streakDeadlinePassed => 'Il termine potrebbe essere scaduto.';

  @override
  String streakBroken(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Serie di $days giorni interrotta',
      one: 'Serie di 1 giorno interrotta',
    );
    return '$_temp0';
  }

  @override
  String get streakExpired => 'Il termine è scaduto. La serie riparte da zero.';

  @override
  String streakCountdown(String time) {
    return 'Restano $time per salvarla';
  }

  @override
  String streakRescueAction(int amount) {
    return 'Salva la serie — $amount FCFA';
  }

  @override
  String get leagueSubtitle => 'La tua lega sale con ciò che ricevi';

  @override
  String get leagueUnavailable => 'Classifica non disponibile';

  @override
  String get leagueRanking => 'Classifica';

  @override
  String get leagueProtectPending =>
      'La tua protezione sarà attiva non appena il pagamento sarà confermato.';

  @override
  String get leaguePaymentFailed => 'Impossibile avviare il pagamento.';

  @override
  String get leagueAtTop => 'Sei in cima alla classifica.';

  @override
  String leaguePointsNeeded(int points, String label) {
    return 'Ancora $points punti per $label.';
  }

  @override
  String get leagueProtected =>
      'I tuoi punti sono protetti. Questa settimana non cala nulla.';

  @override
  String get leagueDecayNow => 'I tuoi punti calano al prossimo passaggio.';

  @override
  String leagueDecayIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'I tuoi punti calano tra $days giorni senza attività.',
      one: 'I tuoi punti calano tra 1 giorno senza attività.',
    );
    return '$_temp0';
  }

  @override
  String get leagueProtectAction => 'Proteggi i miei punti — 500 FCFA';

  @override
  String get leagueNobodyRanked =>
      'Nessuno è ancora in classifica. Sii il primo.';

  @override
  String leagueMyRank(int rank, int points) {
    return 'Sei $rankº con $points punti.';
  }

  @override
  String get reactWith => 'Reagisci con…';

  @override
  String get reactPickEmoji => 'Scegli un\'emoji sulla tastiera';

  @override
  String get reactAction => 'Reagisci';

  @override
  String get mediaPoll => 'Sondaggio';

  @override
  String get mediaContact => 'Contatto';

  @override
  String get mediaSharedContact => 'Contatto condiviso';

  @override
  String get convEdited => '· modificato';

  @override
  String get convFallbackName => 'Conversazione';

  @override
  String get convSomeone => 'Qualcuno';

  @override
  String get contactsTagFailed => 'Impossibile aggiornare l\'etichetta.';

  @override
  String get contactsTag => 'Etichetta';

  @override
  String get contactsTitle => 'Contatti';

  @override
  String get contactsTyping => 'sta scrivendo…';

  @override
  String contactsTypingNamed(String name) {
    return '$name sta scrivendo…';
  }

  @override
  String contactsPreviewMine(String preview) {
    return 'Tu: $preview';
  }

  @override
  String contactsPreviewSender(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String contactsNotInContacts(String preview) {
    return '$preview · non è nei tuoi contatti';
  }

  @override
  String get contactsAssistantSub => 'Il tuo assistente IA';

  @override
  String get addContactTitle => 'Aggiungi un contatto';

  @override
  String get addContactName => 'Nome';

  @override
  String get addContactAction => 'Aggiungi';

  @override
  String get addContactFirstName => 'Nome';

  @override
  String get addContactLastName => 'Cognome';

  @override
  String get addContactPhone => 'Numero di telefono';

  @override
  String get addContactPhoneLocked =>
      'Il numero di questa chat. Non può essere modificato.';

  @override
  String get addContactSaveToPhone => 'Salva anche su questo telefono';

  @override
  String get addContactSaveToPhoneHint =>
      'Il contatto comparirà nell\'app Contatti del tuo telefono.';

  @override
  String get addContactNameRequired => 'Inserisci almeno un nome o un cognome.';

  @override
  String get addContactInvalidPhone => 'Questo numero non sembra valido.';

  @override
  String get addContactPhoneDenied =>
      'Contatto salvato su Pokou, ma non sul tuo telefono: Pokou non ha accesso ai tuoi contatti. Puoi consentirlo nelle Impostazioni.';

  @override
  String get addContactPhoneFailed =>
      'Contatto salvato su Pokou, ma il tuo telefono non è riuscito ad aggiungerlo ai suoi contatti.';

  @override
  String get addContactOpenSettings => 'Impostazioni';

  @override
  String get addContactPhoneHidden =>
      'Questa persona ha nascosto il suo numero: non puoi salvarla nei tuoi contatti. Puoi comunque risponderle.';

  @override
  String get joinLinkTitle => 'Unisciti tramite link';

  @override
  String get joinLinkBody =>
      'Incolla il link che ti è stato inviato. Gruppo o comunità, lo riconosciamo.';

  @override
  String get joinLinkContinue => 'Continua';

  @override
  String get joinLinkUnreadable => 'Link d\'invito illeggibile.';

  @override
  String joinAlreadyMember(String name) {
    return 'Sei già in «$name».';
  }

  @override
  String joinGroupQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partecipanti',
      one: '1 partecipante',
    );
    return '$_temp0. Unirsi a questo gruppo?';
  }

  @override
  String get joinAction => 'Unisciti';

  @override
  String get joinGroupFailed => 'Impossibile unirsi a questo gruppo.';

  @override
  String joinCommunityCounts(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members membri',
      one: '1 membro',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups gruppi',
      one: '1 gruppo',
    );
    return '$_temp0 · $_temp1.';
  }

  @override
  String get joinCommunityBody =>
      'Riceverai i suoi annunci. Agli altri gruppi devi unirti uno per uno.';

  @override
  String get joinCommunityFailed => 'Impossibile unirsi a questa comunità.';

  @override
  String get newChatOwnNumber => 'È il tuo stesso numero.';

  @override
  String get phoneLookupFailed => 'Numero non valido o verifica impossibile.';

  @override
  String get phoneNotOnPokou => 'Questo numero non usa ancora Pokou.';

  @override
  String get phoneInviteWhatsApp => 'Invita su WhatsApp';

  @override
  String get phoneInviteText =>
      'Ciao! Ti invito a provare Pokou, una messaggeria privata: scarica l\'app e aggiungimi.';

  @override
  String get contactCardTitle => 'Biglietto da visita';

  @override
  String get viewOnceSeen => 'Visualizzata';

  @override
  String get viewOnceTapToSee => 'Visualizzazione unica: tocca per vedere';

  @override
  String get audioPlayFailed => 'Riproduzione impossibile';

  @override
  String mediaPhotoSize(Object size) {
    return 'Foto · $size';
  }

  @override
  String get mediaTapToDownload => 'Tocca per scaricare';

  @override
  String get mediaVideoUnavailable => 'Video non disponibile';

  @override
  String get mediaOpenDocFailed => 'Impossibile aprire questo documento.';

  @override
  String get mediaOpenRetry => 'Apertura fallita: tocca per riprovare';

  @override
  String get dayToday => 'Oggi';

  @override
  String get dayYesterday => 'Ieri';

  @override
  String get weekdayMonday => 'lunedì';

  @override
  String get weekdayTuesday => 'martedì';

  @override
  String get weekdayWednesday => 'mercoledì';

  @override
  String get weekdayThursday => 'giovedì';

  @override
  String get weekdayFriday => 'venerdì';

  @override
  String get weekdaySaturday => 'sabato';

  @override
  String get weekdaySunday => 'domenica';

  @override
  String liveHoursLeft(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'mancano $hours h',
      one: 'manca 1 h',
    );
    return '$_temp0';
  }

  @override
  String liveMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'mancano $minutes min',
      one: 'manca 1 min',
    );
    return '$_temp0';
  }

  @override
  String get liveAlmostOver => 'quasi finito';

  @override
  String liveLocation(String remaining) {
    return 'In diretta · $remaining';
  }

  @override
  String get openInMaps => 'Apri in Maps';

  @override
  String get composerEditPhoto => 'Modifica la foto';

  @override
  String get composerEditorFailed => 'L\'editor non si è aperto.';

  @override
  String get composerCropRotate => 'Ritaglia o ruota';

  @override
  String get composerCaptionHint => 'Aggiungi una didascalia…';

  @override
  String composerTo(String name) {
    return 'a $name';
  }

  @override
  String get composerSend => 'Invia';

  @override
  String get convOfflineNotCached =>
      'Offline: questa conversazione non è ancora in memoria.';

  @override
  String get convLoadFailed => 'Impossibile caricare la conversazione.';

  @override
  String get convEmptyEdit => 'Un messaggio vuoto non può sostituire un testo.';

  @override
  String get convEditFailed =>
      'Modifica impossibile: controlla la connessione.';

  @override
  String get convOrderUpdateFailed => 'Impossibile aggiornare l\'ordine.';

  @override
  String get convDeleteFailed => 'Impossibile eliminare il messaggio.';

  @override
  String get convForwardFailedMsg => 'Impossibile inoltrare il messaggio.';

  @override
  String get convOfflineAttachment =>
      'Offline: gli allegati richiedono una connessione.';

  @override
  String get convAttachmentFailed => 'Allegato non inviato: riprova.';

  @override
  String get groupOfflineNotCached =>
      'Offline: questo gruppo non è ancora in memoria.';

  @override
  String get groupLoadFailed => 'Impossibile caricare il gruppo.';

  @override
  String get groupRenameFailed => 'Impossibile rinominare il gruppo.';

  @override
  String get groupPhotoFailed => 'Foto del gruppo non salvata.';

  @override
  String get groupClearPhotoFailed => 'Impossibile rimuovere la foto.';

  @override
  String get groupRoleFailed => 'Impossibile cambiare questo ruolo.';

  @override
  String get groupInviteCreateFailed => 'Impossibile creare il link d\'invito.';

  @override
  String get groupInviteRevokeFailed => 'Impossibile disattivare il link.';

  @override
  String get groupLeaveFailed => 'Impossibile lasciare il gruppo.';

  @override
  String get groupRemoveMemberFailed => 'Impossibile rimuovere questo membro.';

  @override
  String get apiNetworkSilent => 'La rete non risponde';

  @override
  String apiError(int code) {
    return 'Errore ($code)';
  }

  @override
  String get orderProductDiscussed => 'Articolo in discussione';

  @override
  String get orderValidate => 'Conferma l\'ordine';

  @override
  String get orderMarkShipped => 'Segna come spedito';

  @override
  String get orderMarkDelivered => 'Segna come consegnato';

  @override
  String get orderBuyerWaiting => 'Questo acquirente attende la tua risposta.';

  @override
  String get orderNextStep => 'Prossimo passo dell\'ordine.';

  @override
  String get msgNotSentRetry => 'Non inviato: tocca per riprovare';

  @override
  String get msgPendingSend => 'In attesa di invio';

  @override
  String convSearchHint(String name) {
    return 'Cerca in $name…';
  }

  @override
  String get convSearchPrompt =>
      'Digita una parola per ritrovare un messaggio di questa conversazione.';

  @override
  String get convSearchEmpty => 'Nessun messaggio trovato.';

  @override
  String get commonUnknownName => 'Sconosciuto';

  @override
  String get groupInviteLink => 'Link d\'invito';

  @override
  String get groupDemoteAdmin => 'Rimuovi l\'amministrazione';

  @override
  String get groupPromoteAdmin => 'Nomina amministratore';

  @override
  String get groupInviteLinkBody =>
      'Chiunque apra questo link entra direttamente nel gruppo, senza altri passaggi. Rigeneralo per invalidare quello già condiviso.';

  @override
  String get groupNewLinkCreated =>
      'Nuovo link creato: il precedente non funziona più.';

  @override
  String get groupAddFailed => 'Impossibile aggiungere.';

  @override
  String get groupCreateFailed => 'Impossibile creare il gruppo.';

  @override
  String get groupNewTitle => 'Nuovo gruppo';

  @override
  String get groupCreateAction => 'Crea';

  @override
  String get groupNameHint => 'Nome del gruppo';

  @override
  String get groupPickParticipants => 'Scegli i partecipanti';

  @override
  String groupSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partecipanti selezionati',
      one: '1 partecipante selezionato',
    );
    return '$_temp0';
  }

  @override
  String get pushIncomingVideoCall => 'Videochiamata in arrivo';

  @override
  String get pushIncomingAudioCall => 'Chiamata audio in arrivo';

  @override
  String get pushAnswer => 'Rispondi';

  @override
  String get pushDecline => 'Rifiuta';

  @override
  String get pushMessagesChannel => 'Messaggi';

  @override
  String get pushMessagesChannelDesc => 'Notifiche per i nuovi messaggi Pokou';

  @override
  String get pushCallsChannel => 'Chiamate';

  @override
  String get pushCallsChannelDesc =>
      'Notifiche per le chiamate Pokou in arrivo';

  @override
  String get pushGroupFallback => 'Gruppo';

  @override
  String get notifNewMessage => 'Nuovo messaggio';

  @override
  String get notifPhoto => '📷 Foto';

  @override
  String get notifVideo => '🎥 Video';

  @override
  String get notifVoice => '🎤 Messaggio vocale';

  @override
  String get notifDocument => '📄 Documento';

  @override
  String get notifSticker => 'Sticker';

  @override
  String get notifLocation => '📍 Posizione';

  @override
  String get notifContact => '👤 Contatto';

  @override
  String get notifPoll => '📊 Sondaggio';

  @override
  String get notifMe => 'Io';

  @override
  String get notifReply => 'Rispondi';

  @override
  String get notifReplyHint => 'Il tuo messaggio';

  @override
  String get notifMarkRead => 'Segna come letto';

  @override
  String get notifReplyQueued => 'invio all\'apertura di Pokou';

  @override
  String get notifReplyFailed =>
      'Risposta non inviata: apri Pokou per riprovare';

  @override
  String notifSummary(int count, int conversations) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi',
      one: '1 messaggio',
    );
    String _temp1 = intl.Intl.pluralLogic(
      conversations,
      locale: localeName,
      other: '$conversations conversazioni',
      one: '1 conversazione',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get audienceContacts => 'I miei contatti';

  @override
  String get audienceNobody => 'Nessuno';

  @override
  String get audienceExcept => 'I miei contatti tranne…';

  @override
  String get audienceOnly => 'Solo…';

  @override
  String get audienceContactsDesc => 'Tutte le persone della tua rubrica Pokou';

  @override
  String get audienceNobodyDesc => 'I tuoi stati saranno visibili solo a te';

  @override
  String get audienceExceptDesc => 'I tuoi contatti, tranne quelli che scegli';

  @override
  String get audienceOnlyDesc => 'Solo le persone che scegli';

  @override
  String get statusViewerFallback => 'Utente';

  @override
  String get statusPrivacySaved => 'Visibilità salvata.';

  @override
  String get statusPrivacySaveFailed =>
      'Salvataggio impossibile: controlla la connessione.';

  @override
  String get statusPrivacyTitle => 'Visibilità degli stati';

  @override
  String get statusExcludePeople => 'Persone da escludere';

  @override
  String get statusAllowedPeople => 'Persone autorizzate';

  @override
  String get statusNoContactToOffer =>
      'Nessun contatto Pokou da proporre al momento.';

  @override
  String get statusExceptFootnote =>
      'Queste persone non vedranno i tuoi stati, anche se sono nei tuoi contatti.';

  @override
  String get statusOnlyFootnote =>
      'Solo queste persone vedranno i tuoi stati. Non serve che ti abbiano tra i contatti.';

  @override
  String get status24hFootnote =>
      'Uno stato sparisce comunque dopo 24 ore, per tutti.';

  @override
  String get statusGallery => 'Galleria';

  @override
  String get statusCamera => 'Fotocamera';

  @override
  String get statusNewTitle => 'Nuovo stato';

  @override
  String get statusText => 'Testo';

  @override
  String get statusTypeHint => 'Scrivi il tuo stato…';

  @override
  String get statusPublish => 'Pubblica';

  @override
  String get statusFeedTitle => 'Stati';

  @override
  String get statusFeedUnavailable => 'Stati non disponibili: riprova';

  @override
  String get statusSection => 'Stati';

  @override
  String get statusMine => 'Io';

  @override
  String get channelsSection => 'Canali';

  @override
  String get bcastNeedName => 'Dai un nome a questa lista.';

  @override
  String get bcastNeedRecipient => 'Scegli almeno un destinatario.';

  @override
  String get bcastSaveFailed => 'Salvataggio impossibile.';

  @override
  String get bcastNewTitle => 'Nuova diffusione';

  @override
  String get bcastEditTitle => 'Modifica la lista';

  @override
  String get bcastNameHint => 'Nome della lista (visibile solo a te)';

  @override
  String get bcastNoRecipient => 'Nessun destinatario';

  @override
  String bcastRecipientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinatari',
      one: '1 destinatario',
    );
    return '$_temp0';
  }

  @override
  String get bcastContactsUnavailable => 'Contatti non disponibili.';

  @override
  String get bcastNobodyOnPokou =>
      'Nessuno dei tuoi contatti è ancora su Pokou Messenger.';

  @override
  String get bcastNewList => 'Nuova lista';

  @override
  String get bcastListsTitle => 'Liste di diffusione';

  @override
  String get bcastListsUnavailable => 'Liste non disponibili.';

  @override
  String bcastDeleteTitle(String name) {
    return 'Eliminare «$name»?';
  }

  @override
  String get bcastDeleteBody =>
      'I messaggi già inviati restano ai destinatari. Sparisce solo la lista.';

  @override
  String get bcastEmptyTitle => 'Annuncia una volta, a molti';

  @override
  String get bcastEmptyBody =>
      'Ogni destinatario riceve il messaggio nella sua conversazione privata. Non vede gli altri e risponde solo a te, al contrario di un gruppo, dove tutti si vedono.';

  @override
  String bcastSentTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inviato a $count destinatari.',
      one: 'Inviato a 1 destinatario.',
    );
    return '$_temp0';
  }

  @override
  String bcastSentPartly(int sent, int total, int skipped) {
    return 'Inviato a $sent su $total: $skipped non ricevono più i tuoi messaggi.';
  }

  @override
  String get bcastSendFailed => 'L\'invio è fallito.';

  @override
  String get bcastEditRecipients => 'Modifica i destinatari';

  @override
  String get bcastHistoryUnavailable => 'Cronologia non disponibile.';

  @override
  String get bcastNothingSent => 'Non è stato ancora diffuso nulla.';

  @override
  String get bcastMessageHint => 'Messaggio da diffondere';

  @override
  String get bcastPrivacyNotice =>
      'Ogni destinatario riceve questo messaggio in privato. Non vede gli altri, e la sua risposta ti arriva nella conversazione con lui.';

  @override
  String get channelNameRequired => 'Il nome del canale è obbligatorio.';

  @override
  String get channelSaveFailed => 'Impossibile salvare il canale.';

  @override
  String get channelEditTitle => 'Modifica il canale';

  @override
  String get channelNewTitle => 'Nuovo canale';

  @override
  String get channelAddImage => 'Aggiungi un\'immagine';

  @override
  String get channelChangeImage => 'Cambia l\'immagine';

  @override
  String get channelRemoveImage => 'Rimuovi l\'immagine';

  @override
  String get channelNameLabel => 'Nome del canale';

  @override
  String get channelNameHint => 'Es.: Novità della mia azienda';

  @override
  String get channelDescriptionLabel => 'Descrizione';

  @override
  String get channelDescriptionHint => 'Presenta il tuo canale';

  @override
  String get channelSaveChanges => 'Salva le modifiche';

  @override
  String get channelCreateAction => 'Crea il canale';

  @override
  String get channelLinkCopiedClipboard => 'Link copiato negli appunti.';

  @override
  String get channelLinkUnavailableShort => 'Link non disponibile.';

  @override
  String get channelSearchTooltip => 'Cerca un canale';

  @override
  String get channelCreateTooltip => 'Crea un canale';

  @override
  String get channelEmptyHint =>
      'Crea un canale per condividere le tue novità.';

  @override
  String get channelGenerateLink => 'Genera un link';

  @override
  String get channelEditTooltip => 'Modifica';

  @override
  String get channelSearchHint => 'Cerca un canale…';

  @override
  String get channelSearchPrompt =>
      'Cerca per nome o descrizione. I canali verificati compaiono per primi.';

  @override
  String get channelSearchEmpty => 'Nessun canale trovato.';

  @override
  String get channelNothingPublishedAdmin =>
      'Ancora nulla pubblicato: tocca + per il tuo primo post.';

  @override
  String get channelNothingPublished =>
      'Questo canale non ha ancora pubblicato nulla.';

  @override
  String get channelFollow => 'Segui';

  @override
  String get channelFallbackName => 'Canale';

  @override
  String get communityNewTitle => 'Nuova comunità';

  @override
  String get communityNewBody =>
      'Una comunità riunisce più gruppi attorno alle stesse persone. Con essa nasce un gruppo «Annunci»: ci scrivi solo tu, tutti i suoi membri leggono.';

  @override
  String get communityNameHint => 'Nome della comunità';

  @override
  String get communityDescriptionHint => 'Descrizione (facoltativa)';

  @override
  String get communityCreateAction => 'Crea';

  @override
  String get communityCreateFailed => 'Creazione impossibile.';

  @override
  String get communityNoGroupToAttach =>
      'Non hai altri gruppi da collegare. Solo i gruppi che amministri possono entrare in una comunità.';

  @override
  String get communityAddGroupFailed => 'Impossibile aggiungere questo gruppo.';

  @override
  String get communityLinkFailed => 'Impossibile creare il link.';

  @override
  String get communityCreateLink => 'Crea un link';

  @override
  String get sparkOpenRoomsSub => 'Si chiudono da sole';

  @override
  String get sparkMore => 'Altro';

  @override
  String sparkRoomOpen(String time) {
    return 'Stanza aperta — $time';
  }

  @override
  String get sparkBothYes => 'Avete detto sì entrambi';

  @override
  String get sparkMatchSaved => 'Match salvato';

  @override
  String get sparkRoomClosed => 'Stanza chiusa';

  @override
  String get sparkMatch => 'Match';

  @override
  String get sparkUnavailable => 'Spark non è disponibile';

  @override
  String get sparkTodaysDate => 'L\'appuntamento di oggi';

  @override
  String get sparkTabOutings => 'Uscite';

  @override
  String sparkPersonAge(String name, int age) {
    return '$name, $age';
  }

  @override
  String get aiSuggestSummary => 'Riepilogo';

  @override
  String get aiSuggestSummarySub => 'Una panoramica rapida';

  @override
  String get aiSuggestSummaryPrompt =>
      'Fammi un riepilogo della situazione attuale.';

  @override
  String get aiSuggestTrend => 'Tendenza';

  @override
  String get aiSuggestTrendSub => 'Analizza un\'evoluzione';

  @override
  String get aiSuggestTrendPrompt =>
      'Qual è la tendenza degli ultimi 7 giorni?';

  @override
  String get aiSuggestAlerts => 'Avvisi';

  @override
  String get aiSuggestAlertsSub => 'Ultimi segnali';

  @override
  String get aiSuggestAlertsPrompt => 'Ci sono avvisi recenti da conoscere?';

  @override
  String get aiSuggestAdvice => 'Consiglio';

  @override
  String get aiSuggestAdviceSub => 'Chiedi un\'idea';

  @override
  String get aiSuggestAdvicePrompt =>
      'Dammi un consiglio per organizzare la giornata.';

  @override
  String get aiSuggestWrite => 'Scrivere';

  @override
  String get aiSuggestWriteSub => 'Scrivere un testo';

  @override
  String get aiSuggestWritePrompt => 'Aiutami a scrivere un messaggio.';

  @override
  String get aiSuggestQuestion => 'Domanda';

  @override
  String get aiSuggestQuestionSub => 'Qualsiasi cosa';

  @override
  String get aiSuggestQuestionPrompt => 'Ho una domanda da farti.';

  @override
  String get aiMessageHint => 'Messaggio…';

  @override
  String get aiHowCanIHelp => 'Come posso aiutarti?';

  @override
  String get aiAskAnything => 'Chiedimi qualsiasi cosa.';

  @override
  String get aiAskAboutData => 'Fai una domanda sui tuoi dati collegati.';

  @override
  String get aiThinking => 'Baba sta pensando';

  @override
  String aiHelloIm(String name) {
    return 'Ciao, sono $name';
  }

  @override
  String get aiPartner => 'Il tuo partner digitale';

  @override
  String get aiGreetMorning => 'Buongiorno';

  @override
  String get aiGreetAfternoon => 'Buon pomeriggio';

  @override
  String get aiGreetEvening => 'Buonasera';

  @override
  String get aiNewChat => 'Nuova conversazione';

  @override
  String get aiCopy => 'Copia';

  @override
  String get aiCopied => 'Copiato';

  @override
  String get aiGenerated => 'Generato dall\'IA';

  @override
  String get aiVoiceListening => 'Ti ascolto…';

  @override
  String get aiVoiceTranscribing => 'Trascrizione…';

  @override
  String get aiVoiceFailed => 'Non sono riuscito a sentirti. Riprova.';

  @override
  String get aiVoiceSpeak => 'Parla con l\'assistente';

  @override
  String get aiVoiceRestart => 'Ricomincia';

  @override
  String get aiVoiceSend => 'Invia';

  @override
  String get aiVoiceStop => 'Fine';

  @override
  String get aiSendFailed => 'Messaggio non inviato: riprova.';

  @override
  String get digestTitle => 'Riepilogo del giorno';

  @override
  String get digestUnread => 'Messaggi non letti:';

  @override
  String get digestMissedCalls => 'Chiamate perse:';

  @override
  String get digestVideoSuffix => ' (video)';

  @override
  String digestShieldDeferred(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi trattenuti dalla Modalità Scudo.',
      one: '1 messaggio trattenuto dalla Modalità Scudo.',
    );
    return '$_temp0';
  }

  @override
  String digestMonitorSignals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segnali dai tuoi monitor da consultare.',
      one: '1 segnale dai tuoi monitor da consultare.',
    );
    return '$_temp0';
  }

  @override
  String get digestNothing => 'Niente da segnalare oggi — buona serata!';

  @override
  String get shieldUnknownNumber => 'Numero sconosciuto';

  @override
  String shieldFlushSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi trattenuti durante la riunione.',
      one: '1 messaggio trattenuto durante la riunione.',
    );
    return '$_temp0';
  }

  @override
  String get shieldPendingMessages => 'Messaggi in attesa';

  @override
  String shieldHandleSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count messaggi trattenuti dalla Modalità Scudo: scorri verso il basso per mostrarli',
      one:
          '1 messaggio trattenuto dalla Modalità Scudo: scorri verso il basso per mostrarlo',
    );
    return '$_temp0';
  }

  @override
  String shieldCallFrom(Object name) {
    return 'Chiamata da $name';
  }

  @override
  String get shieldCallHeld => 'In attesa — Modalità Scudo';

  @override
  String get statusViewersUnavailable =>
      'Elenco delle visualizzazioni non disponibile.';

  @override
  String statusRewrapPending(String name) {
    return 'Questo stato è stato pubblicato prima che cambiassi telefono. Apparirà non appena $name aprirà Pokou.';
  }

  @override
  String get statusRewrapUnavailable =>
      'Questo stato non è più disponibile su questo telefono.';

  @override
  String statusSeenBy(int count) {
    return 'Visto da $count';
  }

  @override
  String get statusNobodySeen => 'Nessuno l\'ha ancora visto.';

  @override
  String get statusDeleteTitle => 'Eliminare questo stato?';

  @override
  String get statusDeleteBody =>
      'Scomparirà per tutti quelli che possono vederlo.';

  @override
  String get statusDeleteFailed =>
      'Eliminazione impossibile: controlla la connessione.';

  @override
  String get statusPublishFailed =>
      'Pubblicazione impossibile: controlla la connessione e riprova.';

  @override
  String get modulesSubtitle => 'Aggiungi ciò che ti serve, lascia il resto';

  @override
  String get modulePaymentFailed => 'Impossibile avviare il pagamento.';

  @override
  String deeplinkFollowedChannel(String name) {
    return 'Iscritto al canale «$name»';
  }

  @override
  String get deeplinkOpenFailed =>
      'Questo link d\'invito non è stato aperto al momento.';

  @override
  String get cropTitle => 'Ritaglia';

  @override
  String get cropHint => 'Pizzica per ingrandire, trascina per inquadrare';

  @override
  String get cropConfirm => 'Conferma';

  @override
  String get inviteJoinMe => 'Raggiungimi su Pokou Messenger';

  @override
  String inviteJoinMeNamed(String name) {
    return '$name, raggiungimi su Pokou Messenger';
  }

  @override
  String get otpNoCodeReceived => 'Non hai ricevuto il codice?';

  @override
  String get countryDialCode => 'Prefisso del paese';

  @override
  String get countrySearchHint => 'Paese o prefisso (es. Benin, 229)';

  @override
  String get countryNoneFound => 'Nessun paese trovato.';

  @override
  String get presenceSomeone => 'Qualcuno';

  @override
  String atTime(String time) {
    return 'alle $time';
  }

  @override
  String dateAtTime(String date, String time) {
    return '$date alle $time';
  }

  @override
  String truthAskedTo(String name) {
    return 'A $name';
  }

  @override
  String get devicesNoPushHere => 'Questo dispositivo non riceve notifiche.';

  @override
  String get devicesNoPushHereBody =>
      'Non è riuscito a registrarsi al servizio di notifiche. Tocca per riprovare.';

  @override
  String get devicesRetryDone => 'Questo dispositivo riceve ora le notifiche.';

  @override
  String get devicesRetryFailed =>
      'Registrazione ancora impossibile: riprova più tardi.';

  @override
  String get chatsProfileMissing =>
      'Profilo non disponibile: controlla la connessione e riprova.';

  @override
  String get recSlideToCancel => 'Scorri per annullare';

  @override
  String get recReleaseToCancel => 'Rilascia per annullare';

  @override
  String get recLocked => 'Bloccato';

  @override
  String get recSlideUpToLock => 'Scorri verso l\'alto per bloccare';

  @override
  String get recDelete => 'Elimina la registrazione';

  @override
  String get recHoldToRecord => 'Tieni premuto per registrare';

  @override
  String get composerViewOnce => 'Visualizzazione unica';

  @override
  String get composerViewOnceOn =>
      'Visualizzazione unica attiva: la foto sparirà dopo l\'apertura.';

  @override
  String get composerViewOnceOff => 'Visualizzazione unica disattivata.';

  @override
  String get channelSuggestedTitle => 'Canali da seguire';

  @override
  String get channelSuggestedBody =>
      'Non ne segui ancora nessuno. Eccone alcuni.';

  @override
  String get channelSuggestedNone => 'Nessun canale da proporre al momento.';

  @override
  String channelFollowed(String name) {
    return 'Ora segui «$name»';
  }

  @override
  String get channelFollowFailed =>
      'Impossibile seguire: controlla la connessione.';

  @override
  String get certifyTitle => 'Canale verificato';

  @override
  String get certifyWhyTitle => 'Un badge, e la testa dei suggerimenti';

  @override
  String get certifyWhyBody =>
      'I canali verificati compaiono per primi a chi cerca cosa seguire, e il badge si vede su ogni pubblicazione.';

  @override
  String get certifyReviewTitle => 'Un esame, non un acquisto';

  @override
  String get certifyReviewBody =>
      'Il nostro team legge il tuo canale prima di concedere il badge. Un badge che si compra e basta non varrebbe nulla: è questo a dargli valore.';

  @override
  String get certifyRefundTitle => 'Rifiutata? Ti rimborsiamo';

  @override
  String get certifyRefundBody =>
      'Se il badge non può essere concesso, contattaci: l\'importo ti viene restituito.';

  @override
  String get certifyRenewTitle => 'Un abbonamento, non un acquisito';

  @override
  String get certifyRenewBody =>
      'Il badge dura quanto la formula scelta. Rinnovare prima della scadenza lo prolunga senza perdere nulla.';

  @override
  String get certifyPlanMonthly => 'Mensile — 3 000 FCFA';

  @override
  String get certifyPlanAnnual => 'Annuale — 30 000 FCFA (due mesi in omaggio)';

  @override
  String get certifyAction => 'Paga e invia la richiesta';

  @override
  String get certifyPending =>
      'La tua richiesta arriva al team non appena il pagamento è confermato.';

  @override
  String get certifyFailed => 'Richiesta impossibile: riprova.';

  @override
  String get certifyAlready => 'Questo canale è verificato';

  @override
  String get certifyTooltip => 'Fai verificare questo canale';

  @override
  String get chatsStartTitle => 'Inizia una conversazione';

  @override
  String get chatsStartBody =>
      'I tuoi contatti sono già su Pokou. Tocca un nome per scrivergli.';

  @override
  String get chatsSeeAllContacts => 'Vedi tutti i miei contatti';

  @override
  String get chatsNoNetworkTitle => 'La tua rete non è ancora su Pokou';

  @override
  String get chatsNoNetworkBody =>
      'Invita qualcuno, o segui un canale mentre aspetti una risposta.';

  @override
  String get chatsInviteContacts => 'Invita contatti';

  @override
  String get chatsDiscoverChannels => 'Scopri canali';

  @override
  String get e2eeEncrypted => 'Crittografato end-to-end';

  @override
  String get e2eeNotEncrypted => 'Non crittografato';

  @override
  String get e2eeNotEncryptedBody =>
      'Questa persona deve aggiornare Pokou per la crittografia.';

  @override
  String get e2eeIdentityChangedTitle =>
      'Le informazioni di sicurezza di questo contatto sono cambiate';

  @override
  String e2eeIdentityChangedBody(String name) {
    return 'La chiave di sicurezza di $name è cambiata (nuovo telefono o reinstallazione). Nel dubbio, verifica con $name.';
  }

  @override
  String get e2eeIdentityAccept => 'Ho verificato, continua';

  @override
  String get e2eeBlockedTitle => 'Messaggio non inviato';

  @override
  String get e2eeBlockedLookup =>
      'Impossibile recuperare la chiave di crittografia. Il messaggio non è stato inviato: Pokou non lo invierà mai in chiaro a tua insaputa.';

  @override
  String get e2eeBlockedInvalid =>
      'La chiave ricevuta non è utilizzabile. Il messaggio non è stato inviato, per precauzione.';

  @override
  String get e2eeBlockedIdentity =>
      'La chiave di questo contatto è cambiata. Verifica la sua identità prima di inviare.';

  @override
  String get e2eeBlockedCrypto =>
      'La crittografia è fallita. Il messaggio non è stato inviato.';

  @override
  String get e2eeRetry => 'Riprova';

  @override
  String get profileTheme => 'Aspetto';

  @override
  String get themeSystem => 'Come il telefono';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeHint =>
      'La modalità scura affatica meno gli occhi di sera e risparmia batteria sugli schermi OLED.';

  @override
  String get a11yBack => 'Indietro';

  @override
  String get a11yRefresh => 'Aggiorna';

  @override
  String get a11yMoreOptions => 'Altre opzioni';

  @override
  String get a11yVoiceCall => 'Chiamata vocale';

  @override
  String get a11yVideoCall => 'Videochiamata';

  @override
  String get a11yAttach => 'Allega un file';

  @override
  String get a11yRate => 'Valuta';

  @override
  String get a11yAudioLevel => 'Livello audio';

  @override
  String get marketCreateAd => 'Crea un annuncio';

  @override
  String get adSponsored => 'Sponsorizzato';

  @override
  String get adYours => 'Il tuo annuncio';

  @override
  String get adContact => 'Contatta';

  @override
  String get adContactFailed => 'Impossibile contattare l\'inserzionista.';

  @override
  String get mediaSaveToPhone => 'Salva sul telefono';

  @override
  String get mediaUndecryptable =>
      'Allegato cifrato illeggibile su questo telefono.';

  @override
  String get mediaSaved => 'Salvato nella tua galleria';

  @override
  String get mediaExported => 'Scegli dove salvarlo';

  @override
  String get mediaSavePermission =>
      'Pokou ha bisogno di accedere alle tue foto per salvare questo file.';

  @override
  String get mediaSaveNoSpace => 'Spazio insufficiente sul telefono.';

  @override
  String get mediaSaveFailed => 'Impossibile salvare.';

  @override
  String get composerEmoji => 'Emoji';

  @override
  String get convAttachGif => 'GIF';

  @override
  String get stickerTabEmoji => 'Emoji';

  @override
  String get stickerTabStickers => 'Sticker';

  @override
  String get stickerSearchHint => 'Cerca uno sticker';

  @override
  String get stickerRecents => 'Recenti';

  @override
  String get stickerFavorites => 'Preferiti';

  @override
  String get stickerNoResult => 'Nessuno sticker trovato';

  @override
  String get stickerEmptyPanel => 'Ancora nessuno sticker';

  @override
  String get stickerBrowsePacks => 'Sfoglia i pacchetti';

  @override
  String get stickerManagePacks => 'Gestisci i pacchetti';

  @override
  String get stickerPacksTitle => 'Pacchetti di sticker';

  @override
  String get stickerPackAdd => 'Aggiungi';

  @override
  String get stickerPackAdded => 'Aggiunto';

  @override
  String get stickerPackRemove => 'Rimuovi';

  @override
  String get stickerPackDelete => 'Elimina il pacchetto';

  @override
  String get stickerPackDeleteConfirm =>
      'Eliminare questo pacchetto e tutti i suoi sticker?';

  @override
  String get stickerMyPackName => 'I miei sticker';

  @override
  String get stickerCreateFromPhoto => 'Crea da una foto';

  @override
  String get stickerCreated => 'Sticker aggiunto ai tuoi sticker';

  @override
  String get stickerLimitReached => 'Il tuo pacchetto personale è pieno';

  @override
  String get stickerSendFailed => 'Sticker non inviato — riprova';

  @override
  String get stickerLabel => 'Sticker';

  @override
  String get stickerFavoriteAdded => 'Aggiunto ai preferiti';

  @override
  String get stickerFavoriteRemoved => 'Rimosso dai preferiti';

  @override
  String get stickerStoreEmpty => 'Nessun pacchetto disponibile al momento';

  @override
  String get stickerSaveToMine => 'Aggiungi ai miei sticker';

  @override
  String get stickerSaved => 'Sticker aggiunto ai tuoi sticker';

  @override
  String get navBaba => 'Baba';

  @override
  String get appBarOnline => 'Online';

  @override
  String get appBarOffline => 'Offline';

  @override
  String get marketNegotiate => 'Negozia';

  @override
  String get callsCallBack => 'Richiama';

  @override
  String get callsFilterMissed => 'Perse';

  @override
  String get callsFilterAll => 'Tutte';

  @override
  String get chatsFilterAll => 'Tutte';

  @override
  String get chatsFilterUnread => 'Non lette';

  @override
  String get chatsFilterGroups => 'Gruppi';

  @override
  String get chatsSearchOrAsk => 'Cerca o chiedi a Baba…';

  @override
  String get convEncryptedHint => 'Messaggio cifrato…';

  @override
  String get chatsArchivedSection => 'Chat archiviate';

  @override
  String get statusMineTitle => 'Il mio stato';

  @override
  String get statusMineBody => 'Tocca per pubblicare una novità (24 h)';

  @override
  String get statusMineVisibility => 'Visibile ai miei contatti';

  @override
  String get callLeaveConference => 'Esci dalla conferenza';

  @override
  String get callQualityExcellent => 'Eccellente';

  @override
  String get callQualityGood => 'Discreta';

  @override
  String get callQualityPoor => 'Debole';

  @override
  String get callYouShort => 'Tu';

  @override
  String get callMutedShort => 'Muto';

  @override
  String get callMuteLabel => 'Microfono';

  @override
  String get callCameraLabel => 'Fotocamera';

  @override
  String get callSpeakerLabel => 'Altoparlante';

  @override
  String get callFlipCamera => 'Gira la fotocamera';

  @override
  String get callFlipCameraFailed => 'Impossibile cambiare fotocamera.';

  @override
  String get callNoAnswer => 'Nessuna risposta.';

  @override
  String callOngoingBanner(String duration) {
    return 'Chiamata in corso · $duration — tocca per tornare';
  }

  @override
  String get callOngoingBannerRinging =>
      'Chiamata in corso — tocca per tornare';

  @override
  String get callHangUp => 'Riaggancia';

  @override
  String get callInviteLabel => 'Invita';

  @override
  String get e2eeReassurance =>
      'Crittografia end-to-end: nessun altro, nemmeno Pokou, può leggere questi messaggi.';

  @override
  String get chatsEncryptionFooter =>
      'Le tue chat sono crittografate end-to-end.';

  @override
  String get callsRecentSection => 'RECENTI';

  @override
  String get callsGroupChip => 'Gruppo';

  @override
  String get callGroupNotEncrypted =>
      'Chiamata di gruppo standard — non cifrata end-to-end';

  @override
  String get marketCatalogueSeeAll => 'Vedi tutto';

  @override
  String get marketCatalogueOpen => 'Apri il mio catalogo';

  @override
  String get marketCatalogueTotal => 'Annunci';

  @override
  String get marketCatalogueOnline => 'Online';

  @override
  String get marketCatalogueBoostedLabel => 'In evidenza';

  @override
  String get marketCatalogueWithdrawn => 'Ritirati';

  @override
  String get marketFilterAll => 'Tutti';

  @override
  String get marketCertifiedSellers => 'Venditori certificati';

  @override
  String get marketCatalogueNoneInFilter => 'Nessun annuncio in questo filtro.';

  @override
  String get marketStatusModerated => 'Rimosso dal mercato';

  @override
  String get marketStatusModeratedBody =>
      'Gli acquirenti non possono più vederlo. Contatta l\'assistenza se pensi sia un errore.';

  @override
  String get callsFilterDirect => 'Uno a uno';

  @override
  String get profileMyAccount => 'Il mio account';

  @override
  String get profileVerifyAccount => 'Verifica il mio account';

  @override
  String get profileVerifyAccountBody =>
      'Ottieni il badge di venditore verificato del Mercato';

  @override
  String get profileCertificationPending => 'Certificazione in attesa';

  @override
  String get profileCertificationPendingBody =>
      'La tua richiesta è in fase di revisione.';

  @override
  String get profileCertificationActive => 'Account certificato';

  @override
  String get profileCertificationActiveBody =>
      'Il badge di certificazione appare accanto al tuo nome.';

  @override
  String get profileSellerCertified => 'Venditore verificato';

  @override
  String profileSellerCertifiedUntil(String date) {
    return 'Badge venditore attivo fino al $date.';
  }

  @override
  String get verifPlanLabel => 'Scegli la tua formula';

  @override
  String get callEventAudio => 'Chiamata vocale';

  @override
  String get callEventVideo => 'Videochiamata';

  @override
  String get callEventGroup => 'Chiamata di gruppo';

  @override
  String get callEventMissed => 'Chiamata persa';

  @override
  String get callEventNoAnswer => 'Nessuna risposta';

  @override
  String get callEventDeclined => 'Rifiutata';

  @override
  String get callEventYouDeclined => 'L\'hai rifiutata';

  @override
  String get callEventEnded => 'Terminata';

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
      other: '$count partecipanti',
      one: '1 partecipante',
    );
    return '$_temp0';
  }

  @override
  String get mediaCall => 'Chiamata';

  @override
  String get mediaSticker => 'Sticker';

  @override
  String get identityVerifiedAccount => 'Account verificato';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacyIntro =>
      'Queste impostazioni sono applicate dal server: ciò che nascondi non viene inviato agli altri, non è solo nascosto nell\'app.';

  @override
  String get privacySectionWhoSees => 'Chi può vedere le mie informazioni';

  @override
  String get privacySectionMessages => 'Messaggi';

  @override
  String get privacySectionGroups => 'Gruppi';

  @override
  String get privacyLastSeen => 'Ultimo accesso';

  @override
  String get privacyLastSeenBody => 'Quando ti sei collegato l\'ultima volta.';

  @override
  String get privacyOnline => 'Presenza online';

  @override
  String get privacyOnlineBody =>
      'Il punto verde che indica che sei raggiungibile ora. Indipendente dall\'ultimo accesso.';

  @override
  String get privacyProfilePhoto => 'Foto del profilo';

  @override
  String get privacyProfilePhotoBody => 'La tua foto, ovunque appaia.';

  @override
  String get privacyProfileInfo => 'Informazioni del profilo';

  @override
  String get privacyProfileInfoBody =>
      'La tua descrizione e ciò che hai indicato su di te.';

  @override
  String get privacyReadReceipts => 'Conferme di lettura';

  @override
  String get privacyReadReceiptsBody =>
      'Disattivarle ti priva anche di quelle degli altri. Le spunte di consegna restano visibili.';

  @override
  String get privacyGroupInvites => 'Chi può invitarmi in un gruppo';

  @override
  String get privacyGroupInvitesBody =>
      'Permettere non è accettare: l\'ultima parola su ogni invito resta tua.';

  @override
  String get privacyGroupMembership =>
      'Visibilità della mia appartenenza ai gruppi';

  @override
  String get privacyGroupMembershipBody =>
      'Chi può vedere in quali gruppi sei. I membri di un gruppo continuano a conoscersi.';

  @override
  String get privacyEveryone => 'Tutti';

  @override
  String get privacyMyContacts => 'I miei contatti';

  @override
  String get privacyNobody => 'Nessuno';

  @override
  String get privacySaveFailed => 'Impostazione non salvata — riprova.';

  @override
  String get privacyUnavailable => 'Impostazioni privacy non disponibili.';

  @override
  String get privacyStatusesNote =>
      'La privacy degli stati si imposta dalla scheda Aggiornamenti, dove puoi anche escludere persone specifiche.';

  @override
  String groupInvitesSent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inviti inviati',
      one: 'Invito inviato',
      zero: 'Nessun invito inviato',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationTitle => 'Invito a un gruppo';

  @override
  String groupInvitationFrom(Object name) {
    return '$name ti invita';
  }

  @override
  String groupInvitationMembers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationAccept => 'Unisciti';

  @override
  String get groupInvitationReject => 'Rifiuta';

  @override
  String groupInvitationExpires(Object hours) {
    return 'Scade tra $hours h';
  }

  @override
  String get groupInvitationExpiresSoon => 'Scade a breve';

  @override
  String groupInvitationsHeader(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inviti',
      one: '1 invito',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationFailed =>
      'Azione impossibile — l\'invito potrebbe non essere più valido.';

  @override
  String get mediaStatePreparing => 'Preparazione…';

  @override
  String get mediaStateSending => 'Invio…';

  @override
  String mediaStateSendingPercent(Object percent) {
    return 'Invio · $percent %';
  }

  @override
  String get mediaStateWaitingNetwork => 'In attesa di connessione';

  @override
  String get mediaStateFailed => 'Invio non riuscito';

  @override
  String get mediaStateFileGone => 'File non più su questo dispositivo';

  @override
  String get channelPrivateLabel => 'Canale privato';

  @override
  String get channelPrivateBody =>
      'Non compare nella ricerca. Solo chi riceve il link può unirsi e leggere i post. Questa scelta non sarà modificabile.';

  @override
  String get channelPrivateBadge => 'Privato';

  @override
  String get mahizuConnectTitle => 'Collega il tuo account Mahizu';

  @override
  String mahizuConnectBody(String phone) {
    return 'L\'assistente è un servizio Mahizu, separato da Pokou. Per usarlo, collega il tuo account Mahizu: verrà inviato un codice al $phone.';
  }

  @override
  String get mahizuSendCode => 'Ricevi il codice';

  @override
  String get mahizuCodeLabel => 'Codice ricevuto';

  @override
  String get mahizuPinLabel => 'PIN del tuo account Mahizu';

  @override
  String get mahizuConfirm => 'Collega';

  @override
  String get mahizuRestart => 'Ricomincia';

  @override
  String get navHome => 'Home';

  @override
  String get navKory => 'Kory';

  @override
  String get navMore => 'Altro';

  @override
  String homeGreeting(String name) {
    return 'Ciao $name';
  }

  @override
  String get homeSeeAll => 'Vedi tutto';

  @override
  String get homeNoChats => 'Ancora nessuna chat';

  @override
  String get homeKoryEmpty => 'Nessuna colletta in corso';

  @override
  String get homeSearchHint => 'Cerca una chat';

  @override
  String get moreCertifiedTitle => 'Pokou certificato';

  @override
  String get moreCertifiedSub =>
      'Nome verificato e modalità prova · prova di un mese';

  @override
  String get accountEmailTitle => 'Indirizzo e-mail';

  @override
  String get accountEmailSub => 'Facoltativo · per contattarti se serve';

  @override
  String get accountEmailAdd => 'Aggiungi';

  @override
  String get accountEmailHint => 'tuo.indirizzo@esempio.com';

  @override
  String get accountEmailSave => 'Salva';

  @override
  String get accountEmailRemove => 'Rimuovi l’indirizzo';

  @override
  String get accountEmailSaved => 'Indirizzo e-mail salvato.';

  @override
  String get accountEmailRemoved => 'Indirizzo e-mail rimosso.';

  @override
  String get moreCertifiedBody =>
      'Identità verificata e modalità prova: in arrivo.';

  @override
  String get moreSectionServices => 'Servizi';

  @override
  String get moreSectionSettings => 'Impostazioni';

  @override
  String get moreAccount => 'Account e sicurezza';

  @override
  String get moreEdit => 'Modifica';

  @override
  String get koryTitle => 'Kory';

  @override
  String get korySubtitle => 'Collette e tontine';

  @override
  String get koryMyPots => 'Le mie collette';

  @override
  String get koryMonthTotal => 'I miei contributi confermati questo mese';

  @override
  String get koryNoMoney =>
      'Pokou non tocca il denaro: va direttamente dal tuo conto Mobile Money a quello del collettore.';

  @override
  String get koryCreate => 'Crea una colletta';

  @override
  String get koryJoin => 'Partecipa';

  @override
  String get koryJournalTab => 'Registro';

  @override
  String get koryJoinTitle => 'Partecipa con un codice';

  @override
  String get koryJoinHint => 'Codice della colletta';

  @override
  String get koryJoinUnknown => 'Codice sconosciuto o colletta chiusa.';

  @override
  String get koryNone => 'Nessuna colletta in corso';

  @override
  String get koryNoneBody =>
      'Crea una colletta per un matrimonio, un battesimo o una quota, oppure partecipa a una con il suo codice.';

  @override
  String get koryUnavailable => 'Kory non è disponibile';

  @override
  String get koryKindCagnotte => 'Colletta';

  @override
  String get koryKindCotisation => 'Quota';

  @override
  String get koryTotalConfirmed => 'Totale confermato';

  @override
  String koryGoal(String amount) {
    return 'Obiettivo: $amount';
  }

  @override
  String koryDue(String date) {
    return 'Scadenza: $date';
  }

  @override
  String koryMyShare(String amount) {
    return 'La mia parte confermata: $amount';
  }

  @override
  String koryToReview(String count) {
    return 'Da confermare: $count';
  }

  @override
  String get koryClosed => 'Chiusa';

  @override
  String get koryOpen => 'Aperta';

  @override
  String koryCollector(String name) {
    return 'Collettore: $name';
  }

  @override
  String koryPayTo(String phone) {
    return 'Invia il tuo contributo dal tuo conto Mobile Money al $phone, poi dichiaralo qui.';
  }

  @override
  String koryPerMember(String amount, String period) {
    return '$amount a membro, $period';
  }

  @override
  String get koryDeclare => 'Ho contribuito';

  @override
  String get koryDeclareTitle => 'Dichiara un contributo';

  @override
  String get koryAmount => 'Importo (FCFA)';

  @override
  String get koryWalletRef => 'Riferimento della transazione (facoltativo)';

  @override
  String get koryWalletRefHelp =>
      'Si trova nell\'SMS del tuo operatore. Solo tu e il collettore lo vedete.';

  @override
  String get koryNote => 'Messaggio (facoltativo)';

  @override
  String get koryPeriodLabel => 'Periodo coperto (es. 2026-11)';

  @override
  String get koryJournal => 'Registro dei contributi';

  @override
  String get koryJournalEmpty => 'Ancora nessun contributo dichiarato.';

  @override
  String get koryStatusDeclared => 'In attesa del collettore';

  @override
  String get koryStatusConfirmed => 'Confermato';

  @override
  String get koryStatusRejected => 'Contestata';

  @override
  String get koryConfirm => 'Ricevuto';

  @override
  String get koryReject => 'Non ricevuto';

  @override
  String get koryCloseAction => 'Chiudi';

  @override
  String get koryCloseConfirm =>
      'Chiudere la colletta? Nessuno potrà più dichiarare contributi.';

  @override
  String koryShareCode(String code) {
    return 'Codice: $code';
  }

  @override
  String koryShareText(String title, String code) {
    return 'Partecipa alla colletta «$title» su Pokou con il codice $code.';
  }

  @override
  String get koryCreateTitle => 'Nuova colletta';

  @override
  String get koryFieldTitle => 'Titolo';

  @override
  String get koryFieldDescription => 'Descrizione (facoltativa)';

  @override
  String get koryFieldGoal => 'Obiettivo in FCFA (facoltativo)';

  @override
  String get koryFieldPerMember => 'Importo a membro (FCFA)';

  @override
  String get koryPeriodMonthly => 'ogni mese';

  @override
  String get koryPeriodWeekly => 'ogni settimana';

  @override
  String get koryFieldDue => 'Scadenza (facoltativa)';

  @override
  String get koryNeedTitle => 'Inserisci un titolo (almeno 3 caratteri).';

  @override
  String get koryNeedAmount => 'Indica un importo di almeno 100 FCFA.';

  @override
  String get koryCollectorIsYou =>
      'Sei il collettore: i contributi arrivano sul tuo conto Mobile Money e sei tu a confermarli.';

  @override
  String get koryYou => 'Tu';

  @override
  String get koryTontinePlus => 'Tontina a rotazione: presto con Kory Plus';

  @override
  String get koryDeclared =>
      'Contributo dichiarato. Il collettore lo confermerà.';

  @override
  String get koryCopyPhone => 'Copia il numero';

  @override
  String get koryCopied => 'Copiato';

  @override
  String get koryActionFailed => 'Operazione non riuscita. Riprova.';

  @override
  String get welcomePromise => 'Più di una messaggistica, una comunità.';

  @override
  String get welcomeSignature => 'Insieme, più forti.';

  @override
  String get welcomeServiceChats => 'Chat, gruppi e chiamate';

  @override
  String get welcomeServiceKory => 'Collette e tontine';

  @override
  String get legalPrivacy => 'Privacy';

  @override
  String get legalTerms => 'Condizioni d\'uso';

  @override
  String get legalSales => 'Condizioni generali di vendita';

  @override
  String get legalUnavailable => 'Documento al momento non disponibile.';

  @override
  String onbStep(String step) {
    return 'Passo $step di 3';
  }

  @override
  String get onbProfileTitle => 'Il tuo profilo';

  @override
  String get onbProfileBody =>
      'Il tuo nome o un soprannome, al massimo 25 caratteri. La foto è facoltativa.';

  @override
  String get onbDisplayName => 'Nome visualizzato';

  @override
  String get onbNameRequired => 'Inserisci un nome (almeno 2 caratteri).';

  @override
  String get onbPhotoLater =>
      'Potrai aggiungere una foto più tardi dal tuo profilo.';

  @override
  String get onbContinue => 'Continua';

  @override
  String get onbTermsTitle => 'Prima di iniziare';

  @override
  String get onbAcceptTerms =>
      'Ho letto e accetto le condizioni d\'uso e l\'informativa sulla privacy.';

  @override
  String get onbAge => 'Ho l\'età richiesta per usare Pokou.';

  @override
  String get onbOptional =>
      'Facoltativo, modificabile in qualsiasi momento nelle impostazioni';

  @override
  String get onbAnalytics =>
      'Condividi statistiche d\'uso per migliorare Pokou';

  @override
  String get onbMarketing => 'Ricevi novità e offerte di Pokou';

  @override
  String get onbFinish => 'Fine';

  @override
  String get onbFailed => 'Salvataggio non riuscito. Riprova.';

  @override
  String get moreConsents => 'Statistiche e comunicazioni';

  @override
  String get navHonam => 'Honam';

  @override
  String get honamSubtitle => 'Farmacie e consegna';

  @override
  String get honamIntro =>
      'Una farmacia vicina ti invia un preventivo. Pagalo dal tuo conto Mobile Money e un corriere te lo consegna.';

  @override
  String get honamSend => 'Invia una ricetta';

  @override
  String get honamPhotograph => 'Fotografa la ricetta';

  @override
  String get honamFromGallery => 'Scegli una foto';

  @override
  String get honamUrgent => 'Emergenza';

  @override
  String get honamNotEmergency => 'Pokou non è un servizio di emergenza.';

  @override
  String get honamNearby => 'Farmacie vicine';

  @override
  String get honamOnDuty => 'Di turno';

  @override
  String get honamNoPharmacy => 'Ancora nessuna farmacia partner.';

  @override
  String get honamCurrentOrder => 'Ordine in corso';

  @override
  String get honamMyOrders => 'I miei ordini';

  @override
  String get honamChoosePharmacy => 'Scegli la farmacia';

  @override
  String get honamAddress => 'Indirizzo di consegna';

  @override
  String get honamNote => 'Nota per il farmacista (facoltativa)';

  @override
  String get honamSubmit => 'Invia alla farmacia';

  @override
  String get honamNeedPhoto => 'Aggiungi la foto della ricetta.';

  @override
  String get honamNeedAddress => 'Inserisci l\'indirizzo di consegna.';

  @override
  String get honamFailed => 'Operazione non riuscita. Riprova.';

  @override
  String honamOrderTitle(String id) {
    return 'Ordine n. $id';
  }

  @override
  String get honamStSubmitted => 'Inviata, in attesa del farmacista';

  @override
  String get honamStQuoted => 'Preventivo ricevuto';

  @override
  String get honamStAccepted => 'Preventivo accettato, da pagare';

  @override
  String get honamStPaid => 'Pagato, in preparazione';

  @override
  String get honamStReady => 'Pronto, in attesa del corriere';

  @override
  String get honamStInDelivery => 'In consegna';

  @override
  String get honamStDelivered => 'Consegnato';

  @override
  String get honamStRejected => 'Ricetta rifiutata';

  @override
  String get honamStExpired => 'Preventivo scaduto';

  @override
  String get honamStCancelled => 'Annullato';

  @override
  String get honamQuote => 'Preventivo';

  @override
  String get honamUnavailableItem => 'Non disponibile';

  @override
  String get honamMedicines => 'Farmaci';

  @override
  String get honamDelivery => 'Consegna';

  @override
  String get honamTotal => 'Totale da pagare';

  @override
  String get honamAcceptQuote => 'Accetta il preventivo';

  @override
  String honamPayTo(String amount, String phone) {
    return 'Invia $amount dal tuo conto Mobile Money al $phone (la farmacia), poi conferma.';
  }

  @override
  String get honamDeclarePaid => 'Ho pagato la farmacia';

  @override
  String get honamPaidDeclared =>
      'Pagamento segnalato: la farmacia lo confermerà.';

  @override
  String get honamPaymentNotReceived =>
      'La farmacia non ha ricevuto il pagamento. Controlla numero e importo.';

  @override
  String get honamCode => 'Codice di consegna';

  @override
  String get honamCodeHelp =>
      'Dai questo codice al corriere solo quando hai il pacco in mano.';

  @override
  String get honamOriginal => 'Il corriere ritirerà la ricetta originale.';

  @override
  String honamRefundDue(String amount, String reason) {
    return 'La farmacia ti deve $amount: $reason';
  }

  @override
  String get honamRefundReceived => 'Ho ricevuto il rimborso';

  @override
  String get honamCancel => 'Annulla l\'ordine';

  @override
  String get honamResend => 'Invia a un\'altra farmacia';

  @override
  String honamReason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get honamTimeline => 'Tracciamento';

  @override
  String get honamOrderMessages => 'Messaggi dell\'ordine';

  @override
  String get honamWriteMessage => 'Scrivi un messaggio';

  @override
  String get honamCourierMode => 'Modalità corriere';

  @override
  String get honamCourierJoin => 'Unisciti a Win Pokou';

  @override
  String get honamCourierJoinBody =>
      '5 corse di prova senza commissione per un mese. Poi: adesione Win Pokou e pacchetto prepagato.';

  @override
  String honamRidesLeft(String count) {
    return 'Corse rimanenti: $count';
  }

  @override
  String get honamUnlimited => 'Corse illimitate';

  @override
  String honamMembership(String amount) {
    return 'Adesione Win Pokou: $amount IVA escl. / mese';
  }

  @override
  String get honamPayMembership => 'Paga l\'adesione';

  @override
  String get honamPacks => 'Pacchetti corse';

  @override
  String honamPackPrice(String amount) {
    return '$amount IVA escl.';
  }

  @override
  String get honamAvailableRides => 'Corse disponibili';

  @override
  String get honamMyRides => 'Le mie corse';

  @override
  String get honamNoRides => 'Nessuna corsa per ora.';

  @override
  String get honamAcceptRide => 'Accetta la corsa';

  @override
  String get honamPickup => 'Pacco ritirato';

  @override
  String get honamDeliver => 'Conferma la consegna';

  @override
  String get honamEnterCode => 'Codice fornito dal paziente';

  @override
  String get honamCoursePaid => 'Ho ricevuto il pagamento della corsa';

  @override
  String get honamPaymentLinkOpened =>
      'Completa il pagamento nella pagina che si apre.';

  @override
  String get honamCourierSuspended =>
      'Account sospeso dopo 3 mancate consegne. Contatta il supporto per un ricorso.';

  @override
  String get honamPriceNote =>
      'Prezzi IVA esclusa; si applica l\'IVA del paese.';

  @override
  String get certTitle => 'Pokou certificato';

  @override
  String get certPitch =>
      'Il tuo nome verificato, e la traccia di ciò che ti scrivono.';

  @override
  String get certHowItWorks =>
      'La tua identità è verificata dal nome del titolare del conto Mobile Money che paga.';

  @override
  String certStartTrial(String days) {
    String _temp0 = intl.Intl.selectLogic(days, {
      '30': 'Inizia la prova di un mese',
      'other': 'Inizia la prova di $days giorni',
    });
    return '$_temp0';
  }

  @override
  String get certTrialNote =>
      'Durante la prova, la modalità prova è disponibile. Il badge appare al primo pagamento, che verifica il tuo nome.';

  @override
  String certPlanPrice(String ht, String ttc) {
    return '$ht IVA escl. · $ttc IVA incl.';
  }

  @override
  String get certSubscribe => 'Scegli';

  @override
  String get certActive => 'Badge attivo';

  @override
  String certTrialUntil(String date) {
    return 'Prova fino al $date';
  }

  @override
  String certActiveUntil(String date) {
    return 'Attivo fino al $date';
  }

  @override
  String get certExpired => 'Abbonamento scaduto';

  @override
  String get certMismatchTitle => 'I nomi non corrispondono';

  @override
  String get certMismatchBody =>
      'Il nome inserito non corrisponde al titolare del conto Mobile Money che ha pagato. Correggilo come sul documento d\'identità.';

  @override
  String get proofModeTitle => 'Modalità prova';

  @override
  String get proofModeOnBanner =>
      'Modalità prova attiva. I messaggi eliminati restano visibili, barrati, per tutti.';

  @override
  String get proofModeEnable => 'Attiva la modalità prova';

  @override
  String get proofModeDisable => 'Disattiva la modalità prova';

  @override
  String get proofModeNeedsCert =>
      'La modalità prova richiede Pokou certificato (prova gratuita disponibile).';

  @override
  String get deleteForAll => 'Elimina per tutti';

  @override
  String get deleteProofWarning =>
      'La modalità prova è attiva: il messaggio resterà visibile, barrato, per tutti i membri.';

  @override
  String get deletedKept =>
      'Messaggio eliminato, conservato dalla modalità prova';

  @override
  String get certCorrectName => 'Nome completo del titolare';

  @override
  String get certRetryName => 'Verifica questo nome';

  @override
  String get certStillMismatch => 'Questo nome non corrisponde ancora.';

  @override
  String get proofExport => 'Esporta la chat (PDF)';

  @override
  String proofModeOn(String name) {
    return '$name ha attivato la modalità prova';
  }

  @override
  String proofModeOff(String name) {
    return '$name ha disattivato la modalità prova';
  }

  @override
  String proofOriginal(String text) {
    return 'Versione originale: $text';
  }

  @override
  String get proofDisableReserved =>
      'Solo chi l\'ha attivata, o un amministratore con badge a pagamento, può disattivarla.';

  @override
  String get marketBoost3 => '3 giorni · 600 FCFA';

  @override
  String get marketBoost7 => '7 giorni · 1.300 FCFA';

  @override
  String get marketUseHonam => 'I farmaci non si vendono su Assimé: usa Honam.';

  @override
  String get honamMissingTitle => 'Manca un prodotto';

  @override
  String honamMissingBody(String amount, String reason) {
    return 'Mancano $amount: $reason. Cosa preferisci?';
  }

  @override
  String get honamKeepRest => 'Ricevere il resto';

  @override
  String get honamCancelAll => 'Annullare tutto';

  @override
  String get honamRefundDelay =>
      'La farmacia ti rimborsa entro 2 ore, sul numero che ha pagato.';

  @override
  String get honamZones => 'Zone e orari (es. Bè, Tokoin — sere)';

  @override
  String get honamWallet =>
      'Numero del conto Mobile Money che riceve i pagamenti';

  @override
  String get honamRules =>
      'Accetto le regole d\'oro: consegno il pacco solo con il codice, non guardo le ricette, resto cortese.';

  @override
  String get honamApply => 'Invia la candidatura';

  @override
  String get honamPending =>
      'Candidatura inviata: il team Pokou la sta verificando.';

  @override
  String get honamLaunch =>
      'Città che apre: 2 mesi di adesione offerti e 5 corse gratuite, poi il tuo pacchetto.';

  @override
  String get honamQueenLocked =>
      'Queen Pokou si sblocca dopo un mese senza mancate consegne.';

  @override
  String koryDeclaredTotal(String amount) {
    return 'Totale dichiarato: $amount';
  }

  @override
  String koryRemaining(String amount) {
    return 'Da raccogliere: $amount';
  }

  @override
  String get onbBabaWelcome =>
      'Sono Baba, l\'assistente di Pokou. Come vuoi che ti chiamiamo?';

  @override
  String get onbContactsTitle => 'Ritrova i tuoi cari';

  @override
  String get onbContactsBody =>
      'Baba può trovare i tuoi contatti già su Pokou. Puoi rifiutare: te lo richiederemo più tardi.';

  @override
  String get onbContactsAllow => 'Consenti';

  @override
  String get onbLater => 'Più tardi';

  @override
  String get proofModeDirectHint =>
      'Tutto ciò che si scrive resta dimostrabile: un messaggio eliminato resta barrato, una modifica conserva l\'originale. Solo tu potrai disattivarlo.';

  @override
  String get proofDisableReservedDirect =>
      'Solo chi ha attivato la modalità prova può disattivarla.';

  @override
  String get proofExportMe => 'Io';

  @override
  String get proofExportTitle => 'Pokou — esportazione della modalità prova';

  @override
  String proofExportBetween(String me, String contact) {
    return 'Conversazione tra $me e $contact';
  }

  @override
  String proofExportPeriod(String since, String now) {
    return 'Modalità prova attiva dal $since · esportata il $now da questo telefono';
  }

  @override
  String proofExportFooter(String page, String pages) {
    return 'Pagina $page di $pages — prodotto sul dispositivo: il server Pokou non ha accesso ai messaggi cifrati.';
  }

  @override
  String get proofExportAttachment => '[allegato]';

  @override
  String proofExportEdited(String at) {
    return 'Modificato il $at';
  }

  @override
  String proofExportDeleted(String at) {
    return 'Eliminato il $at, conservato dalla modalità prova';
  }

  @override
  String get proTitle => 'Pokou certificato Pro';

  @override
  String get proTeaser => 'Per un\'attività: nome commerciale e «Gestito da»';

  @override
  String get proPitch =>
      'Il tuo nome commerciale appare per primo, con «Gestito da» e il tuo nome verificato. Il profilo Pro ospiterà i tuoi annunci Assimé.';

  @override
  String proSteps(String hours) {
    return '1. Invii il documento. 2. Il supporto lo verifica entro $hours h. 3. Paghi solo dopo l\'approvazione.';
  }

  @override
  String proPending(String due) {
    return 'Verifica in corso. Risposta entro il $due.';
  }

  @override
  String get proApproved =>
      'Documento approvato: puoi attivare Pokou certificato Pro.';

  @override
  String get proPay => 'Paga Pokou certificato Pro';

  @override
  String get proCorrection => 'Documento da correggere';

  @override
  String get proRejected => 'Richiesta respinta';

  @override
  String get proActivity => 'La tua attività';

  @override
  String get proBusinessName => 'Nome commerciale';

  @override
  String get proActivityField => 'Attività (sartoria, negozio, trasporti…)';

  @override
  String get proDocument => 'Aggiungi il documento';

  @override
  String get proDocumentChosen => 'Documento aggiunto — tocca per cambiare';

  @override
  String get proDocumentNote =>
      'Registro imprese, tesserino professionale o licenza. Visto solo dal supporto, mai mostrato.';

  @override
  String get proSend => 'Invia per la verifica';

  @override
  String proManagedBy(String name) {
    return 'Gestito da $name';
  }

  @override
  String get proProfileNote => 'Così gli altri vedono il tuo profilo Pro.';

  @override
  String get actionDone => 'Fatto';

  @override
  String get badgeProLabel => 'Pokou certificato Pro';

  @override
  String get certAdvantageNameTitle => 'Un nome verificato';

  @override
  String get certAdvantageNameBody =>
      'Il tuo badge mostra che sei proprio tu, grazie al conto Mobile Money che paga.';

  @override
  String get certAdvantageProofTitle => 'La modalità prova';

  @override
  String get certAdvantageProofBody =>
      'In una conversazione, i messaggi eliminati restano visibili, barrati, per tutti.';

  @override
  String get certAdvantageExportTitle => 'L\'esportazione datata';

  @override
  String get certAdvantageExportBody =>
      'Conserva una conversazione in PDF, con date e orari.';

  @override
  String get certFormulaLabel => 'Formula';

  @override
  String get certMonthlyLabel => 'Mensile';

  @override
  String get certYearlyLabel => 'Annuale';

  @override
  String certMonthsOffered(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months mesi in regalo',
      one: 'Un mese in regalo',
    );
    return '$_temp0';
  }

  @override
  String certTtcPerMonth(String amount) {
    return '$amount IVA incl. al mese';
  }

  @override
  String certTtcPerYear(String amount) {
    return '$amount IVA incl. all\'anno';
  }

  @override
  String get certSeeProOffer => 'Professionista? Vedi Pokou certificato Pro';

  @override
  String get certPayNowShowBadge => 'Paga ora e mostra il mio badge';

  @override
  String get certPayTitle => 'Verifica e paga';

  @override
  String get certNameFieldLabel =>
      'Nome e cognome, come sul documento d\'identità';

  @override
  String get certNameFieldHelp =>
      'Pokou lo confronta con il nome del titolare del conto Mobile Money, già verificato dal tuo operatore. Questo nome comparirà con il tuo badge.';

  @override
  String get certPayWith => 'Paga con';

  @override
  String get certOwnWallet => 'Il conto Mobile Money di questo numero';

  @override
  String get certOtherWallet => 'Un altro conto Mobile Money';

  @override
  String get certOtherWalletHint => 'Numero del conto Mobile Money';

  @override
  String certVatLabel(String rate) {
    return 'IVA $rate %';
  }

  @override
  String get certTotalLabel => 'Totale';

  @override
  String get certPaymentNote =>
      'Pagamento sicuro su pokou.app. Fattura disponibile nel tuo account.';

  @override
  String certVerifyAndPay(String amount) {
    return 'Verifica e paga $amount';
  }

  @override
  String get certMismatchAlertBody =>
      'Il nome del titolare di questo conto Mobile Money non corrisponde al tuo. Correggi il nome o paga dal tuo conto Mobile Money.';

  @override
  String get certNameNeverShown =>
      'Il nome del titolare non viene mai mostrato. La prova e la modalità prova continuano nel frattempo.';

  @override
  String get certBadgeActiveTitle => 'Il tuo badge è attivo';

  @override
  String get certBadgeActiveBody =>
      'I tuoi contatti ora vedono il tuo nome verificato.';

  @override
  String certNameVerifiedBy(String operator) {
    return 'Nome verificato da $operator';
  }

  @override
  String get certNextPaymentLabel => 'Prossimo pagamento';

  @override
  String get certDownloadInvoice => 'Scarica la fattura';

  @override
  String get proofModeActivatesAnywhere =>
      'La modalità prova si attiva in tutte le tue conversazioni, a due o di gruppo.';

  @override
  String certTrialEndingTitle(String days, String date) {
    return 'La tua prova termina tra $days giorni, il $date.';
  }

  @override
  String get certIfYouPay => 'Se paghi';

  @override
  String get certIfYouPayBadge =>
      'Il badge appare, il nome è verificato dal conto Mobile Money';

  @override
  String get certIfYouPayProof =>
      'La modalità prova e l\'esportazione datata continuano';

  @override
  String get certWithoutPayment => 'Senza pagamento';

  @override
  String get certWithoutPaymentActivate =>
      'Non puoi più attivare la modalità prova in una nuova conversazione';

  @override
  String get certWithoutPaymentTraces =>
      'Ciò che è già registrato resta visibile a tutti';

  @override
  String get certPayAndShowBadge => 'Paga e mostra il mio badge';

  @override
  String get certLater => 'Più tardi';

  @override
  String get certPausedScreenTitle => 'Badge in pausa';

  @override
  String get proofLearnMore => 'Scopri di più';

  @override
  String get proofLearnMoreBody =>
      'La modalità prova non è mai nascosta: un messaggio di sistema la annuncia e un banner resta in alto. Un messaggio eliminato dal suo autore resta visibile, barrato, per tutti, con l\'ora; un messaggio modificato conserva la versione originale. La traccia resta agli altri partecipanti anche se qualcuno elimina la conversazione, esce dal gruppo o cambia telefono. Puoi esportare la conversazione in un PDF datato.';

  @override
  String get proofDirectHeaderSubtitle =>
      'Conversazione a due · modalità prova attiva';

  @override
  String proofGroupHeaderSubtitle(String count) {
    return '$count membri · modalità prova attiva';
  }

  @override
  String get proofActivateTitle => 'Attivare la modalità prova?';

  @override
  String proofActivateGroupBody(String name, String count) {
    return 'In «$name», un messaggio eliminato dal suo autore resterà visibile, barrato, per i $count membri, con l\'ora dell\'eliminazione.';
  }

  @override
  String proofActivateGroupBodyAll(String name) {
    return 'In «$name», un messaggio eliminato dal suo autore resterà visibile, barrato, per tutti i membri, con l\'ora dell\'eliminazione.';
  }

  @override
  String proofActivateDirectBody(String name) {
    return 'Nella tua conversazione con $name, un messaggio eliminato dal suo autore resterà visibile, barrato, per entrambi, con l\'ora dell\'eliminazione.';
  }

  @override
  String get proofActivateBulletGroupNotice =>
      'Tutti i membri vengono avvisati: un messaggio nel gruppo e un banner permanente.';

  @override
  String proofActivateBulletDirectNotice(String name) {
    return '$name viene avvisato: un messaggio nella conversazione e un banner permanente.';
  }

  @override
  String get proofActivateBulletFromNow =>
      'Riguarda solo i messaggi inviati da adesso.';

  @override
  String get proofActivateBulletCanDisable =>
      'Potrai disattivarla; i messaggi inviati nel frattempo mantengono la regola.';

  @override
  String get proofDeactivateTitle => 'Disattivare la modalità prova?';

  @override
  String get proofDeactivateBulletNotice =>
      'I partecipanti vengono avvisati con un messaggio nella conversazione.';

  @override
  String get proofDeactivateBulletKeepsRule =>
      'I messaggi inviati nel frattempo mantengono la regola: la versione originale resta visibile.';

  @override
  String get proofDeactivateBulletReenable => 'Potrai riattivarla quando vuoi.';

  @override
  String get proofKeepMode => 'Mantieni la modalità prova';

  @override
  String get proofReservedTitle => 'Disattivare la modalità prova';

  @override
  String get proofReservedBody =>
      'In un gruppo lo disattiva chi l\'ha attivata o un amministratore con badge a pagamento, Pokou certificato o Pro. La prova non basta.';

  @override
  String get proofReservedYourBadge => 'Il tuo badge';

  @override
  String get proofReservedLevelRequired => 'Livello richiesto';

  @override
  String get proofReservedPaidBadge => 'Badge a pagamento';

  @override
  String get proofReservedTrial => 'Prova';

  @override
  String get proofReservedNote =>
      'Il pagamento verifica il nome e mostra il badge; potrai così disattivare la modalità prova. Commercianti e associazioni possono scegliere Pokou certificato Pro.';

  @override
  String get proofDeleteTitle => 'Eliminare questo messaggio?';

  @override
  String get proofDeleteWarningTitle => 'La modalità prova è attiva.';

  @override
  String get proofDeleteForMeOnly => 'Elimina solo per me';

  @override
  String proofBannerBy(String name) {
    return 'Modalità prova attivata da $name.';
  }

  @override
  String get proofBannerRule =>
      'I messaggi eliminati restano visibili, barrati, per tutti.';

  @override
  String get proofChooseDiscussion => 'Scegli una conversazione';

  @override
  String get proofChooseDiscussionNote =>
      'Con il tuo badge, la modalità prova si attiva in qualsiasi conversazione: a due o di gruppo, che tu sia amministratore o no. I partecipanti vengono sempre avvisati.';

  @override
  String get proofSearchDiscussion => 'Cerca una conversazione';

  @override
  String get proofDirectSubtitle => 'Conversazione a due';

  @override
  String get proofGroupSubtitle => 'Gruppo';

  @override
  String proofActivatedFor(String name) {
    return 'Modalità prova attivata in «$name»';
  }

  @override
  String get proofExportOptionsTitle => 'Esporta la conversazione';

  @override
  String get proofExportPeriodLabel => 'Periodo';

  @override
  String get proofExportSinceActivation =>
      'Dall\'attivazione della modalità prova';

  @override
  String get proofExportAllDiscussion => 'Tutta la conversazione';

  @override
  String get proofExportCustomDates => 'Scegli le date';

  @override
  String get proofIncludeMedia => 'Includi foto e documenti';

  @override
  String get proofIncludeMediaNote => 'Il PDF sarà più pesante';

  @override
  String get proofExportContains => 'Il PDF contiene';

  @override
  String get proofExportContainsDates => 'Data e ora di ogni messaggio';

  @override
  String get proofExportContainsDeleted =>
      'Messaggi eliminati o modificati, con la versione originale';

  @override
  String get proofExportContainsHash =>
      'Impronta di integrità del file (SHA-256)';

  @override
  String get proofExportLegalNote =>
      'Il PDF viene creato sul tuo telefono; Pokou non ne conserva copie. Il suo valore giuridico è valutato dal giudice.';

  @override
  String get proofCreatePdf => 'Crea il PDF';

  @override
  String get proofReadyTitle => 'PDF pronto';

  @override
  String proofReadySubtitle(String name, String size) {
    return '$name · $size KB';
  }

  @override
  String get proofReadyPreviewNote =>
      'Il PDF riporta ogni messaggio con data e ora, quelli eliminati barrati e le versioni originali.';

  @override
  String get proofIntegrityHash => 'Impronta di integrità (SHA-256)';

  @override
  String get proofIntegrityNote =>
      'Conserva il file così com\'è: la minima modifica cambia l\'impronta.';

  @override
  String get proOfferTitle => 'Per commercianti e organizzazioni';

  @override
  String get proOfferAudience =>
      'Commercianti, venditori, imprese, associazioni';

  @override
  String get proOfferPointName =>
      'Il tuo nome commerciale verificato, con il badge Pro';

  @override
  String get proOfferPointProfile =>
      'Un profilo Pro: indirizzo, orari, attività';

  @override
  String get proOfferPointBadge =>
      'Il badge Pro sui tuoi stati, poi sui tuoi annunci Assimé';

  @override
  String get proOfferPointBadgeLot1 =>
      'Il badge Pro sul tuo profilo e sui tuoi stati';

  @override
  String get proOfferPointProof =>
      'La modalità prova e l\'esportazione datata, come Pokou certificato';

  @override
  String get proPerMonth => 'al mese';

  @override
  String proPriceTtcCancel(String amount) {
    return '$amount IVA incl. · disdicibile in qualsiasi momento';
  }

  @override
  String get proHowItWorks => 'Come funziona';

  @override
  String get proStepSendTitle => 'Invia il tuo documento';

  @override
  String get proStepSendBody => 'RCCM, NIF o ricevuta di associazione';

  @override
  String proStepCheckTitle(String hours) {
    return 'Pokou verifica entro $hours h';
  }

  @override
  String get proStepCheckBody => 'Sei avvisato appena c\'è una decisione';

  @override
  String get proStepPayTitle => 'Paghi e il badge appare';

  @override
  String get proStepPayBody => 'Nessun pagamento prima della convalida';

  @override
  String get proStart => 'Inizia';

  @override
  String proStepOf(String step) {
    return 'Pokou certificato Pro · passo $step di 3';
  }

  @override
  String get proActivityLabel => 'Attività';

  @override
  String get proAddressLabel => 'Indirizzo o punto di riferimento';

  @override
  String get proDocumentLabel => 'Documento';

  @override
  String get proDocRccm => 'RCCM';

  @override
  String get proDocNif => 'NIF';

  @override
  String get proDocRecepisse => 'Ricevuta';

  @override
  String proDocumentSize(String size) {
    return 'Foto · $size MB';
  }

  @override
  String get proChange => 'Cambia';

  @override
  String get proDocumentNameNote =>
      'Il nome commerciale deve comparire sul documento. Il tuo nome verificato resta visibile sotto il nome commerciale: «Gestito da…».';

  @override
  String get proPendingTitle => 'Verifica in corso';

  @override
  String proPendingBody(String hours) {
    return 'Il supporto di Pokou verifica il tuo documento entro $hours h. Ricevi una notifica appena c\'è una decisione.';
  }

  @override
  String get proStepSent => 'Documento inviato';

  @override
  String get proStepSupport => 'Verifica del supporto';

  @override
  String proAtTheLatest(String date) {
    return 'Al più tardi il $date';
  }

  @override
  String get proStepPayBadge => 'Pagamento e badge Pro';

  @override
  String get proAfterValidation => 'Dopo la convalida';

  @override
  String get proPendingKeep =>
      'Nel frattempo mantieni il badge Pokou certificato, le conversazioni e la modalità prova.';

  @override
  String get proNameMismatchTitle => 'Il nome non corrisponde';

  @override
  String get proWhatToDo => 'Cosa vuoi fare?';

  @override
  String proUseDocumentName(String name) {
    return 'Usa «$name»';
  }

  @override
  String proNameOnDocument(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'Il nome riportato sul tuo NIF',
      'RECEPISSE': 'Il nome riportato sulla tua ricevuta',
      'other': 'Il nome riportato sul tuo RCCM',
    });
    return '$_temp0';
  }

  @override
  String get proSendOtherDocument => 'Invia un altro documento';

  @override
  String get proNoPaymentTaken =>
      'Nessun pagamento è stato preso. Puoi reinviare tutte le volte necessarie.';

  @override
  String get proCorrectAndResend => 'Correggi e reinvia';

  @override
  String get proContactSupport => 'Contatta il supporto';

  @override
  String get proSupportHint =>
      'Rispondi alla notifica della decisione: arriva al supporto.';

  @override
  String proGoodNews(String name) {
    return 'Buone notizie: $name è verificata.';
  }

  @override
  String proDocumentVerifiedBySupport(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'NIF verificato dal supporto',
      'RECEPISSE': 'Ricevuta verificata dal supporto',
      'other': 'RCCM verificato dal supporto',
    });
    return '$_temp0';
  }

  @override
  String get proNameShownAfterPayment =>
      'Il tuo nome commerciale appare appena paghi';

  @override
  String get proReplacesCertified =>
      'Il tuo badge Pokou certificato si ferma: il badge Pro lo sostituisce, senza doppio pagamento.';

  @override
  String proPayTtc(String amount) {
    return 'Paga $amount IVA incl.';
  }

  @override
  String get proProfileTitle => 'Profilo';

  @override
  String proManagedByVerified(String name) {
    return 'Gestito da $name · nome verificato';
  }

  @override
  String get proDeclaredAddress => 'Indirizzo dichiarato';

  @override
  String proHoursLine(String days, String open, String close) {
    return '$days, dalle $open alle $close';
  }

  @override
  String get proOpenNow => 'Aperto';

  @override
  String get proClosedNow => 'Chiuso';

  @override
  String proSinceDate(String date) {
    return 'Pokou certificato Pro da $date';
  }

  @override
  String contactReport(String name) {
    return 'Segnala $name';
  }

  @override
  String get contactReportReasonHint => 'Cosa non va';

  @override
  String get contactReportSend => 'Segnala';

  @override
  String get contactReportSent => 'Segnalazione inviata al team Pokou.';

  @override
  String get honamCity => 'Città';

  @override
  String get honamOtherCity => 'Un\'altra città';

  @override
  String get honamYourCity => 'La tua città';

  @override
  String get honamNotServed =>
      'Honam non consegna ancora in questa città. Iscriviti: ti avviseremo all\'apertura.';

  @override
  String get honamJoinWaitlist => 'Iscrivimi alla lista d\'attesa';

  @override
  String honamWaitlistDone(String city) {
    return 'Iscritto per $city';
  }

  @override
  String get honamWaitlistBody =>
      'Ti avviseremo appena Honam consegna nella tua città. Nient\'altro.';

  @override
  String get honamReferralCodeField => 'Codice invito (facoltativo)';

  @override
  String get honamReferralTitle => 'Invita un corriere';

  @override
  String honamReferralBody(String rides) {
    return '$rides corse gratuite alla prima consegna del tuo invitato.';
  }

  @override
  String get honamReferralShare => 'Condividi il mio codice';

  @override
  String honamReferralMessage(String code) {
    return 'Consegna per Honam con Pokou: usa il mio codice $code nella modalità corriere.';
  }

  @override
  String honamReferralCount(String count) {
    return 'Invitati: $count';
  }

  @override
  String get honamTrialEnded => 'La tua prova è terminata';

  @override
  String honamRecommendedPack(String pack) {
    return 'In base alle corse del mese, ti basta il pacchetto $pack.';
  }

  @override
  String get honamNavigate => 'Percorso nella mia app di mappe';

  @override
  String get honamLocationShared =>
      'La tua posizione è condivisa ogni 15 s durante la corsa, mai dopo.';

  @override
  String get honamLocationDenied =>
      'Consenti la posizione perché il paziente segua la consegna.';

  @override
  String get honamCourier => 'il corriere';

  @override
  String honamTrackingTitle(String name) {
    return '$name è in arrivo';
  }

  @override
  String get honamTrackingWaiting => 'Posizione non ancora ricevuta.';

  @override
  String honamTrackingDistance(String km) {
    return 'A $km km da te';
  }

  @override
  String honamTrackingUpdated(String minutes) {
    return 'Aggiornato $minutes min fa';
  }

  @override
  String get honamTrackingStale => 'Posizione non aggiornata';

  @override
  String get honamTrackingShowMap => 'Vedi sulla mappa';

  @override
  String get honamTrackingMapDataSaver => 'Vedi sulla mappa (consuma dati)';

  @override
  String get assimeFavoritesAlerts => 'Preferiti e avvisi';

  @override
  String get assimeFavorites => 'Preferiti';

  @override
  String get assimeAlerts => 'Avvisi';

  @override
  String get assimeNoFavorites => 'Nessun preferito';

  @override
  String get assimeFavoritesHint =>
      'Tocca il cuore di un annuncio per tenerlo qui.';

  @override
  String get assimeAddFavorite => 'Aggiungi ai preferiti';

  @override
  String get assimeRemoveFavorite => 'Rimuovi dai preferiti';

  @override
  String get assimeNewAlert => 'Nuovo avviso';

  @override
  String get assimeAlertQuery => 'Cosa cerchi';

  @override
  String get assimeAlertMaxPrice => 'Prezzo massimo (facoltativo)';

  @override
  String get assimeAlertNote =>
      'Ti avvisiamo quando un annuncio corrisponde. L\'avviso legge solo gli annunci, mai i tuoi messaggi.';

  @override
  String get assimeNoAlerts => 'Nessun avviso per ora.';

  @override
  String assimeAlertUpTo(String price) {
    return 'fino a $price FCFA';
  }

  @override
  String assimeAlertMatches(String count) {
    return '$count annuncio/i trovato/i';
  }

  @override
  String get assimeSponsored => 'Sponsorizzato';

  @override
  String get assimeWhyTitle => 'Perché vedo questo';

  @override
  String get assimeWhyNotSponsored => 'Questo annuncio non è più in evidenza.';

  @override
  String get assimeReportTitle => 'Resoconto della promozione';

  @override
  String get assimeReportEmpty =>
      'Ancora nessuna promozione per questo annuncio.';

  @override
  String assimeReportPeriod(String days, String start, String end) {
    return '$days giorni · dal $start al $end';
  }

  @override
  String assimeReportImpressions(String count) {
    return 'Mostrato in cima ai risultati: $count volte';
  }

  @override
  String assimeReportStatusViews(String count) {
    return 'Visto negli stati: $count volte';
  }

  @override
  String assimeReportContacts(String count) {
    return 'Persone che ti hanno contattato: $count';
  }

  @override
  String get assimeStatusPending =>
      'Posto negli stati: in revisione dalla moderazione';

  @override
  String get assimeStatusRejected =>
      'Posto negli stati rifiutato dalla moderazione';

  @override
  String get koryKindTontine => 'Tontina';

  @override
  String get koryFieldStake => 'Quota di ciascuno per turno (FCFA)';

  @override
  String get koryRotation => 'Ordine dei turni';

  @override
  String get koryRotationHint =>
      'Trascina per ordinare. L\'ordine si fissa all\'apertura e non cambia più.';

  @override
  String get koryRemoveFromRotation => 'Rimuovi dalla tontina';

  @override
  String get koryNeedRotation =>
      'Una tontina richiede almeno due partecipanti.';

  @override
  String get koryTontineNote =>
      'A ogni turno, ciascuno invia la quota al conto Mobile Money del beneficiario, che conferma quanto ricevuto. Pokou non tocca mai il denaro.';

  @override
  String get koryRounds => 'I turni';

  @override
  String koryRoundNumber(String number) {
    return 'Turno $number';
  }

  @override
  String koryRoundConfirmed(String confirmed, String expected) {
    return '$confirmed confermati su $expected';
  }

  @override
  String get koryNextRound => 'Passa al turno successivo';

  @override
  String get koryNextRoundBody =>
      'Il turno in corso termina. Le quote già dichiarate restano da confermare dal suo beneficiario.';

  @override
  String get koryLastRoundBody =>
      'Era l\'ultimo turno: la tontina sarà chiusa. Il registro resta consultabile.';

  @override
  String get welcomeStart => 'Inizia';

  @override
  String get authAcceptAndContinue => 'Accetta e continua';

  @override
  String get authAcceptNotice =>
      'Toccando «Accetta e continua», accetti le condizioni d\'uso e l\'informativa sulla privacy e dichiari di avere l\'età richiesta.';

  @override
  String get deleteAccountTitle => 'Elimina il mio account';

  @override
  String get deleteAccountWarning => 'Questa azione è definitiva.';

  @override
  String get deleteAccountRemovedTitle => 'Cosa viene eliminato';

  @override
  String get deleteAccountRemovedProfile =>
      'Il tuo profilo, la tua foto e il tuo backup';

  @override
  String get deleteAccountRemovedChats => 'Le tue chat su questo telefono';

  @override
  String get deleteAccountRemovedBadge =>
      'Il tuo badge, senza rimborso del mese in corso';

  @override
  String get deleteAccountKeptTitle => 'Cosa rimane';

  @override
  String get deleteAccountKeptMessages =>
      'I messaggi già ricevuti dai tuoi contatti';

  @override
  String get deleteAccountKeptProof =>
      'Le tracce della modalità prova presso gli altri partecipanti';

  @override
  String get deleteAccountKeptKory =>
      'Il registro delle collette Kory, che non si cancella';

  @override
  String get deleteAccountConfirmLabel => 'Conferma il tuo numero';

  @override
  String get deleteAccountMismatch =>
      'Questo numero non corrisponde al tuo account.';

  @override
  String get deleteAccountFailed => 'Eliminazione non riuscita. Riprova.';

  @override
  String get helpTitle => 'Aiuto e supporto';

  @override
  String get helpSearchHint => 'Cerca nell\'aiuto';

  @override
  String get helpAskBaba => 'Chiedi a Baba';

  @override
  String get helpAskBabaSub => 'L\'assistente IA risponde subito';

  @override
  String get helpFaqTitle => 'Domande frequenti';

  @override
  String get helpQMoney => 'Pokou tocca i miei soldi?';

  @override
  String get helpAMoney =>
      'No. Collette, farmacie e corrieri si pagano da conto Mobile Money a conto Mobile Money. Pokou non trattiene mai i tuoi soldi.';

  @override
  String get helpQProof => 'Come funziona la modalità prova?';

  @override
  String get helpAProof =>
      'Attivata da un titolare di Pokou certificato, mantiene visibili, barrati, i messaggi eliminati o modificati. È sempre indicata in cima alla chat.';

  @override
  String get helpQSms => 'Non ricevo il codice SMS';

  @override
  String get helpASms =>
      'Controlla il numero e la rete, poi attendi la fine del conto alla rovescia per richiedere un codice. Pokou non ti chiederà mai questo codice, né per messaggio né per chiamata.';

  @override
  String get helpQCourier => 'Come entrare in Win Pokou?';

  @override
  String get helpACourier =>
      'In Altro, apri la scheda Win Pokou: identità, zone, conto Mobile Money e regole d\'oro. Win Pokou apre città per città.';

  @override
  String get helpQScam => 'Come riconoscere una truffa?';

  @override
  String get helpAScam =>
      'Diffida di chi chiede un codice SMS, il tuo PIN o un pagamento urgente. Pokou non lo fa mai. Blocca e segnala il contatto.';

  @override
  String get helpSupport => 'Scrivi al supporto';

  @override
  String get helpSupportSub => 'Risposta nell\'app';

  @override
  String get helpReport => 'Segnala un problema';

  @override
  String get supportContactIntro =>
      'Fai la tua domanda: il team Pokou ti risponde qui, nell’app.';

  @override
  String get supportMessageHint => 'Il tuo messaggio';

  @override
  String get supportSend => 'Invia';

  @override
  String get supportSent => 'Messaggio inviato all’assistenza.';

  @override
  String get supportMyRequests => 'Le mie richieste';

  @override
  String get supportNoRequests => 'Nessuna richiesta per ora.';

  @override
  String get supportStatusOpen => 'In attesa';

  @override
  String get supportStatusAnswered => 'Risposta inviata';

  @override
  String get supportStatusClosed => 'Chiusa';

  @override
  String get supportKindQuestion => 'Domanda all’assistenza';

  @override
  String get supportKindProblem => 'Problema segnalato';

  @override
  String get supportReplyLabel => 'Risposta del team';

  @override
  String supportSentOn(String date) {
    return 'Inviata il $date';
  }

  @override
  String get supportTooShort => 'Scrivi almeno 10 caratteri.';

  @override
  String get supportTooMany =>
      'Hai già inviato diverse richieste. Il team ci sta lavorando: riprova più tardi.';

  @override
  String get supportFailed =>
      'Invio non riuscito. Controlla la connessione e riprova.';

  @override
  String get supportLoadFailed => 'Impossibile caricare le tue richieste.';

  @override
  String get supportProblemIntro =>
      'Dicci cosa non funziona: se ne occupa il team Pokou.';

  @override
  String get supportCategoryLabel => 'Categoria';

  @override
  String get supportCategoryAccount => 'Account e accesso';

  @override
  String get supportCategoryMessages => 'Messaggi';

  @override
  String get supportCategoryCalls => 'Chiamate';

  @override
  String get supportCategoryNotifications => 'Notifiche';

  @override
  String get supportCategoryCrash => 'L’app si chiude o si blocca';

  @override
  String get supportCategoryOther => 'Altro';

  @override
  String get supportDescriptionLabel => 'Descrizione';

  @override
  String get supportDescriptionHint => 'Cos’è successo? Cosa ti aspettavi?';

  @override
  String get supportScreenshotAdd => 'Aggiungi uno screenshot';

  @override
  String get supportScreenshotOptional => 'Facoltativo';

  @override
  String get supportScreenshotRemove => 'Rimuovi';

  @override
  String get supportDiagnosticsNote =>
      'Vengono allegati la versione dell’app e il sistema del tuo telefono, nient’altro. I tuoi messaggi restano cifrati: il team non li vede.';

  @override
  String get supportProblemSentTitle => 'Grazie, è stato inviato';

  @override
  String get supportProblemSentBody =>
      'Il team Pokou esaminerà la tua segnalazione. Puoi seguirla in «Scrivi all’assistenza».';

  @override
  String get supportDone => 'Fatto';

  @override
  String get helpNoResult => 'Nessuna domanda corrisponde. Chiedi a Baba.';

  @override
  String get aboutTitle => 'Informazioni su Pokou';

  @override
  String aboutVersion(String version) {
    return 'Versione $version';
  }

  @override
  String get aboutTagline => 'La super app panafricana';

  @override
  String get aboutIntro =>
      'Pokou riunisce le tue conversazioni, la tua comunità e i tuoi servizi quotidiani in un’unica app. Puoi chattare, fare collette di gruppo, farti consegnare i medicinali e comprare o vendere vicino a te.\n\nPokou nasce dalle nostre culture africane ed è fatta per tutti i popoli del mondo. È per tutti.';

  @override
  String get aboutNamesTitle => 'Il senso dei nostri nomi';

  @override
  String get aboutPokou => 'un nome baoulé';

  @override
  String get aboutKory => 'la conchiglia cauri';

  @override
  String get aboutHonam => '«aiutami», in ewe';

  @override
  String get aboutAssime => '«al mercato», in ewe';

  @override
  String get aboutKimia => '«la pace» in lingala';

  @override
  String get aboutKomi => 'indica in ewe i nati di sabato.';

  @override
  String get aboutNanaOhene =>
      'pronunciato «Nana Ohini» in akan (Ghana), significa «il nonno, il saggio»';

  @override
  String get aboutNanaOhemaa =>
      'significa «la regina madre, la nonna, l’antenata»';

  @override
  String get aboutNana => 'è un titolo reale che significa «vostra altezza».';

  @override
  String get aboutWetri => '«mese», in ewe';

  @override
  String get aboutEpe => '«anno», in ewe';

  @override
  String get aboutNextNames =>
      'Anche i nostri prossimi servizi porteranno nomi di lingue africane.';

  @override
  String get aboutCommitmentTitle => 'Il nostro impegno';

  @override
  String get aboutCommitmentBody =>
      'Pokou è un ecosistema di servizi digitali gestito da P & ASSOCIÉS.\n\nPokou non emette moneta elettronica, non gestisce conti di pagamento e non custodisce fondi. I tuoi pagamenti partono direttamente dal tuo conto Mobile Money tramite prestatori di servizi di pagamento autorizzati.\n\nHONAM non vende medicinali. Facilita l’invio delle tue ricette e organizza la consegna, sotto la responsabilità del tuo farmacista.';

  @override
  String get aboutContactTitle => 'Contattaci';

  @override
  String get aboutContactSupport => 'Assistenza clienti';

  @override
  String get aboutContactGeneral => 'Contatto';

  @override
  String get aboutContactPrivacy => 'Protezione dei dati';

  @override
  String get aboutContactPhone => 'Telefono e Pokou';

  @override
  String get aboutLicenses => 'Licenze del software libero';

  @override
  String get legalEssentials => 'L\'essenziale';

  @override
  String get legalFullText => 'Testo completo';

  @override
  String get termsE1 =>
      'Pokou non tocca mai il denaro: collette, farmacie e corrieri si pagano da conto Mobile Money a conto Mobile Money.';

  @override
  String get termsE2 =>
      'La modalità prova conserva traccia dei messaggi eliminati, ed è sempre indicato.';

  @override
  String get termsE3 => 'Honam non è un servizio di emergenza.';

  @override
  String get termsE4 =>
      'I badge a pagamento si disdicono in qualsiasi momento.';

  @override
  String get privacyE1 =>
      'Il tuo numero non viene mai mostrato a un venditore né a un corriere.';

  @override
  String get privacyE2 =>
      'Pokou non legge i tuoi messaggi. Una segnalazione invia al supporto solo gli ultimi 5.';

  @override
  String get privacyE3 =>
      'La posizione del corriere non viene conservata dopo la consegna.';

  @override
  String get privacyE4 =>
      'Gli annunci sponsorizzati sono mirati per città, mai a partire dai tuoi messaggi.';

  @override
  String get languageNote =>
      'La lingua dell\'app non cambia quella dei tuoi messaggi. I nomi Pokou, Kory, Honam e Assimé restano gli stessi in tutte le lingue.';

  @override
  String get securityPinWarning =>
      'Pokou non ti chiederà mai il PIN né il codice SMS, né per messaggio né per chiamata.';

  @override
  String get statusReplyPrivate =>
      'La tua risposta arriva in privato, nella vostra chat a due.';

  @override
  String get statusViewersNote =>
      'Solo tu vedi questo elenco. Le risposte arrivano in privato, nelle tue chat.';

  @override
  String get statusWhoSees => 'Chi vede i miei stati';

  @override
  String get attachCompressNote =>
      'Foto e video vengono compressi prima dell\'invio per risparmiare dati.';

  @override
  String get otpTitle => 'Inserisci il codice';

  @override
  String get pinForgot => 'PIN dimenticato?';

  @override
  String get pinTitle => 'Il tuo PIN';

  @override
  String statusReplyHint(String name) {
    return 'Rispondi a $name…';
  }

  @override
  String get statusReplyQuote => '↩ In risposta al tuo stato';

  @override
  String get statusReplySent => 'Risposta inviata in privato.';

  @override
  String get changeNumberTitle => 'Cambia numero';

  @override
  String get changeNumberOld => 'Numero precedente';

  @override
  String get changeNumberNew => 'Nuovo numero';

  @override
  String get changeNumberNotify => 'Avvisa i miei contatti';

  @override
  String get changeNumberNotifyAll => 'Tutti i miei contatti';

  @override
  String get changeNumberNotifyChatted => 'Chi ha chattato con me';

  @override
  String get changeNumberNotifyNone => 'Nessuno';

  @override
  String get changeNumberNotifyNoneSub =>
      'I tuoi gruppi vengono sempre avvisati';

  @override
  String get changeNumberInfo =>
      'Il tuo account, le chat, il badge Pokou certificato e le collette Kory ti seguono. Un codice viene inviato al nuovo numero.';

  @override
  String get changeNumberKoryWarning =>
      'Se raccogli una colletta, il numero di raccolta non cambia da solo: modificalo in Kory, i membri saranno avvisati.';

  @override
  String get changeNumberSendCode => 'Invia il codice';

  @override
  String get changeNumberCodeLabel => 'Codice ricevuto via SMS';

  @override
  String get changeNumberConfirm => 'Conferma la modifica';

  @override
  String get changeNumberDone => 'Il tuo numero è stato cambiato.';

  @override
  String get pinForgotIntro => 'Senza il PIN, recuperi il tuo account così:';

  @override
  String get pinForgotWait => 'Attendi 7 giorni';

  @override
  String get pinForgotWaitSub =>
      'Poi accedi senza PIN con il codice SMS, purché tu mantenga il numero';

  @override
  String get pinForgotWarning =>
      'Il ritardo di 7 giorni impedisce a chi ha rubato la tua SIM di prendere subito il tuo account.';

  @override
  String get pinForgotMeanwhile =>
      'Durante l\'attesa, i tuoi contatti continuano a vederti e i messaggi ti aspettano.';

  @override
  String get pinForgotContinue => 'Continua';

  @override
  String pinForgotScheduled(String date) {
    return 'Fatto. Dal $date, basterà il codice SMS per accedere.';
  }

  @override
  String get groupDelete => 'Elimina il gruppo';

  @override
  String groupDeleteTitle(String name) {
    return 'Eliminare «$name»?';
  }

  @override
  String get groupDeleteBody =>
      'Il gruppo scompare per tutti i membri, con i suoi messaggi. È definitivo.';

  @override
  String get groupDeleteFailed => 'Eliminazione non riuscita — riprova.';

  @override
  String get groupManageTitle => 'Gestisci il gruppo';

  @override
  String get groupManageSubtitle =>
      'Autorizzazioni, nuovi membri, messaggi effimeri';

  @override
  String get groupPermissions => 'Autorizzazioni';

  @override
  String get groupEditInfoSetting => 'Modifica nome e foto';

  @override
  String get groupSendSetting => 'Invia messaggi';

  @override
  String get groupApproveSetting => 'Approva nuovi membri';

  @override
  String get groupApproveSettingSub =>
      'Un amministratore approva ogni ingresso tramite link';

  @override
  String get groupAllMembers => 'Tutti i membri';

  @override
  String get groupDisappearing => 'Messaggi effimeri';

  @override
  String get groupDisappearingOff => 'Disattivati';

  @override
  String get groupDisappearing24h => '24 ore';

  @override
  String get groupDisappearing7d => '7 giorni';

  @override
  String get groupDisappearing90d => '90 giorni';

  @override
  String get groupJoinRequests => 'Richieste di ingresso';

  @override
  String get groupNoJoinRequest => 'Nessuna richiesta in attesa.';

  @override
  String get groupApprove => 'Accetta';

  @override
  String get groupReject => 'Rifiuta';

  @override
  String get groupJoinPending =>
      'Richiesta inviata: un amministratore deve approvare il tuo ingresso.';

  @override
  String get groupSettingsSaveFailed => 'Impostazione non salvata — riprova.';

  @override
  String get groupLeaveKoryNote =>
      'Lasciare il gruppo non elimina la colletta in corso: i tuoi contributi restano nel registro Kory.';

  @override
  String get messageWaiting => 'In attesa di questo messaggio…';

  @override
  String get messageUnavailable => 'Questo messaggio non è più disponibile';

  @override
  String get messageWaitingTitle => 'In attesa di questo messaggio';

  @override
  String get messageWaitingHelp =>
      'Questo messaggio è crittografato end-to-end e il tuo telefono non è riuscito ad aprirlo, ad esempio dopo una reinstallazione. Pokou ha chiesto al mittente di rinviartelo: apparirà appena il suo telefono sarà connesso.';

  @override
  String get messageUnavailableHelp =>
      'Il mittente non può più rinviare questo messaggio: non lo ha più sul telefono, oppure non eri ancora nel gruppo quando è stato scritto. Puoi chiedergli di riscriverlo.';

  @override
  String get messageWaitingRetry => 'Richiedi di nuovo';

  @override
  String get callWaitingNotice =>
      'Sei già in chiamata. Rifiuta per mantenerla; accetta per terminarla.';

  @override
  String get callEndAndAccept => 'Termina e accetta';

  @override
  String get koryOverline => 'Risparmio solidale';

  @override
  String koryActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count attive',
      one: '1 attiva',
    );
    return '$_temp0';
  }

  @override
  String get searchIntro =>
      'Cerca nei tuoi messaggi, canali e annunci di Assimé.';

  @override
  String get searchRecent => 'Ricerche recenti';

  @override
  String get homeTagline => 'Tutto ciò che conta, in un unico posto.';

  @override
  String get homeWhatToDo => 'Cosa vuoi fare?';

  @override
  String get homeInProgress => 'In corso';

  @override
  String get homeKoryPitch =>
      'Raccogli con altri per un progetto, un evento o una tontina.';

  @override
  String get homeHonamPitch =>
      'Invia la ricetta e ricevi i preventivi delle farmacie vicine.';

  @override
  String get homeAssimeTitle => 'Assimé';

  @override
  String get homeAssimeSubtitle => 'Annunci';

  @override
  String get homeAssimePitch => 'Compra e vendi vicino a te, in tutta fiducia.';

  @override
  String get homeAssimeCta => 'Vedi annunci';

  @override
  String get koryPledgeTitle => 'Mi impegno';

  @override
  String koryPledgeSubtitleDue(Object date, Object title) {
    return '$title · chiude il $date';
  }

  @override
  String get koryPledgeStart => 'Importo iniziale';

  @override
  String get koryPledgeDailyToggle => 'Aggiungi un importo giornaliero';

  @override
  String get koryPledgeDailyToggleSub =>
      'Aggiunto ogni giorno al tuo impegno, fino alla chiusura';

  @override
  String get koryPledgePerDay => 'Importo al giorno';

  @override
  String get koryPledgeStartRow => 'Partenza';

  @override
  String koryPledgeDailyRow(Object amount, Object days) {
    return '$amount × $days giorni';
  }

  @override
  String koryPledgeTotalAt(Object date) {
    return 'Totale impegnato al $date';
  }

  @override
  String get koryPledgeEditableNotice =>
      'Puoi modificare il tuo impegno per 8 ore. Poi diventa definitivo: entra nel registro e il collettore lo vede.';

  @override
  String get koryPledgeConfirm => 'Conferma il mio impegno';

  @override
  String get koryPledgeNeedDue =>
      'Un importo giornaliero richiede una data di fine.';

  @override
  String get koryMyPledgeTitle => 'Il mio impegno';

  @override
  String koryEditableFor(Object duration) {
    return 'Modificabile ancora per $duration';
  }

  @override
  String koryFirmToday(Object time) {
    return 'Diventa definitivo oggi alle $time';
  }

  @override
  String koryFirmOn(Object date, Object time) {
    return 'Diventa definitivo il $date alle $time';
  }

  @override
  String get koryDailyRow => 'Importo giornaliero';

  @override
  String koryPerDay(Object amount) {
    return '$amount al giorno';
  }

  @override
  String get koryPledgeEdit => 'Modifica il mio impegno';

  @override
  String get koryTimelineSaved => 'Impegno registrato';

  @override
  String get koryTimelineEditable => 'Modificabile per 8 ore';

  @override
  String koryTimelineUntil(Object time) {
    return 'Fino alle $time · il collettore non lo vede ancora';
  }

  @override
  String get koryTimelineFirm => 'Impegno definitivo';

  @override
  String get koryTimelineFirmSub => 'Nel registro, visibile al collettore';

  @override
  String get koryPayNowOrLater =>
      'Puoi versare subito o attendere la chiusura: Pokou ti ricorderà quanto resta da versare.';

  @override
  String get koryPayNow => 'Versa ora';

  @override
  String koryFirmSince(Object date) {
    return 'Definitivo dal $date';
  }

  @override
  String get koryPaidConfirmed => 'Versato e confermato';

  @override
  String get koryRemainingToPay => 'Resta da versare';

  @override
  String koryNextDailyAdd(Object amount) {
    return 'Prossima aggiunta giornaliera: domani, +$amount';
  }

  @override
  String get koryFirmNotice =>
      'Un impegno definitivo non si modifica più. In caso di imprevisti, scrivi al collettore: solo lui può annullarlo, e viene annotato nel registro.';

  @override
  String koryPayAmount(Object amount) {
    return 'Versa $amount';
  }

  @override
  String koryWriteTo(Object name) {
    return 'Scrivi a $name';
  }

  @override
  String koryMyPledgeTotal(Object amount) {
    return 'Impegnato: $amount';
  }

  @override
  String get koryContestedTitle => 'Contributo contestato';

  @override
  String koryContestedHead(Object name) {
    return '$name non ha riscontrato il tuo invio';
  }

  @override
  String koryContestedDeclared(Object amount, Object time) {
    return '$amount dichiarati alle $time';
  }

  @override
  String koryContestedReason(Object reason) {
    return 'Motivo: «$reason»';
  }

  @override
  String get koryCheckReference => 'Verifica il riferimento';

  @override
  String get koryAddSmsCapture => 'Aggiungi uno screenshot dell’SMS';

  @override
  String get koryContestedOperatorNotice =>
      'Se hai inviato a un altro numero, solo il tuo operatore può recuperare il denaro: non passa mai da Pokou.';

  @override
  String get koryResubmitted =>
      'Rinviato al collettore per una nuova verifica.';

  @override
  String get koryRejectReasonTitle => 'Perché non l’hai ricevuto?';

  @override
  String get koryRejectReasonHint =>
      'Es. Nulla ricevuto sul mio conto Mobile Money a quell’ora.';

  @override
  String get koryFinishTitle => 'Fine della raccolta';

  @override
  String koryFinishSubtitle(Object title) {
    return '$title · vista del collettore';
  }

  @override
  String get koryFinishDueNotice =>
      'La data di fine è arrivata: tocca a te chiudere o prolungare.';

  @override
  String get koryEngaged => 'Impegnato';

  @override
  String koryParticipantsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partecipanti',
      one: '1 partecipante',
    );
    return '$_temp0';
  }

  @override
  String get koryConfirmedLabel => 'Confermato';

  @override
  String koryOnGoal(Object amount) {
    return 'su $amount';
  }

  @override
  String get koryToConfirmLabel => 'Da confermare';

  @override
  String koryDeclarationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dichiarazioni',
      one: '1 dichiarazione',
    );
    return '$_temp0';
  }

  @override
  String get koryWhatDoYouDo => 'Cosa fai?';

  @override
  String get koryCloseCollect => 'Chiudi la raccolta';

  @override
  String get koryCloseCollectSub =>
      'Ognuno riceve quanto gli resta da versare, e il link al suo conto Mobile Money';

  @override
  String get koryExtend => 'Prolunga';

  @override
  String koryExtendSub(Object date) {
    return 'Nuova data di fine: $date · gli impegni restano definitivi';
  }

  @override
  String get koryFinishJournalNote =>
      'I partecipanti ricevono una notifica. Il registro conserva la data e la tua scelta.';

  @override
  String koryCloseAndNotify(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chiudi e avvisa i $count partecipanti',
      one: 'Chiudi e avvisa il partecipante',
    );
    return '$_temp0';
  }

  @override
  String koryExtendTo(Object date) {
    return 'Prolunga fino al $date';
  }

  @override
  String get koryFinishCta => 'Chiudi o prolunga';

  @override
  String get koryClosedTitle => 'Raccolta chiusa';

  @override
  String koryClosedSubtitle(Object title) {
    return '$title · vista del partecipante';
  }

  @override
  String koryClosedBody(Object date, Object name) {
    return '$name ha chiuso la raccolta il $date. Ti resta da versare il resto del tuo impegno.';
  }

  @override
  String get koryAlreadyConfirmed => 'Già confermato';

  @override
  String get koryToPay => 'Da versare';

  @override
  String get korySendTo => 'Invia a';

  @override
  String koryReferenceToGive(Object reference) {
    return 'Riferimento da indicare $reference';
  }

  @override
  String get koryCopyReference => 'Copia il riferimento';

  @override
  String koryPayFromWallet(Object amount) {
    return 'Versa $amount dal mio conto Mobile Money';
  }

  @override
  String get koryAlreadySent => 'Ho già inviato';

  @override
  String get notifCenterTitle => 'Notifiche';

  @override
  String get notifReadAll => 'Segna tutto come letto';

  @override
  String get notifToday => 'Oggi';

  @override
  String get notifYesterday => 'Ieri';

  @override
  String get notifEarlier => 'Prima';

  @override
  String get notifMessagesElsewhere =>
      'I messaggi non compaiono qui: restano in Chat.';

  @override
  String get notifEmpty => 'Ancora nessuna notifica.';

  @override
  String get notifServiceCertified => 'Pokou certificato';

  @override
  String get notifSettings => 'Impostazioni notifiche';

  @override
  String get certPausedTitle => 'Badge in pausa';

  @override
  String certPausedBody(Object days, Object due, Object since) {
    return 'Il pagamento del $due non è andato a buon fine. Il tuo badge è nascosto dal $since, dopo $days giorni di tolleranza.';
  }

  @override
  String get certWhatRemains => 'Cosa resta';

  @override
  String get certRemainsChats => 'Le tue chat e i tuoi contatti';

  @override
  String get certRemainsTraces =>
      'Le tracce già registrate dalla modalità prova';

  @override
  String get certWhatPaused => 'Cosa è in pausa';

  @override
  String get certPausedBadge => 'Il badge e il nome verificato';

  @override
  String get certPausedProof =>
      'La modalità prova dei nuovi messaggi e l’esportazione datata';

  @override
  String get certPausedWallet =>
      'Il pagamento avviene dal tuo conto Mobile Money. Se il saldo era insufficiente, ricaricalo e riprova.';

  @override
  String certPausedPay(Object amount) {
    return 'Paga $amount e mostra di nuovo il mio badge';
  }

  @override
  String get certChangePlan => 'Cambia formula';

  @override
  String get annSoldTitle => 'Segna come venduto';

  @override
  String get annSoldWho =>
      'A chi l’hai venduto? Questa persona potrà valutare la transazione.';

  @override
  String annSoldDiscussionOf(Object date) {
    return 'Chat del $date';
  }

  @override
  String get annSoldOutside => 'Qualcuno fuori da Pokou';

  @override
  String get annSoldOutsideSub =>
      'Nessuna valutazione possibile per questa vendita';

  @override
  String get annSoldFinalPrice => 'Prezzo finale';

  @override
  String get annSoldPriceHelp => 'Visibile solo a te e all’acquirente';

  @override
  String get annSoldConfirm => 'Conferma la vendita';

  @override
  String get annSoldBadge => 'Venduto';

  @override
  String get annSoldDone => 'Vendita registrata.';

  @override
  String get annRateTitle => 'Valuta la transazione';

  @override
  String get annRateHow => 'Com’è andata la tua transazione?';

  @override
  String get annRate1 => 'Deludente';

  @override
  String get annRate2 => 'Così così';

  @override
  String get annRate3 => 'Corretto';

  @override
  String get annRate4 => 'Molto bene';

  @override
  String get annRate5 => 'Eccellente';

  @override
  String annRateStars(Object count) {
    return '$count stelle su 5';
  }

  @override
  String get annRateWentWell => 'Cosa è andato bene';

  @override
  String get annTagAsDescribed => 'Conforme all’annuncio';

  @override
  String get annTagPunctual => 'Puntuale';

  @override
  String get annTagFairPrice => 'Prezzo rispettato';

  @override
  String get annTagFriendly => 'Gentile';

  @override
  String get annTagCommunication => 'Buona comunicazione';

  @override
  String get annRateComment => 'La tua opinione (facoltativa)';

  @override
  String get annRateNotice =>
      'La tua opinione mostra il tuo nome e l’iniziale del cognome. Solo una vendita confermata dal venditore può essere valutata, una sola volta.';

  @override
  String get annRatePublish => 'Pubblica la mia opinione';

  @override
  String get annRatePublished => 'Grazie, la tua opinione è pubblicata.';

  @override
  String get annRateAlready => 'Hai già valutato questa vendita.';

  @override
  String annRateSubtitle(Object product, Object seller) {
    return '$seller · $product';
  }

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupWhere => 'Pokou, cifrato sul tuo telefono';

  @override
  String get backupLast => 'Ultimo backup';

  @override
  String get backupContent => 'Contenuto';

  @override
  String backupContentValue(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chat',
      one: '1 chat',
    );
    return '$_temp0 · $size';
  }

  @override
  String get backupNever => 'Mai';

  @override
  String get backupExplain =>
      'Le tue chat sono cifrate su questo telefono con la tua password prima di essere inviate. Senza di essa nessuno può leggerle, nemmeno Pokou: conservala con cura.';

  @override
  String get backupSetPassword => 'Scegli una password';

  @override
  String get backupChangePassword => 'Cambia la password';

  @override
  String get backupPasswordLabel => 'Password del backup';

  @override
  String get backupPasswordConfirm => 'Conferma la password';

  @override
  String get backupPasswordTooShort => 'Almeno 8 caratteri.';

  @override
  String get backupPasswordMismatch => 'Le due password non corrispondono.';

  @override
  String get backupNow => 'Esegui backup ora';

  @override
  String get backupDone => 'Backup completato.';

  @override
  String get backupDaily =>
      'Un backup viene fatto ogni giorno all’apertura di Pokou.';

  @override
  String get backupDelete => 'Elimina il backup';

  @override
  String get backupFailed => 'Il backup non è riuscito. Riprova.';

  @override
  String welcomeBackBaba(Object name) {
    return 'Bentornato, $name! Ho ritrovato il tuo account e il tuo backup. I tuoi gruppi, le raccolte Kory e il badge ti seguono.';
  }

  @override
  String get welcomeBackOrder =>
      'Prima le chat e lo stato della modalità prova; foto e video dopo, con il Wi-Fi.';

  @override
  String get welcomeBackOldPhone =>
      'Il tuo vecchio telefono verrà disconnesso.';

  @override
  String get welcomeBackRestore => 'Ripristina';

  @override
  String get welcomeBackSkip => 'Continua senza ripristinare';

  @override
  String get restoreWrongPassword =>
      'Questa password non corrisponde al backup.';

  @override
  String get restoreCardTitle => 'Ripristino delle tue chat';

  @override
  String restoreCardBody(Object done, Object total) {
    return '$done chat su $total. Foto e video dopo, con il Wi‑Fi.';
  }

  @override
  String get restoreDone => 'Le tue chat sono tornate.';

  @override
  String get koryParticipantsTitle => 'Partecipanti';

  @override
  String koryStepOf(Object step, Object title, Object total) {
    return '$title · passo $step di $total';
  }

  @override
  String get koryLastName => 'Cognome';

  @override
  String get koryFirstName => 'Nome';

  @override
  String get koryPhoneField => 'Numero';

  @override
  String get koryAddParticipant => 'Aggiungi';

  @override
  String koryAddedCount(Object count) {
    return 'Aggiunti · $count';
  }

  @override
  String get koryFromContacts => 'Dai miei contatti';

  @override
  String get koryOnPokou => 'Su Pokou';

  @override
  String get koryInvitedChip => 'Invitato/a';

  @override
  String get koryCollectorChip => 'Collettore';

  @override
  String koryRemoveParticipant(Object name) {
    return 'Rimuovi $name';
  }

  @override
  String get koryInviteNote =>
      'Senza Pokou, la persona riceve un SMS di invito. Resta «Invitata» fino all’iscrizione, poi si impegna come gli altri.';

  @override
  String koryContinueWith(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Continua con $count partecipanti',
      one: 'Continua con 1 partecipante',
      zero: 'Continua senza partecipanti',
    );
    return '$_temp0';
  }

  @override
  String get koryInvalidPhone => 'Questo numero non è valido.';

  @override
  String get storageManage => 'Gestisci lo spazio';

  @override
  String get storageBigFiles => 'File oltre 5 MB';

  @override
  String get storageAutoDownload => 'Download automatico';

  @override
  String get storageOnWifi => 'In Wi-Fi';

  @override
  String get autoDownloadNone => 'Niente';

  @override
  String get autoDownloadPhotos => 'Foto';

  @override
  String get autoDownloadPhotosVideos => 'Foto e video';

  @override
  String get autoDownloadAll => 'Tutto';

  @override
  String get storageCallSaver => 'Risparmia dati durante le chiamate';

  @override
  String get storageCallSaverSub => 'Qualità ridotta, chiamata più stabile';

  @override
  String storagePokouUses(Object size) {
    return 'Pokou · $size';
  }

  @override
  String get storageOtherDiscussion => 'Altri file';

  @override
  String get callReconnecting => 'Riconnessione…';

  @override
  String get homeSearchEverything =>
      'Cerca un contatto, un servizio, un annuncio';

  @override
  String get homeBabaTitle => 'Ti serve una mano?';

  @override
  String get homeBabaSub => 'Chiedi a Baba, al resto pensa lui.';

  @override
  String homeAlertsActive(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avvisi attivi',
      one: '1 avviso attivo',
    );
    return '$_temp0';
  }

  @override
  String homeSeeAllUnread(Object count) {
    return 'Vedi tutto ($count non letti)';
  }

  @override
  String get homeServicesSub =>
      'Servizi semplici, pensati per la tua quotidianità.';

  @override
  String get homeKoryOverline => 'RACCOLTE E TONTINE';

  @override
  String get homeHonamOverline => '«AIUTAMI»';

  @override
  String get homeAssimeOverline => '«AL MERCATO»';

  @override
  String get homeKoryInProgress => 'KORY • RACCOLTA';

  @override
  String get homeHonamInProgress => 'HONAM • SALUTE';

  @override
  String get homeKoryNoMoney => 'Pokou non tocca il denaro';

  @override
  String get discussionsStatusesNews => 'STATI E NOVITÀ';

  @override
  String get statusMyStatus => 'Il mio stato';

  @override
  String get babaAlwaysThere =>
      'Sempre qui per tradurre, riassumere o rispondere alle tue domande.';

  @override
  String get koryHeadline => 'Kory · La conchiglia cauri';

  @override
  String get koryWalletChip => 'DA CONTO MOBILE MONEY A CONTO MOBILE MONEY';

  @override
  String get koryNeverTouches =>
      'Pokou non tocca mai il tuo denaro. I contributi passano direttamente da conto Mobile Money a conto Mobile Money, senza intermediari.';

  @override
  String get koryMonthActivity => 'ATTIVITÀ DEL MESE';

  @override
  String get backupDestTitle => 'Dove salvare';

  @override
  String get backupDestDrive => 'Google Drive';

  @override
  String get backupDestDriveSub =>
      'Sul tuo account Google, in una cartella nascosta che solo Pokou può leggere';

  @override
  String get backupDestPokou => 'Pokou';

  @override
  String get backupGoogleAccount => 'Account Google';

  @override
  String get backupChangeAccount => 'Cambia account';

  @override
  String get backupNoAccount => 'Nessun account scelto';

  @override
  String backupWhereDrive(Object email) {
    return 'Google Drive · $email';
  }

  @override
  String get restoreFindDrive => 'Trova il mio backup su Google Drive';

  @override
  String get restoreNoDrive => 'Nessun backup Pokou su questo account Google.';

  @override
  String get restoreWelcomeNoBackup =>
      'Bentornato! Se hai salvato le tue chat su Google Drive, ritrovale qui.';

  @override
  String get marketPriceInvalid =>
      'Questo prezzo non è valido. Scrivi solo l\'importo, per esempio 5000.';

  @override
  String get marketPublishFailed =>
      'Impossibile pubblicare l\'annuncio. Non hai perso nulla: controlla la connessione e riprova.';

  @override
  String get statusChangeFont => 'Cambia carattere';

  @override
  String get statusChangeBackground => 'Cambia sfondo';

  @override
  String statusBackgroundNumber(String number) {
    return 'Sfondo $number';
  }

  @override
  String get statusVisible24h =>
      'Visibile per 24 ore ai contatti che hai scelto.';

  @override
  String homeUnreadSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messaggi non letti',
      one: '1 messaggio non letto',
    );
    return '$_temp0';
  }

  @override
  String get homeServicesTitle => 'Servizi';

  @override
  String get homeKoryShort => 'Collette e tontine di gruppo';

  @override
  String get homeHonamShort => 'I tuoi farmaci a domicilio';

  @override
  String get homeAssimeShort => 'Compra e vendi vicino a te';

  @override
  String homeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
      zero: 'Scade oggi',
    );
    return '$_temp0';
  }

  @override
  String get emojiNoRecents => 'Le tue emoji recenti appariranno qui.';

  @override
  String get emojiSearchHint => 'Cerca un\'emoji';

  @override
  String get composerBackspace => 'Cancella';

  @override
  String get messageCopy => 'Copia';

  @override
  String get messageCopied => 'Messaggio copiato';

  @override
  String get messageSelectText => 'Seleziona testo';

  @override
  String get messageSelectHint =>
      'Tieni premuta una parola per selezionarla, poi estendi la selezione.';

  @override
  String get messageCopyAll => 'Copia tutto';

  @override
  String get honamUiFilterToReceive => 'Da ricevere';

  @override
  String get honamUiFilterCompleted => 'Completati';

  @override
  String get honamUiFilterCancelled => 'Annullati';

  @override
  String honamUiInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ordini in corso',
      one: '1 ordine in corso',
    );
    return '$_temp0';
  }

  @override
  String honamUiOrderNo(String id) {
    return 'N. $id';
  }

  @override
  String get honamUiPrescription => 'Ricetta';

  @override
  String get honamUiQuotePending => 'Preventivo in attesa';

  @override
  String get honamUiQuotePendingBody =>
      'Il farmacista non ha ancora inviato il preventivo.';

  @override
  String honamUiItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articoli',
      one: '1 articolo',
    );
    return '$_temp0';
  }

  @override
  String get honamUiSeeMore => 'Mostra altro';

  @override
  String get honamUiSeeLess => 'Mostra meno';

  @override
  String get honamUiSeeOrder => 'Vedi l\'ordine';

  @override
  String honamUiDateAt(String date, String time) {
    return '$date alle $time';
  }

  @override
  String honamUiSubmittedOn(String date) {
    return 'Inviato il $date';
  }

  @override
  String honamUiQuotedOn(String date) {
    return 'Preventivo ricevuto il $date';
  }

  @override
  String honamUiDeliveredOn(String date) {
    return 'Consegnato il $date';
  }

  @override
  String honamUiRejectedOn(String date) {
    return 'Rifiutato il $date';
  }

  @override
  String honamUiExpiredOn(String date) {
    return 'Preventivo scaduto il $date';
  }

  @override
  String honamUiCancelledOn(String date) {
    return 'Annullato il $date';
  }

  @override
  String honamUiStepOf(int step, int total) {
    return 'Passaggio $step di $total';
  }

  @override
  String get honamUiEmptyTitle => 'Nessun ordine in corso';

  @override
  String get honamUiEmptyBody =>
      'Fotografa la tua ricetta: una farmacia vicina ti invia il preventivo.';

  @override
  String get honamUiEmptyCompleted => 'Nessun ordine completato per ora.';

  @override
  String get honamUiEmptyCancelled => 'Nessun ordine annullato.';

  @override
  String get honamUiOrdersError => 'Impossibile caricare i tuoi ordini';

  @override
  String get honamUiPharmaciesError => 'Impossibile caricare le farmacie';

  @override
  String honamUiKm(String km) {
    return '$km km';
  }

  @override
  String honamUiCall(String name) {
    return 'Chiama $name';
  }

  @override
  String get honamUiSamu => 'Ambulanza';

  @override
  String get honamUiFire => 'Vigili del fuoco';

  @override
  String get honamUiPolice => 'Polizia';

  @override
  String get honamUiHeadSubmitted => 'Ricetta inviata';

  @override
  String get honamUiHelpSubmitted =>
      'Il farmacista prepara il tuo preventivo. Ti avvisiamo appena arriva.';

  @override
  String get honamUiHeadQuoted => 'Il tuo preventivo è arrivato';

  @override
  String get honamUiHelpQuoted =>
      'Controlla gli articoli e il totale, poi accetta il preventivo.';

  @override
  String get honamUiHeadAccepted => 'Paga la farmacia';

  @override
  String get honamUiHelpAccepted =>
      'Invia l\'importo dal tuo conto Mobile Money, poi conferma il pagamento.';

  @override
  String get honamUiHeadPaid => 'Ordine in preparazione';

  @override
  String get honamUiHelpPaid =>
      'La farmacia prepara il tuo pacco. Tieni a portata di mano il codice di consegna.';

  @override
  String get honamUiHeadReady => 'Il tuo pacco è pronto';

  @override
  String get honamUiHelpReady =>
      'Un corriere sta andando a ritirarlo in farmacia.';

  @override
  String get honamUiHeadInDelivery => 'Il tuo ordine è in arrivo';

  @override
  String get honamUiHelpInDelivery =>
      'Dai il codice al corriere solo quando hai il pacco in mano.';

  @override
  String get honamUiHeadDelivered => 'Ordine consegnato!';

  @override
  String get honamUiHelpDelivered =>
      'Grazie per aver ordinato con Honam. Abbi cura di te.';

  @override
  String get honamUiHeadRejected => 'Ricetta rifiutata';

  @override
  String get honamUiHelpRejected => 'Puoi inviarla a un\'altra farmacia.';

  @override
  String get honamUiHeadExpired => 'Preventivo scaduto';

  @override
  String get honamUiHelpExpired =>
      'Il preventivo non è stato accettato in tempo. Puoi inviare di nuovo la ricetta.';

  @override
  String get honamUiHeadCancelled => 'Ordine annullato';

  @override
  String get honamUiHelpCancelled => 'Questo ordine non andrà avanti.';

  @override
  String get honamUiDeliveryInfo => 'Tracciamento della consegna';

  @override
  String get honamUiNoSteps => 'Nessuna tappa registrata per ora.';

  @override
  String get honamUiItemsTitle => 'Articoli dell\'ordine';

  @override
  String get honamUiOrderId => 'Numero d\'ordine';

  @override
  String get honamUiCopy => 'Copia';

  @override
  String get honamUiOrderIdCopied => 'Numero d\'ordine copiato';

  @override
  String get honamUiOrderTime => 'Ordine effettuato';

  @override
  String get honamUiQuoteTime => 'Preventivo ricevuto';

  @override
  String get honamUiPaymentTime => 'Pagamento confermato';

  @override
  String get honamUiShipTime => 'Partenza del corriere';

  @override
  String get honamUiDeliveredTime => 'Consegna del pacco';

  @override
  String get honamUiClosedTime => 'Chiusura dell\'ordine';

  @override
  String get honamUiPharmacy => 'Farmacia';

  @override
  String get honamUiCourier => 'Corriere';

  @override
  String get honamUiNoMessages => 'Nessun messaggio per ora.';

  @override
  String get honamUiTrack => 'Segui il mio ordine';

  @override
  String get honamUiRefundTitle => 'Rimborso';

  @override
  String honamUiUnitPrice(String price) {
    return '$price cad.';
  }

  @override
  String get koryHomeNewPot => 'Nuova colletta';

  @override
  String koryHomeActivePots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count collette attive',
      one: '1 colletta attiva',
      zero: 'Nessuna colletta attiva',
    );
    return '$_temp0';
  }

  @override
  String koryHomeCollected(String amount) {
    return '$amount raccolti';
  }

  @override
  String get koryHomeSearchHint => 'Trova una colletta';

  @override
  String get koryHomeSearchClear => 'Cancella la ricerca';

  @override
  String get koryHomeFilterAll => 'Tutte';

  @override
  String get koryHomeFilterCagnottes => 'Collette';

  @override
  String get koryHomeFilterCotisations => 'Quote';

  @override
  String get koryHomeFilterTontines => 'Tontine';

  @override
  String get koryHomeFilterOpen => 'In corso';

  @override
  String get koryHomeFilterClosed => 'Chiuse';

  @override
  String get koryHomeFeatured => 'In evidenza';

  @override
  String koryHomeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mancano $days giorni',
      one: 'Manca 1 giorno',
      zero: 'Ultimo giorno oggi',
    );
    return '$_temp0';
  }

  @override
  String get koryHomeOverdue => 'Scadenza superata';

  @override
  String get koryHomeContribute => 'Contribuisci';

  @override
  String get koryHomeView => 'Consulta';

  @override
  String koryHomeRoundOf(String current, String total) {
    return 'Turno $current di $total';
  }

  @override
  String koryHomeBeneficiary(String name) {
    return 'Beneficiario: $name';
  }

  @override
  String get koryHomeNoMatch => 'Nessuna colletta corrisponde';

  @override
  String get koryHomeNoMatchBody => 'Prova un altro nome o togli il filtro.';

  @override
  String get koryHomeShowAll => 'Mostra tutto';

  @override
  String koryHomePercent(String percent) {
    return '$percent%';
  }

  @override
  String get groupClosedDeleted => 'Questo gruppo è stato eliminato.';

  @override
  String get groupClosedRemoved => 'Non fai più parte di questo gruppo.';

  @override
  String get statusVideoTooLong =>
      'Video troppo lungo: al massimo 60 secondi per uno stato.';

  @override
  String get statusVideoLimitHint => 'Video fino a 60 secondi';

  @override
  String get homeAdLabel => 'Sponsorizzato';

  @override
  String get homeAdCta => 'Scopri';

  @override
  String get homeBabaHello => 'Ciao, sono Baba.';

  @override
  String get homeBabaCta => 'Parla con Baba';

  @override
  String get koryXAcceptInvite => 'Accetta l’invito';

  @override
  String get koryXAcceptSwap => 'Accetta lo scambio';

  @override
  String get koryXAccepted => 'Accettato';

  @override
  String koryXAcceptedOf(String accepted, String total) {
    return 'Hanno accettato: $accepted su $total';
  }

  @override
  String get koryXAcceptedToast => 'Fatto: fai parte della tontina.';

  @override
  String get koryXAddMemberHint =>
      'Aggiungi un membro: versa dalla prossima scadenza';

  @override
  String koryXAdminOnly(String title) {
    return '$title · solo l’amministratore';
  }

  @override
  String koryXAdminWithDeputy(String admin, String deputy) {
    return '$admin · supplente $deputy';
  }

  @override
  String get koryXAdministrator => 'Amministratore';

  @override
  String koryXAllAccepted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count membri hanno accettato. La tontina è aperta.',
      one: 'Il membro ha accettato. La tontina è aperta.',
    );
    return '$_temp0';
  }

  @override
  String get koryXAllGroupMembers => 'Tutti i membri della chat';

  @override
  String get koryXAllPaid =>
      'Sei in regola: nessuna scadenza da saldare per ora.';

  @override
  String get koryXAmount => 'Importo';

  @override
  String get koryXAmountHidden => 'un importo nascosto';

  @override
  String get koryXAmountLabel => 'Importo';

  @override
  String koryXAmountPer(String amount, String period) {
    return '$amount, $period';
  }

  @override
  String koryXAmountTo(String amount, String name) {
    return '$amount a $name';
  }

  @override
  String get koryXAmountsLabel => 'Importi individuali';

  @override
  String get koryXApproveSwap => 'Convalida lo scambio';

  @override
  String get koryXBeneficiary => 'Beneficiario';

  @override
  String get koryXBeneficiaryField => 'Beneficiario (facoltativo)';

  @override
  String get koryXCalendar => 'Calendario dei turni';

  @override
  String koryXCalendarDay(String day) {
    return 'Calendario dei turni · incasso il giorno $day';
  }

  @override
  String get koryXCalendarUpdated =>
      'Scambio convalidato: il calendario è aggiornato.';

  @override
  String get koryXCancelled => 'Annullato';

  @override
  String get koryXCancelledRounds => 'Turni annullati';

  @override
  String get koryXCaptureAdded => 'Screenshot dell’SMS aggiunto';

  @override
  String get koryXChangeAmount => 'Cambia l’importo';

  @override
  String get koryXChangeCollector => 'Cambia collettore';

  @override
  String get koryXChangeCollectorSub =>
      'Un membro della quota; tutti vengono avvisati';

  @override
  String get koryXCheckAndCreate => 'Verifica e crea';

  @override
  String get koryXCheckWallet =>
      'Controlla nella tua app Mobile Money o nell’SMS dell’operatore. Ogni risposta è registrata con data e ora.';

  @override
  String get koryXCheckWalletShort =>
      'Controlla il conto Mobile Money, poi rispondi';

  @override
  String get koryXChoose => 'Scegli';

  @override
  String get koryXChooseMembers => 'Scegli i membri';

  @override
  String get koryXChooseMembersSub => 'Ad esempio, solo gli adulti del gruppo';

  @override
  String koryXClosesOn(String date) {
    return 'chiude il $date';
  }

  @override
  String get koryXClosing => 'Chiusura';

  @override
  String get koryXCoOrganizer => 'Co-organizzatore · conferma';

  @override
  String get koryXCollectType => 'Tipo di raccolta';

  @override
  String get koryXCollectorLabel => 'Collettore';

  @override
  String koryXCollectorWallet(String wallet) {
    return 'Collettore · $wallet';
  }

  @override
  String koryXConcernedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membri inclusi · $count',
      one: 'Membro incluso · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXConfirmReceipts => 'Confermano le ricezioni';

  @override
  String koryXConfirmedOf(String done, String total) {
    return 'Confermate: $done su $total';
  }

  @override
  String koryXConfirmedOnExpected(String expected) {
    return 'confermati su $expected attesi';
  }

  @override
  String koryXConfirmedOnPlanned(String planned) {
    return 'confermati su $planned previsti';
  }

  @override
  String koryXContestedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contestate',
      one: '1 contestata',
    );
    return '$_temp0';
  }

  @override
  String get koryXContestedThenConfirmed => 'contestata, poi confermata';

  @override
  String get koryXContinue => 'Continua';

  @override
  String koryXContinueWithMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Continua con $count membri',
      one: 'Continua con 1 membro',
    );
    return '$_temp0';
  }

  @override
  String koryXContributeAmount(String amount) {
    return 'Versa $amount';
  }

  @override
  String koryXContributionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versamenti',
      one: '1 versamento',
      zero: 'Nessun versamento',
    );
    return '$_temp0';
  }

  @override
  String get koryXCotisationJournal => 'Registro della quota';

  @override
  String get koryXCotisationStopped =>
      'Questa quota è stata interrotta. Il registro resta consultabile.';

  @override
  String get koryXCreateCagnotte => 'Crea la colletta';

  @override
  String get koryXCreateCotisation => 'Crea la quota';

  @override
  String get koryXCsvAmount => 'Importo (FCFA)';

  @override
  String get koryXCsvDate => 'Data';

  @override
  String get koryXCsvEvent => 'Evento';

  @override
  String get koryXCsvPerson => 'Persona';

  @override
  String get koryXCsvReference => 'Riferimento';

  @override
  String get koryXCsvStatus => 'Stato';

  @override
  String get koryXDeclared => 'Dichiarata';

  @override
  String get koryXDeclaredLabel => 'Totale dichiarato';

  @override
  String koryXDeclaredUntil(String name) {
    return 'Il tuo versamento resta «Dichiarato» finché $name non conferma di averlo ricevuto. Sarai avvisato appena conferma o contesta.';
  }

  @override
  String get koryXDeclineConfirm =>
      'Non farai parte della tontina. L’amministratore viene avvisato.';

  @override
  String get koryXDeclineInvite => 'Rifiuta l’invito';

  @override
  String get koryXDeclinedInvite => 'Ha rifiutato';

  @override
  String get koryXDeputy => 'Supplente';

  @override
  String koryXDeputyIs(String name) {
    return 'Supplente dell’amministratore: $name';
  }

  @override
  String koryXDeputyNotice(String name) {
    return '$name ha i tuoi stessi diritti sulla tontina: inviare promemoria, convalidare uno scambio di mese, passare al turno successivo, sciogliere.';
  }

  @override
  String koryXDialUssd(String operator) {
    return 'Componi il codice USSD $operator';
  }

  @override
  String get koryXDissolve => 'Sciogli la tontina';

  @override
  String get koryXDissolveFinal =>
      'Sciogliere ferma la tontina per tutti. È definitivo.';

  @override
  String get koryXDissolveNoMoreRounds => 'Nessun altro turno viene chiamato.';

  @override
  String koryXDissolveNotified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count membri vengono avvisati, con il motivo.',
      one: 'Il membro viene avvisato, con il motivo.',
    );
    return '$_temp0';
  }

  @override
  String get koryXDissolveSettle =>
      'Ciò che è stato versato tra membri si regola tra voi: Pokou non ha mai toccato il denaro.';

  @override
  String get koryXDissolved => 'Sciolta';

  @override
  String koryXDissolvedReason(String reason) {
    return 'Motivo: «$reason». Il registro e il resoconto restano consultabili.';
  }

  @override
  String get koryXDissolvedTitle => 'Tontina sciolta';

  @override
  String koryXDrawAt(String date, String time) {
    return 'Sorteggio · $date, $time';
  }

  @override
  String get koryXDrawAtStart => 'Sorteggio all’avvio';

  @override
  String get koryXDrawAtStartSub =>
      'Fatto da Pokou, registrato, non ripetibile';

  @override
  String get koryXDrawLogged => 'Sorteggio registrato';

  @override
  String koryXDrawnOn(String date) {
    return 'Ordine sorteggiato il $date, registrato.';
  }

  @override
  String get koryXDue => 'In arrivo';

  @override
  String koryXDueOn(String month, String day) {
    return '$month · scadenza il $day';
  }

  @override
  String koryXEach(String amount) {
    return '$amount ciascuno';
  }

  @override
  String get koryXEditCotisation => 'Modifica o interrompi la quota';

  @override
  String get koryXEditCotisationTitle => 'Modifica la quota';

  @override
  String koryXEditNotice(int count, String month) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Quanto dovuto per $month resta dovuto, e i mesi passati restano nel registro. I $count membri vengono avvisati.',
      one:
          'Quanto dovuto per $month resta dovuto, e i mesi passati restano nel registro. Il membro viene avvisato.',
    );
    return '$_temp0';
  }

  @override
  String koryXEditableRemaining(String amount) {
    return 'Modificabile · restano $amount da versare';
  }

  @override
  String get koryXEnd => 'Fine';

  @override
  String get koryXEveryFortnight => 'Ogni due settimane';

  @override
  String get koryXEveryMonth => 'Ogni mese';

  @override
  String get koryXEveryQuarter => 'Ogni trimestre';

  @override
  String get koryXEveryWeek => 'Ogni settimana';

  @override
  String get koryXEvtClosed => 'La raccolta è chiusa.';

  @override
  String koryXEvtConfirmed(String reviewer, String amount, String who) {
    return '$reviewer ha confermato $amount di $who';
  }

  @override
  String koryXEvtContested(String reviewer, String amount, String who) {
    return '$reviewer ha contestato $amount di $who';
  }

  @override
  String koryXEvtContestedReason(
    String reviewer,
    String amount,
    String who,
    String reason,
  ) {
    return '$reviewer ha contestato $amount di $who: «$reason»';
  }

  @override
  String koryXEvtCreated(String name, String kind) {
    return '$name ha creato la raccolta ($kind)';
  }

  @override
  String koryXEvtDeclared(String who, String amount) {
    return '$who ha dichiarato $amount';
  }

  @override
  String koryXEvtDeclaredRef(String who, String amount, String ref) {
    return '$who ha dichiarato $amount · rif. $ref';
  }

  @override
  String koryXEvtDissolved(String reason) {
    return 'La tontina è sciolta: «$reason»';
  }

  @override
  String koryXEvtDrawn(String seal) {
    return 'Pokou ha sorteggiato l’ordine dei turni · impronta $seal';
  }

  @override
  String koryXEvtExtended(String date) {
    return 'La raccolta è prorogata fino al $date';
  }

  @override
  String get koryXEvtOrderFixed =>
      'L’ordine dei turni è fissato; la tontina inizia';

  @override
  String koryXEvtSwap(String a, String b) {
    return '$a e $b si sono scambiati i mesi';
  }

  @override
  String get koryXExportCsv => 'Esporta in CSV';

  @override
  String get koryXExportPdf => 'Esporta in PDF';

  @override
  String get koryXFilterAll => 'Tutto';

  @override
  String get koryXFilterConfirmed => 'Confermate';

  @override
  String get koryXFilterContested => 'Contestate';

  @override
  String koryXFirmRemaining(String amount) {
    return 'Fermo · restano $amount da versare';
  }

  @override
  String get koryXFirstDue => 'Prima scadenza';

  @override
  String get koryXFirstRound => 'Primo turno';

  @override
  String get koryXFixOrder => 'Fisso io l’ordine';

  @override
  String get koryXFixOrderSub => 'Ognuno vede il suo mese fin dall’apertura';

  @override
  String koryXFixedAt(String date) {
    return 'Ordine fissato dall’amministratore · $date';
  }

  @override
  String koryXFixedOn(String date) {
    return 'Ordine fissato dall’amministratore il $date, registrato.';
  }

  @override
  String get koryXFixedOrder => 'Ordine fissato dall’amministratore';

  @override
  String get koryXFreeNotice =>
      'Senza costi. Pokou non tocca il denaro: ognuno versa al collettore dal proprio conto Mobile Money.';

  @override
  String koryXFromDueOf(String date) {
    return 'A partire dalla scadenza del $date';
  }

  @override
  String get koryXGoalLabel => 'Obiettivo';

  @override
  String koryXGroupPeople(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count persone',
      one: '$name · 1 persona',
    );
    return '$_temp0';
  }

  @override
  String koryXHaveContributed(String done, String total) {
    return 'Hanno versato: $done su $total';
  }

  @override
  String koryXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h fa',
      one: '1 h fa',
    );
    return '$_temp0';
  }

  @override
  String get koryXISent => 'Ho inviato';

  @override
  String get koryXInProgress => 'in corso';

  @override
  String koryXIncludingYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count, te compreso',
      one: 'Solo tu',
    );
    return '$_temp0';
  }

  @override
  String get koryXIndividualAmounts => 'Importi individuali';

  @override
  String get koryXInvitation => 'Invito';

  @override
  String get koryXJoinAndPledge => 'Partecipa e impegnati';

  @override
  String get koryXJoinNotice =>
      'Pokou non tocca il denaro. Ti impegni su un importo, poi versi al collettore dal tuo conto Mobile Money e dichiari il versamento.';

  @override
  String get koryXJournalLocked =>
      'Ogni azione è registrata con data e ora e non può essere cancellata, nemmeno dall’organizzatore.';

  @override
  String get koryXKoryPlus => 'Kory Plus';

  @override
  String get koryXLastDue => 'Ultima scadenza';

  @override
  String koryXLastDueOn(String date) {
    return 'Ultima scadenza: $date';
  }

  @override
  String get koryXLate => 'In ritardo';

  @override
  String koryXLateCount(String count) {
    return 'In ritardo · $count';
  }

  @override
  String koryXLeveeCaption(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri × $amount',
      one: '1 membro × $amount',
    );
    return '$_temp0';
  }

  @override
  String get koryXLeveePerRound => 'Incasso per turno';

  @override
  String koryXLinkFrom(String name) {
    return 'Organizzata da $name';
  }

  @override
  String get koryXLinkedChat => 'Chat collegata';

  @override
  String get koryXMakeCoOrganizer => 'Nomina co-organizzatore';

  @override
  String get koryXMakeDeputy => 'Nomina supplente';

  @override
  String get koryXMembersAndOrder => 'Membri e ordine';

  @override
  String get koryXMembersAndRounds => 'Membri e turni';

  @override
  String koryXMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Membri · $count',
      one: 'Membri · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersLabel => 'Membri';

  @override
  String get koryXMembersNoticeAlone =>
      'Sei tu a confermare le ricezioni. Chi entra nel gruppo più tardi non versa d’ufficio: lo aggiungi dalla quota, e versa dalla scadenza successiva.';

  @override
  String koryXMembersNoticeWith(String name) {
    return 'Tu e $name confermate le ricezioni. Chi entra nel gruppo più tardi non versa d’ufficio: lo aggiungi dalla quota, e versa dalla scadenza successiva.';
  }

  @override
  String koryXMembersTimes(int count, String amount, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri × $amount, $period',
      one: '1 membro × $amount, $period',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersTitle => 'Membri';

  @override
  String get koryXMessageOptional => 'Messaggio (facoltativo)';

  @override
  String koryXMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min fa',
      one: '1 min fa',
    );
    return '$_temp0';
  }

  @override
  String get koryXMoreActions => 'Altre azioni';

  @override
  String get koryXMyDues => 'Le mie scadenze';

  @override
  String get koryXMyLevee => 'Il mio incasso';

  @override
  String koryXMyLeveeOf(String month) {
    return 'Il tuo incasso di $month';
  }

  @override
  String koryXMyPledgeAmount(String amount) {
    return 'Il mio impegno · $amount';
  }

  @override
  String get koryXName => 'Nome';

  @override
  String get koryXNeedFirstDue => 'Scegli la data della prima scadenza.';

  @override
  String get koryXNeedGroup =>
      'Una tontina si apre da una chat di gruppo: sceglila.';

  @override
  String get koryXNewAmountPerMember => 'Nuovo importo per membro';

  @override
  String get koryXNewCotisation => 'Nuova quota';

  @override
  String get koryXNewTontine => 'Nuova tontina';

  @override
  String koryXNextDueIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Prossima scadenza · $date, tra $days giorni',
      one: 'Prossima scadenza · $date, domani',
      zero: 'Prossima scadenza · $date, oggi',
    );
    return '$_temp0';
  }

  @override
  String get koryXNextDues => 'Prossime scadenze';

  @override
  String get koryXNextRounds => 'Prossimi turni';

  @override
  String get koryXNoDeputyNotice =>
      'Senza supplente, solo tu amministri la tontina: promemoria, scambi di mese, turno successivo, scioglimento.';

  @override
  String get koryXNoDueYet =>
      'Ancora nessuna scadenza: il calendario parte dalla prima data scelta.';

  @override
  String get koryXNoEnd => 'Senza data di fine';

  @override
  String get koryXNoGroups => 'Ancora nessuna chat di gruppo.';

  @override
  String get koryXNoLinkedChat => 'Nessuna chat';

  @override
  String get koryXNoSwapPossible => 'Nessun mese futuro può essere scambiato.';

  @override
  String get koryXNoTransferNotice =>
      'Pokou non trasferisce il denaro. Verifica il nome del destinatario mostrato dal tuo operatore prima di confermare. Si applicano le commissioni del tuo operatore.';

  @override
  String get koryXNotNow => 'Non ora';

  @override
  String get koryXNothingToConfirm => 'Niente da confermare per ora.';

  @override
  String koryXOfWhichToConfirm(String amount) {
    return 'di cui $amount da confermare';
  }

  @override
  String koryXOnDay(String date) {
    return 'il $date';
  }

  @override
  String koryXOnGoalOf(String amount) {
    return 'su un obiettivo di $amount';
  }

  @override
  String get koryXOnlyYouConfirm =>
      'Controlla nella tua app Mobile Money o nell’SMS dell’operatore. Solo tu confermi ciò che hai ricevuto; ogni risposta è registrata con data e ora.';

  @override
  String get koryXOnlyYouConfirmShort => 'È il tuo incasso: solo tu confermi';

  @override
  String koryXOpenAndInvite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apri e invita $count membri',
      one: 'Apri e invita 1 membro',
    );
    return '$_temp0';
  }

  @override
  String get koryXOpenPot => 'Apri la raccolta';

  @override
  String get koryXOrganizerCollector => 'Organizzatore · collettore';

  @override
  String get koryXOrganizerSide => 'vista dell’organizzatore';

  @override
  String koryXOrganizerView(String title) {
    return '$title · vista dell’organizzatore';
  }

  @override
  String koryXOutOf(String done, String total) {
    return '$done su $total';
  }

  @override
  String koryXOverdueSince(String date) {
    return 'Scadenza del $date superata';
  }

  @override
  String koryXPaidOf(String paid, String total) {
    return 'In regola: $paid su $total';
  }

  @override
  String get koryXParticipants => 'Partecipanti';

  @override
  String get koryXPastRounds => 'Turni passati';

  @override
  String get koryXPause => 'Metti in pausa';

  @override
  String koryXPauseSub(String date) {
    return 'Nessuna scadenza il $date; si riprende alla successiva';
  }

  @override
  String koryXPendingSubtitle(String group) {
    return 'Kory Plus · $group · in attesa dei membri';
  }

  @override
  String koryXPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get koryXPeriodBiweekly => 'ogni due settimane';

  @override
  String koryXPeriodCounts(String up, String pending, String late) {
    return 'In regola: $up · da confermare: $pending · in ritardo: $late';
  }

  @override
  String get koryXPeriodQuarterly => 'ogni trimestre';

  @override
  String get koryXPeriodicity => 'Periodicità';

  @override
  String get koryXPickCollector => 'Scegli il nuovo collettore.';

  @override
  String get koryXPlannedPerDue => 'Totale previsto a ogni scadenza';

  @override
  String koryXPlannedTo(String name) {
    return 'Prevista · da versare a $name';
  }

  @override
  String get koryXPreviousDues => 'Scadenze precedenti';

  @override
  String get koryXReasonRequired => 'Motivo (obbligatorio)';

  @override
  String koryXRecapNotice(int count, String group) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count membri ricevono un avviso da «$group».',
      one: 'Il membro riceve un avviso da «$group».',
    );
    return '$_temp0';
  }

  @override
  String get koryXRecapNoticeAlone =>
      'Poi aggiungi i membri con il loro numero, o condividi il link della quota.';

  @override
  String koryXRefShort(String ref) {
    return 'rif. $ref';
  }

  @override
  String get koryXReferenceLabel => 'Riferimento da indicare';

  @override
  String get koryXRefuse => 'Rifiuta';

  @override
  String get koryXRejectNeedsReason =>
      '«Non ricevuto» richiede un motivo; il versamento passa a «Contestato» e la persona viene avvisata.';

  @override
  String get koryXRemainingLabel => 'Resta da raccogliere';

  @override
  String get koryXRemindHint =>
      'Invia un promemoria: ognuno riceve una notifica.';

  @override
  String get koryXRemindLate => 'Sollecita i ritardatari';

  @override
  String koryXRemindMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sollecita $count membri',
      one: 'Sollecita 1 membro',
      zero: 'Tutti hanno risposto',
    );
    return '$_temp0';
  }

  @override
  String get koryXRemindTooSoon =>
      'Un promemoria è già stato inviato meno di 12 h fa.';

  @override
  String koryXReminded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone sollecitate.',
      one: '1 persona sollecitata.',
      zero: 'Nessuno da sollecitare.',
    );
    return '$_temp0';
  }

  @override
  String koryXRemindedAt(String date, String time) {
    return 'Sollecitati il $date alle $time; ognuno può silenziare le notifiche.';
  }

  @override
  String get koryXRemoveCapture => 'Rimuovi lo screenshot';

  @override
  String get koryXReport => 'Resoconto';

  @override
  String get koryXReportKept =>
      'Il resoconto e il registro restano consultabili ed esportabili da tutti, anche se la tontina viene sciolta.';

  @override
  String get koryXReportMeaning =>
      '«Ha versato» significa «confermato dal beneficiario del turno»: Pokou non vede mai il denaro.';

  @override
  String get koryXReportTitle => 'Resoconto della tontina';

  @override
  String get koryXRequestSent => 'Richiesta inviata.';

  @override
  String koryXRoundCounts(String confirmed, String declared, String late) {
    return 'Confermate: $confirmed · dichiarate: $declared · in ritardo: $late';
  }

  @override
  String koryXRoundOfMonth(String number, String total, String month) {
    return 'Turno $number di $total · $month';
  }

  @override
  String koryXRoundsSpan(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count · da $from a $to',
      one: '1 · a $from',
    );
    return '$_temp0';
  }

  @override
  String koryXSaveAndNotify(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salva e avvisa i $count membri',
      one: 'Salva e avvisa il membro',
    );
    return '$_temp0';
  }

  @override
  String get koryXSavedAndNotified => 'Salvato. I membri vengono avvisati.';

  @override
  String koryXSeal(String seal) {
    return 'Fatto da Pokou, registrato, non ripetibile · impronta $seal';
  }

  @override
  String get koryXSeeJournal => 'Vedi tutto il registro';

  @override
  String get koryXSeeReport => 'Vedi il resoconto della tontina';

  @override
  String get koryXSendRequest => 'Invia la richiesta';

  @override
  String koryXSendRequestTo(String name) {
    return 'Invia la richiesta a $name';
  }

  @override
  String get koryXSentAt => 'Inviato';

  @override
  String get koryXShareLink => 'Condividi il link';

  @override
  String get koryXSmsCaptureAttached => 'Screenshot dell’SMS allegato';

  @override
  String get koryXSomeoneDeclined =>
      'Qualcuno ha rifiutato: quando tutti gli altri avranno accettato, potrai partire senza di lui, o sciogliere.';

  @override
  String koryXStakeDue(String amount, String date) {
    return '$amount per membro · scadenza il $date';
  }

  @override
  String get koryXStakeLabel => 'Quota per membro';

  @override
  String get koryXStakePerMember => 'Quota per membro';

  @override
  String koryXStartWithout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Avvia senza le $count persone che hanno rifiutato',
      one: 'Avvia senza la persona che ha rifiutato',
    );
    return '$_temp0';
  }

  @override
  String get koryXStartsWhenAllAccept =>
      'La tontina parte quando tutti i membri hanno accettato l’invito. Tutti vengono avvisati, e l’ordine dei turni viene fissato.';

  @override
  String get koryXStatusAfter => 'Stato dopo la dichiarazione';

  @override
  String get koryXStepParams => 'Passo 1 di 3 · impostazioni';

  @override
  String get koryXStopConfirm =>
      'Nessuna scadenza dopo quella in corso. Quanto dovuto resta dovuto, e il registro resta consultabile.';

  @override
  String get koryXStopCotisation => 'Interrompi la quota';

  @override
  String get koryXSwapCalendarNotice =>
      'Il calendario cambia per tutti; viene annotato nel registro.';

  @override
  String get koryXSwapMyMonth => 'Scambia il mio mese';

  @override
  String get koryXSwapNotice =>
      'Tutti vedono questo calendario. Uno scambio di mese avviene tra due membri, con l’approvazione dell’amministratore.';

  @override
  String koryXSwapRequest(String a, String b) {
    return 'Scambio di mese tra $a e $b';
  }

  @override
  String koryXSwapRounds(String a, String b) {
    return 'Turno $a per turno $b';
  }

  @override
  String get koryXSwapStep1 => 'Invii la richiesta';

  @override
  String koryXSwapStep2(String name) {
    return '$name accetta';
  }

  @override
  String koryXSwapStep3(String name) {
    return '$name, l’amministratore, convalida';
  }

  @override
  String get koryXSwapWaitingAdmin =>
      'Accettato · in attesa dell’amministratore';

  @override
  String koryXSwapWaitingMember(String name) {
    return 'In attesa della risposta di $name';
  }

  @override
  String get koryXThisRound => 'Questo turno';

  @override
  String koryXToConfirmCount(String count) {
    return 'Da confermare · $count';
  }

  @override
  String koryXTodayAt(String time) {
    return 'Oggi, $time';
  }

  @override
  String get koryXTontineDone =>
      'La tontina è terminata: tutti i turni si sono svolti.';

  @override
  String koryXTontineInviteFrom(String name) {
    return 'Tontina Kory Plus · invito di $name';
  }

  @override
  String get koryXTontinePlus => 'Tontina Plus';

  @override
  String get koryXTontineStarts => 'La tontina parte';

  @override
  String koryXTontineStep(String step) {
    return 'Kory Plus · passo $step di 3';
  }

  @override
  String koryXTontineStepOf(String title, String step) {
    return '$title · passo $step di 3';
  }

  @override
  String get koryXTransactionRef => 'Riferimento della transazione';

  @override
  String get koryXTransactionRefHelp =>
      'Si trova nell’SMS di conferma del tuo operatore.';

  @override
  String get koryXUpcoming => 'In arrivo';

  @override
  String get koryXVisibleToAll => 'Visibili a tutti';

  @override
  String koryXVisibleToAllMembers(String title) {
    return '$title · visibile a tutti i membri';
  }

  @override
  String get koryXVisibleToCollector => 'Visibili solo al collettore';

  @override
  String get koryXWaiting => 'In attesa';

  @override
  String get koryXWhatHappensNext => 'Cosa succede dopo';

  @override
  String get koryXWhatToChange => 'Cosa vuoi cambiare?';

  @override
  String get koryXWhichJournal => 'Quale registro aprire?';

  @override
  String get koryXWithAnotherMember => 'con un altro membro';

  @override
  String get koryXWithWhom => 'Con chi?';

  @override
  String get koryXWithdrawRequest => 'Ritira la mia richiesta';

  @override
  String get koryXYouAccepted =>
      'Hai accettato. La tontina parte appena tutti avranno risposto.';

  @override
  String koryXYouAnd(String name) {
    return 'Tu e $name';
  }

  @override
  String get koryXYouDeclined => 'Hai rifiutato questo invito.';

  @override
  String get koryXYouReceive => 'Ricevi l’incasso di questo turno';

  @override
  String get koryXYourContributions => 'I tuoi versamenti';

  @override
  String get koryXYourMonth => 'Il tuo mese';

  @override
  String get koryXUpToDate => 'In regola';

  @override
  String get koryXPlusFeeTitle => 'Costo di apertura Kory Plus';

  @override
  String koryXPlusFeeBody(String ht, String ttc) {
    return '$ht IVA esclusa ($ttc IVA inclusa) per membro, una sola volta, tramite mobile money o carta.';
  }

  @override
  String koryXPlusFeePaidOf(String paid, String total) {
    return '$paid membri su $total hanno pagato';
  }

  @override
  String koryXPayAndJoin(String amount) {
    return 'Paga $amount e unisciti';
  }

  @override
  String koryXPayMyFee(String amount) {
    return 'Paga la mia quota · $amount';
  }

  @override
  String get koryXFeePaymentPending =>
      'Pagamento in conferma. La pagina si aggiorna appena viene ricevuto.';

  @override
  String get koryXFeePaid => 'Pagato';

  @override
  String get koryXFeeYouPaid =>
      'La tua quota è pagata: fai parte della tontina.';

  @override
  String get koryXStartsWhenAllPaid =>
      'La tontina parte appena tutti i membri hanno pagato la quota di apertura.';

  @override
  String get linkCall => 'Chiama';

  @override
  String get linkWriteOnPokou => 'Scrivi su Pokou';

  @override
  String get linkCopy => 'Copia';

  @override
  String get linkCopied => 'Copiato';

  @override
  String get linkDial => 'Componi questo codice';

  @override
  String get linkOpen => 'Apri il link';

  @override
  String get linkSendEmail => 'Scrivi un\'e-mail';

  @override
  String get linkOpenFailed =>
      'Impossibile aprire questo link su questo telefono.';

  @override
  String get koryFrozenTitle => 'Raccolta sospesa dal team Pokou';

  @override
  String koryFrozenBody(String reason) {
    return 'Durante la verifica puoi consultarla, ma nulla può cambiare. Motivo: $reason';
  }

  @override
  String get courierStatusRejected => 'Candidatura rifiutata';

  @override
  String get courierRejectedBody =>
      'Il team Pokou non ha accettato la tua candidatura come corriere. Puoi scrivere al supporto per saperne di più.';

  @override
  String get welcomeServiceStatus => 'Condividi i tuoi stati, visibili 24 h';

  @override
  String get welcomeServiceProof => 'Conserva la prova dei tuoi scambi';

  @override
  String get authPhoneGenericHint => 'Numero di telefono';

  @override
  String get authContactsNotice =>
      'Le persone che hanno già il tuo numero nei contatti potranno trovarti su Pokou.';

  @override
  String get authAcceptIntro =>
      'Continuando, confermi di avere almeno 13 anni e accetti le ';

  @override
  String get authAcceptAnd => ' e la ';

  @override
  String get authAcceptEnd => '.';

  @override
  String get authVerifyButton => 'Verifica';

  @override
  String get otpDigitsLabel => 'Codice a 6 cifre';

  @override
  String get otpAutoFilled => 'Codice inserito automaticamente';

  @override
  String get otpAutoVerifyNote =>
      'Appena inserite le 6 cifre, la verifica parte da sola.';

  @override
  String get otpErrorHint =>
      'Controlla l\'ultimo SMS ricevuto. Al 5° errore, l\'inserimento viene bloccato per 15 minuti.';

  @override
  String otpWrongAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Codice errato. Ti restano $count tentativi.',
      one: 'Codice errato. Ti resta 1 tentativo.',
    );
    return '$_temp0';
  }

  @override
  String get twoStepPinLabel => 'Codice PIN a 6 cifre';

  @override
  String get twoStepRecoveryNote =>
      'Senza il tuo codice PIN, potrai riconnetterti dopo 7 giorni. Questa attesa blocca chi si fosse impossessato del tuo numero.';

  @override
  String get homeKoryCardSubtitle => 'Collette';

  @override
  String get homeHonamCardSubtitle => 'Farmacie';

  @override
  String get marketSubtitle => 'Annunci';

  @override
  String get onbAnalyticsSub => 'Anonime, per migliorare l\'app';

  @override
  String get onbMarketingSub => 'Tramite notifica o SMS';

  @override
  String get onbStart => 'Cominciamo';

  @override
  String get onbAiTag => 'IA';

  @override
  String get onbBabaRole => 'Assistente di Pokou';

  @override
  String get onbBabaAiNotice =>
      'Baba è un\'intelligenza artificiale: solo i messaggi che le scrivi vengono inviati al suo servizio di IA, con il tuo consenso. Non legge le tue altre chat e non ti chiederà mai un codice ricevuto per SMS.';

  @override
  String onbBabaReady(String name) {
    return 'Il tuo account è pronto, $name! Sono qui per aiutarti a prendere confidenza con Pokou.';
  }

  @override
  String onbFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fatto! $count dei tuoi contatti sono già su Pokou:',
      one: 'Fatto! 1 dei tuoi contatti è già su Pokou:',
    );
    return '$_temp0';
  }

  @override
  String onbSeeAllFound(int count) {
    return 'Vedi i $count contatti';
  }

  @override
  String get onbWrite => 'Scrivi';

  @override
  String get onbInviteOthers =>
      'Per gli altri, preparo un invito da inviare via SMS o WhatsApp, se vuoi.';

  @override
  String get onbInviteMine => 'Invita i miei cari';

  @override
  String get onbGoToChats => 'Vai alle mie chat';

  @override
  String get emptyChatsTitle => 'Le tue chat arriveranno qui';

  @override
  String get emptyChatsBody =>
      'Ritrova i tuoi cari che hanno già Pokou, o invita gli altri via SMS.';

  @override
  String get emptyChatsFind => 'Ritrova i miei cari';

  @override
  String get emptyChatsInviteSms => 'Invita via SMS';

  @override
  String get emptyKoryTitle => 'Nessuna colletta per ora';

  @override
  String get emptyKoryBody =>
      'Un compleanno, un matrimonio, una tontina tra colleghi: ognuno si impegna, poi versa dal proprio conto Mobile Money.';

  @override
  String get emptyKoryJoinLink => 'Unisciti con un link';

  @override
  String get emptyKoryNoMoney =>
      'Pokou non tocca mai il denaro e non prende alcuna commissione sulle collette.';

  @override
  String get emptyHonamNotEmergency =>
      'Honam non è un servizio di emergenza. In caso di emergenza, chiama i soccorsi.';

  @override
  String get emptyAssimeTitle => 'Nessun annuncio';

  @override
  String emptyAssimeTitleIn(String city) {
    return 'Nessun annuncio a $city';
  }

  @override
  String emptyAssimeBody(String query) {
    return 'Per ora nessuno vende «$query» vicino a te.';
  }

  @override
  String get emptyAssimeAlert => 'Crea un avviso';

  @override
  String get emptyAssimeAlertDone =>
      'Avviso creato: sarai avvisato appena un annuncio corrisponde.';

  @override
  String emptyAssimeWholeCountry(String country) {
    return 'Cerca in tutto il paese ($country)';
  }

  @override
  String get emptyAssimeEverywhere => 'Cerca ovunque';

  @override
  String get emptyAssimeAlertNote =>
      'L’avviso ti invia al massimo una notifica al giorno.';

  @override
  String get lot1SoonTitle => 'Presto: Kory, Honam, Assimé';

  @override
  String get lot1SoonBody =>
      'Collette, farmacia e annunci arrivano città per città.';

  @override
  String get lot1SoonNotify => 'Avvisami';

  @override
  String get lot1SoonNoted =>
      'Fatto: sarai avvisato appena apriamo nella tua città.';

  @override
  String welcomeBackBabaLot1(String name) {
    return 'Bentornato, $name! Ho ritrovato il tuo account e il tuo backup. I tuoi gruppi, le tue chat e il tuo badge ti seguono.';
  }

  @override
  String get notifDirect => 'Chat a due';

  @override
  String get notifPreview => 'Anteprima del messaggio';

  @override
  String get notifPreviewSub =>
      'Il testo non compare sulla schermata di blocco';

  @override
  String get notifReactions => 'Reazioni';

  @override
  String get notifRingtone => 'Suoneria';

  @override
  String get notifVibrate => 'Vibrazione';

  @override
  String get notifModules => 'Moduli';

  @override
  String get notifModuleKorySub =>
      'Impegni, promemoria di versamento, chiusure';

  @override
  String get notifModuleHonamSub => 'Preventivi, consegna, codice di ritiro';

  @override
  String get notifModuleAssimeSub =>
      'Avvisi di ricerca, al massimo uno al giorno';

  @override
  String get notifRingtoneNote =>
      'Per ora è disponibile solo la suoneria di Pokou.';

  @override
  String get accountSecurityTitle => 'Account e sicurezza';

  @override
  String get accountSecurityWarning =>
      'Pokou non ti chiederà mai il tuo codice PIN né il codice ricevuto via SMS, né con un messaggio né con una chiamata.';

  @override
  String get accountPinTitle => 'Codice PIN';

  @override
  String get accountPinRowSub => 'Richiesto su un nuovo telefono';

  @override
  String get accountPinOn => 'Attivo';

  @override
  String get accountPinOff => 'Disattivato';

  @override
  String get accountPinUnknown => 'Non disponibile';

  @override
  String get accountPinIntro =>
      'Scegli un codice a 6 cifre. Viene richiesto quando il tuo numero si collega da un nuovo telefono.';

  @override
  String get accountPinCurrent => 'Il tuo codice attuale';

  @override
  String get accountPinChoose => 'Scegli il tuo codice';

  @override
  String get accountPinConfirm => 'Conferma il tuo codice';

  @override
  String get accountPinMismatch =>
      'I due codici non corrispondono. Sceglilo di nuovo.';

  @override
  String get accountPinReminder => 'Chiedimelo di nuovo ogni tanto';

  @override
  String get accountPinReminderSub => 'Per non dimenticarlo';

  @override
  String get accountPinNote =>
      'Il tuo codice PIN protegge il tuo account se qualcuno si impossessa della tua SIM. Non annotarlo sul telefono.';

  @override
  String get accountPinEnable => 'Attiva il codice PIN';

  @override
  String get accountPinSave => 'Salva il codice PIN';

  @override
  String get accountPinEnabled => 'Codice PIN attivato.';

  @override
  String get accountPinChanged => 'Codice PIN modificato.';

  @override
  String get accountPinChange => 'Modifica il codice PIN';

  @override
  String get accountPinDisable => 'Disattiva il codice PIN';

  @override
  String get accountPinDisableConfirm => 'Disattiva';

  @override
  String get accountPinDisabled => 'Codice PIN disattivato.';

  @override
  String get accountPinReminderTitle => 'Il tuo codice PIN';

  @override
  String get accountPinReminderBody =>
      'Inserisci il tuo codice PIN per verificare che te lo ricordi.';

  @override
  String get accountPinReminderLater => 'Più tardi';

  @override
  String get accountPinReminderOk => 'È proprio il tuo codice.';

  @override
  String get accountExport => 'Scarica i miei dati';

  @override
  String get accountExportSub => 'Profilo, contatti e impostazioni, in un file';

  @override
  String get accountExportFailed =>
      'Esportazione impossibile: controlla la connessione.';

  @override
  String get privacyWhoCanSee => 'Chi può vedere';

  @override
  String get privacySeenAt => 'Ultimo accesso';

  @override
  String get privacyStatuses => 'Stati';

  @override
  String get privacyReadReceiptsTitle => 'Conferme di lettura';

  @override
  String get privacyReadReceiptsSub =>
      'Se le disattivi, non vedi più quelle degli altri';

  @override
  String get privacyGroupsAndStrangers => 'Gruppi e sconosciuti';

  @override
  String get privacyGroupAdd => 'Chi può aggiungermi ai gruppi';

  @override
  String get privacyGroupAddSub => 'Gli altri ti inviano un invito';

  @override
  String get privacySilenceUnknown => 'Silenzia le chiamate da sconosciuti';

  @override
  String get privacySilenceUnknownSub => 'Restano nell\'elenco delle chiamate';

  @override
  String get privacyBlocked => 'Bloccati';

  @override
  String get privacyBlockedEmpty => 'Nessuno è bloccato.';

  @override
  String get privacyBlockedNote =>
      'Una persona bloccata non può più scriverti né chiamarti. Non ne viene avvisata.';

  @override
  String get privacyUnblock => 'Sblocca';

  @override
  String storagePhone(Object size) {
    return 'Telefono · $size';
  }

  @override
  String storagePokouOnly(Object size) {
    return 'Pokou · $size';
  }

  @override
  String storageFreeSpace(Object size) {
    return '$size liberi';
  }

  @override
  String get storageOthers => 'Altro';

  @override
  String get storageFreeLabel => 'Libero';

  @override
  String storageFree(Object size) {
    return 'Libera $size';
  }

  @override
  String storageFreed(Object size) {
    return '$size liberati.';
  }

  @override
  String get storageFreeBody =>
      'Foto, video e documenti di questa chat vengono rimossi dal telefono. Verranno riscaricati se li riapri; i messaggi restano.';

  @override
  String get languageNoteLot1 =>
      'La lingua dell\'app non cambia quella dei tuoi messaggi. Il nome Pokou resta lo stesso in tutte le lingue.';

  @override
  String get helpQCertified => 'Come pagare Pokou certificato?';

  @override
  String get helpACertified =>
      'In Impostazioni, tocca «Pokou certificato» e scegli il tuo piano. Il pagamento avviene dal tuo conto Mobile Money: la tua identità viene verificata tramite il nome del suo titolare. Il badge si disdice in qualsiasi momento.';

  @override
  String get helpQBlock => 'Come bloccare uno sconosciuto?';

  @override
  String get helpABlock =>
      'Apri la chat, tocca il suo nome in alto, poi «Blocca». Non potrà più scriverti né chiamarti, e non ne viene avvisato. In Impostazioni › Privacy, puoi anche silenziare le chiamate da sconosciuti.';

  @override
  String get aboutNameTitle => 'Il significato del nostro nome';

  @override
  String get legalPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String legalUpdatedOn(Object date) {
    return 'Aggiornamento: $date';
  }

  @override
  String get legalDownloadPdf => 'Scarica in PDF';

  @override
  String get legalPdfFailed => 'Impossibile generare il PDF per ora.';

  @override
  String get termsLot1Messaging =>
      'Pokou è un servizio di messaggistica: ognuno resta responsabile di ciò che invia.';

  @override
  String get privacyLot1Numbers =>
      'Nessun numero di telefono viene mostrato nelle chat di gruppo.';

  @override
  String get privacyLot1Codes =>
      'Una richiesta di codice segreto viene rilevata sul tuo telefono, senza che Pokou legga il messaggio.';

  @override
  String get actionEdit => 'Modifica';

  @override
  String statusVisibleBy(Object audience) {
    return 'Visibile a: $audience';
  }

  @override
  String get statusFeedSubtitle => 'Visibili 24 h, poi scompaiono';

  @override
  String get statusRecent => 'Recenti';

  @override
  String get statusSeen => 'Visti';

  @override
  String get statusNoneYet => 'Nessuno stato per ora.';

  @override
  String get statusJustNow => 'Proprio ora';

  @override
  String statusMinutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuti fa',
      one: '1 minuto fa',
    );
    return '$_temp0';
  }

  @override
  String statusHoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ore fa',
      one: '1 ora fa',
    );
    return '$_temp0';
  }

  @override
  String statusYesterdayAt(Object time) {
    return 'Ieri, $time';
  }

  @override
  String get statusLikeAction => 'Mi piace';

  @override
  String statusReportBody(Object name) {
    return 'Segnalare lo stato di $name al team Pokou?';
  }

  @override
  String get statusReportSent => 'Stato segnalato.';

  @override
  String get changeNumberHint => 'Numero';

  @override
  String get changeNumberInfoLot1 =>
      'Il tuo account, le tue chat e il tuo badge Pokou certificato ti seguono. Un codice viene inviato al nuovo numero.';

  @override
  String statusExcludedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contatti esclusi',
      one: '1 contatto escluso',
      zero: 'Nessun contatto escluso',
    );
    return '$_temp0';
  }

  @override
  String statusAllowedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contatti',
      one: '1 contatto',
      zero: 'Nessuno per ora',
    );
    return '$_temp0';
  }

  @override
  String get statusRule24h => 'Uno stato scompare dopo 24 h';

  @override
  String get statusRuleViewers => 'Solo tu vedi chi ha visto i tuoi stati';

  @override
  String get statusRuleViewersSub => 'Nessun altro vede questo numero';

  @override
  String get statusRuleReply => 'Una risposta arriva in privato';

  @override
  String get statusRuleReplySub => 'Nella vostra chat a due';

  @override
  String get statusRuleReport => 'Ogni stato può essere segnalato';

  @override
  String get statusProofNote =>
      'Gli stati non sono messaggi di una chat: la modalità prova non li riguarda.';

  @override
  String get koryMqVerified => 'verificato';

  @override
  String koryMqCollectorLine(String name, String wallet) {
    return 'Collettore: $name · $wallet · verificato tramite codice';
  }

  @override
  String koryMqBeneficiaryLine(String name) {
    return 'Beneficiario: $name';
  }

  @override
  String koryMqOpenOperatorApp(String operator) {
    return 'Apri l\'app $operator';
  }

  @override
  String get koryMqDialUssd => 'Componi il codice USSD';

  @override
  String get koryMqPrefilled => 'precompilato';

  @override
  String koryMqCheckWalletOf(String operator) {
    return 'Controlla nella tua app $operator o nell\'SMS dell\'operatore. Ogni risposta viene registrata con data e ora nel registro.';
  }

  @override
  String koryMqRoundSubtitle(String title, String current, String total) {
    return '$title · turno $current di $total';
  }

  @override
  String koryMqAmountConfirmed(String amount) {
    return '$amount confermati';
  }

  @override
  String koryMqOnExpected(String amount) {
    return 'su $amount attesi';
  }

  @override
  String koryMqTimesStake(String count, String amount) {
    return '$count × $amount';
  }

  @override
  String koryMqLeveeCounts(String confirmed, String toConfirm, String late) {
    return '$confirmed confermate · $toConfirm da confermare · $late in ritardo';
  }

  @override
  String koryMqReminded(String when) {
    return 'sollecito $when';
  }

  @override
  String get koryMqThisMorning => 'stamattina';

  @override
  String koryMqTodayAt(String time) {
    return 'oggi alle $time';
  }

  @override
  String get koryMqYesterday => 'ieri';

  @override
  String koryMqOnDay(String day) {
    return 'il $day';
  }

  @override
  String get koryMqLeveeDay => 'Giorno dell\'incasso';

  @override
  String get koryMqDueDay => 'Giorno della scadenza';

  @override
  String get koryMqDue => 'Scadenza';

  @override
  String koryMqEveryWeekday(String weekday) {
    return 'ogni $weekday';
  }

  @override
  String koryMqDayOfMonth(String day) {
    return 'il $day del mese';
  }

  @override
  String get koryMqBeneficiary => 'Beneficiario';

  @override
  String get koryMqGoalOptional => 'Obiettivo (facoltativo)';

  @override
  String get koryMqAmountPerMember => 'Importo per membro';

  @override
  String get koryMqMembers => 'Membri';

  @override
  String get koryMqRounds => 'Turni';

  @override
  String koryMqPlusFeeNotice(String ht, String ttc) {
    return 'Kory Plus · $ht IVA esclusa ($ttc IVA inclusa) per membro, una sola volta, all\'apertura. Le quote vanno direttamente al beneficiario di ogni turno.';
  }

  @override
  String get koryMqFreeNoticeDue =>
      'Senza costi. Pokou non tocca il denaro: a ogni scadenza, ognuno versa al collettore dal proprio conto Mobile Money.';

  @override
  String koryMqRoundCounts(String confirmed, String declared, String late) {
    return '$confirmed confermate · $declared dichiarate · $late in ritardo';
  }

  @override
  String get koryMqStake => 'Quota';

  @override
  String koryMqTtc(String amount) {
    return '$amount IVA inclusa';
  }

  @override
  String koryMqFeeHtOnce(String amount) {
    return '$amount IVA esclusa, una sola volta, tramite mobile money o carta';
  }

  @override
  String koryMqPayForRemaining(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Paga per i $count rimanenti · $amount IVA inclusa',
      one: 'Paga per l\'ultimo · $amount IVA inclusa',
    );
    return '$_temp0';
  }

  @override
  String koryMqPayTtcByCashPay(String amount) {
    return 'Paga $amount IVA inclusa';
  }

  @override
  String get koryMqStartsWhenAllPaid =>
      'La tontina parte quando tutti hanno pagato i costi e accettato. Costi non rimborsabili una volta aperta la tontina.';

  @override
  String get koryMqAdd => 'Aggiungi';

  @override
  String get koryMqAddMember => 'Aggiungi un membro';

  @override
  String get koryMqEveryoneIn =>
      'Tutti i membri della chat sono già nella tontina.';

  @override
  String get koryMqOnPokou => 'Su Pokou';

  @override
  String get koryMqRemoveDeputy => 'Togli il ruolo di supplente';

  @override
  String get koryMqRemoveMember => 'Rimuovi dalla tontina';

  @override
  String koryMqAndOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e altri $count',
      one: 'e 1 altro',
    );
    return '$_temp0';
  }

  @override
  String get koryMqRemindersTitle => 'Promemoria di questa quota';

  @override
  String get koryMqRemindersSub => 'G−2, giorno G e sollecito G+1';

  @override
  String koryMqConfirmedOf(String done, String total) {
    return '$done confermate su $total';
  }

  @override
  String get koryMqUpToDate => 'In regola';

  @override
  String koryMqConfirmedDeclared(String confirmed, String declared) {
    return '$confirmed confermate · $declared dichiarate';
  }

  @override
  String koryMqLateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in ritardo',
      one: '1 in ritardo',
    );
    return '$_temp0';
  }

  @override
  String koryMqHaveContributed(String done, String total) {
    return '$done su $total hanno versato la quota';
  }

  @override
  String get koryMqPlusFeeNotRefunded =>
      'I costi Kory Plus non vengono rimborsati.';

  @override
  String get koryMqSeeTontine => 'Vedi la tontina';

  @override
  String koryMqAllPaid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count membri hanno pagato i loro costi. La tontina è aperta.',
      one: 'Il membro ha pagato i suoi costi. La tontina è aperta.',
    );
    return '$_temp0';
  }

  @override
  String get koryMqAmounts => 'Importi';

  @override
  String get koryMqVerifiedByCode => 'verificato tramite codice';

  @override
  String koryMqOnPlanned(String amount) {
    return 'su $amount previsti';
  }

  @override
  String koryMqPeriodCounts(String up, String pending, String late) {
    return '$up in regola · $pending da confermare · $late in ritardo';
  }

  @override
  String get koryMqPreviousMonths => 'Mesi precedenti';

  @override
  String koryMqAmountMonthlyOn(String amount, String day) {
    return '$amount, il $day di ogni mese';
  }

  @override
  String get koryMqOutsidersAfter => 'Fuori dal gruppo: dopo la creazione';

  @override
  String get koryMqAddOutside => 'Aggiungi fuori dal gruppo';

  @override
  String get koryMqConfirms => 'Conferma';

  @override
  String koryMqAndOtherMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'e altri $count membri',
      one: 'e 1 altro membro',
    );
    return '$_temp0';
  }

  @override
  String koryMqDueFrom(String day, String date) {
    return '$day, dal $date';
  }

  @override
  String get koryMqRemindersNotice =>
      'Promemoria a G−2 e il giorno G, sollecito a G+1 se non è stato dichiarato nulla; ognuno può disattivarli per sé.';

  @override
  String get koryMqChangeCollectorSub =>
      'Nuovo numero verificato tramite codice; tutti avvisati';

  @override
  String get offiEntryTitle => 'Area farmacia';

  @override
  String offiEntryToDo(String pharmacy, int count) {
    return '$pharmacy · $count da gestire';
  }

  @override
  String get offiNotStaffTitle => 'Nessuna farmacia su questo account';

  @override
  String get offiNotStaffBody =>
      'Questo numero non è associato al personale di nessuna farmacia Honam.';

  @override
  String get offiTabOrders => 'Ordini';

  @override
  String get offiTabHistory => 'Cronologia';

  @override
  String get offiTabSubscription => 'Abbonamento';

  @override
  String get offiTabAccount => 'Account';

  @override
  String get offiLeave => 'Esci dall\'area farmacia';

  @override
  String get offiOpen => 'Aperta';

  @override
  String get offiHidden => 'Non visibile';

  @override
  String offiSuspended(String reason) {
    return 'Farmacia sospesa: $reason';
  }

  @override
  String get offiWalletNotVerified =>
      'I pazienti non La vedono ancora: il Suo conto Mobile Money deve essere verificato dal team Pokou.';

  @override
  String get offiRenewToShow =>
      'I pazienti non La vedono più: abbonamento o credito da rinnovare.';

  @override
  String get offiPatient => 'Paziente';

  @override
  String get offiAgoNow => 'proprio ora';

  @override
  String offiAgoMinutes(int minutes) {
    return '$minutes min fa';
  }

  @override
  String offiAgoHours(int hours) {
    return '$hours h fa';
  }

  @override
  String get offiStepReceived => 'Ricevuto';

  @override
  String get offiStepQuote => 'Preventivo';

  @override
  String get offiStepPaid => 'Pagato';

  @override
  String get offiStepReady => 'Pronto';

  @override
  String get offiStepDelivered => 'Consegnato';

  @override
  String offiStepSemantics(String step) {
    return 'Fase in corso: $step';
  }

  @override
  String get offiTimelineQuoted => 'Preventivo inviato';

  @override
  String get offiTimelineAccepted => 'Preventivo accettato';

  @override
  String get offiOrdersTitle => 'Ordini';

  @override
  String offiSegToDo(int count) {
    return 'Da gestire · $count';
  }

  @override
  String offiSegOngoing(int count) {
    return 'In corso · $count';
  }

  @override
  String offiSegDelivered(int count) {
    return 'Consegnati · $count';
  }

  @override
  String get offiEmptyToDo => 'Niente da gestire';

  @override
  String get offiEmptyOngoing => 'Nessun ordine in corso';

  @override
  String get offiEmptyDelivered => 'Nessun ordine consegnato';

  @override
  String get offiEmptyBody =>
      'Le nuove ricette arrivano qui appena una paziente gliele invia.';

  @override
  String get offiTagNew => 'Nuova ricetta';

  @override
  String get offiTagQuoteSent => 'Preventivo inviato';

  @override
  String get offiTagPaymentToConfirm => 'Pagamento da confermare';

  @override
  String get offiTagPaymentAwaited => 'Pagamento atteso';

  @override
  String get offiTagMissingChoice => 'In attesa della scelta della paziente';

  @override
  String get offiTagReadyToGo => 'Pronto a partire';

  @override
  String get offiTagSearching => 'Ricerca di un corriere';

  @override
  String get offiTagCourierComing => 'Corriere in arrivo';

  @override
  String get offiTagInDelivery => 'In consegna';

  @override
  String get offiTagCourseToPay => 'Corsa da pagare';

  @override
  String get offiTagDelivered => 'Consegnato';

  @override
  String get offiTagCancelled => 'Annullato';

  @override
  String get offiTagRejected => 'Rifiutato';

  @override
  String get offiTagExpired => 'Scaduto';

  @override
  String get offiTagRefunded => 'Rimborsato';

  @override
  String offiAwaitedOnWallet(String amount) {
    return '$amount attesi sul Suo conto Mobile Money';
  }

  @override
  String offiPaidAt(String amount, String time) {
    return 'Pagato $amount alle $time';
  }

  @override
  String get offiNoCourierYet => 'Nessun corriere per ora';

  @override
  String offiDeliveredBy(String time, String courier) {
    return 'Consegnato alle $time · $courier';
  }

  @override
  String get offiMakeQuote => 'Prepara il preventivo';

  @override
  String get offiCheckPayment => 'Verifica il pagamento';

  @override
  String get offiAskCourier => 'Richiedi un corriere';

  @override
  String offiQuoteTitle(String patient) {
    return 'Preventivo per $patient';
  }

  @override
  String offiReceivedAt(String time) {
    return 'ricevuta alle $time';
  }

  @override
  String offiPrescriptionOf(String patient) {
    return 'Ricetta di $patient';
  }

  @override
  String get offiZoom => 'Ingrandisci';

  @override
  String get offiOriginalToCollect => 'Ricetta originale da ritirare';

  @override
  String offiOriginalNotice(String patient) {
    return '$patient verrà avvisata: «Prepara l\'originale della tua ricetta per il corriere.» Il corriere lo riporta alla farmacia.';
  }

  @override
  String get offiProducts => 'Prodotti';

  @override
  String get offiAddProduct => 'Aggiungi un prodotto';

  @override
  String get offiAddProductTitle => 'Aggiungi un prodotto';

  @override
  String get offiEditProduct => 'Modifica il prodotto';

  @override
  String get offiRemoveProduct => 'Rimuovi il prodotto';

  @override
  String get offiProductName => 'Prodotto';

  @override
  String get offiProductNameHint => 'Es. Amoxicillina 500 mg, 12 capsule';

  @override
  String get offiProductQuantity => 'Quantità';

  @override
  String get offiProductUnitPrice => 'Prezzo unitario';

  @override
  String get offiAvailable => 'Disponibile';

  @override
  String get offiUnavailable => 'Non disponibile';

  @override
  String get offiAvailableHint =>
      'Un prodotto non disponibile resta visibile sul preventivo, senza essere conteggiato.';

  @override
  String offiQuantity(int count) {
    return '× $count';
  }

  @override
  String get offiSave => 'Salva';

  @override
  String get offiMedicines => 'Medicinali';

  @override
  String get offiCourseAddedByHonam => 'Corsa, aggiunta da Honam';

  @override
  String get offiOriginalReturn => 'Riconsegna dell\'originale';

  @override
  String get offiTotalToPay => 'Totale da pagare';

  @override
  String get offiCourseNote =>
      'Il prezzo della corsa è fissato da Honam in base al paese; Lei lo versa al corriere dopo la consegna.';

  @override
  String offiQuoteSend(String patient) {
    return 'Invia il preventivo a $patient';
  }

  @override
  String get offiQuoteUpdate => 'Modifica il preventivo';

  @override
  String offiQuoteSent(String patient) {
    return 'Preventivo inviato a $patient';
  }

  @override
  String get offiQuoteNothingAvailable =>
      'Nessun prodotto disponibile: rifiuti piuttosto la ricetta.';

  @override
  String offiQuoteWaiting(String patient, String date) {
    return 'Preventivo inviato: $patient ha tempo fino al $date per accettarlo.';
  }

  @override
  String get offiRejectPrescription => 'Rifiuta la ricetta';

  @override
  String get offiRejectTitle => 'Rifiuta la ricetta';

  @override
  String offiPatientReceivedAt(String patient, String time) {
    return '$patient · ricevuta alle $time';
  }

  @override
  String get offiReason => 'Motivo';

  @override
  String get offiReasonUnavailable => 'Prodotti non disponibili';

  @override
  String offiReasonUnavailableHint(String patient) {
    return '$patient vedrà altre farmacie vicine';
  }

  @override
  String get offiReasonIllegible => 'Ricetta illeggibile o incompleta';

  @override
  String get offiReasonIllegibleHint => 'Spesso basta una nuova foto';

  @override
  String get offiReasonInPerson => 'Dispensazione di persona obbligatoria';

  @override
  String offiReasonInPersonHint(String patient) {
    return '$patient potrà ritirarla in farmacia';
  }

  @override
  String get offiReasonExpired => 'Ricetta scaduta o dubbia';

  @override
  String get offiReasonExpiredHint =>
      'Da presentare di persona a un farmacista';

  @override
  String get offiReasonOutOfZone => 'Fuori dalla Sua zona di consegna';

  @override
  String offiReasonOutOfZoneHint(String patient) {
    return '$patient vedrà farmacie più vicine';
  }

  @override
  String get offiReasonOther => 'Altro motivo';

  @override
  String get offiReasonOtherHint => 'Lo spieghi nel messaggio';

  @override
  String offiMessageFor(String patient) {
    return 'Messaggio per $patient';
  }

  @override
  String offiRejectMsgUnavailable(String patient) {
    return 'Buongiorno $patient, oggi non abbiamo tutti i prodotti della Sua ricetta. Honam Le propone farmacie vicine che possono servirLa.';
  }

  @override
  String offiRejectMsgIllegible(String patient) {
    return 'Buongiorno $patient, nella foto la Sua ricetta è illeggibile o incompleta. Può inviarla di nuovo, ben distesa e nitida?';
  }

  @override
  String offiRejectMsgInPerson(String patient) {
    return 'Buongiorno $patient, questo trattamento deve essere dispensato di persona. Può venire a ritirarlo in farmacia.';
  }

  @override
  String offiRejectMsgExpired(String patient) {
    return 'Buongiorno $patient, questa ricetta è scaduta o non possiamo convalidarla a distanza. La presenti di persona a un farmacista.';
  }

  @override
  String offiRejectMsgOutOfZone(String patient) {
    return 'Buongiorno $patient, il Suo indirizzo è fuori dalla nostra zona di consegna. Honam Le propone farmacie più vicine.';
  }

  @override
  String offiRejectMsgOther(String patient) {
    return 'Buongiorno $patient, non possiamo evadere questa ricetta: ';
  }

  @override
  String get offiAskNewPhoto => 'Chiedi piuttosto una nuova foto';

  @override
  String offiAskPhotoMessage(String patient) {
    return 'Buongiorno $patient, la foto della Sua ricetta non è leggibile. Può inviarne una nuova, ben distesa e nitida?';
  }

  @override
  String offiMessageSentTo(String patient) {
    return 'Messaggio inviato a $patient';
  }

  @override
  String offiRejectAndNotify(String patient) {
    return 'Rifiuta e avvisa $patient';
  }

  @override
  String get offiRejectedTitle => 'Ricetta rifiutata';

  @override
  String get offiExpiredTitle => 'Preventivo scaduto';

  @override
  String get offiExpiredBody =>
      'Il preventivo non è stato accettato in tempo: l\'ordine è chiuso, senza nulla da rimborsare.';

  @override
  String offiPatientNotifiedAt(String patient, String time) {
    return '$patient · avvisata alle $time';
  }

  @override
  String offiRejectedNothingPaid(String patient) {
    return '$patient non ha pagato nulla: non c\'è niente da rimborsare.';
  }

  @override
  String offiMessageSentToTitle(String patient) {
    return 'Messaggio inviato a $patient';
  }

  @override
  String get offiWhatNext => 'Cosa succede dopo';

  @override
  String offiNext1(String patient) {
    return '$patient riceve il Suo messaggio e il motivo.';
  }

  @override
  String get offiNext2 =>
      'Honam le propone le farmacie aperte più vicine: lei vi rinvia la ricetta con un gesto.';

  @override
  String get offiNext3 =>
      'L\'ordine passa nella Sua cronologia, con il motivo.';

  @override
  String offiPaymentTitle(String patient) {
    return 'Pagamento di $patient';
  }

  @override
  String get offiPaymentPendingTitle => 'Pagamento in attesa';

  @override
  String offiQuoteSentAt(String time) {
    return 'Preventivo inviato alle $time';
  }

  @override
  String offiPatientRemindedAt(String patient, String time) {
    return '$patient · sollecitata alle $time';
  }

  @override
  String get offiAmountAwaited => 'Importo atteso';

  @override
  String offiOnYourWallet(String wallet) {
    return 'Sul Suo conto Mobile Money · $wallet';
  }

  @override
  String get offiPending => 'In attesa';

  @override
  String offiPatientDeclaredPaid(String patient, String time) {
    return '$patient ha segnalato il pagamento alle $time';
  }

  @override
  String get offiCheckBeforeValidating =>
      'Verifichi la ricezione nella Sua app Mobile Money o nell\'SMS dell\'operatore prima di convalidare. Il denaro non passa da Pokou.';

  @override
  String get offiFollowUp => 'Monitoraggio';

  @override
  String get offiOrder => 'Ordine';

  @override
  String get offiCourse => 'Corsa';

  @override
  String offiOtherNumberNote(String patient) {
    return 'Se $patient ha pagato su un altro numero, solo il suo operatore può recuperare il denaro: non passa mai da Pokou.';
  }

  @override
  String get offiPaymentReceived => 'Pagamento ricevuto, preparo';

  @override
  String get offiPaymentFinallyReceived => 'Pagamento ricevuto alla fine';

  @override
  String get offiNotYetReceived => 'Non ancora ricevuto';

  @override
  String get offiConfirmPaymentTitle => 'Pagamento ricevuto?';

  @override
  String offiConfirmPaymentBody(String amount) {
    return 'Conferma di aver ricevuto $amount sul suo conto Mobile Money? L\'ordine passa in preparazione e 100 FCFA vengono scalati dal suo credito.';
  }

  @override
  String get offiConfirmPaymentYes => 'Sì, ricevuto';

  @override
  String get offiCancelOrder => 'Annulla l\'ordine';

  @override
  String get offiCancelOrderTitle => 'Annullare l\'ordine?';

  @override
  String get offiCancelOrderYes => 'Annulla l\'ordine';

  @override
  String get offiCancelUnpaidBody =>
      'Non è stato ricevuto nulla: l\'ordine è chiuso senza rimborso e la paziente viene avvisata.';

  @override
  String get offiCancelUnpaidReason => 'Pagamento non ricevuto dalla farmacia';

  @override
  String get offiPaymentMissingTitle => 'Pagamento non ricevuto';

  @override
  String offiPatientAwaits(String patient, String amount) {
    return '$patient · $amount attesi';
  }

  @override
  String offiWhatPatientSaid(String patient) {
    return 'Cosa ha segnalato $patient';
  }

  @override
  String get offiTime => 'Ora';

  @override
  String get offiAmount => 'Importo';

  @override
  String get offiWhatYouSee => 'Cosa constata';

  @override
  String get offiNothingReceived => 'Niente ricevuto';

  @override
  String offiNothingReceivedHint(String patient) {
    return '$patient deve verificare numero e importo';
  }

  @override
  String get offiDifferentAmount => 'Ricevuto un importo diverso';

  @override
  String offiDifferentAmountHint(String patient) {
    return 'Lo indichi: $patient dovrà pagare il resto';
  }

  @override
  String get offiAmountReceived => 'Importo ricevuto';

  @override
  String get offiDontPrepareYet =>
      'Non prepari nulla finché il denaro non compare sul Suo conto. Uno screenshot o un SMS inoltrato non provano un pagamento.';

  @override
  String offiNotifyPatient(String patient) {
    return 'Avvisa $patient';
  }

  @override
  String get offiWaitMore => 'Attendi ancora';

  @override
  String offiNotReceivedMessage(String patient, String amount, String wallet) {
    return 'Buongiorno $patient, la farmacia non ha ricevuto i Suoi $amount su $wallet. Verifichi numero e importo, poi invii di nuovo il riferimento del pagamento.';
  }

  @override
  String offiDifferentAmountMessage(
    String patient,
    String received,
    String expected,
    String rest,
  ) {
    return 'Buongiorno $patient, la farmacia ha ricevuto $received invece di $expected. Restano $rest da pagare perché possiamo preparare il Suo ordine.';
  }

  @override
  String offiPreparationTitle(String patient) {
    return 'Preparazione per $patient';
  }

  @override
  String get offiProductsToPrepare => 'Prodotti da preparare';

  @override
  String get offiMissing => 'Mancante';

  @override
  String get offiMissingProduct => 'Prodotto mancante';

  @override
  String offiMissingReason(String names) {
    return 'Mancante: $names';
  }

  @override
  String offiHonamProposes(String patient) {
    return 'Honam propone a $patient';
  }

  @override
  String get offiReceiveRest => 'Ricevere il resto';

  @override
  String get offiReceiveRestHint => 'Gli altri prodotti vengono consegnati';

  @override
  String get offiCancelAll => 'Annullare tutto';

  @override
  String get offiCancelAllHint => 'E ordinare altrove';

  @override
  String get offiRefunded => 'rimborsati';

  @override
  String offiWaitingChoice(String patient) {
    return 'In attesa della scelta di $patient';
  }

  @override
  String get offiWaitingChoiceShort => 'Scelta attesa';

  @override
  String get offiPatientKeeps => 'Riceve il resto';

  @override
  String offiRefundToDo(String amount, String patient) {
    return 'Rimborsa $amount a $patient';
  }

  @override
  String offiRefundConfirmedShort(String amount) {
    return 'Rimborso di $amount confermato';
  }

  @override
  String get offiNoCourierYetNote =>
      'Nessun corriere è stato ancora chiamato: lo si chiama solo quando l\'ordine è pronto. Una mancanza si segnala adesso, non dopo.';

  @override
  String get offiCancelWholeOrder => 'Annulla tutto l\'ordine';

  @override
  String offiCancelPaidBody(String patient, String amount) {
    return '$patient verrà rimborsata di $amount per intero, entro 2 h, solo sul numero che ha pagato.';
  }

  @override
  String get offiCancelPaidReason =>
      'Ordine annullato dalla farmacia; rimborso completo';

  @override
  String offiRefundTitle(String patient) {
    return 'Rimborsa $patient';
  }

  @override
  String offiCancelledAt(String time) {
    return 'Ordine annullato alle $time';
  }

  @override
  String offiRequestedAt(String time) {
    return 'Richiesto alle $time';
  }

  @override
  String offiPatientKeepsRest(String patient) {
    return '$patient riceve il resto';
  }

  @override
  String offiPatientCancelsAll(String patient) {
    return '$patient preferisce annullare tutto';
  }

  @override
  String get offiToRefund => 'Da rimborsare';

  @override
  String offiOnTheirNumber(String phone) {
    return 'Sul suo numero · $phone';
  }

  @override
  String get offiTheNumberThatPaid => 'Il numero che L\'ha pagata';

  @override
  String get offiCopyNumber => 'Copia il numero';

  @override
  String get offiRefundOnlyThisNumber =>
      'Rimborsi solo questo numero, anche se qualcuno gliene indica un altro.';

  @override
  String get offiTransferReference => 'Riferimento del trasferimento';

  @override
  String get offiTransferReferenceHint => 'Si trova nell\'SMS di conferma';

  @override
  String offiRefundBefore(String time, String patient, String amount) {
    return 'Da fare entro le $time. $patient deve ricevere $amount: se ci sono commissioni, sono a Suo carico.';
  }

  @override
  String offiIRefunded(String patient) {
    return 'Ho rimborsato $patient';
  }

  @override
  String offiWaitingPatientConfirm(String patient) {
    return 'In attesa della conferma di $patient';
  }

  @override
  String get offiCancelledTitle => 'Ordine annullato';

  @override
  String offiPatientCancelledAt(String patient, String time) {
    return '$patient · annullato alle $time';
  }

  @override
  String get offiRefundConfirmed => 'Rimborso confermato';

  @override
  String offiRefundSentTo(String amount, String patient) {
    return '$amount inviati a $patient';
  }

  @override
  String offiRefundSentToAt(String amount, String patient, String time) {
    return '$amount inviati a $patient alle $time';
  }

  @override
  String offiReference(String reference) {
    return 'Rif. $reference';
  }

  @override
  String offiPatientConfirmedAt(String patient, String time) {
    return '$patient ha confermato la ricezione alle $time';
  }

  @override
  String get offiCancelledNothingPaid =>
      'Ordine annullato prima del pagamento: niente da rimborsare.';

  @override
  String offiCollectedFrom(String patient) {
    return 'Incassato da $patient';
  }

  @override
  String offiRefundedTo(String patient) {
    return 'Rimborsato a $patient';
  }

  @override
  String get offiCourseNoCourier => 'Corsa, nessun corriere chiamato';

  @override
  String get offiLeftForPharmacy => 'Resta alla farmacia';

  @override
  String get offiWhatHonamKeeps => 'Quanto trattiene Honam';

  @override
  String offiKeptInHistory(String reason) {
    return 'L\'ordine resta nella Sua cronologia con il motivo: $reason';
  }

  @override
  String get offiAskCourierTitle => 'Richiedi un corriere';

  @override
  String offiOrderOf(String patient, String address) {
    return 'Ordine di $patient · $address';
  }

  @override
  String get offiSearching => 'Ricerca in corso…';

  @override
  String offiSince(int minutes, int seconds) {
    return 'Da $minutes min $seconds';
  }

  @override
  String get offiProposedAttached => 'Proposta ai Suoi corrieri abituali';

  @override
  String offiProposedAttachedHint(int minutes) {
    return 'La vedono $minutes min prima degli altri';
  }

  @override
  String get offiProposedZone => 'Proposta ai corrieri della zona';

  @override
  String get offiCourierAccepts => 'Un corriere accetta';

  @override
  String get offiCourierAcceptsHint =>
      'Vede il suo nome e la schermata passa alla consegna';

  @override
  String get offiCoursePaidToCourier => 'Corsa pagata al corriere';

  @override
  String get offiBy => 'Da';

  @override
  String get offiByYourWallet =>
      'La Sua farmacia, dal proprio conto Mobile Money';

  @override
  String offiSealedNote(String patient) {
    return 'Il pacco resta chiuso, a nome di $patient. Il corriere non vede né la ricetta né i prodotti.';
  }

  @override
  String get offiNoCourierTitle => 'Nessun corriere disponibile';

  @override
  String offiNoCourierBody(int minutes) {
    return 'Nessun corriere ha accettato la corsa da $minutes minuti.';
  }

  @override
  String get offiRetrySearch => 'Aggiorna la ricerca';

  @override
  String get offiProposePickupTitle => 'Proponi il ritiro in farmacia';

  @override
  String offiProposePickupBody(String patient, String amount) {
    return '$patient viene avvisata. Se accetta di venire, Lei le rimborsa la corsa di $amount.';
  }

  @override
  String get offiProposePickup => 'Proponi il ritiro';

  @override
  String offiPickupMessage(String patient, String amount) {
    return 'Buongiorno $patient, al momento non c\'è nessun corriere disponibile. Può ritirare il Suo ordine in farmacia: in quel caso Le rimborseremo la corsa di $amount.';
  }

  @override
  String get offiInviteCouriers => 'Invita i Suoi fattorini abituali';

  @override
  String get offiBackToOrders => 'Torna agli ordini';

  @override
  String offiDeliveryTitle(String patient) {
    return 'Consegna per $patient';
  }

  @override
  String get offiVerifiedCourier => 'Corriere verificato';

  @override
  String offiAcceptedAt(String time) {
    return 'Ha accettato la corsa alle $time.';
  }

  @override
  String get offiWrite => 'Scrivi';

  @override
  String get offiHandover => 'Consegna del pacco';

  @override
  String offiCheckSealed(String patient) {
    return 'Sacchetto chiuso, a nome di $patient.';
  }

  @override
  String get offiCheckDosage => 'Posologia annotata su ogni confezione';

  @override
  String get offiCheckPhoto => 'La persona al banco è quella della foto';

  @override
  String get offiAfterDelivery => 'Dopo la consegna';

  @override
  String offiAfterDeliveryBody(String patient, String courier) {
    return '$patient dà il suo codice a $courier, che lo inserisce in Honam: l\'ordine si chiude.';
  }

  @override
  String offiCourseToPay(String courier) {
    return 'Corsa da pagare a $courier';
  }

  @override
  String offiHandedTo(String courier) {
    return 'Pacco consegnato a $courier';
  }

  @override
  String get offiFollowDelivery => 'Segui la consegna';

  @override
  String get offiReportDefault => 'Segnala un\'inadempienza del corriere';

  @override
  String offiHandedAt(String courier, String time) {
    return 'Pacco consegnato a $courier alle $time';
  }

  @override
  String get offiTrackingNote =>
      'Posizione aggiornata ogni 15 secondi, visibile fino all\'inserimento del codice. Non viene conservata dopo la consegna.';

  @override
  String offiDeliveredTo(String patient) {
    return 'Consegnato a $patient';
  }

  @override
  String offiCodeEnteredBy(String courier, String time) {
    return 'Codice inserito da $courier alle $time';
  }

  @override
  String get offiToSettle => 'Da saldare';

  @override
  String offiPayCourierOn(String courier) {
    return 'Paghi $courier sul suo conto Mobile Money:';
  }

  @override
  String get offiNoFeeOnPayment =>
      'Pokou non trattiene nulla su questo pagamento.';

  @override
  String offiPaidToCourier(String courier) {
    return 'Corsa versata a $courier';
  }

  @override
  String offiIPaid(String courier) {
    return 'Ho pagato $courier';
  }

  @override
  String offiWaitingCourierConfirm(String courier) {
    return 'In attesa della conferma di $courier';
  }

  @override
  String get offiOriginal => 'Ricetta originale';

  @override
  String get offiOriginalBack => 'Ricevuta';

  @override
  String offiOriginalCollected(String courier, String time) {
    return 'Ritirata da $courier alle $time, da riportare al suo prossimo passaggio.';
  }

  @override
  String offiOriginalWithCourier(String courier) {
    return 'Presso $courier, da riportare al suo prossimo passaggio.';
  }

  @override
  String offiOriginalReturnedAt(String date) {
    return 'Riportata in farmacia il $date.';
  }

  @override
  String get offiOriginalReceived => 'Originale ricevuto';

  @override
  String get offiClosedTitle => 'Ordine chiuso';

  @override
  String offiPatientDeliveredAt(String patient, String time) {
    return '$patient · consegnato alle $time';
  }

  @override
  String get offiCourseSettled => 'Corsa saldata';

  @override
  String offiCourseSettledBody(String amount, String courier, String time) {
    return '$amount pagati a $courier; $courier ha confermato la ricezione alle $time.';
  }

  @override
  String get offiReportDeliveryDefault => 'Segnala un problema di consegna';

  @override
  String get offiCouriersTitle => 'I Suoi corrieri';

  @override
  String get offiInviteYourCouriers => 'Inviti i Suoi fattorini abituali';

  @override
  String offiInviteYourCouriersBody(int minutes) {
    return 'Le Sue corse vengono proposte prima a loro, per $minutes min, prima degli altri corrieri della zona. Restano liberi di accettare altre farmacie. Devono essere corrieri Pokou convalidati.';
  }

  @override
  String get offiNoAttachedCourier => 'Nessun corriere abituale per ora.';

  @override
  String offiDefaults(int count) {
    return '$count inadempienza/e';
  }

  @override
  String offiUnpaidCourses(int count) {
    return '$count corsa/e da pagare';
  }

  @override
  String offiCoursesCount(int count) {
    return '$count corse';
  }

  @override
  String get offiAttached => 'Abituale';

  @override
  String get offiCourierSuspended => 'Sospeso';

  @override
  String get offiShareLink => 'Condividi il link';

  @override
  String get offiAttachByNumber => 'Associa';

  @override
  String get offiAttachHint =>
      'Il numero di un corriere Pokou già convalidato.';

  @override
  String get offiCourierNumber => 'Numero del corriere';

  @override
  String get offiAttach => 'Associa';

  @override
  String get offiCourierAttached => 'Corriere associato';

  @override
  String get offiCouriersNote =>
      'Se nessun corriere abituale è disponibile, la corsa va ai corrieri della zona, come sempre.';

  @override
  String get offiDetachHint => 'Tenga premuto su un corriere per rimuoverlo.';

  @override
  String offiDetachTitle(String name) {
    return 'Rimuovere $name?';
  }

  @override
  String get offiDetachBody => 'Non vedrà più per primo le Sue corse.';

  @override
  String get offiDetach => 'Rimuovi';

  @override
  String offiCourierInviteText(String pharmacy) {
    return 'Consegna per $pharmacy con Honam: installa Pokou e diventa corriere';
  }

  @override
  String offiChatSubtitle(String patient) {
    return 'Corriere verificato · corsa di $patient';
  }

  @override
  String offiChatNotice(String patient) {
    return 'Chat tra la farmacia e il corriere, legata alla corsa di $patient. La paziente non la vede. I numeri restano nascosti.';
  }

  @override
  String get offiQuickReady => 'Il pacco è pronto';

  @override
  String get offiQuickWhere => 'Dove si trova?';

  @override
  String get offiQuickThanks => 'Grazie';

  @override
  String offiWriteTo(String courier) {
    return 'Scrivi a $courier…';
  }

  @override
  String get offiSend => 'Invia';

  @override
  String get offiDefectTitle => 'Segnala un\'inadempienza';

  @override
  String offiCourseOf(String courier, String date) {
    return 'Corsa di $courier · $date';
  }

  @override
  String get offiWhatHappened => 'Cosa è successo?';

  @override
  String get offiDefectNoShow => 'Corriere mai arrivato';

  @override
  String get offiDefectLate => 'Grave ritardo, senza avvisare';

  @override
  String get offiDefectDamaged => 'Pacco aperto o danneggiato';

  @override
  String get offiDefectOriginal => 'Originale della ricetta non riportato';

  @override
  String get offiDefectBehaviour => 'Comportamento inappropriato';

  @override
  String get offiDetails => 'Dettagli';

  @override
  String offiDefectNoteOngoing(String courier) {
    return 'L\'inadempienza viene conteggiata a $courier e l\'ordine torna «pronto» per un altro corriere. Alla 3ª inadempienza, l\'account corriere viene sospeso.';
  }

  @override
  String offiDefectNoteDelivered(String courier) {
    return 'L\'inadempienza viene conteggiata a $courier. Alla 3ª inadempienza, l\'account corriere viene sospeso.';
  }

  @override
  String get offiSendReport => 'Invia la segnalazione';

  @override
  String get offiDefaultSent => 'Segnalazione inviata';

  @override
  String get offiHistoryTitle => 'Cronologia';

  @override
  String get offiPreviousMonth => 'Mese precedente';

  @override
  String get offiNextMonth => 'Mese successivo';

  @override
  String get offiStatDelivered => 'Consegnati';

  @override
  String get offiStatCollected => 'Incassato';

  @override
  String get offiStatCollectedHint => 'medicinali e corse';

  @override
  String get offiStatCancelled => 'Annullati';

  @override
  String get offiFilterAll => 'Tutti';

  @override
  String get offiFilterDelivered => 'Consegnati';

  @override
  String get offiFilterCancelled => 'Annullati';

  @override
  String get offiHistoryEmpty => 'Niente questo mese';

  @override
  String get offiHistoryEmptyBody =>
      'Gli ordini consegnati, rifiutati o annullati compaiono qui.';

  @override
  String offiDeliveredAtShort(String time) {
    return 'consegnato alle $time';
  }

  @override
  String get offiExportMonth => 'Esporta il mese in CSV';

  @override
  String get offiCsvDate => 'Data';

  @override
  String get offiCsvOrder => 'Ordine';

  @override
  String get offiCsvPatient => 'Paziente';

  @override
  String get offiCsvStatus => 'Stato';

  @override
  String get offiCsvMedicines => 'Medicinali (FCFA)';

  @override
  String get offiCsvCourse => 'Corsa (FCFA)';

  @override
  String get offiCsvTotal => 'Incassato (FCFA)';

  @override
  String get offiCsvRefunded => 'Rimborsato (FCFA)';

  @override
  String get offiCsvCourier => 'Corriere';

  @override
  String get offiSubscriptionTitle => 'Abbonamento';

  @override
  String get offiPlanWetri => 'Wétri HONAM';

  @override
  String get offiPlanEpe => 'ÉPÉ HONAM';

  @override
  String get offiActive => 'Attivo';

  @override
  String offiPerMonthHt(String amount) {
    return '$amount IVA esclusa al mese';
  }

  @override
  String offiTtcWithVat(String amount, int vat) {
    return 'Cioè $amount IVA inclusa, con IVA al $vat%';
  }

  @override
  String offiNextPayment(String date) {
    return 'Prossimo pagamento il $date';
  }

  @override
  String get offiRenewNow => 'Rinnova ora';

  @override
  String get offiChoose => 'Scegli questa formula';

  @override
  String get offiPaidByCashPay =>
      'Pagamento su pokou.app: mobile money o carta';

  @override
  String offiFreeMonths(int months) {
    return '$months mesi in omaggio';
  }

  @override
  String offiEpePitch(String price, String instead, String ttc) {
    return '$price IVA esclusa all\'anno invece di $instead, cioè $ttc IVA inclusa';
  }

  @override
  String get offiSwitchToYearly => 'Passa all\'annuale';

  @override
  String get offiCreditTitle => 'Credito ordini';

  @override
  String get offiCreditSubtitle => '100 FCFA per ordine pagato';

  @override
  String get offiCreditBalance => 'Credito';

  @override
  String offiOrdersLeft(int count) {
    return 'Cioè $count ordini pagati';
  }

  @override
  String get offiCreditLow => 'Credito quasi esaurito';

  @override
  String offiBuyCredit(String ht, String ttc) {
    return 'Acquista $ht IVA esclusa · $ttc IVA inclusa';
  }

  @override
  String get offiPricesHt =>
      'Prezzi IVA esclusa, più l\'IVA del paese. Nulla viene concesso prima della conferma del pagamento.';

  @override
  String get offiPaymentPending =>
      'Pagamento in corso: l\'abbonamento o il credito compare appena confermato.';

  @override
  String get offiAccountTitle => 'Account';

  @override
  String get offiOpeningHours => 'Orari';

  @override
  String get offiCounterPhone => 'Telefono del banco';

  @override
  String get offiReceivingWallet => 'Conto Mobile Money di incasso';

  @override
  String get offiWalletVerified => 'verificato';

  @override
  String get offiWalletPending => 'verifica in attesa';

  @override
  String offiAttachedCount(int count) {
    return '$count abituale/i';
  }

  @override
  String get offiOnDuty => 'Farmacia di turno';

  @override
  String get offiOnDutyHint =>
      'I pazienti vedono la dicitura «Di turno» nell\'elenco.';

  @override
  String get offiTeamNote =>
      'Per cambiare indirizzo, orari, conto Mobile Money o aggiungere un collaboratore, scriva al supporto Pokou.';

  @override
  String get courierTransportMoto => 'moto';

  @override
  String get courierTransportBike => 'bici';

  @override
  String get courierTransportWalk => 'a piedi';

  @override
  String get honamPAddAddress => 'Aggiungi l\'indirizzo di consegna';

  @override
  String get honamPAmountToSend => 'Importo da inviare';

  @override
  String honamPArrivesAround(String name, String time) {
    return '$name arriva verso le $time';
  }

  @override
  String honamPArrivesIn(String name, int minutes) {
    return '$name arriva tra $minutes min';
  }

  @override
  String honamPAtKm(String km) {
    return 'a $km km';
  }

  @override
  String honamPCallRelayed(String name) {
    return 'Chiama $name tramite Pokou, numero nascosto';
  }

  @override
  String honamPCancelAllBody(String amount) {
    return 'Non viene consegnato nulla. La farmacia ti rimborsa $amount.';
  }

  @override
  String honamPCheckRecipient(String pharmacy) {
    return 'Controlla che il tuo operatore mostri proprio «$pharmacy» prima di confermare. Si applicano le commissioni dell\'operatore.';
  }

  @override
  String get honamPCodeLater =>
      'Il tuo codice di consegna compare quando il corriere è in viaggio. Dallo solo a lui, nel momento in cui ti consegna il pacco.';

  @override
  String get honamPCopyAmount => 'Copia l\'importo';

  @override
  String honamPCurrentLine(String pharmacy, String amount) {
    return '$pharmacy · $amount, corsa inclusa';
  }

  @override
  String get honamPCurrentOrder => 'Ordine in corso';

  @override
  String honamPDeliverTo(String address) {
    return 'Consegna a $address';
  }

  @override
  String get honamPDeliveryByHonam => 'Corsa, aggiunta da Honam';

  @override
  String get honamPDialUssd => 'Componi il codice USSD';

  @override
  String get honamPFollowOrder => 'Segui il mio ordine';

  @override
  String get honamPFollowWithoutMap => 'Segui senza la mappa';

  @override
  String get honamPGeneric => 'Generico';

  @override
  String honamPGenericOffered(String names) {
    return 'Ti viene proposto un generico per: $names. Hai una domanda? Scrivi alla farmacia prima di pagare.';
  }

  @override
  String honamPGiveCodeOnly(String name) {
    return 'Dallo solo a $name, quando ti consegna il pacco.';
  }

  @override
  String honamPGoingToPharmacy(String name) {
    return '$name va a prendere il tuo ordine in farmacia';
  }

  @override
  String get honamPHome => 'A casa tua';

  @override
  String get honamPInDelivery => 'Ordine in consegna';

  @override
  String get honamPInProgress => 'In corso';

  @override
  String honamPKeepRestBody(String amount) {
    return 'Il resto del tuo ordine viene consegnato. La farmacia ti rimborsa $amount.';
  }

  @override
  String honamPLandmark(String landmark) {
    return 'Punto di riferimento: $landmark';
  }

  @override
  String get honamPLandmarkHint => 'Cancello blu davanti al chiosco';

  @override
  String get honamPLandmarkLabel => 'Punto di riferimento per il corriere';

  @override
  String get honamPLater => 'Più tardi';

  @override
  String get honamPLightTracking =>
      'Monitoraggio leggero, quasi senza dati: la mappa si carica solo se la chiedi. È la modalità predefinita con il risparmio dati.';

  @override
  String get honamPMessageHint => 'Da consegnare entro le 13, grazie';

  @override
  String get honamPMessageToPharmacy => 'Messaggio alla farmacia';

  @override
  String honamPMissingLead(String pharmacy, String reason) {
    return '$pharmacy non ha più questo prodotto: $reason. Cosa preferisci?';
  }

  @override
  String get honamPMissingNoAnswer =>
      'Se non rispondi entro 15 minuti, tutto viene annullato e rimborsato.';

  @override
  String get honamPMore => 'Altre opzioni';

  @override
  String get honamPMyOrder => 'Il mio ordine';

  @override
  String honamPNothingPaid(String pharmacy) {
    return '$pharmacy · non è stato pagato nulla';
  }

  @override
  String get honamPOnItsWallet => 'Sulla sua app Mobile Money';

  @override
  String honamPOrderOf(String pharmacy) {
    return 'Ordine da $pharmacy';
  }

  @override
  String honamPPaidOrderOf(String pharmacy) {
    return '$pharmacy · ordine pagato';
  }

  @override
  String get honamPPast => 'Passati';

  @override
  String get honamPPastQuestion =>
      'Una domanda su un ordine passato? Aprilo: la chat con la farmacia resta lì.';

  @override
  String honamPPayAmount(String amount) {
    return 'Paga $amount';
  }

  @override
  String get honamPPayDirectly =>
      'Paghi la farmacia direttamente dal tuo conto Mobile Money. Pokou non tocca il denaro e non prende nulla sui medicinali.';

  @override
  String get honamPPayTitle => 'Paga la farmacia';

  @override
  String honamPPharmacyHonam(String pharmacy) {
    return '$pharmacy · Honam';
  }

  @override
  String get honamPPhotoAdded => 'Foto aggiunta';

  @override
  String get honamPPhotoHelp =>
      'Tutta la pagina è visibile, compreso il nome del medico.';

  @override
  String get honamPPillCancelled => 'Annullato';

  @override
  String get honamPPillDelivered => 'Consegnato';

  @override
  String get honamPPillExpired => 'Scaduto';

  @override
  String get honamPPillOnTheWay => 'In viaggio';

  @override
  String get honamPPillPreparing => 'In preparazione';

  @override
  String get honamPPillRefundPending => 'Rimborso atteso';

  @override
  String get honamPPillRefunded => 'Rimborsato';

  @override
  String get honamPPillRejected => 'Rifiutato';

  @override
  String get honamPPillToPay => 'Preventivo da pagare';

  @override
  String get honamPPillWaitingQuote => 'Preventivo atteso';

  @override
  String get honamPPrescriptionSent => 'Ricetta inviata';

  @override
  String get honamPPrivacyNotice =>
      'Solo la farmacia scelta vede la tua foto. Il corriere non vede né la ricetta né i prodotti.';

  @override
  String honamPProducts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prodotti',
      one: '1 prodotto',
    );
    return '$_temp0';
  }

  @override
  String honamPQuoteFrom(String pharmacy) {
    return 'Preventivo di $pharmacy';
  }

  @override
  String get honamPReason => 'Motivo';

  @override
  String honamPReceivedAt(String when) {
    return 'Ricevuto $when';
  }

  @override
  String honamPRef(String reference) {
    return 'rif. $reference';
  }

  @override
  String honamPReferenceHelp(String operator) {
    return 'Nell\'SMS di conferma $operator';
  }

  @override
  String honamPRefundDone(String amount) {
    return 'Rimborso di $amount ricevuto.';
  }

  @override
  String honamPRefundToPayer(String wallet) {
    return 'Il rimborso arriva entro 2 h, solo sul numero che ha pagato: $wallet.';
  }

  @override
  String get honamPRefuseQuote => 'Rifiuta il preventivo';

  @override
  String get honamPRefusedTitle => 'Ricetta rifiutata';

  @override
  String get honamPRetake => 'Rifai';

  @override
  String get honamPSamePhoto =>
      'Viene inviata la stessa foto: non devi rifare nulla.';

  @override
  String get honamPSeeQuoteAndPay => 'Vedi il preventivo e paga';

  @override
  String get honamPSendElsewhere => 'Invia a un\'altra farmacia';

  @override
  String honamPSendTo(String pharmacy) {
    return 'Invia a $pharmacy';
  }

  @override
  String honamPSentAt(String pharmacy, String when) {
    return '$pharmacy · inviata $when';
  }

  @override
  String get honamPShowMap => 'Mostra la mappa';

  @override
  String get honamPStepDelivered => 'Consegnato';

  @override
  String get honamPStepOnTheWay => 'In viaggio';

  @override
  String get honamPStepPaid => 'Pagato';

  @override
  String get honamPStepPaymentReceived =>
      'La farmacia ha ricevuto il tuo pagamento';

  @override
  String get honamPStepPaymentSignaled => 'Pagamento segnalato';

  @override
  String get honamPStepPharmacyChecks => 'La farmacia verifica la ricezione';

  @override
  String get honamPStepPreparing => 'Preparazione, poi partenza del corriere';

  @override
  String get honamPStepPreparingBody =>
      'Segui la consegna e ricevi il tuo codice';

  @override
  String get honamPStepQuote => 'Preventivo';

  @override
  String get honamPStepSent => 'Inviato';

  @override
  String honamPToPharmacy(String pharmacy) {
    return 'A $pharmacy';
  }

  @override
  String honamPTodayAt(String time) {
    return 'oggi, $time';
  }

  @override
  String honamPTomorrowAt(String time) {
    return 'domani, $time';
  }

  @override
  String get honamPTotalToPay => 'Totale da pagare';

  @override
  String honamPUpdatedSecondsAgo(int seconds) {
    return 'aggiornato $seconds s fa';
  }

  @override
  String honamPValidUntil(String when) {
    return 'valido fino a $when';
  }

  @override
  String get honamPValidateChoice => 'Conferma la mia scelta';

  @override
  String get honamPVerifiedCourier => 'Corriere verificato';

  @override
  String honamPWaitingQuoteBody(String pharmacy) {
    return '$pharmacy legge la tua ricetta e prepara il preventivo. Ricevi una notifica appena arriva.';
  }

  @override
  String get honamPWriteToPharmacy => 'Scrivi alla farmacia';

  @override
  String honamPYesterdayAt(String time) {
    return 'ieri, $time';
  }

  @override
  String get courierAccept => 'Accetta';

  @override
  String get courierAcceptConditions => 'Accetto le condizioni per i corrieri';

  @override
  String get courierAccident => 'Incidente o guasto';

  @override
  String get courierAccidentBody =>
      'La farmacia viene avvisata e la corsa viene riassegnata';

  @override
  String get courierAddZone => 'Aggiungi un quartiere';

  @override
  String get courierAddressNotFound => 'Indirizzo non trovato';

  @override
  String courierAddressNotFoundBody(String name) {
    return '$name viene avvisato/a e può guidarti via messaggio';
  }

  @override
  String courierAfterHandover(String pharmacy, String amount) {
    return 'Dopo la consegna: la corsa viene scalata dalla tua prova o dal tuo pacchetto, e $pharmacy ti paga $amount sul tuo conto Mobile Money. Confermi la ricezione nella modalità corriere.';
  }

  @override
  String get courierAfternoon => 'Pomeriggio';

  @override
  String get courierAlreadyValidated => 'Già convalidato';

  @override
  String get courierAnswerIn30 => 'Rispondi entro 30 secondi';

  @override
  String get courierApplicationOpen30 =>
      'La tua candidatura resta aperta 30 giorni.';

  @override
  String courierAskCode(String name) {
    return 'Chiedi il codice a $name: compare nella sua app. Inseriscilo quando gli consegni il pacco.';
  }

  @override
  String courierAtTheLatest(String when) {
    return 'Al più tardi $when';
  }

  @override
  String get courierAvailable => 'Disponibile';

  @override
  String get courierAvailableBody => 'Le corse ti arrivano anche mentre chatti';

  @override
  String get courierAwaitingPayment =>
      'Consegnato · pagamento della farmacia in attesa';

  @override
  String get courierBack => 'il retro';

  @override
  String get courierBackToPokou => 'Torna a Pokou';

  @override
  String get courierBackWhereYouWere =>
      'Eri in un\'altra sezione: ci torni dopo la tua risposta.';

  @override
  String get courierBecome => 'Mi unisco a Win Pokou';

  @override
  String courierBefore(String when) {
    return 'entro $when';
  }

  @override
  String get courierBirthDate => 'Data di nascita';

  @override
  String courierCallAgain(String name) {
    return 'Richiama $name, numero nascosto';
  }

  @override
  String courierCallPatient(String name) {
    return 'Chiama $name';
  }

  @override
  String get courierCallRelayed =>
      'Chiamata inoltrata da Pokou, numero nascosto';

  @override
  String get courierChooseDate => 'Scegli la data';

  @override
  String courierChoosePack(String pack) {
    return 'Scegli $pack';
  }

  @override
  String get courierChooseYourPack =>
      'Scegli il tuo pacchetto per continuare a consegnare';

  @override
  String get courierCodeRefused => 'Il codice è stato rifiutato';

  @override
  String courierCodeRefusedBody(String name) {
    return 'Verifica le cifre con $name, poi riprova';
  }

  @override
  String get courierContactSupport => 'Contatta il supporto';

  @override
  String get courierContest => 'Contestazione';

  @override
  String get courierContestDefault => 'Contesta questa inadempienza';

  @override
  String get courierContestHint => 'Cosa è successo, in poche parole';

  @override
  String get courierContestHow =>
      'Se contesti, il supporto confronta l\'ora del ritiro, la tua posizione durante la corsa e le chiamate fatte tramite Pokou.';

  @override
  String get courierContestSent => 'Contestazione inviata al supporto';

  @override
  String get courierContinue => 'Continua';

  @override
  String get courierCopyLink => 'Copia il mio link';

  @override
  String get courierCouldNotVerify =>
      'Il supporto non è riuscito a verificare la tua identità.';

  @override
  String courierCountOf(int count, int total) {
    return '$count su $total';
  }

  @override
  String courierDefaultLead(String pharmacy, String when) {
    return '$pharmacy ha segnalato un\'inadempienza sulla corsa del $when.';
  }

  @override
  String get courierDefaultTitle => 'Inadempienza segnalata';

  @override
  String get courierDefaults => 'Inadempienze';

  @override
  String get courierDefaultsInProgress => 'Inadempienze in corso';

  @override
  String get courierDelivered => 'Pacco consegnato: la corsa è convalidata.';

  @override
  String get courierDelivery => 'Consegna';

  @override
  String courierDeliveryAt(String address) {
    return 'Consegna: $address';
  }

  @override
  String courierDeliveryTo(String name) {
    return 'Consegna a $name';
  }

  @override
  String get courierDocCni => 'Carta d\'identità';

  @override
  String get courierDocPassport => 'Passaporto';

  @override
  String get courierDocVoter => 'Tessera elettorale';

  @override
  String get courierDone => 'Fatto';

  @override
  String courierEarned(String amount) {
    return '$amount guadagnati';
  }

  @override
  String courierEarningsNote(String wallet) {
    return 'Ogni farmacia ti paga la corsa sul tuo conto Mobile Money $wallet. Un pagamento in ritardo si segnala dalla corsa.';
  }

  @override
  String get courierEarningsTitle => 'Le mie corse e i miei guadagni';

  @override
  String get courierEnterCode => 'Inserisci il codice';

  @override
  String get courierEvening => 'Sera';

  @override
  String get courierFirstDeliveryDone => 'Prima consegna fatta';

  @override
  String get courierFiveAttempts =>
      'Al massimo 5 tentativi. Ogni tentativo viene registrato.';

  @override
  String get courierFree => 'Gratis';

  @override
  String get courierFri => 'Ven.';

  @override
  String get courierFriendActive => 'Corriere attivo';

  @override
  String get courierFriendApplying => 'Iscrizione in corso';

  @override
  String get courierFriendDeclined => 'Non accolto';

  @override
  String courierFriendMessage(String code) {
    return 'Ciao! Consegno per Honam con Pokou: pagato a ogni corsa, vicino a casa, quando vuoi. Unisciti a me con il mio codice $code.';
  }

  @override
  String get courierFriendNotice =>
      'Ricevi corse in omaggio quando il tuo amico completa la sua prima consegna. L\'invito è riservato ai maggiori di 18 anni, in una città dove Honam è aperto.';

  @override
  String courierFromPerMonth(String amount) {
    return '$amount al mese';
  }

  @override
  String get courierFront => 'il fronte';

  @override
  String get courierGains => 'Guadagni';

  @override
  String courierGiftNotice(int count) {
    return 'Ricevi $count corse in omaggio quando la persona che hai invitato completa la sua prima consegna.';
  }

  @override
  String get courierGoOffline => 'Diventa non disponibile';

  @override
  String get courierGoOnline => 'Diventa disponibile';

  @override
  String get courierGoToMode => 'Passa alla modalità corriere';

  @override
  String get courierHandoverCode => 'Codice di consegna';

  @override
  String get courierHonamOpen => 'Honam aperto';

  @override
  String get courierHowDoYouDeliver => 'Come consegni?';

  @override
  String get courierHowMuch => 'Quanto posso guadagnare?';

  @override
  String courierHt(String amount) {
    return '$amount IVA esclusa';
  }

  @override
  String get courierIdDocument => 'Documento d\'identità';

  @override
  String get courierIdNameNotice =>
      'Il nome sul tuo documento deve essere quello del titolare del tuo conto Mobile Money.';

  @override
  String get courierIdPrivacy =>
      'Il tuo documento serve solo a verificare la tua identità. È cifrato ed eliminato 30 giorni dopo la decisione.';

  @override
  String courierInviteMessage(String code, String link) {
    return 'Consegna per Honam con me: pagato a ogni corsa, vicino a casa. Il mio codice: $code — $link';
  }

  @override
  String courierInviteSubtitle(int count) {
    return '$count corse in omaggio dopo la sua prima consegna';
  }

  @override
  String get courierInviteTitle => 'Invita un corriere';

  @override
  String courierInvitedBy(String name) {
    return 'Invitato da $name';
  }

  @override
  String courierInviterCodeApplied(String code) {
    return 'Corriere verificato · codice $code applicato';
  }

  @override
  String courierInviterGets(String name, int count) {
    return '$name ti ha consigliato: riceve $count corse in omaggio quando completi la tua prima consegna.';
  }

  @override
  String get courierItemBack => 'Retro del documento illeggibile';

  @override
  String get courierItemFront => 'Fronte del documento illeggibile';

  @override
  String get courierItemSelfie => 'Selfie';

  @override
  String get courierItemWallet => 'Conto Mobile Money';

  @override
  String get courierItinerary => 'Percorso';

  @override
  String courierKmAfterPickup(String km) {
    return '$km km dopo il ritiro';
  }

  @override
  String courierKmFromYou(String km) {
    return 'a $km km da te';
  }

  @override
  String get courierLaunchCaption =>
      '5 corse gratuite e 2 mesi di adesione offerti: paghi solo il tuo pacchetto';

  @override
  String get courierLaunchLine => 'Se Honam ha appena aperto nella tua città';

  @override
  String get courierLetGo => 'Lascia passare questa corsa';

  @override
  String courierMembershipAndPack(String pack) {
    return 'Adesione e pacchetto $pack';
  }

  @override
  String courierMembershipAndPackOf(String month) {
    return 'Adesione e pacchetto di $month';
  }

  @override
  String courierMembershipAndPackTtc(String amount) {
    return 'Adesione e pacchetto: $amount IVA inclusa al mese';
  }

  @override
  String get courierMembershipFirst =>
      'Prima si paga l\'adesione; poi si sceglie il pacchetto, nella stessa schermata.';

  @override
  String get courierMembershipLine => 'Adesione Win Pokou';

  @override
  String courierMinutesOf(int minutes, int total) {
    return '$minutes min su $total';
  }

  @override
  String get courierMon => 'Lun.';

  @override
  String get courierMonthEarnings => 'Guadagni del mese';

  @override
  String get courierMoreRides => 'Corse in più questo mese';

  @override
  String get courierMorning => 'Mattina';

  @override
  String get courierNeedAge => '18 anni o più, un documento d\'identità';

  @override
  String get courierNeedPhone => 'Uno smartphone e un conto Mobile Money';

  @override
  String get courierNeedVehicle =>
      'La patente A per la moto, B per l’auto; altrimenti una bici o i tuoi piedi per le corse vicine';

  @override
  String get courierNetForYou => 'Netto per te';

  @override
  String get courierNewRide => 'Nuova corsa';

  @override
  String get courierNewRideMode => 'Nuova corsa · modalità corriere';

  @override
  String get courierNewRideNearby => 'Nuova corsa vicino a te';

  @override
  String courierNoAnswer(String name) {
    return '$name non risponde';
  }

  @override
  String get courierNoAnswerBody =>
      'Pokou lo chiama e lo avvisa. Aspetta 10 minuti sul posto.';

  @override
  String courierNoAnswerReturn(String pharmacy) {
    return 'Se dopo 10 min non risponde, riporti il pacco chiuso a $pharmacy. Non è un\'inadempienza per te.';
  }

  @override
  String get courierNoReferrals => 'Ancora nessuno: condividi il tuo link.';

  @override
  String get courierNoon => 'Mezzogiorno';

  @override
  String get courierNotNow => 'Non ora';

  @override
  String courierNotYetBody(String city) {
    return 'Nessuna farmacia di $city si è ancora unita a Honam: non ci sarebbero corse per te. Ti avvisiamo appena arrivano.';
  }

  @override
  String courierNotYetIn(String city) {
    return 'Honam non è ancora a $city';
  }

  @override
  String get courierNotifyMe => 'Avvisami';

  @override
  String courierOfferCityOpen(String city) {
    return '$city · Honam è aperto';
  }

  @override
  String get courierOfferTitle => 'Unisciti a Win Pokou';

  @override
  String get courierOriginalToReturn => 'Originale da riportare';

  @override
  String courierPackDifference(String from, String to) {
    return 'Differenza $from → $to';
  }

  @override
  String courierPackExhausted(String pack) {
    return 'Il tuo pacchetto $pack è esaurito';
  }

  @override
  String courierPackExhaustedBody(String amount, String pack) {
    return 'Questa corsa ti fa guadagnare $amount. Passa a $pack pagando solo la differenza e accettala.';
  }

  @override
  String get courierPackExhaustedNoNext =>
      'Hai il pacchetto più grande: aspetta il mese prossimo o lascia passare questa corsa.';

  @override
  String get courierPackForYou => 'Il pacchetto adatto a te';

  @override
  String courierPackLeft(String pack, int left, int total) {
    return '$pack: $left corse rimanenti su $total';
  }

  @override
  String courierPackLine(String pack) {
    return 'Pacchetto $pack';
  }

  @override
  String courierPackRides(String pack, int count) {
    return '$pack · $count corse';
  }

  @override
  String get courierPaid => 'Pagata';

  @override
  String get courierPaidByPharmacy =>
      'versati dalla farmacia sul tuo conto Mobile Money, quando vuoi, vicino a casa';

  @override
  String get courierPaidByPharmacyShort =>
      'pagati dalla farmacia sul tuo conto Mobile Money';

  @override
  String get courierPaidOnYourWallet =>
      'Pagata dalla farmacia sul tuo conto Mobile Money.';

  @override
  String courierPaidRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count corse pagate',
      one: '1 corsa pagata',
      zero: 'nessuna corsa pagata',
    );
    return '$_temp0';
  }

  @override
  String courierPayByCashPay(String amount) {
    return 'Paga $amount';
  }

  @override
  String get courierPending => 'In attesa';

  @override
  String courierPeopleWaiting(String city) {
    return 'persone aspettano Honam a $city, corrieri e pazienti';
  }

  @override
  String courierPerRide(String amount) {
    return '$amount a corsa';
  }

  @override
  String get courierPharmacyWrote => 'Cosa ha scritto la farmacia';

  @override
  String courierPickedUpAt(String when) {
    return 'Pacco ritirato $when';
  }

  @override
  String courierPickupAt(String pharmacy) {
    return 'Ritiro: $pharmacy';
  }

  @override
  String courierPlusRides(int count) {
    return '+$count corse';
  }

  @override
  String courierPositionShared(String name) {
    return 'La tua posizione è condivisa con $name e la farmacia fino alla consegna.';
  }

  @override
  String get courierProblem => 'Un problema?';

  @override
  String get courierProblemDuringRide => 'Un problema durante la corsa?';

  @override
  String get courierProposeToFriend => 'Proponi a un amico';

  @override
  String courierProposedFirst(String pharmacy) {
    return 'Proposta prima a te: $pharmacy ti ha invitato';
  }

  @override
  String get courierQueenUnlocked =>
      'Sbloccato: nessuna inadempienza il mese scorso';

  @override
  String courierQuestionOf(int index, int total) {
    return 'Domanda $index di $total';
  }

  @override
  String get courierQuiz1 =>
      'Il paziente vuole pagarti la corsa in contanti. Cosa fai?';

  @override
  String get courierQuiz1Right => 'Rifiuto: mi paga la farmacia';

  @override
  String get courierQuiz1Wrong => 'Accetto, è più semplice';

  @override
  String get courierQuiz2 =>
      'Il paziente ti chiede di aprire il pacco. Cosa fai?';

  @override
  String get courierQuiz2Right =>
      'Il pacco resta chiuso: lo apre lui dopo la consegna';

  @override
  String get courierQuiz2Wrong => 'Lo apro davanti a lui';

  @override
  String get courierQuiz3 => 'Il paziente non trova il suo codice. Cosa fai?';

  @override
  String get courierQuiz3Right =>
      'Non consegno nulla senza il codice: lo ritrova nella sua app';

  @override
  String get courierQuiz3Wrong => 'Consegno il pacco lo stesso';

  @override
  String get courierQuizPassed => 'Quiz superato: conosci le regole d\'oro.';

  @override
  String get courierQuizRetry =>
      'Non è la risposta giusta: rileggi le regole e riprova.';

  @override
  String get courierRecommended => 'Consigliato';

  @override
  String get courierReminder =>
      'Promemoria: il pacco resta chiuso, non incassi nulla dal paziente, ed è il paziente a darti il codice di consegna.';

  @override
  String get courierRequestReview => 'Chiedi un riesame';

  @override
  String get courierResendCode => 'Invia di nuovo il codice';

  @override
  String courierRetake(String item) {
    return 'Rifai: $item';
  }

  @override
  String get courierReturnParcel => 'Riporta il pacco alla farmacia';

  @override
  String get courierReviewNotice =>
      'Puoi chiedere un riesame al supporto. Nel frattempo, le tue chat, Kory e i tuoi ordini Honam restano accessibili.';

  @override
  String get courierReviewRequested => 'Riesame richiesto';

  @override
  String get courierRides => 'Corse';

  @override
  String courierRidesAndDefaults(int rides, int defaults) {
    return '$rides corse consegnate · $defaults inadempienza/e';
  }

  @override
  String courierRidesLeftOf(int left, int total) {
    return '$left corse rimanenti su $total';
  }

  @override
  String courierRidesPerMonth(int count) {
    return '$count corse al mese';
  }

  @override
  String get courierRule1 => 'Il pacco resta chiuso';

  @override
  String get courierRule1Body => 'Non vedi né la ricetta né i prodotti.';

  @override
  String get courierRule2 => 'Non incassi nulla dal paziente';

  @override
  String get courierRule2Body =>
      'La farmacia ti paga la corsa sul tuo conto Mobile Money.';

  @override
  String get courierRule3 => 'Il codice viene dal paziente';

  @override
  String get courierRule3Body =>
      'Compare nella sua app, al momento della consegna.';

  @override
  String get courierRule4 => '3 inadempienze, account sospeso';

  @override
  String get courierRule4Body =>
      'Con possibilità di ricorso presso il supporto.';

  @override
  String get courierRulesAccepted => 'Regole d\'oro accettate';

  @override
  String get courierSat => 'Sab.';

  @override
  String get courierSeeAllPacks => 'Vedi tutti i pacchetti';

  @override
  String get courierSeeDefault => 'Vedi l\'inadempienza';

  @override
  String get courierSelfieDone => 'Selfie scattato';

  @override
  String get courierSendCode => 'Ricevi il codice via SMS';

  @override
  String get courierSendInvite => 'Invia l\'invito';

  @override
  String get courierSentBody =>
      'Il supporto verifica la tua identità entro 48 h. Ricevi una notifica appena la tua modalità corriere viene attivata.';

  @override
  String get courierSentStep1 => 'Iscrizione inviata';

  @override
  String get courierSentStep2 => 'Verifica dell\'identità';

  @override
  String get courierSentStep3 => 'Modalità corriere attivata';

  @override
  String get courierSentStep3Body => 'Diventi «Disponibile» quando vuoi';

  @override
  String get courierShareLink => 'Condividi il mio link';

  @override
  String courierShoot(String side) {
    return 'Fotografa $side';
  }

  @override
  String courierShotDone(String side) {
    return '$side · scattato';
  }

  @override
  String get courierShowOrShare => 'Da mostrare, o da condividere come link';

  @override
  String get courierSkip => 'Salta';

  @override
  String get courierSlots => 'Fasce orarie';

  @override
  String get courierSmsCode => 'Codice ricevuto via SMS';

  @override
  String get courierStepBefore => 'Prima di cominciare';

  @override
  String get courierStepIdentity => 'La tua identità';

  @override
  String courierStepOf(int step, int total) {
    return 'Unisciti a Win Pokou · passo $step di $total';
  }

  @override
  String get courierStepRules => 'Le regole d\'oro';

  @override
  String get courierStepSent => 'Candidatura inviata';

  @override
  String get courierStepWallet => 'Dove ricevere i tuoi guadagni';

  @override
  String get courierStepZones => 'Le tue zone e le tue fasce orarie';

  @override
  String get courierSun => 'Dom.';

  @override
  String courierSuspendedLead(int count) {
    return 'Hai ricevuto $count inadempienze confermate. Non ricevi più corse.';
  }

  @override
  String get courierSuspendedTitle => 'Account corriere sospeso';

  @override
  String get courierSuspensionScope =>
      'La sospensione riguarda solo la modalità corriere, non il tuo account Pokou.';

  @override
  String courierSwitchTo(String pack, String amount) {
    return 'Passa a $pack · $amount';
  }

  @override
  String get courierTakeSelfie => 'Scatta un selfie';

  @override
  String get courierThePatient => 'il paziente';

  @override
  String get courierThenWinPokou => 'Poi, l’adesione Win Pokou';

  @override
  String get courierThenWinPokouCaption =>
      'Più un pacchetto di corse, a scelta';

  @override
  String get courierThirdDefault =>
      'Alla 3ª inadempienza confermata, il tuo account corriere viene sospeso.';

  @override
  String get courierThisMonth => 'Questo mese con Pokou';

  @override
  String get courierThu => 'Gio.';

  @override
  String get courierToComplete => 'Candidatura da completare';

  @override
  String get courierToPay => 'Da pagare';

  @override
  String get courierToRedo => 'Da rifare';

  @override
  String get courierTooYoung =>
      'La modalità corriere non è accessibile prima dei 18 anni.';

  @override
  String get courierTransportBikeTitle => 'Bici';

  @override
  String get courierTransportMotoTitle => 'Moto';

  @override
  String get courierTransportNote =>
      'Le corse proposte tengono conto del tuo mezzo di trasporto. La modalità corriere non è accessibile prima dei 18 anni.';

  @override
  String get courierTransportWalkTitle => 'A piedi';

  @override
  String get courierTrial => 'Prova';

  @override
  String get courierTrialCaption => 'Dalla convalida, per un mese';

  @override
  String get courierTrialEndTitle => 'La tua prova è terminata';

  @override
  String courierTrialLeft(int left, int total) {
    return 'Prova: $left corse rimanenti su $total';
  }

  @override
  String courierTrialLeftAfter(int count) {
    return 'Ti resteranno $count corse di prova.';
  }

  @override
  String courierTrialOffered(int count) {
    return '$count corse di prova in omaggio';
  }

  @override
  String get courierTrialOfferedBody =>
      'Senza adesione né pacchetto, per un mese. Le tue prime corse riguardano ordini inferiori a 15 000 FCFA.';

  @override
  String courierTrialRides(int count) {
    return '$count corse in omaggio';
  }

  @override
  String courierTrialWaiting(int count) {
    return 'Dall\'attivazione, ti aspettano $count corse di prova, senza adesione né pacchetto.';
  }

  @override
  String courierTtc(String amount) {
    return '$amount IVA inclusa';
  }

  @override
  String get courierTue => 'Mar.';

  @override
  String get courierUnavailable => 'Non disponibile';

  @override
  String get courierUnavailableBody =>
      'Non ricevi corse. Diventa «Disponibile» quando vuoi consegnare.';

  @override
  String get courierUnderstood => 'Ho capito';

  @override
  String courierUntil(String when) {
    return 'fino al $when';
  }

  @override
  String courierUpToKm(String km) {
    return 'fino a $km km';
  }

  @override
  String get courierValidateHandover => 'Conferma la consegna';

  @override
  String get courierWaitingOnSite => 'Attesa sul posto';

  @override
  String get courierWaitlistHelps =>
      'Queste iscrizioni aiutano Pokou a scegliere le prossime città.';

  @override
  String get courierWaitlistJoined => 'Sarai avvisato';

  @override
  String get courierWallet => 'Conto Mobile Money';

  @override
  String courierWalletLabel(String wallet) {
    return 'Conto Mobile Money $wallet';
  }

  @override
  String get courierWalletNotice =>
      'Le farmacie ti pagano direttamente su questo conto Mobile Money dopo ogni consegna. Pokou non tocca mai questo denaro.';

  @override
  String get courierWalletNumber => 'Numero del conto Mobile Money';

  @override
  String get courierWalletVerified => 'Numero verificato via SMS.';

  @override
  String get courierWed => 'Mer.';

  @override
  String courierWelcomeBody(String name) {
    return 'La tua identità è verificata, $name. La tua modalità corriere è attiva.';
  }

  @override
  String get courierWelcomeTitle => 'Benvenuto tra i corrieri';

  @override
  String get courierWhatItCosts => 'Quanto costa';

  @override
  String get courierWhenAvailable => 'Quando sei spesso disponibile?';

  @override
  String courierWriteToPatient(String name) {
    return 'Scrivi a $name';
  }

  @override
  String get courierYouEarn => 'Guadagni';

  @override
  String get courierYouNeed => 'Serve';

  @override
  String get courierYourCode => 'Il tuo codice';

  @override
  String courierYourCodeIs(String code) {
    return 'Il tuo codice: $code';
  }

  @override
  String get courierYourMessage => 'Il tuo messaggio, modificabile';

  @override
  String get courierYourReferrals => 'Le persone che hai invitato';

  @override
  String get courierZones => 'Zone';

  @override
  String get courierZonesAndSlots => 'Zone e fasce orarie';

  @override
  String get courierZonesNotice =>
      'Queste scelte servono a proporti delle corse. Resti libero: conta solo il pulsante «Disponibile».';

  @override
  String get courierZonesTitle => 'Quartieri in cui consegni';

  @override
  String get courierRideReleased =>
      'La corsa torna alla farmacia, che la riassegna. Non è un\'inadempienza.';

  @override
  String get courierParcelReturned =>
      'Pacco da riportare chiuso alla farmacia. Non è un\'inadempienza.';

  @override
  String get courierBecomeHonam => 'Unisciti a Win Pokou';

  @override
  String get courierOfferSubtitle => 'Pagato a ogni corsa, vicino a casa';

  @override
  String get courierLaunchShort => 'Lancio · adesione offerta';

  @override
  String courierTrialRidesLeftShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count corse di prova rimanenti',
      one: '1 corsa di prova rimanente',
    );
    return '$_temp0';
  }

  @override
  String get courierBannerTitle => 'Guadagna da 1 000 FCFA a corsa';

  @override
  String get courierDiscover => 'Scopri';

  @override
  String courierAfterDelivery(String who) {
    return 'Consegnato da $who. Anche tu puoi consegnare per Honam quando vuoi.';
  }

  @override
  String get courierLearnMore => 'Scopri di più';

  @override
  String get courierDontPropose => 'Non propormelo più';

  @override
  String courierByAt(String name, String when) {
    return '$name $when';
  }

  @override
  String get forwardTitle => 'Inoltra a…';

  @override
  String get forwardLimit => 'Fino a 5 chat';

  @override
  String get forwardSearch => 'Cerca';

  @override
  String get forwardRecent => 'Recenti';

  @override
  String get forwardContacts => 'Contatti';

  @override
  String get forwardGroup => 'Gruppo';

  @override
  String get forwardNote =>
      'Il messaggio riporta la dicitura «Inoltrato». Se inviato più di 5 volte, diventa «Inoltrato più volte».';

  @override
  String forwardSendTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Invia a $count chat',
      one: 'Invia a 1 chat',
      zero: 'Scegli fino a 5 chat',
    );
    return '$_temp0';
  }

  @override
  String get forwardMaxReached => 'Massimo 5 chat.';

  @override
  String forwardDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inoltrato a $count chat.',
      one: 'Inoltrato a 1 chat.',
    );
    return '$_temp0';
  }

  @override
  String forwardPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inoltro impossibile verso $count chat.',
      one: 'Inoltro impossibile verso 1 chat.',
    );
    return '$_temp0';
  }

  @override
  String get forwardedLabel => 'Inoltrato';

  @override
  String get forwardedManyLabel => 'Inoltrato più volte';

  @override
  String get contactAvailable => 'Disponibile';

  @override
  String reportTitle(String name) {
    return 'Segnala $name';
  }

  @override
  String get reportGroup => 'Segnala il gruppo';

  @override
  String get reportReasonScam => 'Truffa o richiesta di denaro';

  @override
  String get reportReasonImpersonation => 'Si spaccia per qualcun altro';

  @override
  String get reportReasonSpam => 'Spam o pubblicità';

  @override
  String get reportReasonShocking => 'Contenuto scioccante';

  @override
  String get reportReasonOther => 'Altro';

  @override
  String get reportNote =>
      'La tua segnalazione arriva al supporto di Pokou con il motivo scelto. I messaggi vengono allegati solo se selezioni la casella qui sotto.';

  @override
  String get reportAttachConsent =>
      'Allega gli ultimi 5 messaggi di questa chat per aiutare il supporto a verificare (verranno decifrati sul tuo telefono e trasmessi al supporto in forma cifrata)';

  @override
  String get reportAlsoBlock => 'Blocca anche questo numero';

  @override
  String get reportSend => 'Invia la segnalazione';

  @override
  String get reportSent => 'Segnalazione inviata. Grazie.';

  @override
  String get reportSentBlocked => 'Segnalazione inviata, numero bloccato.';

  @override
  String get reportFailed =>
      'Segnalazione non inviata: controlla la connessione.';

  @override
  String get blockedTitle => 'Contatti bloccati';

  @override
  String blockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
      zero: 'Nessuna persona',
    );
    return '$_temp0';
  }

  @override
  String get blockedEmpty => 'Non hai bloccato nessuno.';

  @override
  String get blockedInfo =>
      'Una persona bloccata non può né chiamarti né scriverti. Non vede più la tua foto, il tuo «Ultimo accesso» né i tuoi stati. Non ne viene avvisata.';

  @override
  String get blockedGroupsNote =>
      'Il blocco vale anche nei gruppi in comune: non ricevi più le sue chiamate di gruppo.';

  @override
  String get blockedAdd => 'Blocca un contatto';

  @override
  String get blockedUnblock => 'Sblocca';

  @override
  String blockedUnblocked(String name) {
    return '$name è sbloccato.';
  }

  @override
  String blockedOn(String date) {
    return 'Bloccato il $date';
  }

  @override
  String blockedOnAfterReport(String date) {
    return 'Bloccato il $date · dopo una segnalazione';
  }

  @override
  String get unknownSenderTitle => 'Questo numero non è nei tuoi contatti';

  @override
  String get unknownSenderBody =>
      'Il nome mostrato è scelto dal mittente: non è verificato. Pokou non ti chiederà mai il tuo codice segreto né denaro.';

  @override
  String get unknownSenderSubtitle => 'Non è nei tuoi contatti';

  @override
  String get unknownSenderBlock => 'Blocca';

  @override
  String get unknownSenderReport => 'Segnala';

  @override
  String get unknownSenderAdd => 'Aggiungi';

  @override
  String get secretCodeAlertTitle =>
      'Questo messaggio chiede un codice segreto.';

  @override
  String get secretCodeAlertBody => 'Non darlo mai, nemmeno a un operatore.';

  @override
  String convEditWindow(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Per $minutes minuti dopo l\'invio',
      one: 'Per 1 minuto dopo l\'invio',
    );
    return '$_temp0';
  }

  @override
  String get messageInfoTitle => 'Info messaggio';

  @override
  String messageInfoSentAt(String time) {
    return 'Inviato $time';
  }

  @override
  String messageInfoDeliveredAt(String time) {
    return 'Recapitato $time';
  }

  @override
  String messageInfoReadAt(String time) {
    return 'Letto $time';
  }

  @override
  String get messageInfoSentOnly => 'Inviato';

  @override
  String attachTo(String name) {
    return 'Allega a $name';
  }

  @override
  String get attachGallery => 'Galleria';

  @override
  String get attachCamera => 'Fotocamera';

  @override
  String get attachPoll => 'Sondaggio';

  @override
  String get attachKory => 'Colletta Kory';

  @override
  String get attachKoryGroupsOnly => 'La colletta si crea solo in un gruppo.';

  @override
  String get chatsMenuDirectChat => 'Chat a due';

  @override
  String get chatsMenuGroupChat => 'Gruppo';

  @override
  String get chatsPinHint => 'Al massimo tre chat fissate';

  @override
  String get chatsAddFavorite => 'Aggiungi ai preferiti';

  @override
  String get chatsRemoveFavorite => 'Rimuovi dai preferiti';

  @override
  String get chatsFavoriteHint => 'La ritrovi nel filtro «Preferiti»';

  @override
  String get chatsArchiveHint => 'Esce dall\'elenco senza essere eliminata';

  @override
  String get archivedScreenTitle => 'Archiviate';

  @override
  String archivedScreenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chat',
      one: '1 chat',
      zero: 'Nessuna chat',
    );
    return '$_temp0';
  }

  @override
  String get archivedScreenNote =>
      'Una chat archiviata resta qui quando arriva un messaggio. Il suo contenuto e la modalità prova non cambiano.';

  @override
  String get archivedScreenHelpTitle => 'Tieni premuto su una chat';

  @override
  String get archivedScreenUnarchive => 'Rimuovi dall\'archivio';

  @override
  String get archivedScreenAddFavorite => 'Aggiungi ai preferiti';

  @override
  String get archivedScreenEmpty => 'Nessuna chat archiviata.';

  @override
  String get callGroupTitle => 'Chiamata di gruppo';

  @override
  String callParticipants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partecipanti',
      one: '1 partecipante',
    );
    return '$_temp0';
  }

  @override
  String callSpeaking(String name) {
    return '$name sta parlando';
  }

  @override
  String get callPoorNetwork => 'Rete debole. La chiamata continua.';

  @override
  String callPoorNetworkVideoPaused(String name) {
    return 'Rete debole. Il video di $name è in pausa, la chiamata continua in audio.';
  }

  @override
  String get callMinimize => 'Riduci';

  @override
  String get callFlipShort => 'Gira';

  @override
  String get callVideoShort => 'Video';

  @override
  String get callQuit => 'Esci';

  @override
  String get callHangUpShort => 'Riaggancia';

  @override
  String get callIncomingAudioTitle => 'Chiamata audio in arrivo';

  @override
  String get callIncomingVideoTitle => 'Videochiamata in arrivo';

  @override
  String get callIncomingPokouAudio => 'Pokou · chiamata audio';

  @override
  String get callIncomingPokouVideo => 'Pokou · videochiamata';

  @override
  String get callReplyWithMessage => 'Rispondi con un messaggio';

  @override
  String get callReplyCallBack => 'Ti richiamo';

  @override
  String get callReplyCantTalk => 'Non posso parlare';

  @override
  String get callReplyWriteMe => 'Scrivimi';

  @override
  String get callReplyFailed =>
      'Messaggio non inviato: la chiamata è stata rifiutata.';

  @override
  String get callDecline => 'Rifiuta';

  @override
  String get callAccept => 'Accetta';

  @override
  String get callsSearchHint => 'Cerca un nome';

  @override
  String get callsIncoming => 'In entrata';

  @override
  String get callsOutgoing => 'In uscita';

  @override
  String get callsGroupAudio => 'Audio di gruppo';

  @override
  String get callsGroupVideo => 'Video di gruppo';

  @override
  String callsPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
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
      'Nessuna connessione. I tuoi messaggi partiranno appena torna la rete.';

  @override
  String get groupInfoTitle => 'Info gruppo';

  @override
  String groupInfoSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gruppo · $count membri',
      one: 'Gruppo · 1 membro',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAudio => 'Audio';

  @override
  String get groupInfoVideo => 'Video';

  @override
  String get groupInfoAdd => 'Aggiungi';

  @override
  String get groupInfoProofOn => 'Modalità prova: attiva';

  @override
  String get groupInfoProofOff => 'Modalità prova: disattivata';

  @override
  String get groupInfoProofHint =>
      'Qualsiasi membro con il badge può attivarla';

  @override
  String get groupInfoProofEnable => 'Attiva';

  @override
  String get groupInfoProofDisable => 'Disattiva';

  @override
  String get groupInfoInviteHint =>
      'Revocabile in qualsiasi momento, riservato agli amministratori';

  @override
  String groupInfoMessage(String name) {
    return 'Scrivi a $name';
  }

  @override
  String get groupSettingsMembers => 'Membri';

  @override
  String get groupSettingsAdmins => 'Amministratori';

  @override
  String get groupSettingsMe => 'tu';

  @override
  String get groupSettingsProof => 'Modalità prova';

  @override
  String get groupSettingsProofOn => 'Attiva';

  @override
  String get groupSettingsProofOff => 'Disattivata';

  @override
  String groupKoryOngoing(String title) {
    return 'Colletta in corso · $title';
  }

  @override
  String groupKoryProgress(String collected, String goal) {
    return '$collected su $goal FCFA';
  }

  @override
  String groupKoryCollected(String collected) {
    return '$collected FCFA confermati';
  }

  @override
  String groupKoryCloses(String date) {
    return 'chiude il $date';
  }

  @override
  String get contactNotifications => 'Notifiche';

  @override
  String get contactNotificationsOn => 'Attive';

  @override
  String get contactNotificationsMuted => 'Silenziate';

  @override
  String get contactInfoTitle => 'Info contatto';

  @override
  String get composerWriteHint => 'Scrivi un messaggio…';

  @override
  String newChatOnPokouCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contatti su Pokou',
      one: '1 contatto su Pokou',
      zero: 'Nessun contatto su Pokou',
    );
    return '$_temp0';
  }

  @override
  String get newChatNewGroupHint => 'Riunisci i tuoi cari in una chat';

  @override
  String get newChatInviteRow => 'Invita su Pokou';

  @override
  String get newChatInviteRowHint => 'Condividi un link di invito';

  @override
  String get newChatOnPokouSection => 'Contatti su Pokou';

  @override
  String get mentionPickerTitle => 'Menziona';

  @override
  String statusReplyCardTitle(String name) {
    return '$name · Stato';
  }

  @override
  String get statusReplyCardMine => 'Il tuo stato';

  @override
  String get statusReplyUnavailable =>
      'Questo stato è scaduto o è stato eliminato.';

  @override
  String statusReplyNotice(String name) {
    return 'La tua risposta allo stato di $name è arrivata qui, in privato. Gli altri contatti non la vedono.';
  }

  @override
  String get proofEditNote =>
      'La modalità prova è attiva. La versione originale del tuo messaggio resterà visibile a entrambi, con l\'ora della modifica.';

  @override
  String get pollKindSingle => 'Sondaggio · scelta singola';

  @override
  String get pollKindMultiple => 'Sondaggio · scelta multipla';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voti',
      one: '1 voto',
      zero: 'Nessun voto',
    );
    return '$_temp0';
  }

  @override
  String get pollSeeVotes => 'Vedi i voti';

  @override
  String get pollVoterUnknown => 'Un membro';

  @override
  String get searchScopeAll => 'Tutto';

  @override
  String get searchScopeChats => 'Chat';

  @override
  String get searchScopeMessages => 'Messaggi';

  @override
  String get searchScopePhotos => 'Foto';

  @override
  String get searchScopeLinks => 'Link';

  @override
  String get searchChatsSection => 'Chat';

  @override
  String searchMessagesSection(int count) {
    return 'Messaggi · $count';
  }

  @override
  String searchPhotosSection(int count) {
    return 'Foto · $count';
  }

  @override
  String searchLinksSection(int count) {
    return 'Link · $count';
  }

  @override
  String searchLastMessage(String text) {
    return 'Ultimo messaggio: $text';
  }

  @override
  String get viewerReply => 'Rispondi';

  @override
  String get viewerForward => 'Inoltra';

  @override
  String get viewerSave => 'Salva';

  @override
  String get viewerReact => 'Reagisci';

  @override
  String viewerSubtitle(String place, String when) {
    return '$place · $when';
  }

  @override
  String composerSendTo(String name) {
    return 'Invia a $name';
  }

  @override
  String get composerCompressedNote =>
      'Foto compresse per risparmiare i tuoi dati.';

  @override
  String groupMembersChosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri scelti',
      one: '1 membro scelto',
      zero: 'Nessun membro scelto',
    );
    return '$_temp0';
  }

  @override
  String groupMembersSection(int count) {
    return 'Membri · $count';
  }

  @override
  String get groupNewAdminsOnly =>
      'Solo gli amministratori modificano il gruppo';

  @override
  String get groupNewAdminsOnlyHint => 'Nome, foto e descrizione';

  @override
  String get groupNewInviteHint => 'Revocabile in qualsiasi momento';

  @override
  String get groupNewFootnote =>
      'Gestisci tu il gruppo e puoi nominare altri amministratori. Ogni membro viene avvisato quando viene aggiunto.';

  @override
  String get groupNewCreate => 'Crea il gruppo';

  @override
  String get groupNoPokouContacts =>
      'Nessuno dei tuoi contatti è ancora su Pokou. Invitali per creare un gruppo.';

  @override
  String get groupCreateSettingsFailed =>
      'Gruppo creato. Non è stato possibile applicare la foto o un\'impostazione: riprova da Info gruppo.';

  @override
  String get newChatNotOnPokou => 'Non ancora su Pokou';

  @override
  String reportGroupNamed(String name) {
    return 'Segnala $name';
  }

  @override
  String get groupLeaveLot1Note =>
      'Se esci dal gruppo, i tuoi messaggi restano presso gli altri membri. Gli amministratori vengono avvisati.';

  @override
  String get offiChatPatientSubtitle => 'Paziente · chat dell\'ordine';

  @override
  String offiChatPatientNotice(String patient) {
    return 'Chat tra la farmacia e $patient. Il corriere non la vede. I numeri restano nascosti.';
  }

  @override
  String offiChatWithPatient(String patient) {
    return 'Scrivi a $patient';
  }

  @override
  String offiPatientWriteToCourier(String courier) {
    return 'Scrivi a $courier';
  }

  @override
  String get assimeFilters => 'Filtri';

  @override
  String assimeFiltersCount(int count) {
    return 'Filtri · $count';
  }

  @override
  String get assimeFiltersClear => 'Cancella';

  @override
  String get assimeFilterCategory => 'Categoria';

  @override
  String get assimeFilterPrice => 'Prezzo';

  @override
  String get assimeFilterMin => 'Minimo';

  @override
  String get assimeFilterMax => 'Massimo';

  @override
  String get assimeFilterCondition => 'Condizioni';

  @override
  String get assimeConditionNew => 'Nuovo';

  @override
  String get assimeConditionVeryGood => 'Ottime condizioni';

  @override
  String get assimeConditionGood => 'Buone condizioni';

  @override
  String get assimeConditionToRepair => 'Da riparare';

  @override
  String get assimeFilterPublished => 'Pubblicato';

  @override
  String get assimeFilterPublishedAny => 'Qualsiasi data';

  @override
  String assimeFilterPublishedDays(int days) {
    return 'Meno di $days giorni fa';
  }

  @override
  String get assimeFilterCertified => 'Solo venditori certificati';

  @override
  String get assimeFilterCertifiedSub => 'Badge Pokou certificato o Pro';

  @override
  String get assimeFilterApply => 'Vedi gli annunci';

  @override
  String assimeResultsCount(int count) {
    return '$count annunci';
  }

  @override
  String get assimeSortRecent => 'Più recenti';

  @override
  String get assimeSortPriceAsc => 'Prezzo crescente';

  @override
  String get assimeSortPriceDesc => 'Prezzo decrescente';

  @override
  String get assimeReportListing => 'Segnala l\'annuncio';

  @override
  String get assimeReportScam => 'Truffa o pagamento richiesto in anticipo';

  @override
  String get assimeReportForbidden => 'Prodotto vietato';

  @override
  String get assimeReportForbiddenSub => 'Medicinale, arma, animale protetto…';

  @override
  String get assimeReportCounterfeit => 'Contraffazione';

  @override
  String get assimeReportMisleading => 'Annuncio ingannevole o già venduto';

  @override
  String get assimeReportOther => 'Altro';

  @override
  String get assimeReportNote =>
      'Il venditore non viene avvisato della tua segnalazione. Un annuncio segnalato più volte viene nascosto in attesa della revisione.';

  @override
  String get assimeReportSend => 'Invia la segnalazione';

  @override
  String get assimeReportSent =>
      'Grazie, la tua segnalazione è stata trasmessa al team Pokou.';

  @override
  String get assimeShareTitle => 'Condividi l\'annuncio';

  @override
  String get assimeShareChat => 'Una chat';

  @override
  String get assimeShareCopy => 'Copia il link';

  @override
  String get assimeShareOther => 'Altre app';

  @override
  String get assimeShareCopied => 'Copiato';

  @override
  String assimeShareSent(String name) {
    return 'Annuncio inviato a $name';
  }

  @override
  String get assimeShareNote =>
      'Fuori da Pokou, il link apre un\'anteprima limitata: foto, titolo, prezzo e quartiere. Per scrivere al venditore serve Pokou.';

  @override
  String assimeShareText(String name, String price, String link) {
    return '$name · $price su Assimé, gli annunci di Pokou: $link';
  }

  @override
  String get assimeShareNoContact => 'Nessun contatto su Pokou per ora.';

  @override
  String get assimePreviewTitle => 'Anteprima';

  @override
  String assimePublishStep(int step) {
    return 'Pubblica un annuncio · passaggio $step di 3';
  }

  @override
  String get assimePreviewWhat => 'Ciò che vedranno gli acquirenti.';

  @override
  String get assimePreviewExpiry =>
      'Online per 30 giorni, poi l\'annuncio scade; puoi rinnovarlo.';

  @override
  String get assimePreviewPledge =>
      'Il mio annuncio non contiene né medicinali, né armi, né contraffazioni, né animali protetti.';

  @override
  String get assimePreviewBoost => 'Metti in evidenza';

  @override
  String get assimePreviewBoostSub =>
      'Da 600 FCFA per 3 giorni, in cima ai risultati. Scegli dopo la pubblicazione.';

  @override
  String get assimePublishListing => 'Pubblica l\'annuncio';

  @override
  String get assimeSeePreview => 'Vedi l\'anteprima';

  @override
  String get assimeNegotiable => 'Prezzo trattabile';

  @override
  String get assimeNegotiableSub => 'Il prezzo viene mostrato con «trattabile»';

  @override
  String get assimeNegotiableTag => 'trattabile';

  @override
  String get assimeForbiddenTitle => 'I medicinali non si vendono su Assimé';

  @override
  String get assimeForbiddenBody =>
      'Per un medicinale, passa da Honam: una farmacia ti fa un preventivo e un corriere te lo consegna.';

  @override
  String get assimeGoHonam => 'Vai su Honam';

  @override
  String get assimeAlsoForbidden => 'Vietati anche su Assimé';

  @override
  String get assimeForbiddenWeapons => 'Armi e munizioni';

  @override
  String get assimeForbiddenCounterfeit => 'Contraffazioni';

  @override
  String get assimeForbiddenAnimals => 'Animali protetti';

  @override
  String get assimeChangeItem => 'Cambia articolo';

  @override
  String assimeReviewsTitle(String name) {
    return 'Recensioni su $name';
  }

  @override
  String assimeReviewsCount(int count) {
    return '$count vendite valutate';
  }

  @override
  String assimeReviewReplyFrom(String name) {
    return 'Risposta di $name: ';
  }

  @override
  String get assimeReportReview => 'Segnala una recensione';

  @override
  String get assimeReviewReported => 'Recensione segnalata al team Pokou.';

  @override
  String get assimeSeeReviews => 'Vedi le recensioni';

  @override
  String get assimeNoReviews =>
      'Ancora nessuna recensione. Solo l\'acquirente di una vendita confermata dal venditore può valutare.';

  @override
  String get assimeReplyAction => 'Rispondi';

  @override
  String get assimeReplyHint => 'La tua risposta, visibile a tutti';

  @override
  String get assimeContactSeller => 'Contatta il venditore';

  @override
  String get assimeNoPaymentNotice =>
      'Pokou non incassa alcun pagamento su Assimé. Guarda l\'articolo prima di pagare, in un luogo pubblico.';

  @override
  String assimeSellerListings(int count) {
    return '$count annunci';
  }

  @override
  String assimeRateInvite(String seller, String price) {
    return '$seller ha indicato che hai acquistato questo articolo per $price.';
  }

  @override
  String get assimeMyListings => 'I miei annunci';

  @override
  String assimeMyListingsSub(String name, int count) {
    return '$name · $count annunci';
  }

  @override
  String assimeTabOnline(int count) {
    return 'Online · $count';
  }

  @override
  String assimeTabSold(int count) {
    return 'Venduti · $count';
  }

  @override
  String assimeTabExpired(int count) {
    return 'Scaduti · $count';
  }

  @override
  String assimeBadgeSponsored(int days) {
    return 'Sponsorizzato · $days g';
  }

  @override
  String assimeBadgeExpiresIn(int days) {
    return 'Scade tra $days giorni';
  }

  @override
  String get assimeBadgeOnline => 'Online';

  @override
  String get assimeBadgeExpired => 'Scaduto';

  @override
  String get assimeBadgeSold => 'Venduto';

  @override
  String assimeStatsLine(int views, int favorites, int messages) {
    return '$views visualizzazioni · $favorites preferiti · $messages messaggi';
  }

  @override
  String get assimeMarkSold => 'Segna come venduto';

  @override
  String get assimeRenew => 'Rinnova';

  @override
  String get assimeRenewed => 'Annuncio rinnovato per 30 giorni.';

  @override
  String get assimePromote => 'Metti in evidenza';

  @override
  String get assimeStatsPrivate =>
      'Le visualizzazioni e i preferiti sono visibili solo a te.';

  @override
  String get assimePublishCta => 'Pubblica un annuncio';

  @override
  String get assimeNoneInTab => 'Ancora niente qui.';

  @override
  String get assimeDeleteTitle => 'Eliminare l\'annuncio?';

  @override
  String get assimeDeleteNotSelling => 'Non lo vendo più';

  @override
  String get assimeDeleteSoldPokou => 'Venduto su Pokou';

  @override
  String get assimeDeleteSoldPokouSub =>
      'Scegli l\'acquirente perché possa lasciare una valutazione';

  @override
  String get assimeDeleteSoldElsewhere => 'Venduto altrove';

  @override
  String get assimeDeleteNote =>
      'Le chat collegate restano nelle tue Chat. Questa azione è definitiva.';

  @override
  String get assimeDeleteAction => 'Elimina l\'annuncio';

  @override
  String get assimeEditTitle => 'Modifica l\'annuncio';

  @override
  String get assimeSaveChanges => 'Salva le modifiche';

  @override
  String get assimeTitleLabel => 'Titolo';

  @override
  String get assimeAreaLabel => 'Città e quartiere';

  @override
  String get assimeSavedSearches => 'Ricerche salvate';

  @override
  String get assimeFavoriteListings => 'Annunci preferiti';

  @override
  String assimeAlertFound(int count) {
    return '$count annunci trovati';
  }

  @override
  String get assimeAlertPaused => 'Avviso disattivato';

  @override
  String get assimeWhyPrivacy =>
      'Pokou non legge mai i tuoi messaggi né i tuoi stati per scegliere gli annunci. Al massimo uno stato sponsorizzato ogni 5 stati.';

  @override
  String get assimeHideListing => 'Nascondi questo annuncio';

  @override
  String get assimeHideSeller =>
      'Non vedere più gli annunci di questo venditore';

  @override
  String get assimeHidden => 'Annuncio nascosto.';

  @override
  String get assimeSellerHidden =>
      'Non vedrai più gli annunci di questo venditore.';

  @override
  String get assimeProfileTitle => 'Profilo';

  @override
  String assimePrivateSince(String date) {
    return 'Privato · su Pokou dal $date';
  }

  @override
  String assimeProSince(String date) {
    return 'Venditore Pro · su Pokou dal $date';
  }

  @override
  String assimeRatedSales(int count) {
    return '$count vendite valutate';
  }

  @override
  String get assimeMessage => 'Messaggio';

  @override
  String get assimeReport => 'Segnala';

  @override
  String assimeListingsOf(String name, int count) {
    return 'Annunci di $name · $count';
  }

  @override
  String get assimeBadgeNote =>
      'Il badge mostra un nome verificato da Pokou certificato. Un privato non ha il badge Pro.';

  @override
  String get assimeBoostRunning => 'Messa in evidenza in corso';

  @override
  String get assimeBoostEnded => 'Messa in evidenza terminata';

  @override
  String assimeBoostSub(String name, int days) {
    return '$name · $days giorni';
  }

  @override
  String assimeBoostDayOf(int day, int total) {
    return 'Giorno $day di $total';
  }

  @override
  String assimeBoostEnds(String date) {
    return 'fine $date';
  }

  @override
  String get assimeViewsResults => 'Visualizzazioni nei risultati';

  @override
  String get assimeViewsStatus => 'Visualizzazioni negli stati';

  @override
  String get assimeOpens => '«Vedi l\'annuncio»';

  @override
  String get assimeMessagesReceived => 'Messaggi ricevuti';

  @override
  String assimeMessagesBefore(int count) {
    return 'contro $count prima';
  }

  @override
  String get assimeViewsPerDay => 'Visualizzazioni al giorno';

  @override
  String get assimeLegendResults => 'Risultati';

  @override
  String get assimeLegendStatus => 'Stati';

  @override
  String get assimeBoostNote =>
      'Queste cifre sono visibili solo a te. Nessun rinnovo automatico: sceglierai alla fine.';

  @override
  String get assimeSeeListing => 'Vedi l\'annuncio';

  @override
  String get assimeBeforeBuying => 'Prima di acquistare';

  @override
  String get assimeTipPublicPlace =>
      'Incontra il venditore in un luogo pubblico, di giorno.';

  @override
  String get assimeTipNoAdvance =>
      'Non pagare mai in anticipo: prima guarda l\'articolo.';

  @override
  String get assimeTipNoCode =>
      'Pokou non incassa alcun pagamento e non ti chiederà mai il tuo codice segreto.';

  @override
  String get assimeNumberHidden =>
      'Il tuo numero non viene mostrato al venditore.';

  @override
  String get assimeQuickPhotos => 'Altre foto?';

  @override
  String get assimeQuickAvailable => 'Ancora disponibile?';

  @override
  String get assimeQuickNegotiable => 'Prezzo trattabile?';

  @override
  String get assimeSee => 'Vedi';

  @override
  String assimePromoteDays(int days) {
    return '$days giorni';
  }

  @override
  String get assimePromoteTop =>
      'In cima ai risultati della sua categoria, nella sua città';

  @override
  String get assimePromoteStatus =>
      'Un posto tra gli stati degli acquirenti della sua città';

  @override
  String get assimePromoteCheaper =>
      'Meno caro al giorno · badge a pagamento richiesto per gli stati';

  @override
  String get assimePromoteTtc =>
      'Prezzo IVA inclusa. Il tuo annuncio riporta la dicitura «Sponsorizzato». Nessun rinnovo automatico.';

  @override
  String get assimePromoteStart => 'Inizio';

  @override
  String get assimePromoteStartNow => 'Dalla conferma';

  @override
  String get assimePromoteEnd => 'Fine';

  @override
  String get assimePromotePayment => 'Pagamento';

  @override
  String get assimePromotePaymentMm => 'Mobile Money';

  @override
  String get assimePromoteModeration =>
      'Il posto negli stati viene verificato dalla moderazione prima della diffusione. Una categoria vietata non può mai essere messa in evidenza.';

  @override
  String assimePromotePay(String amount) {
    return 'Paga $amount FCFA';
  }

  @override
  String get assimeAdAssime => 'annuncio Assimé';

  @override
  String get assimeWrite => 'Scrivi';

  @override
  String get assimeNextHint => 'Passa allo stato successivo toccando a destra.';

  @override
  String get assimeCover => 'Copertina';

  @override
  String get assimeAddPhotoShort => 'Aggiungi';

  @override
  String assimePhotosHint(int count) {
    return '$count foto su 5. La prima fa da copertina. Altre foto potranno essere inviate nella chat con l\'acquirente.';
  }

  @override
  String get assimeNumberNeverShown =>
      'Il tuo numero non viene mai mostrato: gli acquirenti ti scrivono su Pokou.';

  @override
  String get assimeContinue => 'Continua';

  @override
  String get assimeStep1Title => 'Foto e categoria';

  @override
  String get assimeStep2Title => 'Prezzo, condizioni e luogo';

  @override
  String get assimeToday => 'oggi';

  @override
  String get assimeYesterday => 'ieri';

  @override
  String get assimeNearYou => 'Vicino a te';

  @override
  String get assimeSoldBadge => 'Venduto';

  @override
  String get courierInviteCardLabel => 'Invito corriere Honam';

  @override
  String courierInviteCardTitle(String name) {
    return '$name ti invita a consegnare per Honam';
  }

  @override
  String courierInviteCardTitleMine(String name) {
    return 'Inviti $name a consegnare per Honam';
  }

  @override
  String courierInviteCardCode(String code) {
    return 'codice $code';
  }

  @override
  String get courierInviteSeeOffer => 'Vedi l’offerta';

  @override
  String courierInviteHello(String name) {
    return 'Ciao $name!';
  }

  @override
  String get courierInviteHelloAll => 'Ciao!';

  @override
  String courierInviteBody(String amount, String code) {
    return 'Consegno per Honam con Pokou: $amount a corsa, vicino a casa, quando vuoi. Unisciti a me con il mio codice $code.';
  }

  @override
  String courierInviteBodyNoPrice(String code) {
    return 'Consegno per Honam con Pokou: pagato a ogni corsa, vicino a casa, quando vuoi. Unisciti a me con il mio codice $code.';
  }

  @override
  String courierInviteFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inviti non sono partiti. Riprova.',
      one: 'Un invito non è partito. Riprova.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inviti inviati',
      one: 'Invito inviato',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSendTo(String name) {
    return 'Invia a $name';
  }

  @override
  String courierInviteSendToCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Invia a $count contatti',
      one: 'Invia a 1 contatto',
    );
    return '$_temp0';
  }

  @override
  String get courierInviteSearch => 'Cerca un contatto';

  @override
  String get courierInviteOnPokou => 'Su Pokou';

  @override
  String get courierInviteBySms => 'Non ancora su Pokou · invito via SMS';

  @override
  String get courierInviteNoContact =>
      'Nessun contatto trovato. Senza contatti selezionati, il messaggio parte con la condivisione del telefono.';

  @override
  String get courierInviteCardAdded =>
      'La scheda «Unisciti a Win Pokou» viene aggiunta al messaggio.';

  @override
  String courierInviteFriendNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ricevi $count corse in omaggio quando il tuo amico completa la prima consegna. L’invito va solo a maggiorenni, in una città dove Honam è aperto.',
      one:
          'Ricevi 1 corsa in omaggio quando il tuo amico completa la prima consegna. L’invito va solo a maggiorenni, in una città dove Honam è aperto.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteCodeApplied(String code) {
    return 'Codice $code applicato';
  }

  @override
  String get courierInviteNeeds =>
      'Devi avere almeno 18 anni, un documento d’identità, uno smartphone e un conto Mobile Money. Una moto, una bici, o i tuoi piedi per le corse vicine.';

  @override
  String get courierInviteTrialCaption =>
      'Appena la tua iscrizione è convalidata, senza abbonamento né pacchetto';

  @override
  String get courierInviteSimpleRides => 'Prime corse semplici';

  @override
  String get courierInviteSimpleRidesCaption =>
      'Ordini sotto i 15 000 FCFA, il tempo di prendere confidenza';

  @override
  String courierInviteRecommended(String name) {
    return '$name ti ha consigliato';
  }

  @override
  String courierInviteRecommendedCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Riceve $count corse in omaggio quando completi la tua prima consegna',
      one: 'Riceve 1 corsa in omaggio quando completi la tua prima consegna',
    );
    return '$_temp0';
  }

  @override
  String get officineRegEntryTitle => 'Registra la mia farmacia';

  @override
  String get officineRegEntrySubtitle =>
      'Ricevi le ricette dei pazienti vicini';

  @override
  String get officineRegEntryPending => 'Pratica in verifica';

  @override
  String get officineRegEntryRejected =>
      'Pratica non accolta: correggila e rinviala';

  @override
  String officineRegStep(int step) {
    return 'Passaggio $step di 3';
  }

  @override
  String get officineRegInfoTitle => 'Registra la tua farmacia';

  @override
  String get officineRegName => 'Nome della farmacia';

  @override
  String get officineRegAddress => 'Indirizzo';

  @override
  String get officineRegLicense => 'N. di autorizzazione all’esercizio';

  @override
  String get officineRegLicenseHint => 'Come riportato nel decreto';

  @override
  String get officineRegWallet => 'Conto Mobile Money di incasso';

  @override
  String get officineRegWalletHint => 'Numero mobile money';

  @override
  String get officineRegWalletHelp =>
      'I pazienti ti pagano su questo numero. Deve essere intestato alla farmacia.';

  @override
  String get officineRegAuthorization => 'Autorizzazione all’apertura';

  @override
  String get officineRegAuthorizationHint => 'Foto o PDF';

  @override
  String get officineRegAuthorizationAdded => 'Aggiunta';

  @override
  String get officineRegMobilePaymentNote =>
      'Honam è riservato alle farmacie che accettano il pagamento mobile.';

  @override
  String get officineRegContinue => 'Continua';

  @override
  String officineRegRejected(String reason) {
    return 'Pratica non accolta: $reason';
  }

  @override
  String get officineRegPlanTitle => 'Scegli la tua formula';

  @override
  String get officineRegPerMonth => 'al mese';

  @override
  String officineRegAmountHt(String amount) {
    return '$amount IVA esclusa';
  }

  @override
  String officineRegWetriCaption(String ttc, int vat) {
    return '$ttc IVA inclusa al mese, IVA al $vat%';
  }

  @override
  String officineRegEpeCaption(String instead, String ttc) {
    return 'invece di $instead, cioè $ttc IVA inclusa all’anno';
  }

  @override
  String get officineRegBenefitVisible =>
      'La tua farmacia visibile ai pazienti vicini';

  @override
  String get officineRegBenefitPrescriptions =>
      'Ricette e preventivi sul telefono';

  @override
  String get officineRegBenefitCouriers => 'I corrieri Honam della tua zona';

  @override
  String get officineRegBenefitInvoices => 'Fatture per la tua contabilità';

  @override
  String get officineRegNoPaymentYet =>
      'Nessun pagamento prima della verifica della tua farmacia. Poi paghi su pokou.app: mobile money o carta.';

  @override
  String get officineRegSend => 'Invia per la verifica';

  @override
  String get officineRegPendingTitle => 'Verifica in corso';

  @override
  String officineRegPendingText(int hours) {
    return 'Il supporto di Pokou verifica la tua autorizzazione e il tuo conto Mobile Money entro $hours h. Ricevi una notifica appena c’è una decisione.';
  }

  @override
  String get officineRegStepSent => 'Pratica inviata';

  @override
  String officineRegToday(String time) {
    return 'Oggi, $time';
  }

  @override
  String officineRegOn(String date, String time) {
    return 'Il $date alle $time';
  }

  @override
  String get officineRegStepReview => 'Verifica da parte del supporto';

  @override
  String officineRegDueBy(String date, String time) {
    return 'Al più tardi il $date alle $time';
  }

  @override
  String officineRegStepPayment(String plan) {
    return 'Pagamento $plan, poi apertura';
  }

  @override
  String officineRegPaymentAmount(String amount) {
    return '$amount IVA inclusa';
  }

  @override
  String get officineRegPrepareNote =>
      'Nel frattempo, prepara il bancone: il cartello QR e l’elenco dei tuoi fattorini abituali.';

  @override
  String get officineRegDone => 'Fatto';

  @override
  String get officineRegPickPhoto => 'Scegli una foto';

  @override
  String get officineRegPickPdf => 'Scegli un PDF';

  @override
  String get groupPollSendFailed => 'Sondaggio non inviato: riprova.';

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
    return 'Ordine di $patient · $address · $distance km';
  }

  @override
  String officineDispatchNoAnswer(String name, int minutes) {
    return '$name non ha risposto in $minutes min';
  }

  @override
  String officineDispatchNoAnswerMany(int count, int minutes) {
    return '$count corrieri abituali non hanno risposto in $minutes min';
  }

  @override
  String officineDispatchAvailableAround(int count, String area) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disponibili intorno a $area',
      one: '1 disponibile intorno a $area',
      zero: 'Nessuno disponibile intorno a $area',
    );
    return '$_temp0';
  }

  @override
  String officineDispatchAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disponibili nella zona',
      one: '1 disponibile nella zona',
      zero: 'Nessuno disponibile nella zona',
    );
    return '$_temp0';
  }

  @override
  String get officineDispatchCancel => 'Annulla la richiesta';

  @override
  String get officineDispatchCancelTitle =>
      'Annullare la richiesta di corriere?';

  @override
  String get officineDispatchCancelBody =>
      'La consegna non sarà più proposta ai corrieri. Potrete rilanciare la ricerca o proporre il ritiro in farmacia.';

  @override
  String get officineDispatchKeep => 'Continua la ricerca';

  @override
  String get officineDispatchCancelledTitle => 'Richiesta annullata';

  @override
  String get officineDispatchCancelledBody =>
      'La consegna non è più proposta ai corrieri.';

  @override
  String get officineDispatchRelaunch => 'Rilancia la ricerca';

  @override
  String get officineDispatchRelaunched => 'Ricerca rilanciata';

  @override
  String officineDispatchWiden(String km) {
    return 'Allarga la zona a $km km';
  }

  @override
  String officineDispatchWidened(String km) {
    return 'Zona allargata a $km km';
  }

  @override
  String officineDispatchPickupProposed(String patient) {
    return 'Ritiro proposto a $patient. La ricerca del corriere è sospesa in attesa della risposta.';
  }

  @override
  String officineDispatchPickupAccepted(String patient) {
    return '$patient ha accettato';
  }

  @override
  String get officineDispatchPickupTitle => 'Ritiro in farmacia';

  @override
  String officineDispatchPickupBody(String patient) {
    return '$patient viene a ritirare l’ordine al banco. Chiedete il codice di consegna di 6 cifre.';
  }

  @override
  String get officineDispatchPickupCode => 'Codice di consegna';

  @override
  String get officineDispatchPickupHandOver => 'Consegna l’ordine';

  @override
  String get officineDispatchPickupDone => 'Ordine consegnato al banco';

  @override
  String officineDispatchPickupRefund(String amount) {
    return 'Rimborsate la consegna di $amount sul numero che ha pagato, entro 2 ore.';
  }

  @override
  String get officineDispatchPickupRefundAction => 'Rimborsa la consegna';

  @override
  String officineDispatchChatNotice(String patient) {
    return 'Chat legata alla consegna di $patient. Si chiude 24 ore dopo la consegna. I numeri restano nascosti.';
  }

  @override
  String get officineDispatchChatClosed =>
      'La chat si è chiusa 24 ore dopo la consegna.';

  @override
  String get officineDispatchChatRead => 'Letto';

  @override
  String officineDispatchCall(String name) {
    return 'Chiama $name';
  }

  @override
  String officineDispatchDefectNoteDelivered(String courier) {
    return '$courier viene avvisato e può contestare entro 48 ore. Al 3° difetto confermato, il suo account corriere è sospeso.';
  }

  @override
  String officineDispatchDefectNoteOngoing(String courier) {
    return '$courier viene avvisato e può contestare entro 48 ore. L’ordine torna «pronto» per un altro corriere. Al 3° difetto confermato, il suo account corriere è sospeso.';
  }

  @override
  String get officineAccountNextDuty => 'Prossimo turno di guardia';

  @override
  String get officineAccountNextDutyNone => 'Da definire';

  @override
  String get officineAccountChooseDate => 'Scegli la data';

  @override
  String get officineAccountClearDuty => 'Cancella la data';

  @override
  String get officineAccountCounterPhones => 'Telefoni del banco';

  @override
  String get officineAccountRing => 'Suoneria a ogni ricetta';

  @override
  String get officineAccountRingHint => 'Su questo telefono';

  @override
  String get officineAccountClose => 'Chiudi temporaneamente';

  @override
  String get officineAccountCloseHint => 'I pazienti non vi vedono più';

  @override
  String get officineAccountCloseTitle =>
      'Chiudere temporaneamente la farmacia?';

  @override
  String get officineAccountCloseBody =>
      'La farmacia scompare dall’elenco e non riceve ricette finché non la riaprite. Gli ordini in corso continuano.';

  @override
  String get officineAccountCloseYes => 'Chiudi';

  @override
  String get officineAccountLogout => 'Disconnetti questo telefono';

  @override
  String get officineAccountLogoutTitle => 'Disconnettere questo telefono?';

  @override
  String get officineAccountLogoutBody =>
      'Questo telefono non avrà più accesso allo spazio farmacia. Il titolare potrà aggiungerlo di nuovo.';

  @override
  String get officineAccountInfoTitle => 'Dati della farmacia';

  @override
  String get officineAccountAddress => 'Indirizzo';

  @override
  String get officineAccountPhone => 'Telefono della farmacia';

  @override
  String get officineAccountNameNote =>
      'Il nome della farmacia si cambia con il team Pokou.';

  @override
  String get officineAccountSave => 'Salva';

  @override
  String get officineAccountSaved => 'Salvato';

  @override
  String get officineAccountHoursHint => 'Lun.–sab., 8–21';

  @override
  String get officineAccountWalletTitle =>
      'Cambia il conto Mobile Money di incasso';

  @override
  String get officineAccountWalletBody =>
      'Il nuovo numero deve essere intestato alla farmacia. Il team Pokou lo verifica; nel frattempo i pazienti pagano sul conto Mobile Money attuale.';

  @override
  String officineAccountWalletPending(String phone) {
    return 'Nuovo conto Mobile Money in verifica: $phone';
  }

  @override
  String officineAccountWalletName(String phone) {
    return '$phone · intestato alla farmacia';
  }

  @override
  String get officineAccountTitulaireOnly =>
      'Solo il farmacista titolare può fare questa modifica.';

  @override
  String get officineAccountPhonesNote =>
      'Ogni telefono del banco riceve le ricette e gestisce gli ordini. I numeri restano nascosti.';

  @override
  String get officineAccountAddPhone => 'Aggiungi un telefono';

  @override
  String get officineAccountAddPhoneHint => 'Il numero di un account Pokou';

  @override
  String get officineAccountAdd => 'Aggiungi';

  @override
  String get officineAccountRemovePhone => 'Rimuovi questo telefono';

  @override
  String get officineAccountThisPhone => 'Questo telefono';

  @override
  String get officineAccountTitulaire => 'Titolare';

  @override
  String get officineAccountCollaborator => 'Collaboratore';

  @override
  String get messageReadMore => 'Mostra altro';

  @override
  String get callsOngoingSection => 'IN CORSO';

  @override
  String callsInCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone nella chiamata',
      one: 'Una persona nella chiamata',
    );
    return '$_temp0';
  }

  @override
  String get callsYouAreIn => 'Sei in questa chiamata';

  @override
  String get tagBusiness => 'Business';

  @override
  String get tagSupplier => 'Fornitore';

  @override
  String get tagClient => 'Cliente';

  @override
  String get tagBoss => 'Capo';

  @override
  String get tagFriend => 'Amico';

  @override
  String get msgPinAction => 'Fissa';

  @override
  String get msgPinUnpin => 'Rimuovi dai fissati';

  @override
  String get msgPinDurationTitle =>
      'Per quanto tempo fissare questo messaggio?';

  @override
  String get msgPinDurationHint =>
      'Tutti nella chat lo vedranno in alto. Puoi rimuoverlo dai fissati in qualsiasi momento.';

  @override
  String get msgPin24h => '24 ore';

  @override
  String get msgPin7d => '7 giorni';

  @override
  String get msgPin30d => '30 giorni';

  @override
  String get msgPinReplaceNote =>
      'Ci sono già tre messaggi fissati: il più vecchio verrà sostituito.';

  @override
  String get msgPinDone => 'Messaggio fissato';

  @override
  String get msgPinRemoved => 'Messaggio rimosso dai fissati';

  @override
  String get msgPinFailed =>
      'Impossibile modificare il messaggio fissato. Controlla la connessione e riprova.';

  @override
  String get msgPinForbidden =>
      'In questo gruppo solo gli amministratori possono fissare i messaggi.';

  @override
  String get msgPinBannerLabel => 'Messaggio fissato';

  @override
  String msgPinCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get msgStarAction => 'Aggiungi agli importanti';

  @override
  String get msgStarRemove => 'Rimuovi dagli importanti';

  @override
  String get msgStarTitle => 'Messaggi importanti';

  @override
  String get msgStarEmpty =>
      'Ancora nessun messaggio importante. Tieni premuto un messaggio e scegli «Aggiungi agli importanti» per ritrovarlo qui.';

  @override
  String get msgStarOnlyHere => 'Visibile solo su questo telefono.';

  @override
  String get msgStarA11y => 'Importante';

  @override
  String msgStarFrom(String author, String conversation) {
    return '$author · $conversation';
  }

  @override
  String get locOffTitle => 'Attiva la posizione';

  @override
  String get locOffBody =>
      'La posizione del telefono è disattivata. Attivala per indicare la tua zona automaticamente.';

  @override
  String get locDeniedTitle => 'Consenti la posizione';

  @override
  String get locDeniedBody =>
      'Pokou ha bisogno della tua posizione per trovare ciò che è vicino. Consentila nelle impostazioni del telefono.';

  @override
  String get locOpenSettings => 'Apri impostazioni';

  @override
  String get locNear => 'Vicino a te';

  @override
  String locSaved(String place) {
    return 'Posizione salvata: $place';
  }

  @override
  String get wallpaperTitle => 'Sfondo delle chat';

  @override
  String get wallpaperMenu => 'Sfondo';

  @override
  String wallpaperOnlyFor(String name) {
    return 'Solo per «$name»';
  }

  @override
  String get wallpaperAllChatsHint =>
      'Si applica alle chat che non hanno uno sfondo proprio. La scelta resta su questo telefono.';

  @override
  String get wallpaperFamilyUnis => 'Tinta unita';

  @override
  String get wallpaperFamilyMotifs => 'Motivi';

  @override
  String get wallpaperFamilyPaysages => 'Paesaggi';

  @override
  String get wallpaperFamilyFetes => 'Feste';

  @override
  String get wallpaperIntensity => 'Intensità';

  @override
  String get wallpaperUseDefault => 'Usa lo sfondo predefinito';

  @override
  String get wallpaperUseDefaultHint =>
      'Quello scelto nelle Impostazioni per tutte le chat';

  @override
  String get wallpaperDefaultBadge => 'predefinito';

  @override
  String get wallpaperSelected => 'selezionato';

  @override
  String get wallpaperPreviewReceived => 'Hai visto il nuovo sfondo?';

  @override
  String get wallpaperPreviewSent => 'Sì, è bellissimo!';

  @override
  String get wallpaperFeastsEmpty =>
      'Gli sfondi delle feste compaiono qui qualche giorno prima di ogni festa.';

  @override
  String get koryTSearch => 'Cerca';

  @override
  String get koryTSearchHint => 'Cerca una raccolta';

  @override
  String get koryTSearchPrompt =>
      'Scrivi il nome di una colletta, di una quota o di una tontina.';

  @override
  String get koryTSearchInArchives => 'Nell’archivio';

  @override
  String get koryTArchives => 'Archivio';

  @override
  String get koryTArchivesHint => 'Le raccolte concluse che hai messo da parte';

  @override
  String get koryTArchivesEmptyTitle => 'Nessun archivio';

  @override
  String get koryTArchivesEmptyBody =>
      'Una raccolta conclusa o scaduta può essere messa qui dalla tua lista. Resta consultabile e puoi toglierla quando vuoi.';

  @override
  String get koryTArchive => 'Archivia';

  @override
  String get koryTUnarchive => 'Ripristina';

  @override
  String get koryTArchivedToast => 'Raccolta spostata nell’archivio';

  @override
  String get koryTUnarchivedToast => 'Raccolta di nuovo nella tua lista';

  @override
  String get koryTUndo => 'Annulla';

  @override
  String get koryTSectionAll => 'Le mie raccolte';

  @override
  String get koryTSectionCotisations => 'Le mie quote';

  @override
  String get koryTSectionTontines => 'Le mie tontine';

  @override
  String get koryTSectionOpen => 'Le mie raccolte in corso';

  @override
  String get koryTSectionClosed => 'Le mie raccolte chiuse';

  @override
  String get koryTDescCagnotte =>
      'Crea una colletta rapida per organizzare eventi tra persone care. È gratuita. Pokou non tocca il denaro. Ognuno versa liberamente e direttamente la sua quota sul conto Mobile Money del collettore.';

  @override
  String get koryTDescCotisation =>
      'Crea una raccolta fondi con un importo fisso, una scadenza e una periodicità. È gratuita. Pokou non tocca il denaro. A ogni scadenza ognuno versa direttamente la sua quota sul conto Mobile Money del collettore.';

  @override
  String get koryTDescTontine =>
      'Crea una vera tontina con importi fissi, turni di raccolta e una periodicità. Per ogni partecipante si applicano i costi Kory Plus.';

  @override
  String get koryTPickContacts => 'Scegli dai miei contatti';

  @override
  String get koryTPickGroupMembers => 'Membri del gruppo';

  @override
  String get koryTPickSearch => 'Cerca un nome o un numero';

  @override
  String get koryTPickOnPokou => 'Su Pokou';

  @override
  String get koryTPickBySms => 'Non ancora su Pokou · invito via SMS';

  @override
  String get koryTPickAlready => 'Già nella raccolta';

  @override
  String koryTPickConfirm(String count) {
    return 'Aggiungi · $count';
  }

  @override
  String get koryTPickNoMatch => 'Nessun contatto corrisponde alla ricerca.';

  @override
  String get koryTPickEmpty => 'Nessuno da aggiungere per ora.';

  @override
  String get koryTAddGroupMembers => 'Aggiungi membri del gruppo';

  @override
  String get koryTAddGroupMembersHint =>
      'Invitati come gli altri: la tontina parte quando tutti hanno accettato.';

  @override
  String get koryTActSomeone => 'Un membro';

  @override
  String koryTActCreatedCagnotte(String name, String title) {
    return '$name ha aperto la colletta «$title»';
  }

  @override
  String koryTActCreatedCotisation(String name, String title) {
    return '$name ha aperto la quota «$title»';
  }

  @override
  String koryTActCreatedTontine(String name, String title) {
    return '$name ha aperto la tontina «$title»';
  }

  @override
  String koryTActContribution(String name) {
    return 'Contributo di $name confermato';
  }

  @override
  String koryTActContributionAmount(String name, String amount) {
    return 'Contributo di $name confermato: $amount';
  }

  @override
  String koryTActTotal(String total) {
    return 'Totale confermato: $total';
  }

  @override
  String koryTActStarted(String name) {
    return 'La tontina parte. Turno 1: riceve $name.';
  }

  @override
  String koryTActRound(String round, String rounds, String name) {
    return 'Turno $round di $rounds: riceve $name.';
  }

  @override
  String koryTActClosed(String title) {
    return '«$title» è chiusa';
  }

  @override
  String koryTActDissolved(String title) {
    return 'La tontina «$title» è sciolta';
  }

  @override
  String koryTActReminder(String name, String title) {
    return '$name ha inviato un promemoria per «$title»';
  }

  @override
  String get koryTActOpen => 'Vedi in Kory';

  @override
  String get koryTActNoMoney =>
      'Da conto Mobile Money a conto Mobile Money · Pokou non tocca il denaro';

  @override
  String get msgFixViewOncePhoto => 'Foto';

  @override
  String get msgFixViewOnceVideo => 'Video';

  @override
  String get msgFixViewOnceOpened => 'Aperto';

  @override
  String get msgFixViewOnceUnavailable =>
      'Impossibile aprire questa visualizzazione unica. Riprova con una connessione.';

  @override
  String get msgFixViewOnceLabel => 'Visualizzazione unica';

  @override
  String get msgFixMediaRetry => 'Tocca per riprovare';

  @override
  String msgFixPollEditableFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Modificabile ancora per $count min',
      one: 'Modificabile ancora per 1 min',
    );
    return '$_temp0';
  }

  @override
  String get msgFixPollFinal => 'Risposta definitiva';

  @override
  String get msgFixPollSingleChoice => 'Una sola risposta';

  @override
  String get msgFixPollMultipleChoice => 'Più risposte';

  @override
  String get msgFixPollChoiceRule =>
      'I votanti potranno cambiare idea per 15 minuti.';

  @override
  String get msgFixPollVoteRefused =>
      'Non è stato possibile registrare il tuo voto.';

  @override
  String get hnxEmergencyGendarmerie => 'Carabinieri';

  @override
  String get hnxEmergencyUnique => 'Numero unico';

  @override
  String get hnxEmergencyOthers => 'Altri servizi di emergenza';

  @override
  String hnxEmergencyAlternatives(String numbers) {
    return 'Anche: $numbers';
  }

  @override
  String get hnxEmergencyLowReliability =>
      'Affidabilità bassa: non tutti questi numeri sono confermati. Tieni anche i numeri locali.';

  @override
  String get hnxEmergencyNone =>
      'Nessun numero di emergenza noto per il tuo paese.';

  @override
  String hnxEmergencyCall(String number) {
    return 'Chiama il $number';
  }

  @override
  String get hnxCourierRestart => 'Ricomincia';

  @override
  String get hnxCourierRestartTitle => 'Ricominciare la candidatura?';

  @override
  String get hnxCourierRestartBody =>
      'Tutti i passaggi inseriti verranno cancellati, così come la candidatura già inviata se è ancora in attesa di convalida. Ripartirai dal passaggio 1.';

  @override
  String get hnxCourierRestartConfirm => 'Cancella tutto';

  @override
  String get hnxCourierRestarted =>
      'Candidatura cancellata: riparti dal passaggio 1.';

  @override
  String get hnxTestPaymentDone =>
      'Modalità test: pagamento simulato, nessun addebito. È attivo.';

  @override
  String get hnxTestPaymentNote =>
      'Paese di test: il pagamento è simulato, senza Mobile Money né addebito.';

  @override
  String get hnxPriceUnset => 'Tariffa non ancora fissata per questo paese';

  @override
  String get homeXSearchContacts => 'Contatti';

  @override
  String get homeXSearchGroups => 'Gruppi';

  @override
  String get homeXSearchKory => 'Collette Kory';

  @override
  String get homeXSearchPharmacies => 'Farmacie Honam';

  @override
  String get homeXSearchAds => 'Annunci Assimé';

  @override
  String get homeXOnDuty => 'Di turno';

  @override
  String get homeXDiscoverTitle => 'Scopri Pokou';

  @override
  String get homeXDiscoverSubtitle => 'Il video di presentazione';

  @override
  String get homeXCertUnavailable =>
      'Pokou certificato non è ancora disponibile nel tuo paese.';

  @override
  String get assXInPersonTitle => 'Vendita di persona';

  @override
  String get assXInPersonInfo =>
      'Su Assimé acquirente e venditore si incontrano: l’articolo si consegna di persona. Davanti all’acquirente, il venditore tocca «Ordine convalidato e consegnato»; l’acquirente riceve un codice e glielo comunica per chiudere la vendita.';

  @override
  String get assXDelivered => 'Ordine convalidato e consegnato';

  @override
  String get assXCodeLabel => 'Codice dato dall’acquirente';

  @override
  String get assXCloseSale => 'Chiudi la vendita';

  @override
  String assXAskCode(String buyer, String minutes) {
    return 'Chiedi a $buyer il codice appena ricevuto in Pokou. È valido per $minutes minuti.';
  }

  @override
  String assXWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Codice errato: restano $count tentativi.',
      one: 'Codice errato: resta 1 tentativo.',
      zero: 'Codice errato.',
    );
    return '$_temp0';
  }

  @override
  String get assXNewCode => 'Genera un nuovo codice';

  @override
  String get assXCancelHandover => 'Annulla la consegna';

  @override
  String assXSaleClosed(String buyer) {
    return 'Vendita chiusa. $buyer è invitato a valutarti.';
  }

  @override
  String get assXOutsideNoCode =>
      'Acquirente fuori da Pokou: l’annuncio viene solo segnato come venduto, senza codice.';

  @override
  String get assXCodeTitle => 'Il tuo codice di consegna';

  @override
  String assXCodeBody(String seller) {
    return 'Dai questo codice a $seller quando hai l’articolo in mano. Non prima.';
  }

  @override
  String assXCodeUntil(String time) {
    return 'Valido fino alle $time';
  }

  @override
  String get assXCodeExpired =>
      'Questo codice non è più valido: chiedi al venditore di generarne uno nuovo.';

  @override
  String get assXCodeDone => 'Vendita chiusa. Com’è andata la transazione?';

  @override
  String get assXNoHandover => 'Nessuna consegna in corso per questo articolo.';

  @override
  String get assXShowCode => 'Vedi il mio codice';

  @override
  String assXCodeReady(String seller) {
    return '$seller ha convalidato la consegna: il tuo codice è pronto.';
  }

  @override
  String get chatXAttachLocation => 'Posizione';

  @override
  String get chatXAttachContact => 'Contatto';

  @override
  String get chatXChangePhoto => 'Cambia foto';

  @override
  String get chatXDeleteDiscussion => 'Elimina chat';

  @override
  String get chatXDeleteDiscussionAction => 'Elimina';

  @override
  String chatXDeleteDiscussionTitle(String name) {
    return 'Eliminare la chat con $name?';
  }

  @override
  String get chatXDeleteDiscussionBody =>
      'La chat e i suoi messaggi spariscono dal tuo telefono. L\'altra persona conserva i suoi.';

  @override
  String get chatXDeleteDiscussionDone => 'Chat eliminata';

  @override
  String get chatXDeleteDiscussionOffline =>
      'Nessuna connessione: la chat non è stata eliminata.';

  @override
  String get chatXDeleteDiscussionFailed => 'Impossibile eliminare la chat.';

  @override
  String get chatXLearnMore => 'Scopri di più';

  @override
  String get chatXLocationCurrent => 'La mia posizione attuale';

  @override
  String get chatXLocationNearYou => 'Vicino a te';

  @override
  String get chatXLocationEncrypted =>
      'La tua posizione è crittografata end-to-end: la vedono solo i destinatari.';

  @override
  String get chatXLocationSend => 'Invia la mia posizione';

  @override
  String get chatXLocationFailed =>
      'Impossibile ottenere la tua posizione al momento. Riprova.';

  @override
  String get chatXMediaEmpty => 'Ancora niente di condiviso qui.';

  @override
  String get chatXMediaTabMedia => 'Media';

  @override
  String get chatXMediaTabDocs => 'Documenti';

  @override
  String get chatXMediaTabLinks => 'Link';

  @override
  String get chatXMore => 'Altro';

  @override
  String get chatXOnPokou => 'Su Pokou';

  @override
  String get chatXPhoneHidden => 'Numero nascosto';

  @override
  String get chatXPrivacyPhone => 'Il mio numero di telefono';

  @override
  String get chatXPrivacyPhoneSub => 'Mai visibile nei gruppi';

  @override
  String get chatXPrivacyPhoneBody =>
      'Chi può vedere il tuo numero sul tuo profilo. I membri di un gruppo non lo vedono mai: ti raggiungono tramite il gruppo.';

  @override
  String get chatXPrivacyPhoneContacts => 'Visibile ai miei contatti';

  @override
  String get chatXPrivacyPhoneHidden => 'Nascosto';

  @override
  String get chatXPrivacyPhoneHiddenSub => 'Tranne i contatti che autorizzi';

  @override
  String get chatXPrivacyPhoneAllowed => 'Contatti autorizzati';

  @override
  String get chatXSeeMedia => 'Vedi media';

  @override
  String get chatXShareAction => 'Condividi';

  @override
  String get chatXShareContactTitle => 'Condividere questo contatto?';

  @override
  String get chatXShareContactBody =>
      'Stai per condividere il numero di un\'altra persona. Assicurati che sia d\'accordo prima di inviarlo. Sei responsabile delle informazioni che condividi su Pokou.';

  @override
  String get chatXShareContactPick => 'Condividi un contatto';

  @override
  String get chatXShareContactSearch => 'Cerca un nome o un numero';

  @override
  String get chatXShareContactEmpty => 'Nessun contatto';

  @override
  String get chatXShareFromPhoneBook => 'Tutta la rubrica del telefono';

  @override
  String get chatXShareFromPhoneBookRefused =>
      'Accesso alla rubrica negato: consentilo nelle impostazioni del telefono.';

  @override
  String get pokoumojiTab => 'Pokoumoji';

  @override
  String get pokoumojiTooMany =>
      'Messaggio troppo lungo: al massimo 50 Pokoumoji e 4000 caratteri.';

  @override
  String get pokoumojiSearchHint => 'Cerca un Pokoumoji';

  @override
  String pokoumojiNoResults(String query) {
    return 'Nessun Pokoumoji per «$query»';
  }

  @override
  String get pokoumojiRecents => 'Recenti';

  @override
  String get pokoumojiRecentsEmpty =>
      'I tuoi Pokoumoji recenti appariranno qui.';

  @override
  String pokoumojiSkinTone(String tone) {
    return 'Tonalità della pelle $tone';
  }

  @override
  String get pokoumojiBubbles => 'Fumetti';

  @override
  String get pokoumojiVariantsHint => 'Pressione lunga: altre varianti';

  @override
  String get statusAudioMute => 'Disattiva audio';

  @override
  String get statusAudioUnmute => 'Riattiva audio';

  @override
  String get statusFilters => 'Filtri';

  @override
  String get statusFilterNone => 'Nessuno';

  @override
  String get statusFilterWarm => 'Caldo';

  @override
  String get statusFilterCool => 'Freddo';

  @override
  String get statusFilterMono => 'Bianco e nero';

  @override
  String get statusFilterSepia => 'Seppia';

  @override
  String get statusGif => 'GIF';

  @override
  String get statusGifTooLarge =>
      'Questa GIF è troppo pesante per uno stato (massimo 15 MB).';

  @override
  String get statusMusic => 'Musica';

  @override
  String get statusMusicRemove => 'Rimuovi la musica';

  @override
  String statusMusicStart(String time) {
    return 'Inizio dell’estratto: $time';
  }

  @override
  String get statusMusicClipNote =>
      'Durante lo stato vengono riprodotti al massimo 30 secondi.';

  @override
  String get statusMusicTooLarge =>
      'Questo file audio è troppo pesante (massimo 15 MB).';

  @override
  String get statusMusicUnreadable =>
      'Questo file audio non può essere riprodotto.';

  @override
  String get statusOverlayTextHint => 'Scrivi sul contenuto…';

  @override
  String get statusColorFilter => 'Colore';

  @override
  String get statusOriginalColor => 'Originale';

  @override
  String get babaSemanticLabel => 'BABA, l\'IA di Pokou';

  @override
  String get babaStateAsleep => 'a riposo';

  @override
  String get babaStateWaking => 'si sveglia';

  @override
  String get babaStateListening => 'in ascolto';

  @override
  String get babaStateThinking => 'sta pensando';

  @override
  String get babaStateFallingAsleep => 'si addormenta';

  @override
  String get searchScopeAds => 'Annunci';

  @override
  String get searchScopePots => 'Collette';

  @override
  String get searchScopePharmacies => 'Farmacie';

  @override
  String get searchScopeChannels => 'Canali';

  @override
  String get koryTestPaymentNotice =>
      'Pagamento di prova: nessun addebito, effetto immediato.';

  @override
  String get koryXTransactionRefRequired =>
      'Riferimento della transazione (obbligatorio)';

  @override
  String koryXTransactionRefError(int min, int max) {
    return 'Inserisci il riferimento della transazione (da $min a $max caratteri): il collettore lo verifica prima di confermare.';
  }

  @override
  String koryWeroSendVia(String id) {
    return 'Invia la tua quota tramite Wero a $id';
  }

  @override
  String get koryWeroHint =>
      'Dall’app della tua banca. Kory non gestisce il denaro.';

  @override
  String get koryWeroCopy => 'Copia l’identificativo Wero';

  @override
  String get koryWeroSetupTitle => 'Ricevi anche tramite Wero';

  @override
  String get koryWeroSetupNone => 'Non indicato: solo mobile money';

  @override
  String get koryWeroIdLabel => 'Numero di cellulare o e-mail Wero';

  @override
  String get koryWeroIdHelp =>
      'Quello del tuo account Wero (+33… o e-mail). I partecipanti lo vedranno per inviarti la loro quota.';

  @override
  String get koryWeroRemove => 'Rimuovi';

  @override
  String get koryWeroSave => 'Salva';

  @override
  String get koryWeroSaved => 'Metodo di ricezione salvato';

  @override
  String get koryWeroInvalid =>
      'Identificativo Wero non valido: un numero (+33…) o un indirizzo e-mail.';

  @override
  String get paymentConfirmedOnReturn => 'Pagamento confermato.';

  @override
  String get assimeThreadsTitle => 'Messaggi Assimé';

  @override
  String get assimeThreadsEmpty =>
      'Ancora nessuna conversazione. Contatta un venditore da un annuncio: i vostri messaggi su quell’annuncio appariranno qui.';

  @override
  String get assimeThreadYouSell => 'Vendi';

  @override
  String get assimeThreadYouBuy => 'Compri';

  @override
  String get assimeThreadSoldBadge => 'Venduto';

  @override
  String get assimeThreadUnavailable => 'Annuncio rimosso';

  @override
  String get assimeThreadCodeUsed => 'Codice usato: la vendita è chiusa.';

  @override
  String get assimeThreadSaleClosed => 'Vendita chiusa';

  @override
  String assimeThreadSoldSeller(String buyer, String price) {
    return 'Vendita chiusa con $buyer per $price. $buyer è invitato a valutarti.';
  }

  @override
  String get assimeThreadSoldElsewhere => 'Questo annuncio è stato venduto.';

  @override
  String get assimeThreadPickListing => 'A proposito di quale annuncio?';

  @override
  String get assimeThreadNoListing =>
      'Questo venditore non ha annunci online per ora.';

  @override
  String get assimeThreadOpenFailed =>
      'Impossibile aprire la conversazione per ora.';

  @override
  String get attachEvent => 'Evento';

  @override
  String get mediaEvent => '📅 Evento';

  @override
  String get eventComposerTitle => 'Nuovo evento';

  @override
  String get eventTitleLabel => 'Titolo';

  @override
  String get eventTitleHint => 'Compleanno di Awa';

  @override
  String get eventTitleRequired => 'Dai un titolo all\'evento.';

  @override
  String get eventStartsLabel => 'Inizio';

  @override
  String get eventEndsLabel => 'Fine';

  @override
  String get eventAddEnd => 'Aggiungi un orario di fine';

  @override
  String get eventRemoveEnd => 'Rimuovi orario di fine';

  @override
  String get eventEndBeforeStart => 'La fine deve essere dopo l\'inizio.';

  @override
  String get eventOnline => 'Online';

  @override
  String get eventPlaceLabel => 'Luogo';

  @override
  String get eventPlaceHint => 'Le Baobab, Lomé';

  @override
  String get eventDescriptionLabel => 'Descrizione (facoltativa)';

  @override
  String get eventSend => 'Invia evento';

  @override
  String get eventRsvpYes => 'Ci sarò';

  @override
  String get eventRsvpMaybe => 'Forse';

  @override
  String get eventRsvpNo => 'No';

  @override
  String get eventRsvpFailed => 'Risposta non inviata. Riprova.';

  @override
  String get eventAddToCalendar => 'Aggiungi al calendario';

  @override
  String get eventRemindMe => 'Ricordamelo';

  @override
  String get eventReminderOn => 'Promemoria impostato';

  @override
  String get eventReminderSet => 'Promemoria un\'ora prima.';

  @override
  String get eventReminderCancelled => 'Promemoria annullato.';

  @override
  String get eventReminderFailed => 'Impossibile impostare il promemoria.';

  @override
  String get eventReminderChannel => 'Promemoria eventi';

  @override
  String eventReminderTitle(String title) {
    return 'A breve: $title';
  }

  @override
  String get eventPast => 'Evento passato';

  @override
  String get eventCalendarFailed => 'Impossibile aprire il calendario.';

  @override
  String get eventNeedsEncryption =>
      'Gli eventi partono solo cifrati: questo contatto deve aggiornare Pokou.';

  @override
  String get channelToolsMenu => 'Strumenti del canale';

  @override
  String get channelStatsTitle => 'Statistiche';

  @override
  String get channelStatsFollowers => 'Iscritti';

  @override
  String get channelStats7d => 'Ultimi 7 giorni';

  @override
  String get channelStats30d => 'Ultimi 30 giorni';

  @override
  String channelStatsChange(int gained, int lost) {
    return '+$gained arrivi · −$lost uscite';
  }

  @override
  String get channelStatsViews => 'Visualizzazioni';

  @override
  String get channelStatsAverageViews => 'Visualizzazioni per post';

  @override
  String get channelStatsReactions => 'Reazioni';

  @override
  String get channelStatsPosts => 'Post';

  @override
  String get channelStatsTopPosts => 'Post più visti';

  @override
  String get channelStatsRecentPosts => 'Visualizzazioni dei post recenti';

  @override
  String get channelStatsNoPosts => 'Ancora nessun post.';

  @override
  String get channelStatsAttachment => 'Allegato';

  @override
  String get channelStatsLoadFailed => 'Statistiche non disponibili.';

  @override
  String get channelFollowersTitle => 'Iscritti e admin';

  @override
  String get channelFollowersSearch => 'Cerca un iscritto';

  @override
  String get channelFollowersEmpty => 'Nessuno segue ancora il canale.';

  @override
  String get channelRoleAdmin => 'Admin';

  @override
  String get channelMakeAdmin => 'Nomina admin';

  @override
  String get channelRemoveAdmin => 'Rimuovi da admin';

  @override
  String get channelInviteAdmin => 'Invita un contatto come admin';

  @override
  String get channelInviteAdminSent => 'Invito inviato.';

  @override
  String get channelActionFailed => 'Non è andata a buon fine. Riprova.';

  @override
  String get channelTransfer => 'Cedi il canale';

  @override
  String get channelTransferHint =>
      'Scegli un admin. Per cederlo a qualcun altro, nominalo prima admin.';

  @override
  String get channelTransferNoAdmin =>
      'Ancora nessun admin: nomina prima un iscritto.';

  @override
  String channelTransferTitle(String name) {
    return 'Cedere il canale a $name?';
  }

  @override
  String channelTransferBody(String name) {
    return '$name diventerà il creatore. Resterai admin, ma non potrai più gestire gli admin né cedere il canale.';
  }

  @override
  String get channelTransferConfirm => 'Cedi';

  @override
  String get channelTransferDone => 'Il canale è stato ceduto.';

  @override
  String get channelAdminInvitationsTitle => 'Inviti ad amministrare';

  @override
  String channelAdminInvitationBody(String channel) {
    return 'Sei invitato ad amministrare «$channel».';
  }

  @override
  String get channelAdminAccept => 'Accetta';

  @override
  String get channelAdminDecline => 'Rifiuta';

  @override
  String get channelTranslate => 'Traduci';

  @override
  String get channelShowOriginal => 'Mostra originale';

  @override
  String get channelTranslateFailed => 'Traduzione non disponibile al momento.';

  @override
  String get comFilter => 'Comunità';

  @override
  String get comNewCommunityHint =>
      'Riunisci più gruppi attorno a uno stesso tema';

  @override
  String get comAnnouncements => 'Annunci';

  @override
  String comMembersAndGroups(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members membri',
      one: '1 membro',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups gruppi',
      one: '1 gruppo',
      zero: 'nessun gruppo',
    );
    return '$_temp0 · Annunci e $_temp1';
  }

  @override
  String comSeeAllGroups(int count) {
    return 'Vedi i $count gruppi';
  }

  @override
  String get comNoMessageYet => 'Ancora nessun messaggio';

  @override
  String get comYesterday => 'Ieri';

  @override
  String get comEmptyTitle => 'Ancora nessuna comunità';

  @override
  String get comEmptyBody =>
      'Una comunità riunisce più gruppi attorno a uno stesso tema: la tua scuola, il tuo quartiere, la tua associazione.';

  @override
  String get comCreateCta => 'Crea una comunità';

  @override
  String get comEmptyLinkHint =>
      'Hai ricevuto un link? Aprilo nella chat in cui ti è stato inviato.';

  @override
  String get comIntroTitle => 'Riunisci i tuoi gruppi in una comunità';

  @override
  String get comIntroBody =>
      'Per una scuola, un quartiere, un’associazione: un solo posto per tutti e gruppi per argomento.';

  @override
  String get comIntroAnnounceTitle => 'Un annuncio per tutti';

  @override
  String get comIntroAnnounceBody =>
      'Il gruppo Annunci invia i tuoi messaggi a tutti i membri in una volta.';

  @override
  String get comIntroGroupsTitle => 'Gruppi per argomento';

  @override
  String get comIntroGroupsBody =>
      'Classi, uscite, car pooling: ognuno entra in quelli che lo riguardano.';

  @override
  String get comIntroNumbersTitle => 'Numeri protetti';

  @override
  String get comIntroNumbersBody =>
      'Un membro vede i numeri solo nei propri gruppi. Altrove vede il nome del profilo.';

  @override
  String get comIntroControlTitle => 'Hai tu il controllo';

  @override
  String get comIntroControlBody =>
      'Gli amministratori approvano i nuovi membri e i gruppi proposti.';

  @override
  String get comStart => 'Inizia';

  @override
  String get comStepName => 'Nome';

  @override
  String get comStepGroups => 'Gruppi';

  @override
  String get comStepCheck => 'Verifica';

  @override
  String get comStepSubtitleName => 'nome e descrizione';

  @override
  String get comStepSubtitleGroups => 'gruppi';

  @override
  String get comStepSubtitleCheck => 'verifica';

  @override
  String comStepOf(int step, int total, String label) {
    return 'Passo $step di $total · $label';
  }

  @override
  String get comContinue => 'Continua';

  @override
  String comContinueWithGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gruppi',
      one: '1 gruppo',
    );
    return 'Continua con $_temp0';
  }

  @override
  String get comCreateCommunity => 'Crea la comunità';

  @override
  String get comPhotoTitle => 'Foto della comunità';

  @override
  String get comPhotoHint =>
      'Facoltativa. Appare quadrata, per distinguerla da un gruppo.';

  @override
  String comNameCounter(int count, int max) {
    return '$count di $max caratteri';
  }

  @override
  String get comDescriptionLabel => 'Descrizione';

  @override
  String get comPublicInfoNote =>
      'Nome, foto e descrizione sono visibili a chiunque riceva il link di invito.';

  @override
  String get comNewGroupHint => 'Nasce direttamente nella comunità';

  @override
  String get comYourGroups => 'I tuoi gruppi';

  @override
  String get comYourGroupsShort => 'I tuoi gruppi';

  @override
  String get comOnlyAdminGroups =>
      'Possono essere aggiunti solo i gruppi che amministri.';

  @override
  String comMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return '$_temp0';
  }

  @override
  String get comAnnouncementsCreatedNote =>
      'Il gruppo Annunci viene creato automaticamente: tutti i membri dei gruppi aggiunti lo ricevono.';

  @override
  String get comCreatedByYou => 'Comunità · creata da te';

  @override
  String get comCheckGroups => 'Gruppi';

  @override
  String get comCheckMembers => 'Membri';

  @override
  String get comCheckAdmin => 'Amministrazione';

  @override
  String get comCheckWhoAddsGroups => 'Chi aggiunge gruppi';

  @override
  String get comCheckNewMembers => 'Nuovi membri';

  @override
  String comAnnouncementsPlus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gruppi',
      one: '1 gruppo',
      zero: 'nessun gruppo',
    );
    return 'Annunci + $_temp0';
  }

  @override
  String comAnnouncementsPlusShort(int count) {
    return 'Annunci + $count';
  }

  @override
  String comPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String get comYou => 'Tu';

  @override
  String get comTheAdmins => 'Gli amministratori';

  @override
  String get comAdminsShort => 'Admin';

  @override
  String get comValidatedByAdmin => 'Approvati da un admin';

  @override
  String comMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count membri vengono avvisati',
      one: 'Il membro viene avvisato',
    );
    return '$_temp0 nel loro gruppo. Da ora ricevono gli annunci e possono lasciare la comunità in qualsiasi momento.';
  }

  @override
  String get comReadyTitle => 'La tua comunità è pronta';

  @override
  String comReadyBody(String name, int groups, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups gruppi',
      one: '1 gruppo',
      zero: 'nessun gruppo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: 'I $members membri sono stati avvisati',
      one: '1 membro',
    );
    return '$name: Annunci e $_temp0. $_temp1.';
  }

  @override
  String get comInviteOthers => 'Invita altre persone';

  @override
  String get comInviteOthersBody =>
      'Condividi il link: ogni persona vede un’anteprima, poi un amministratore approva il suo ingresso.';

  @override
  String get comCopy => 'Copia';

  @override
  String get comShare => 'Condividi';

  @override
  String get comSave => 'Salva';

  @override
  String get comQrCode => 'Codice QR';

  @override
  String get comLinkCopied => 'Link copiato';

  @override
  String get comOpenCommunity => 'Apri la comunità';

  @override
  String get comWriteFirstAnnouncement => 'Scrivi il primo annuncio';

  @override
  String get comQrSaved => 'Codice QR salvato nelle tue foto';

  @override
  String get comResetLink => 'Reimposta il link';

  @override
  String get comResetLinkHint =>
      'Il vecchio link e il vecchio codice non funzionano più';

  @override
  String get comResetLinkConfirm => 'Reimposta';

  @override
  String get comInviteLinkTitle => 'Link di invito';

  @override
  String get comNoLink => 'Nessun link attivo al momento.';

  @override
  String get comApproveMembers => 'Approva i nuovi membri';

  @override
  String get comApproveMembersHint => 'Un amministratore approva ogni ingresso';

  @override
  String get comApproveMembersLinkHint =>
      'Consigliato per una scuola o un’associazione';

  @override
  String get comLinkOutsideNote =>
      'Fuori da Pokou, il link apre una pagina di anteprima che invita a installare l’app.';

  @override
  String get comNoLongerMember => 'Non fai più parte di questa comunità.';

  @override
  String comHeaderSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return 'Comunità · $_temp0';
  }

  @override
  String get comManageTitle => 'Gestisci la comunità';

  @override
  String get comInfoTitle => 'Info della comunità';

  @override
  String get comDeactivatedNote =>
      'Questa comunità è stata disattivata. I suoi gruppi continuano senza di lei; Annunci resta leggibile, in sola lettura.';

  @override
  String get comWelcomeMember =>
      'Benvenuto! Ricevi gli annunci della comunità. Entra nei gruppi che ti interessano.';

  @override
  String get comOtherGroups => 'Altri gruppi';

  @override
  String get comGroupsToJoin => 'Gruppi in cui puoi entrare';

  @override
  String comMembersOnRequest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return '$_temp0 · su richiesta';
  }

  @override
  String get comRequested => 'Richiesto';

  @override
  String get comAsk => 'Chiedi';

  @override
  String get comJoin => 'Entra';

  @override
  String get comOnRequestNote =>
      'I gruppi «su richiesta» si aprono dopo l’approvazione di un amministratore del gruppo.';

  @override
  String get comInvite => 'Invita';

  @override
  String get comGroup => 'Gruppo';

  @override
  String get comMembers => 'Membri';

  @override
  String get comRequests => 'Richieste';

  @override
  String get comGroupRequestSent =>
      'Richiesta inviata agli amministratori del gruppo.';

  @override
  String get comCommunityGroup => 'Gruppo della comunità';

  @override
  String comMembersCreatedBy(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return '$_temp0 · creato da $name';
  }

  @override
  String comContactsInGroup(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'altri $count tuoi contatti',
      one: '1 altro tuo contatto',
    );
    return '$names e $_temp0';
  }

  @override
  String comGroupVisibilityNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return 'In questo gruppo, il tuo nome e il tuo numero saranno visibili ai suoi $_temp0.';
  }

  @override
  String get comAskToJoin => 'Chiedi di entrare';

  @override
  String get comJoinGroup => 'Entra nel gruppo';

  @override
  String get comNotNow => 'Non ora';

  @override
  String get comPermissions => 'Autorizzazioni';

  @override
  String get comWhoAddsGroups => 'Chi aggiunge gruppi';

  @override
  String get comEveryone => 'Tutti';

  @override
  String get comEveryoneShort => 'tutti';

  @override
  String get comMembersProposeHint => 'I membri propongono, un admin approva';

  @override
  String get comOnlyAdminsAddGroups =>
      'Solo gli amministratori aggiungono gruppi';

  @override
  String get comPrivateReplies => 'Risposte private agli annunci';

  @override
  String get comPrivateRepliesHint => 'I membri rispondono solo all’autore';

  @override
  String get comNamePhotoDescription => 'Nome, foto e descrizione';

  @override
  String get comAdminsOnly => 'Solo amministratori';

  @override
  String get comGroupsTitle => 'Gruppi';

  @override
  String get comMembersAndAdmins => 'Membri e amministratori';

  @override
  String get comPendingRequests => 'Richieste in attesa';

  @override
  String get comLinkActive => 'Attivo';

  @override
  String get comLinkInactive => 'Inattivo';

  @override
  String get comDeactivate => 'Disattiva la comunità';

  @override
  String get comGroupsKeepSettings =>
      'Ogni gruppo mantiene i propri amministratori e impostazioni, modalità prova inclusa.';

  @override
  String comNameAndMembers(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return '$name · $_temp0';
  }

  @override
  String get comAddOneOfYourGroups => 'Aggiungi uno dei tuoi gruppi';

  @override
  String comInCommunity(String groups) {
    return 'Nella comunità · $groups';
  }

  @override
  String get comFixed => 'Fisso';

  @override
  String get comRemove => 'Rimuovi';

  @override
  String get comRemoveGroupNote =>
      'Rimuovere un gruppo non lo elimina: torna a essere un gruppo indipendente.';

  @override
  String comAddGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gruppi',
      one: '1 gruppo',
    );
    return 'Aggiungi $_temp0';
  }

  @override
  String comAgoMinutes(int count) {
    return '$count min fa';
  }

  @override
  String comAgoHours(int count) {
    return '$count h fa';
  }

  @override
  String comAgoDays(int count) {
    return '$count g fa';
  }

  @override
  String comProposedBy(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return 'Proposto da $name · $_temp0';
  }

  @override
  String comByCommunityLink(String ago) {
    return 'Tramite il link della comunità · $ago';
  }

  @override
  String get comRefuse => 'Rifiuta';

  @override
  String get comAccept => 'Accetta';

  @override
  String get comNoRequests => 'Nessuna richiesta in attesa.';

  @override
  String get comNewMembers => 'Nuovi membri';

  @override
  String get comProposedGroups => 'Gruppi proposti';

  @override
  String get comRefusedNote =>
      'Chi viene rifiutato non riceve dettagli: vede «Richiesta non accettata».';

  @override
  String get comRequestNotAccepted => 'Richiesta non accettata';

  @override
  String comMemberSince(String date) {
    return 'Membro dal $date';
  }

  @override
  String comWriteTo(String name) {
    return 'Scrivi a $name';
  }

  @override
  String get comSeeProfile => 'Vedi il profilo';

  @override
  String get comMakeAdmin => 'Nomina amministratore della comunità';

  @override
  String get comMakeAdminHint => 'Potrà gestire gruppi, membri e annunci';

  @override
  String get comDismissAdmin => 'Rimuovi il ruolo di amministratore';

  @override
  String get comRemoveFromCommunity => 'Rimuovi dalla comunità';

  @override
  String comRemoveFromCommunityHint(String name) {
    return '$name lascia anche i suoi gruppi della comunità';
  }

  @override
  String get comMemberMenuNote =>
      'Solo gli amministratori vedono questo menu. La persona rimossa vede «Non fai più parte di questa comunità».';

  @override
  String get comCreator => 'Creatore';

  @override
  String get comAdmin => 'Admin';

  @override
  String get comAdmins => 'Amministratori';

  @override
  String get comSearchMember => 'Cerca un membro';

  @override
  String get comNumbersVisibleNote =>
      'Vedi i numeri perché sei amministratore. Un membro li vede solo nei propri gruppi.';

  @override
  String get comDeactivated => 'Comunità disattivata.';

  @override
  String comDeactivateTitle(String name) {
    return 'Disattivare $name?';
  }

  @override
  String get comDeactivateBody =>
      'I gruppi non scompaiono: si ferma solo la comunità che li collega.';

  @override
  String get comWhatChanges => 'Cosa cambia';

  @override
  String comDeactivateGroupsStay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count gruppi restano',
      one: 'Il gruppo resta',
      zero: 'I gruppi restano',
    );
    return '$_temp0, con i loro membri e messaggi: tornano gruppi indipendenti.';
  }

  @override
  String get comDeactivateReadOnly =>
      'Annunci passa in sola lettura: ognuno conserva la cronologia.';

  @override
  String get comDeactivateLinkStops =>
      'Il link di invito e il codice QR non funzionano più.';

  @override
  String comDeactivateMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count membri vengono avvisati.',
      one: 'Il membro viene avvisato.',
    );
    return '$_temp0';
  }

  @override
  String get comDefinitive => 'Capisco che è definitivo.';

  @override
  String comCreatedByOn(String name, String date) {
    return 'creata da $name il $date';
  }

  @override
  String comCreatedBy(String name) {
    return 'creata da $name';
  }

  @override
  String get comAnnouncementNotifications => 'Notifiche degli annunci';

  @override
  String get comNumberPrivacy =>
      'Il tuo numero è visibile agli amministratori e ai membri dei tuoi gruppi. Altrove nella comunità si vede il tuo nome del profilo.';

  @override
  String comLeaveBody(String name, String groups) {
    return 'Lasci $name e i gruppi in cui sei: $groups.';
  }

  @override
  String get comLeaveNote =>
      'Vengono avvisati solo gli amministratori. Conservi la cronologia delle chat.';

  @override
  String get comStay => 'Resta';

  @override
  String get comReport => 'Segnala la comunità';

  @override
  String get comReportBody =>
      'Il team Pokou esaminerà questa comunità. Gli amministratori non sapranno chi l’ha segnalata.';

  @override
  String get comReportConfirm => 'Segnala';

  @override
  String get comReported => 'Grazie, la comunità è stata segnalata.';

  @override
  String get comJoinCommunity => 'Entra nella comunità';

  @override
  String get comJoinRequestSent =>
      'Richiesta inviata: un amministratore deve approvare il tuo ingresso.';

  @override
  String get comOnRequest => 'su richiesta';

  @override
  String get comInviteNumberNote =>
      'Il tuo numero è mostrato solo agli amministratori e ai membri dei gruppi in cui entrerai.';

  @override
  String get comAnnouncementsAdminsOnly =>
      'Solo gli amministratori inviano annunci.';

  @override
  String get comAnnouncementsLongPress =>
      'Tieni premuto un annuncio per reagire o rispondere in privato all’autore.';

  @override
  String get forwardContactNotToGroup =>
      'Una scheda contatto non si inoltra in un gruppo: tutti i membri vedrebbero il numero.';

  @override
  String proofLowerTierTitle(String name) {
    return '$name ha il controllo';
  }

  @override
  String proofLowerTierBody(String name) {
    return '$name ha un\'offerta Pokou certificato superiore alla tua: nella vostra chat è quell\'offerta a decidere la modalità prova. Passa alla stessa offerta per avere il controllo.';
  }

  @override
  String proofUpgradeDifference(String plan, String amount) {
    return '$plan: solo la differenza, $amount IVA incl.';
  }

  @override
  String get proofUpgradeAction => 'Passa all\'offerta superiore';

  @override
  String get proofUpgradeDecline => 'Lascia il controllo';

  @override
  String proofLeaveHand(String name) {
    return 'D\'accordo: $name mantiene il controllo della modalità prova.';
  }

  @override
  String get proofProForcedTitle => 'Modalità prova automatica';

  @override
  String get proofProForcedBody =>
      'Chat con un Pokou certificato Pro: la modalità prova è attiva d\'ufficio e non può essere disattivata finché uno di voi è Pro.';

  @override
  String get proofProForcedNotice =>
      'Modalità prova attivata automaticamente: chat con un Pokou certificato Pro';

  @override
  String get dmDisappearingTitle => 'Messaggi effimeri';

  @override
  String get dmDisappearingHint =>
      'I tuoi nuovi messaggi in questa chat scompariranno dopo la durata scelta.';

  @override
  String dmDisappearingCertifiedWarning(String name) {
    return '$name è Pokou certificato: $name continuerà a vedere questi messaggi dopo che saranno scomparsi per te.';
  }

  @override
  String get dmDisappearingFailed =>
      'Impossibile modificare i messaggi effimeri.';

  @override
  String get presenceOnlineNow => 'online';

  @override
  String presenceLastSeenToday(String time) {
    return 'ultimo accesso oggi alle $time';
  }

  @override
  String presenceLastSeenOn(String date) {
    return 'ultimo accesso il $date';
  }

  @override
  String get groupReceiptsReadBy => 'Letto da';

  @override
  String get groupReceiptsDeliveredTo => 'Consegnato a';

  @override
  String get groupReceiptsRemaining => 'Non ancora consegnato';

  @override
  String get groupReceiptsLoadFailed =>
      'Impossibile caricare le info del messaggio.';

  @override
  String get storageSaveToGallery => 'Salva nella galleria';

  @override
  String get storageSaveToGallerySub => 'Foto ricevute, automaticamente';

  @override
  String get privacyScreenshots => 'Schermate';

  @override
  String get privacyScreenshotsSub =>
      'Bloccate sulla tua foto del profilo e sui tuoi stati';

  @override
  String get aboutCopyright =>
      '© 2026 P & ASSOCIÉS. Tutti i diritti riservati.';

  @override
  String get babaConsentTitle => 'Parla con Baba';

  @override
  String get babaConsentBody =>
      'Baba è un\'intelligenza artificiale. I messaggi che le scrivi vengono inviati al suo servizio di IA per risponderti. Non legge le tue altre chat. Sei d\'accordo?';

  @override
  String get babaConsentAccept => 'Accetto';

  @override
  String get babaConsentDecline => 'Non ora';

  @override
  String get notifLockedPhone => 'Telefono bloccato';

  @override
  String get notifLockedPhoneSub =>
      'Squilla e vibra finché non rispondi o rifiuti';

  @override
  String get dossierCardCourier => 'La tua candidatura a Win Pokou';

  @override
  String dossierCardPharmacy(String name) {
    return '$name su Honam';
  }

  @override
  String dossierCardPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punti',
      one: '1 punto',
    );
    return 'Pratica da riprendere · $_temp0';
  }

  @override
  String get dossierTitleCourier => 'La tua pratica da riprendere';

  @override
  String get dossierTitlePharmacy => 'La Sua pratica da riprendere';

  @override
  String get dossierSubCourier => 'Candidatura a Win Pokou';

  @override
  String dossierSubPharmacy(String name) {
    return 'Inserimento di $name';
  }

  @override
  String dossierIntroCourier(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'questi $count punti',
      one: 'questo punto',
    );
    return 'Il supporto ha verificato la tua candidatura il $reviewed. Riprendi $_temp0 entro il $due per attivare la modalità corriere.';
  }

  @override
  String dossierIntroPharmacy(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'questi $count punti',
      one: 'questo punto',
    );
    return 'Il supporto ha verificato la Sua pratica il $reviewed. Riprenda $_temp0 entro il $due per aprire la Sua farmacia su Honam.';
  }

  @override
  String get dossierPieceId => 'Documento d’identità';

  @override
  String get dossierPieceSelfie => 'Selfie';

  @override
  String get dossierPieceLicense => 'Patente di guida';

  @override
  String get dossierPieceAuthorization => 'Autorizzazione all’apertura';

  @override
  String get dossierPieceOrder => 'Iscrizione all’Ordine';

  @override
  String get dossierRefusedF => 'Rifiutata';

  @override
  String get dossierRefusedM => 'Rifiutato';

  @override
  String get dossierRequested => 'Richiesto';

  @override
  String get dossierReplace => 'Sostituisci';

  @override
  String get dossierAdd => 'Aggiungi';

  @override
  String dossierSupportFrom(String date) {
    return 'Supporto Honam · $date';
  }

  @override
  String get dossierAlreadyValidated => 'Già convalidato';

  @override
  String get dossierStart => 'Inizia';

  @override
  String dossierOkNameAddress(String name, String address) {
    return '$name · $address';
  }

  @override
  String get dossierOkLicense => 'N. di autorizzazione all’esercizio';

  @override
  String dossierOkWallet(String wallet) {
    return 'Conto Mobile Money $wallet';
  }

  @override
  String dossierOkPlan(String plan) {
    return 'Formula $plan';
  }

  @override
  String dossierStepOf(int index, int total) {
    return 'Pratica da riprendere · $index di $total';
  }

  @override
  String get dossierReplaceTitleCourier => 'Sostituisci il tuo documento';

  @override
  String get dossierSelfieTitle => 'Rifai il selfie';

  @override
  String get dossierLicenseTitle => 'La tua patente di guida';

  @override
  String dossierBannerRefusedF(String reason) {
    return 'Documento rifiutato: $reason';
  }

  @override
  String dossierBannerRefusedM(String reason) {
    return 'Documento rifiutato: $reason';
  }

  @override
  String get dossierReasonIllegible => 'illeggibile';

  @override
  String get dossierReasonExpiredF => 'scaduta';

  @override
  String get dossierReasonExpiredM => 'scaduto';

  @override
  String get dossierReasonNameMismatch =>
      'nome diverso dal titolare del conto Mobile Money';

  @override
  String get dossierReasonIncompleteF => 'incompleta';

  @override
  String get dossierReasonIncompleteM => 'incompleto';

  @override
  String get dossierReasonOther => 'altro motivo';

  @override
  String get dossierSentenceCourierIllegible =>
      'Il tuo documento è illeggibile. Invia una foto nitida.';

  @override
  String get dossierSentenceCourierExpired =>
      'Il tuo documento è scaduto. Invia un documento in corso di validità.';

  @override
  String get dossierSentenceCourierNameMismatch =>
      'Il nome non corrisponde al titolare del tuo conto Mobile Money.';

  @override
  String get dossierSentenceCourierIncomplete =>
      'Il documento è incompleto: i quattro angoli devono essere visibili.';

  @override
  String get dossierSentenceCourierOther =>
      'Il supporto ti spiega il motivo qui sotto.';

  @override
  String get dossierSentencePharmacyIllegible =>
      'Documento illeggibile: invii una foto nitida o il PDF.';

  @override
  String get dossierSentencePharmacyExpired =>
      'Documento scaduto: invii un documento in corso di validità.';

  @override
  String get dossierSentencePharmacyNameMismatch =>
      'Il nome non corrisponde al titolare del conto Mobile Money della farmacia.';

  @override
  String get dossierSentencePharmacyIncomplete =>
      'Documento incompleto: deve essere visibile il documento intero, con timbro e firma.';

  @override
  String get dossierSentencePharmacyOther =>
      'Il supporto Le spiega il motivo qui sotto.';

  @override
  String get dossierIdTip1 => 'Documento in corso di validità';

  @override
  String get dossierIdTip2 => 'I quattro angoli visibili, senza riflessi';

  @override
  String get dossierIdTip3 =>
      'Lo stesso nome del titolare del tuo conto Mobile Money';

  @override
  String get dossierCourierDeleteNote =>
      'Il documento rifiutato viene eliminato. Il nuovo è cifrato ed eliminato 30 giorni dopo la decisione.';

  @override
  String get dossierTakePhoto => 'Scatta una foto';

  @override
  String get dossierReadable => 'Leggibile';

  @override
  String dossierCapturedReadable(String piece) {
    return '$piece · leggibile';
  }

  @override
  String get dossierSelfieTip1 => 'Il tuo viso intero, di fronte';

  @override
  String get dossierSelfieTip2 => 'Buona luce, senza occhiali né casco';

  @override
  String get dossierWhyTitle => 'Perché questo documento?';

  @override
  String get dossierPhotoFront => 'Fotografa il fronte';

  @override
  String get dossierPhotoBack => 'Fotografa il retro';

  @override
  String get dossierFrontReadable => 'Fronte · leggibile';

  @override
  String get dossierBackReadable => 'Retro · leggibile';

  @override
  String get dossierValidUntil => 'Valida fino al';

  @override
  String get dossierValidUntilHint => 'La data riportata sulla tua patente';

  @override
  String get dossierLicenseTip1 => 'Patente a tuo nome e in corso di validità';

  @override
  String get dossierLicenseTip2 => 'Categoria A visibile';

  @override
  String get dossierNoLicense => 'Niente patente? Consegna in bici o a piedi';

  @override
  String get dossierTransportTitle => 'Consegnare in bici o a piedi?';

  @override
  String get dossierTransportBody =>
      'Scegli il tuo mezzo. La richiesta della patente viene ritirata e le corse proposte si adattano.';

  @override
  String get dossierPhotograph => 'Fotografa';

  @override
  String get dossierChoosePdf => 'Scegli un PDF';

  @override
  String dossierFileAdded(String name) {
    return '$name · aggiunto oggi';
  }

  @override
  String get dossierAuthTip1 =>
      'Il documento intero, con timbro e firma visibili';

  @override
  String get dossierAuthTip2 =>
      'Il numero del decreto identico a quello della Sua pratica';

  @override
  String get dossierAuthTip3 =>
      'Una foto in piano, senza riflessi, o il PDF ricevuto dal ministero';

  @override
  String get dossierPharmacyDeleteNote =>
      'Il documento rifiutato viene eliminato. Il nuovo serve solo alla verifica della Sua farmacia.';

  @override
  String get dossierHolder => 'Farmacista titolare';

  @override
  String get dossierHolderHint => 'Come figura sull’attestato';

  @override
  String get dossierOrderAccepted =>
      'Documento accettato: l’attestato di iscrizione all’albo dell’Ordine dell’anno in corso, o la tessera professionale.';

  @override
  String get dossierReviewTitle => 'Verifica e reinvia';

  @override
  String get dossierReviewIntroCourier =>
      'Controlla le modifiche prima di rinviare la pratica al supporto.';

  @override
  String get dossierReviewIntroPharmacy =>
      'Controlli le modifiche prima di rinviare la pratica al supporto.';

  @override
  String dossierToReverify(int count) {
    return 'Da riverificare · $count';
  }

  @override
  String get dossierNew => 'Nuovo';

  @override
  String get dossierToProvide => 'Da fornire';

  @override
  String get dossierModify => 'Modifica';

  @override
  String get dossierValidatedUnchanged => 'Già convalidato, invariato';

  @override
  String get dossierCertifyCourier =>
      'Certifico che questi documenti sono miei e in corso di validità';

  @override
  String get dossierCertifyPharmacy =>
      'Certifico che questi documenti sono autentici e aggiornati';

  @override
  String get dossierResendCourier => 'Rinvia la mia pratica';

  @override
  String get dossierResendPharmacy => 'Rinvia la pratica';

  @override
  String dossierLineLicense(String year) {
    return 'Categoria A · valida fino al $year';
  }

  @override
  String get dossierSentTitle => 'Pratica rinviata';

  @override
  String dossierSentIntroCourier(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Il supporto ricontrolla solo i $count documenti che hai cambiato, entro $hours h.',
      one:
          'Il supporto ricontrolla solo il documento che hai cambiato, entro $hours h.',
    );
    return '$_temp0';
  }

  @override
  String dossierSentIntroPharmacy(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Il supporto ricontrolla solo i $count documenti che ha cambiato, entro $hours h.',
      one:
          'Il supporto ricontrolla solo il documento che ha cambiato, entro $hours h.',
    );
    return '$_temp0';
  }

  @override
  String get dossierTlSentCourier => 'Candidatura inviata';

  @override
  String get dossierTlSentPharmacy => 'Pratica inviata';

  @override
  String get dossierTlResume => 'Pratica da riprendere';

  @override
  String dossierTlResumeSub(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punti',
      one: '1 punto',
    );
    return '$date · $_temp0';
  }

  @override
  String dossierTodayAt(String time) {
    return 'Oggi, $time';
  }

  @override
  String get dossierTlRecheck => 'Nuova verifica';

  @override
  String dossierTlRecheckSub(String date) {
    return 'Entro il $date al più tardi';
  }

  @override
  String get dossierTlCourierEnd => 'Modalità corriere attivata';

  @override
  String get dossierTlCourierEndSub => 'Passi a «Disponibile» quando vuoi';

  @override
  String get dossierTlPharmacyEnd => 'Fattura della formula, poi apertura';

  @override
  String get dossierTlPharmacyEndSub =>
      'Inviata dal Suo commerciale, dopo la convalida';

  @override
  String get dossierSentNoteCourier =>
      'Ricevi una notifica alla decisione. Se un documento viene rifiutato di nuovo, lo vedrai qui, con il motivo.';

  @override
  String get dossierSentNotePharmacy =>
      'Riceve una notifica alla decisione. Se un documento viene rifiutato di nuovo, lo vedrà qui, con il motivo.';

  @override
  String koryXLinkReceivedFrom(String name) {
    return 'Link ricevuto da $name';
  }

  @override
  String koryXJoinChatNote(String group) {
    return 'Unendoti, entri anche nella conversazione «$group».';
  }

  @override
  String koryFinishJournalNoteGroup(String group) {
    return 'I partecipanti sono avvisati nella conversazione $group. Il registro conserva la data e la tua scelta.';
  }

  @override
  String koryTActExtended(String title, String date) {
    return '«$title» è prorogata al $date';
  }

  @override
  String get koryXNoChatMembersNote =>
      'Senza conversazione collegata, aggiungi tu ogni membro, dai contatti o dal numero. Chi non è su Pokou riceve un SMS d’invito.';

  @override
  String get koryXPickContactsTitle => 'Scegli dai miei contatti';

  @override
  String get koryXPickContactsSub =>
      'Seleziona le persone del tuo telefono. Quelle su Pokou sono segnalate.';

  @override
  String get koryXNotInContacts =>
      'Non è nei tuoi contatti? Inserisci il numero';

  @override
  String get koryXPlusActivatedBy => 'Kory Plus, attivato da ogni membro';

  @override
  String get koryXPlusOnceOpen => 'Una sola volta, per aprire la tontina.';

  @override
  String get koryXPlusToActivate => 'Da attivare per partecipare';

  @override
  String get koryXPlusOncePerMember => 'una sola volta, da ogni membro';

  @override
  String koryXPlusActivatedOf(String count, String total) {
    return '$count membri su $total l’hanno attivato';
  }

  @override
  String get koryXPlusActivateTest => 'Attiva Kory Plus (prova)';

  @override
  String get koryXPlusActive => 'Attivato';

  @override
  String koryXPlusStartsWhenAll(String total) {
    return 'La tontina parte quando tutti e $total hanno attivato Kory Plus. Altrimenti l’attivazione resta valida per un’altra tontina.';
  }

  @override
  String koryXPlusRemindMembers(String count) {
    return 'Sollecita i $count membri';
  }

  @override
  String koryCurYourCurrency(String prefix) {
    return 'La tua valuta · dal tuo numero $prefix';
  }

  @override
  String get koryCurChange => 'Cambia';

  @override
  String get koryCurTitle => 'La tua valuta';

  @override
  String get koryCurIntro =>
      'Pokou ti propone la valuta del tuo numero. Cambiala se paghi da un altro paese: i metodi di pagamento si adattano.';

  @override
  String koryCurFromNumber(String prefix) {
    return 'Dal tuo numero $prefix';
  }

  @override
  String get koryCurOthers => 'Altre valute';

  @override
  String get koryCurEur => 'Euro';

  @override
  String get koryCurEurSub =>
      'Carta, Wero o bonifico · intermediario in Europa';

  @override
  String get koryCurXof => 'Franco CFA (XOF)';

  @override
  String get koryCurXofSub => 'Togo, Costa d’Avorio, Benin… · Mobile Money';

  @override
  String get koryCurXaf => 'Franco CFA (XAF)';

  @override
  String get koryCurXafSub => 'Camerun, Gabon, Congo… · Mobile Money';

  @override
  String get koryCurUsd => 'Dollaro statunitense';

  @override
  String get koryCurGbp => 'Sterlina';

  @override
  String get koryCurCardOrTransfer => 'Carta o servizio di trasferimento';

  @override
  String get koryCurNote =>
      'La raccolta conta in franchi CFA. Tra euro e franco CFA il tasso è fisso; per le altre valute l’equivalente è indicativo.';

  @override
  String get koryCurValidate => 'Conferma';

  @override
  String koryCurAmountToReceive(String name) {
    return 'Importo che riceve $name';
  }

  @override
  String koryCurEquivalent(String amount) {
    return '≈ $amount · tasso fisso: 1 € = 655,957 FCFA · escluse le commissioni';
  }

  @override
  String get koryCurEquivalentOther =>
      'L’equivalente nella tua valuta è indicativo: dipende dal tuo servizio di trasferimento o dalla tua banca.';

  @override
  String get koryAccSimplest => 'Il più semplice: versa all’intermediario';

  @override
  String get koryAccOneTransfer => 'un solo trasferimento';

  @override
  String koryAccRelayEurope(String details) {
    return 'Intermediario in Europa · $details';
  }

  @override
  String koryAccOrIban(String iban) {
    return 'o bonifico al suo IBAN · $iban';
  }

  @override
  String koryAccRelayExplain(String relay, String collector) {
    return '$relay raccoglie i versamenti dall’Europa e invia un solo trasferimento a $collector: le commissioni si pagano una volta sola.';
  }

  @override
  String koryAccDirectlyTo(String name) {
    return 'Oppure direttamente a $name';
  }

  @override
  String koryAccDirectOnlyTo(String name) {
    return 'Direttamente a $name';
  }

  @override
  String koryAccDirectIntl(String operator, String amount) {
    return 'Con un servizio di trasferimento internazionale che consegna su $operator. Indica $amount da ricevere e il riferimento.';
  }

  @override
  String get koryAccAcceptsAllZone =>
      'Accetta tutti gli operatori della zona UEMOA';

  @override
  String koryAccNoticeIntl(String name) {
    return 'Pokou non trasferisce denaro. Conta solo l’importo ricevuto, in FCFA: $name conferma alla ricezione. Le commissioni del tuo servizio o della tua banca sono a tuo carico.';
  }

  @override
  String get koryAccTitle => 'Conti di ricezione';

  @override
  String get koryAccOnePerZone => 'uno per zona';

  @override
  String get koryAccWestAfrica => 'Africa Occidentale · Mobile Money';

  @override
  String get koryAccRelayOptional => 'Intermediario in Europa · facoltativo';

  @override
  String get koryAccEuropeDirect => 'Europa · conto del collettore';

  @override
  String get koryAccVerified => 'verificato';

  @override
  String get koryAccAccepted => 'ha accettato';

  @override
  String get koryAccPending => 'in attesa';

  @override
  String get koryAccAdd => 'Aggiungi un conto o un intermediario';

  @override
  String get koryAccSingleTransfer =>
      'Un solo trasferimento cumulativo verso di te';

  @override
  String get koryAccAddTitle => 'Conto di ricezione in Europa';

  @override
  String get koryAccMethod => 'Metodo';

  @override
  String get koryAccIdWero => 'Numero o e-mail Wero';

  @override
  String get koryAccIdIban => 'IBAN';

  @override
  String get koryAccViaRelay => 'Tramite un intermediario';

  @override
  String get koryAccRelayHint =>
      'Un intermediario raccoglie i versamenti dall’Europa e ti invia un solo trasferimento. Deve accettare.';

  @override
  String get koryAccChooseRelay => 'Scegli l’intermediario';

  @override
  String get koryAccSave => 'Aggiungi';

  @override
  String get koryAccRemove => 'Rimuovi questo conto';

  @override
  String get koryAccInvalid =>
      'Conto non valido: controlla l’identificativo inserito.';

  @override
  String koryAccRelayInvite(String name) {
    return '$name ti propone di fare da intermediario in Europa: raccogli i versamenti e invii un solo trasferimento al collettore.';
  }

  @override
  String get koryAccAccept => 'Accetta';

  @override
  String get koryAccDecline => 'Rifiuta';

  @override
  String get koryAccRelayRole => 'Intermediario';

  @override
  String get koryAccCopyIban => 'Copia l’IBAN';

  @override
  String get koryHomeReassure =>
      'Pokou non tocca mai il denaro: ognuno versa dal proprio Mobile Money.';

  @override
  String get koryHomeCreateSection => 'Crea';

  @override
  String get koryTileCagnotteHint => 'Ognuno dà quello che vuole';

  @override
  String get koryTileCotisationHint => 'Stesso importo a ogni scadenza';

  @override
  String get koryTileTontineHint => 'Ognuno riceve a turno';

  @override
  String get koryTileNoFees => 'Senza costi';

  @override
  String get koryTilePlusTag => 'Kory Plus';

  @override
  String get callsNewCall => 'Nuova chiamata';

  @override
  String get callsNewCallAudio => 'Audio';

  @override
  String get callsNewCallHint =>
      'Scegli una persona, o più persone per una chiamata di gruppo.';

  @override
  String get callsNewCallStart => 'Chiama';

  @override
  String callsNewCallStartGroup(int count) {
    return 'Chiama $count persone';
  }

  @override
  String get callsUnknownCut => 'Sconosciuto, chiamata silenziata';

  @override
  String get callsUnknownNote =>
      'Le chiamate silenziate di sconosciuti restano nell’elenco. Puoi richiamarli o bloccarli.';

  @override
  String get callsVideoIncoming => 'Video in entrata';

  @override
  String get callsVideoOutgoing => 'Video in uscita';

  @override
  String get composerAddText => 'Aggiungi testo';

  @override
  String get composerTextHint => 'Scrivi il testo';

  @override
  String get composerTextDone => 'Conferma';

  @override
  String get composerAddPhoto => 'Aggiungi una foto';

  @override
  String get composerRemovePhoto => 'Rimuovi questa foto';

  @override
  String composerPhotoN(int number) {
    return 'Foto $number';
  }

  @override
  String get composerHd => 'HD';

  @override
  String get composerHdNote =>
      'Le foto sono compresse per risparmiare dati. «HD» invia la qualità originale.';

  @override
  String get composerHdOnNote =>
      'Qualità originale: le foto saranno più pesanti da inviare.';

  @override
  String composerSendPhotos(int count) {
    return 'Invia $count foto';
  }

  @override
  String get proofCardActive => 'Modalità prova attiva';

  @override
  String proofCardBody(String who, String date) {
    return 'Attivata da $who il $date. In una chat a due, solo chi l’ha attivata può disattivarla.';
  }

  @override
  String get proofExportSubtitle =>
      'Datata, con i messaggi eliminati segnalati';

  @override
  String get proofChip => 'Modalità prova';

  @override
  String get securityCodeTitle => 'Verifica il codice di sicurezza';

  @override
  String get securityCodeUnavailable =>
      'Impossibile calcolare il codice ora. Controlla la connessione.';

  @override
  String securityCodeNoKeys(String name) {
    return '$name non ha ancora una chiave di cifratura: non c’è nessun codice da confrontare.';
  }

  @override
  String securityCodeBody(String name) {
    return 'Confronta questo codice con quello di $name, di persona o in altro modo. Se coincidono, la chat è cifrata end-to-end, senza nessuno nel mezzo.';
  }

  @override
  String get securityCodeCopied => 'Codice copiato';

  @override
  String get securityCodeCopy => 'Copia il codice';

  @override
  String get securityCodeEncryption => 'Cifratura';

  @override
  String get securityCodeEncryptionSub =>
      'Messaggi e chiamate cifrati end-to-end. Verifica il codice di sicurezza.';

  @override
  String get voiceSpeedLabel => 'Velocità di riproduzione';

  @override
  String get messageDeletedGeneric => 'Questo messaggio è stato eliminato';

  @override
  String get messageDeletedByYou => 'Hai eliminato questo messaggio';

  @override
  String get statusForwardUnavailable =>
      'Questo stato non può essere inoltrato.';

  @override
  String get statusSearchTooltip => 'Cerca uno stato';

  @override
  String get statusSearchNone => 'Nessuno stato corrisponde alla tua ricerca.';

  @override
  String get actionClear => 'Cancella';

  @override
  String comAnnouncementsHeader(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membri',
      one: '1 membro',
    );
    return '$name · $_temp0';
  }

  @override
  String comAnnouncementReach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'tutti i $count membri',
      one: '1 membro',
    );
    return 'Il tuo annuncio arriva a $_temp0';
  }

  @override
  String get comAnnouncementsSystemNote =>
      'Qui scrivono solo gli amministratori. I membri reagiscono o rispondono in privato all’autore dell’annuncio.';

  @override
  String get comJoinedGroupNote => 'Sei entrato nel gruppo dalla comunità.';

  @override
  String get comReplyPrivately => 'Rispondi in privato';

  @override
  String get comAdminTag => 'admin';

  @override
  String get captureBlockedTitle => 'Screenshot bloccato';

  @override
  String get captureBlockedNote =>
      'Gli stati sono protetti per rispettare la privacy del loro autore. Lo screenshot produce un’immagine nera.';

  @override
  String get captureBlockedProfile =>
      'Le foto del profilo sono protette. Lo screenshot produce un’immagine nera.';

  @override
  String get statusMediaToolsHint =>
      'Matita: cambia il colore della foto o del video. Testo: scrivi sopra. Musica: scegli un estratto.';

  @override
  String annSoldDiscussionExcerpt(String date, String extrait) {
    return 'Conversazione del $date · «$extrait»';
  }

  @override
  String assimeReviewsSubPro(int count) {
    return 'Venditrice Pro · $count vendite valutate';
  }

  @override
  String assimeReviewsSubPrivate(int count) {
    return 'Privato · $count vendite valutate';
  }

  @override
  String get assimeNegotiableCheck => 'Prezzo trattabile';

  @override
  String get assimeAlertsDaily =>
      'Un avviso ti invia al massimo una notifica al giorno.';

  @override
  String get honamPPhotoSharp => 'Foto nitida';

  @override
  String get honamPPhotoBlurry => 'Foto sfocata';

  @override
  String get honamPPhotoBlurryHelp =>
      'La farmacia potrebbe non riuscire a leggere il testo. Rifai la foto, ben distesa e ben illuminata.';

  @override
  String offiProposedAttachedHintSec(int seconds) {
    return 'La vedono $seconds s prima degli altri';
  }

  @override
  String officineDispatchNoAnswerSec(String name, int seconds) {
    return '$name non ha risposto in $seconds s';
  }

  @override
  String officineDispatchNoAnswerManySec(int count, int seconds) {
    return '$count corrieri abituali non hanno risposto in $seconds s';
  }

  @override
  String offiInviteYourCouriersBodySec(int seconds) {
    return 'Le tue corse vengono proposte prima a loro, per $seconds s, prima degli altri corrieri della zona. Restano liberi di accettare altre farmacie. Devono essere corrieri Pokou convalidati.';
  }

  @override
  String get courierPacksOutside =>
      'L’adesione e i pack si pagano fuori dall’app. Qui vedi la tua adesione, il tuo pack e le corse rimaste.';

  @override
  String get courierMembershipOn => 'Attiva';

  @override
  String get courierMembershipOff => 'Non ancora attiva';

  @override
  String get courierCurrentPackLine => 'Pack in corso';

  @override
  String get courierNoPack => 'Nessuno';

  @override
  String get courierRidesLeftLine => 'Corse rimaste';

  @override
  String get courierPacksTitle => 'I pack';

  @override
  String get courierCurrentPack => 'In corso';

  @override
  String courierPackExhaustedOutside(String gain) {
    return 'Questa corsa ti fa guadagnare $gain. Dopo aver rinnovato il pack fuori dall’app, potrai accettare nuove corse.';
  }

  @override
  String get offiInvoiceBySales =>
      'Abbonamento e credito sono fatturati dal vostro commerciale Pokou: ricevete una fattura. Nell’app non si paga nulla.';

  @override
  String get officineRegPerYear => 'all’anno';

  @override
  String get offiInvoiceBySalesShort =>
      'Fattura inviata dal vostro commerciale Pokou';

  @override
  String get courierLicenceQuestion => 'Hai la patente di guida?';

  @override
  String get courierLicenceA => 'Patente A · moto';

  @override
  String get courierLicenceB => 'Patente B · auto';

  @override
  String get courierNoLicence => 'Non ho la patente';

  @override
  String get courierTransportCarTitle => 'Auto';

  @override
  String get courierLicenceARequired => 'patente A richiesta';

  @override
  String get courierLicenceBRequired => 'patente B richiesta';

  @override
  String get courierTransportNote2 =>
      'La patente viene verificata al passo successivo, insieme al documento d’identità. Le consegne proposte tengono conto del tuo mezzo di trasporto. La modalità corriere non è accessibile prima dei 18 anni.';

  @override
  String courierLicenceShot(String licence) {
    return 'Fotografa la tua patente $licence';
  }

  @override
  String courierLicenceShotHint(String licence) {
    return 'Fronte, categoria $licence visibile';
  }

  @override
  String get courierNoLicenceTitle => 'Senza patente';

  @override
  String get courierNoLicenceLead =>
      'Per consegnare in moto o in auto serve la patente corrispondente: A per la moto, B per l’auto. Ecco perché non facciamo eccezioni.';

  @override
  String get courierNoLicenceLawTitle => 'È la legge';

  @override
  String get courierNoLicenceLawBody =>
      'In Togo come in Costa d’Avorio guidare una moto o un’auto senza patente è vietato. La tua moto può essere sequestrata.';

  @override
  String get courierNoLicenceInsTitle => 'La tua assicurazione';

  @override
  String get courierNoLicenceInsBody =>
      'Senza patente, l’assicuratore può rivalersi su di te dopo un incidente: rischieresti di pagare i danni di tasca tua.';

  @override
  String get courierNoLicenceWaitTitle => 'Chi ti aspetta';

  @override
  String get courierNoLicenceWaitBody =>
      'Pazienti che aspettano i farmaci, clienti che aspettano i pacchi. Ogni consegna deve arrivare senza pericoli, per loro e per te.';

  @override
  String get courierNoLicenceNow => 'Puoi consegnare da subito';

  @override
  String get courierNoLicenceLater =>
      'Il giorno in cui avrai la patente, aggiungila al tuo profilo corriere: dopo la verifica riceverai anche le consegne in moto o in auto.';

  @override
  String get courierNoLicenceGo => 'Consegnare in bici o a piedi';

  @override
  String get courierHaveLicence => 'Ho la patente';

  @override
  String courierPackOffered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count consegne in regalo',
      one: '1 consegna in regalo',
    );
    return '$_temp0';
  }

  @override
  String get courierPackExactTen => 'Il prezzo esatto del 10 % delle consegne';

  @override
  String get courierCarryNote =>
      'Se Honam non ti propone abbastanza consegne, il credito residuo passa al mese successivo e Honam ti regala un mese di Win Pokou. Se rifiuti 3 consegne proposte, il credito resta riportato ma l’adesione del mese è dovuta.';

  @override
  String courierPackSpentSubtitle(String month) {
    return 'Win Pokou · $month';
  }

  @override
  String courierPackSpentBody(int done, String amount) {
    return '$done consegne effettuate su $done questo mese, $amount guadagnati. Riceverai nuove consegne appena un pacchetto sarà attivo.';
  }

  @override
  String courierPackSpentNote(String month) {
    return 'La tua adesione Win Pokou di $month è attiva. Una consegna in corso non viene mai interrotta.';
  }

  @override
  String get courierPackSpentCardSub =>
      'Riceverai nuove consegne appena un pacchetto sarà attivo';

  @override
  String get honamMyPosition => 'La mia posizione';

  @override
  String get honamAnotherAddress => 'Un altro indirizzo';

  @override
  String get honamSortedFromPosition =>
      'Ordinate per distanza dalla tua posizione';

  @override
  String get honamNearAddress => 'Farmacie vicino a questo indirizzo';

  @override
  String get honamSearchAction => 'Cerca';

  @override
  String get honamRelativeHint =>
      'Per un familiare in un’altra città o in un altro paese.';

  @override
  String get honamPlaceTitle => 'Indirizzo o quartiere del tuo familiare';

  @override
  String get honamPlaceHint => 'Quartiere, città o paese';

  @override
  String get honamPlaceNone => 'Nessun luogo trovato';

  @override
  String get honamChange => 'Cambia';

  @override
  String get honamSearchTitle => 'Cerca una farmacia';

  @override
  String get honamSearchSub => 'Ricerca manuale, se manca un prodotto';

  @override
  String get honamSearchHint => 'Una farmacia o un quartiere';

  @override
  String get honamFilterNearest => 'Le più vicine';

  @override
  String get honamFilterOnDuty => 'Di turno';

  @override
  String honamSearchAround(String place) {
    return 'Intorno a $place, dalla più vicina alla più lontana';
  }

  @override
  String get honamSearchStockNote =>
      'Honam non conosce le scorte: la farmacia conferma la disponibilità nel preventivo. Viene inviata la stessa foto della ricetta.';

  @override
  String get honamSearchNone => 'Nessuna farmacia trovata';

  @override
  String get honamPMissingElse => 'Cercare il prodotto altrove';

  @override
  String honamPMissingElseBody(String amount) {
    return 'Ricevi il resto e la farmacia ti rimborsa $amount. Honam ti apre la ricerca delle farmacie vicine che lo hanno.';
  }

  @override
  String get hnxEmergencyScreenTitle => 'Emergenze';

  @override
  String get hnxEmergencyScreenSub => 'Numeri di emergenza del paese';

  @override
  String get hnxEmergencyFootnote =>
      'I numeri dipendono dal paese in cui ti trovi. In Costa d’Avorio per esempio: polizia 170, vigili del fuoco 180, SAMU 185.';

  @override
  String get honamAbroadLink => 'Paghi dall’estero?';

  @override
  String get honamAbroadLinkSub =>
      'Con un servizio di trasferimento verso Mobile Money';

  @override
  String get honamAbroadTitle => 'Pagare dall’estero';

  @override
  String honamAbroadCurrency(String dial) {
    return 'La tua valuta · dal tuo numero $dial';
  }

  @override
  String get honamAbroadAmount => 'Importo che la farmacia deve ricevere';

  @override
  String honamAbroadRate(String amount) {
    return '≈ $amount · tasso fisso: 1 € = 655,957 FCFA · commissioni escluse';
  }

  @override
  String get honamAbroadStep1 => 'Apri la tua app di trasferimento';

  @override
  String get honamAbroadStep1Sub =>
      'Un servizio che consegna su Mobile Money in Togo, o l’app del tuo Mobile Money';

  @override
  String get honamAbroadStep2 => 'Invia alla farmacia';

  @override
  String honamAbroadStep2Sub(String wallet, String amount) {
    return '$wallet, $amount da ricevere';
  }

  @override
  String get honamAbroadStep3 => 'Indica il riferimento';

  @override
  String honamAbroadStep3Sub(String reference) {
    return '$reference, poi torna qui';
  }

  @override
  String get honamAbroadStep3Empty =>
      'Quello dell’SMS di conferma, poi torna qui';

  @override
  String get honamAbroadNote =>
      'Pokou non trasferisce il denaro. La farmacia conferma alla ricezione dell’importo in FCFA, poi prepara l’ordine. Le commissioni del tuo servizio sono a tuo carico.';

  @override
  String get honamAbroadSent => 'Ho inviato il pagamento';

  @override
  String get courierPackSpentTitle => 'Pacchetto esaurito';

  @override
  String get assimeMessagesSubtitle => 'Le tue conversazioni sugli annunci';

  @override
  String assimeMessagesBuying(int count) {
    return 'Compro · $count';
  }

  @override
  String assimeMessagesSelling(int count) {
    return 'Vendo · $count';
  }

  @override
  String get assimeMessagesNote =>
      'I messaggi legati a un annuncio restano qui, in Assimé: non si mescolano alle tue chat Pokou. Il tuo numero non viene mai mostrato.';

  @override
  String get assimeMessagesSearchHint => 'Articolo o persona';

  @override
  String get assimeMessagesNoMatch =>
      'Nessuna conversazione corrisponde alla ricerca.';

  @override
  String assimeCodeIntro(String seller) {
    return '$seller ha convalidato la consegna dell’articolo. Ecco il tuo codice di convalida:';
  }

  @override
  String assimeCodeGive(String seller) {
    return 'Dallo al venditore solo quando hai l’articolo in mano. Chiude la vendita, poi potrai valutare $seller.';
  }

  @override
  String assimeRateInviteCode(String price, String seller) {
    return 'Vendita chiusa con il tuo codice: hai comprato questo articolo a $price. Valuta $seller.';
  }

  @override
  String get assimeHandoverPick =>
      'Sei davanti all’acquirente? Sceglilo: riceve un codice di convalida da darti per chiudere la vendita.';

  @override
  String assimeCloseWith(String product, String buyer) {
    return '$product · con $buyer';
  }

  @override
  String assimeCloseDelivered(String time) {
    return 'Ordine convalidato e consegnato · $time';
  }

  @override
  String assimeCloseSent(String buyer) {
    return '$buyer ha appena ricevuto un codice di convalida nella vostra conversazione Assimé.';
  }

  @override
  String assimeCloseAsk(int digits, String buyer) {
    return 'Chiedigli il codice di $digits cifre e inseriscilo: la vendita si chiude e $buyer è invitato a valutarti.';
  }

  @override
  String assimeCloseFinalPrice(String price) {
    return 'Prezzo finale: $price, visibile solo a te e all’acquirente.';
  }

  @override
  String get assimeCloseSafety =>
      'Consegna l’articolo di persona, in un luogo pubblico. Pokou non incassa alcun pagamento e non ti chiederà mai il codice segreto Mobile Money.';

  @override
  String assimeCloseNoCode(String buyer) {
    return '$buyer non ha ricevuto il codice?';
  }

  @override
  String onbStepOf(String step, String total) {
    return 'Passo $step di $total';
  }

  @override
  String get ageBirthTitle => 'La tua data di nascita';

  @override
  String get ageBirthLabel => 'La tua data di nascita';

  @override
  String get ageBirthHint => 'gg / mm / aaaa';

  @override
  String get ageBirthWhy =>
      'Pokou ti chiede la data di nascita per adattare l’app alla tua età.';

  @override
  String get ageBirthPrivacy =>
      'Nessuno vedrà la tua data di nascita. Potrai correggerla una sola volta.';

  @override
  String get ageBirthInvalid => 'Questa data di nascita non è valida.';

  @override
  String get ageBirthRequired =>
      'Indica la tua data di nascita per continuare.';

  @override
  String get ageBirthLocked =>
      'La data di nascita si corregge una sola volta. Scrivi all’assistenza: la correggerà dopo aver visto il tuo documento d’identità.';

  @override
  String parTeenNoticeTitle(int age) {
    return 'Hai $age anni';
  }

  @override
  String get parTeenNoticeBody =>
      'Fino ai 18 anni, un genitore ti accompagna su Pokou. Decide con te chi può scriverti e cosa condividi. Non legge mai i tuoi messaggi.';

  @override
  String get parContinueWithParent => 'Continua con un genitore';

  @override
  String ageReservedTitle(String module) {
    return '$module si apre a 18 anni';
  }

  @override
  String get ageReservedKoryIntro =>
      'Cassette, quote e tontine fanno circolare denaro: sono riservate a chi ha 18 anni o più, come Assimé, Honam e Pokou certificato.';

  @override
  String ageReservedOtherIntro(String module) {
    return '$module è riservato a chi ha 18 anni o più.';
  }

  @override
  String get ageReservedCanTeen =>
      'Puoi già chattare, chiamare, condividere i tuoi stati e guardare Griot.';

  @override
  String get ageReservedCanChild =>
      'Puoi già chattare e chiamare le persone scelte dal tuo genitore.';

  @override
  String get ageReservedBack => 'Torna alle chat';

  @override
  String get ageReservedNote =>
      'La tua data di nascita non viene mai mostrata. Un errore? Scrivi all’assistenza: la correggerà dopo aver visto il tuo documento d’identità.';

  @override
  String get griotTitle => 'Griot';

  @override
  String get griotSubtitle => 'Le nostre storie in video';

  @override
  String get griotHeroKicker => 'Le serie Pokou';

  @override
  String get griotHeroTitle =>
      'Le nostre storie, i nostri codici, raccontati in video';

  @override
  String get griotHeroBody => 'Per tutte le età.';

  @override
  String get griotAll => 'Tutto';

  @override
  String griotEpisodeOf(String series, int number) {
    return '$series · episodio $number';
  }

  @override
  String griotMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get griotEmpty => 'Nessun episodio per ora.';

  @override
  String get griotLoadFailed =>
      'Impossibile caricare Griot. Riprova tra un attimo.';

  @override
  String get griotHomeTitle => 'Griot · Le serie Pokou';

  @override
  String griotNewEpisode(String series) {
    return 'Nuovo episodio · $series';
  }

  @override
  String get griotPlayError => 'Impossibile riprodurre questo video.';

  @override
  String get griotWatchYoutube => 'Guarda su YouTube';

  @override
  String get parPairingTitle => 'Con il tuo genitore';

  @override
  String get parPairingStep => 'Registrazione · passo 4 di 4';

  @override
  String get parPairingIntro =>
      'Mostra questo codice al tuo genitore. Lo scansiona con il suo telefono.';

  @override
  String get parPairingValid => 'Valido per 10 minuti';

  @override
  String get parPairingExpired => 'Questo codice non è più valido';

  @override
  String get parPairingStep1 => 'Il tuo genitore apre Pokou';

  @override
  String get parPairingStep1Sub =>
      'Altro, poi Controllo parentale, poi Accompagna un minore';

  @override
  String get parPairingStep2 => 'Scansiona questo codice';

  @override
  String get parPairingStep2Sub =>
      'Conferma di essere il tuo genitore e maggiorenne';

  @override
  String get parPairingStep3 => 'Sceglie un codice PIN';

  @override
  String get parPairingStep3Sub => 'Questo codice protegge le tue impostazioni';

  @override
  String get parPairingScanned => 'Il mio genitore ha scansionato';

  @override
  String get parPairingNotYet =>
      'Il tuo genitore non ha ancora confermato. Chiedigli di scansionare questo codice.';

  @override
  String get parPairingNewCode => 'Mostra un nuovo codice';

  @override
  String get parPairingInvite =>
      'Il mio genitore non ha Pokou: invitalo via SMS';

  @override
  String get parInviteSms =>
      'Mi sto iscrivendo a Pokou e ho bisogno di te per attivare il mio controllo parentale. Scarica Pokou: https://pokou.app';

  @override
  String get parMoreRow => 'Controllo parentale';

  @override
  String get parMoreRowSub => 'Accompagna un minore';

  @override
  String get parHubTitle => 'Controllo parentale';

  @override
  String parHubSubtitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minori accompagnati',
      one: '1 minore accompagnato',
    );
    return '$name · $_temp0';
  }

  @override
  String get parHubSubtitleNone => 'Nessun minore accompagnato';

  @override
  String get parHubEmpty =>
      'Accompagna un minore di 18 anni: decidi chi può scrivergli e cosa vede, e ricevi avvisi. Non leggi mai i suoi messaggi.';

  @override
  String get parHubAdd => 'Accompagna un minore';

  @override
  String get parHubPrivacy =>
      'Vedi cosa cambia sul suo account, mai i suoi messaggi né le sue chiamate: restano cifrati end-to-end.';

  @override
  String parChildTitle(String name, int age) {
    return '$name · $age anni';
  }

  @override
  String parChildSince(String date) {
    return 'Controllo attivo dal $date · fino ai 18 anni';
  }

  @override
  String parRequestTitle(String name) {
    return '$name chiede il tuo consenso';
  }

  @override
  String parRequestBody(String other) {
    return 'Ricevere i messaggi di $other, che non è tra i suoi contatti.';
  }

  @override
  String get parRequestRefuse => 'Rifiuta';

  @override
  String get parRequestAccept => 'Accetta con il mio PIN';

  @override
  String get parAlerts => 'Avvisi';

  @override
  String get parAlertsNone => 'Niente da segnalare per ora.';

  @override
  String parAlertContact(String name, String detail) {
    return '$name ha aggiunto $detail';
  }

  @override
  String parAlertGroup(String name, String detail) {
    return '$name è entrato in «$detail»';
  }

  @override
  String parAlertName(String name, String detail) {
    return '$name ha cambiato nome: $detail';
  }

  @override
  String parAlertPhoto(String name) {
    return '$name ha cambiato foto';
  }

  @override
  String get parAlertKindContact => 'nuovo contatto';

  @override
  String get parAlertKindGroup => 'nuovo gruppo';

  @override
  String get parAlertKindProfile => 'profilo';

  @override
  String get parScanTitle => 'Accompagna un minore';

  @override
  String get parScanSubtitle => 'Controllo parentale';

  @override
  String get parScanIntro =>
      'Scansiona il codice mostrato sul telefono di tuo figlio.';

  @override
  String get parScanManual => 'Il codice non si legge?';

  @override
  String get parScanManualHint => 'Digita il codice';

  @override
  String get parScanNoCamera =>
      'La fotocamera non è disponibile. Digita il codice mostrato sul telefono di tuo figlio.';

  @override
  String parConfirmTitle(String name) {
    return 'Accompagna $name';
  }

  @override
  String parConfirmAsks(int age) {
    return '$age anni · chiede che tu lo accompagni';
  }

  @override
  String get parConfirmParent => 'Sono il suo genitore o rappresentante legale';

  @override
  String get parConfirmAdult => 'Ho più di 18 anni';

  @override
  String get parConfirmChecks =>
      'Conferma di essere il suo genitore (o rappresentante legale) e maggiorenne.';

  @override
  String get parConfirmPinTitle => 'Il tuo codice PIN parentale';

  @override
  String get parPinLabel => 'Codice PIN (6 cifre)';

  @override
  String get parPinAgain => 'Conferma il tuo codice PIN';

  @override
  String parConfirmPinHelp(String name) {
    return 'Protegge le impostazioni di $name. Per allentare un’impostazione serve questo codice; $name può sempre restringerne una da solo.';
  }

  @override
  String get parPinSix => 'Il codice PIN ha 6 cifre.';

  @override
  String get parPinMismatch => 'I due codici PIN non coincidono.';

  @override
  String get parPinWrong => 'Codice PIN parentale errato.';

  @override
  String get parPinLocked => 'Troppi tentativi. Riprova tra qualche minuto.';

  @override
  String get parParentMustBeAdult => 'Un genitore deve avere almeno 18 anni.';

  @override
  String parSettingsTitle(String name) {
    return 'Impostazioni di $name';
  }

  @override
  String get parSettingsProtected => 'Protette dal tuo codice PIN';

  @override
  String get parWho => 'Chi può scrivere e chiamare';

  @override
  String get parWhoContacts => 'I suoi contatti';

  @override
  String get parWhoContactsSub => 'Gli altri aspettano il tuo consenso';

  @override
  String get parWhoApproved => 'Solo i contatti che approvo';

  @override
  String get parPrivacy => 'Privacy';

  @override
  String get parGroups => 'Gruppi';

  @override
  String get parGroupsSub => 'Solo i suoi contatti possono aggiungerlo';

  @override
  String get parProfile => 'Foto, stati e «ultimo accesso»';

  @override
  String get parProfileSub => 'Visibili ai suoi contatti';

  @override
  String get parServices => 'Servizi';

  @override
  String get parStatuses => 'Stati';

  @override
  String get parGriot => 'Griot, le nostre storie in video';

  @override
  String get parBaba => 'Baba, contenuti adatti ai giovani';

  @override
  String get parClosedNote =>
      'Kory, Assimé, Honam e Pokou certificato restano chiusi fino ai 18 anni.';

  @override
  String get parChildRule =>
      'Prima dei 13 anni l’account è gestito dal genitore: solo messaggi e chiamate, con i contatti che approvi. Kory, Assimé, Honam e Pokou certificato restano chiusi fino ai 18 anni.';

  @override
  String get parActivate => 'Attiva il controllo parentale';

  @override
  String get parUnlinkTitle => 'Interrompi l’accompagnamento';

  @override
  String get parUnlinkBody =>
      'L’account di tuo figlio resterà chiuso finché un genitore non riprenderà il controllo (o fino ai 18 anni).';

  @override
  String get parUnlinkConfirm => 'Interrompi';

  @override
  String parPlusBanner(String parent) {
    return 'Controllo parentale · con $parent';
  }

  @override
  String get parPlusBannerSub => 'I tuoi messaggi restano privati';

  @override
  String get parPlusBannerNone => 'Controllo parentale';

  @override
  String get parPlusBannerNoneSub =>
      'Un genitore deve accompagnarti: mostra il tuo codice';

  @override
  String get parServicesOpenAt18 =>
      'Kory, Honam, Assimé e gli altri servizi si aprono a 18 anni.';

  @override
  String get parNoParentTitle => 'Un genitore deve accompagnarti';

  @override
  String get parNoParentBody =>
      'Mostra il tuo codice: messaggi e chiamate si aprono quando lo scansiona.';

  @override
  String parManagedBy(String parent) {
    return 'Account gestito da $parent';
  }

  @override
  String get parManagedBody =>
      'Solo i contatti scelti dal tuo genitore possono scriverti e chiamarti.';

  @override
  String get parManagedFooter =>
      'Niente stati né altri servizi prima dei 13 anni. Griot è nella tua home se il tuo genitore lo autorizza. Una nuova persona vuole scriverti? La richiesta va al tuo genitore: accetta o rifiuta.';

  @override
  String get parPendingTitle => 'Messaggio in attesa';

  @override
  String parPendingTile(String other) {
    return '$other ha provato a scriverti';
  }

  @override
  String get parPendingBody =>
      'Questa persona ha provato a scriverti. Tu e il tuo genitore avete scelto chi può farlo: potrà scriverti se il tuo genitore accetta.';

  @override
  String get parRequestScreenTitle => 'Richiesta di messaggio';

  @override
  String get parRequestUnknown => 'Numero sconosciuto';

  @override
  String get parRequestNotContact => 'non è nei tuoi contatti';

  @override
  String get parAskParent => 'Chiedi al mio genitore';

  @override
  String get parAskParentSent =>
      'La richiesta è stata inviata al tuo genitore.';

  @override
  String get parBlockReport => 'Blocca e segnala';

  @override
  String get parRequestAdvice =>
      'Se qualcuno ti mette a disagio, bloccalo e parlane con il tuo genitore o un adulto di fiducia.';

  @override
  String get parMineTitle => 'Il mio controllo parentale';

  @override
  String get parMineIntro =>
      'Il tuo genitore imposta il tuo account. Vede cosa cambia (nuovo contatto, gruppo, nome, foto), mai i tuoi messaggi.';

  @override
  String get parMineLoosen =>
      'Puoi chiudere un’impostazione da solo. Per riaprirne una, il tuo genitore deve farlo con il suo codice PIN.';

  @override
  String get proofKeptLead => 'Messaggio eliminato, rimasto visibile:';

  @override
  String proofDeletedByAuthorAt(String time) {
    return 'Eliminato dal suo autore alle $time';
  }

  @override
  String proofReadySubtitlePages(String name, String pages, String size) {
    return '$name · $pages pagine · $size KB';
  }

  @override
  String get proRecentStatus => 'Stato recente';

  @override
  String welcomeBackBadgeActive(String badge) {
    return 'badge $badge attivo';
  }

  @override
  String get badgeCertifiedLabel => 'Pokou certificato';

  @override
  String get certPitchIdentity =>
      'La tua identità verificata e la traccia di ciò che ti scrivono.';

  @override
  String get certAdvIdentityTitle => 'Un\'identità verificata';

  @override
  String get certAdvIdentityBody =>
      'Pokou verifica il tuo documento d\'identità. Poi mostri il tuo nome verificato, o il tuo pseudonimo con il badge.';

  @override
  String get certOfferFooter =>
      'La prova inizia con la verifica del tuo documento d\'identità. Il badge compare quando l\'abbonamento è attivo.';

  @override
  String get certOfferFooterIos =>
      'Dopo la verifica del documento, confermi la prova con l\'App Store. Annullabile nelle impostazioni dell\'iPhone, almeno 24 h prima della fine del periodo.';

  @override
  String get certAfterTrial => 'Dopo la prova di un mese';

  @override
  String certPricePerMonth(String price) {
    return '$price al mese';
  }

  @override
  String certPricePerYear(String price) {
    return '$price all\'anno';
  }

  @override
  String certSubscribeIos(String price) {
    return 'Abbonati · $price';
  }

  @override
  String get certRestorePurchases => 'Ripristina i miei acquisti';

  @override
  String get certPurchaseFailed => 'L\'acquisto non è andato a buon fine.';

  @override
  String get certPurchasePending => 'Acquisto in attesa di approvazione.';

  @override
  String get certStoreUnavailable =>
      'L\'App Store non è disponibile al momento.';

  @override
  String get certIdTitle => 'Verifica la tua identità';

  @override
  String get certIdSubtitle => 'Pokou certificato · prima della prova';

  @override
  String get certIdIntro =>
      'Scegli il documento e fotografalo. Nessun selfie: basta il documento.';

  @override
  String get certIdCni => 'Carta d\'identità';

  @override
  String get certIdPassport => 'Passaporto';

  @override
  String get certIdVoter => 'Tessera elettorale';

  @override
  String get certIdFrontAdd => 'Fotografa il fronte';

  @override
  String get certIdFrontDone => 'Fronte · leggibile';

  @override
  String get certIdBackAdd => 'Fotografa il retro';

  @override
  String get certIdBackDone => 'Retro · leggibile';

  @override
  String get certIdNameLabel => 'Nome letto sul tuo documento';

  @override
  String get certIdNameHint =>
      'Un errore di lettura? Rifai la foto del fronte.';

  @override
  String get certIdConsent =>
      'Accetto che Pokou verifichi il mio documento per certificare la mia identità.';

  @override
  String get certIdPrivacy =>
      'Il documento serve solo a questa verifica. È cifrato e cancellato 30 giorni dopo la decisione; Pokou conserva solo il tuo nome verificato e la data.';

  @override
  String get certIdSend => 'Invia il mio documento';

  @override
  String get certIdPendingTitle => 'Verifica in corso';

  @override
  String certIdPendingBody(String hours) {
    return 'Il supporto verifica il documento entro $hours h. Ricevi una notifica alla decisione e la prova di un mese inizia allora.';
  }

  @override
  String get certIdRejectedTitle => 'Documento da reinviare';

  @override
  String certIdRejectedBody(String note) {
    return 'Non è stato possibile verificare il documento: «$note».';
  }

  @override
  String get certIdResend => 'Invia un altro documento';

  @override
  String get certIdChoose => 'Scatta una foto';

  @override
  String get certIdFromGallery => 'Scegli dalla galleria';

  @override
  String get certDisplayTitle => 'Nome verificato o pseudonimo';

  @override
  String get certDisplaySubtitle =>
      'Pokou certificato · ciò che vedono gli altri';

  @override
  String certIdVerifiedLine(String name) {
    return 'Identità verificata: $name';
  }

  @override
  String get certDisplayWho => 'Ciò che vedono i tuoi contatti e i tuoi gruppi';

  @override
  String get certDisplayName => 'Il mio nome verificato';

  @override
  String get certDisplayNameSub => 'Il tuo nome, come compare sul documento';

  @override
  String get certDisplayPseudo => 'Il mio pseudonimo';

  @override
  String certDisplayPseudoSub(String name) {
    return '$name · modificabile nel profilo';
  }

  @override
  String get certDisplayNote =>
      'Con il pseudonimo tutti sanno che la tua identità è verificata senza vedere il tuo nome. L\'esportazione datata della modalità prova riporta sempre il nome verificato. Con Pro restano visibili il nome commerciale e «Gestito da».';

  @override
  String get certDisplayShownLabel => 'Mostrato';

  @override
  String get certDisplayShownName => 'Nome verificato';

  @override
  String get certDisplayShownPseudo => 'Identità verificata';

  @override
  String get certDisplayRow => 'Nome verificato o pseudonimo';

  @override
  String get certDisplayRowSub => 'Scegli ciò che vedono gli altri';

  @override
  String get certBadgeActiveBodyId =>
      'I tuoi contatti vedono il badge di identità verificata.';

  @override
  String get certIdentityVerifiedSub => 'Identità verificata · documento';

  @override
  String get certActiveUntilLabel => 'Attivo fino al';

  @override
  String get certPauseRow => 'Metti in pausa la mia certificazione';

  @override
  String certPauseRowSub(String date) {
    return 'Riattivabile fino al $date';
  }

  @override
  String get certPauseAppbar => 'Metti in pausa';

  @override
  String get certPauseHeading => 'Mettere in pausa la certificazione?';

  @override
  String get certPauseSub =>
      'La riattivi quando vuoi, fino alla fine dell\'abbonamento.';

  @override
  String get certPauseDuring => 'Durante la pausa, si nasconde';

  @override
  String get certPauseHideBadge => 'Il tuo badge di identità verificata';

  @override
  String get certPauseHideProof =>
      'La modalità prova dei nuovi messaggi e l\'esportazione datata';

  @override
  String certPauseWarn(String date) {
    return 'La pausa non prolunga l\'abbonamento: termina il $date, in pausa o no.';
  }

  @override
  String get certPauseAction => 'Metti in pausa';

  @override
  String get certHeldAppbarSub => 'In pausa';

  @override
  String get certHeldTitle => 'La tua certificazione è in pausa';

  @override
  String certHeldSince(String date) {
    return 'Dal $date. I tuoi contatti non vedono più il badge.';
  }

  @override
  String get certHeldUntil => 'Abbonamento fino al';

  @override
  String get certHeldReactivable => 'Riattivabile ancora';

  @override
  String certHeldDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
      zero: 'meno di un giorno',
    );
    return '$_temp0';
  }

  @override
  String get certHeldPausedLabel => 'In pausa';

  @override
  String certHeldNote(String date) {
    return 'Dopo il $date, la pausa termina con l\'abbonamento. Pokou certificato Pro va in pausa allo stesso modo: badge Pro e profilo Pro nascosti.';
  }

  @override
  String get certHeldResume => 'Riattiva la mia certificazione';

  @override
  String get certStoppedTitle => 'Badge interrotto';

  @override
  String certStoppedBody(String due, String since, String days) {
    return 'L\'abbonamento non è stato rinnovato il $due. Il badge è nascosto dal $since, dopo $days giorni di tolleranza.';
  }

  @override
  String get certStoppedStopped => 'Ciò che si ferma';

  @override
  String get certStoppedBadge => 'Il badge di identità verificata';

  @override
  String get certStoppedNote =>
      'Il badge torna visibile appena l\'abbonamento è rinnovato.';

  @override
  String get certUnderstood => 'Capito';

  @override
  String get certWithBadge => 'Con il tuo badge';

  @override
  String get certWithoutBadge => 'Senza badge';

  @override
  String get certWithBadgeShown =>
      'Il badge compare, con il nome verificato dal tuo documento d\'identità';

  @override
  String get certNoPurchaseHere =>
      'L\'abbonamento si gestisce fuori dall\'app.';

  @override
  String get proStepActivateTitle =>
      'L\'abbonamento si attiva e il badge compare';

  @override
  String get proStepActivateBody => 'Niente da pagare prima della convalida';

  @override
  String get proStepActivateBadge => 'Attivazione e badge Pro';

  @override
  String get proNameShownAfterActivation =>
      'Il nome commerciale compare all\'attivazione';

  @override
  String get proReplacesCertifiedNoDouble =>
      'Il badge Pokou certificato termina: il badge Pro lo sostituisce, senza doppio abbonamento.';

  @override
  String get proPendingKeepShort =>
      'Nel frattempo mantieni il badge Pokou certificato, le chat e la modalità prova.';

  @override
  String get proofEphemeralStops =>
      'I messaggi temporanei si interrompono in questa chat.';

  @override
  String get proofEphemeralStopsGroup =>
      'I messaggi temporanei si interrompono in questo gruppo.';

  @override
  String get certIdCniLong => 'Carta d\'identità';

  @override
  String certIdVerifiedOn(String document, String date) {
    return '$document · il $date';
  }

  @override
  String get hnxEmergencyMore => 'Altri numeri del paese';

  @override
  String get hnxEmergencyWarning =>
      'Pokou non è un servizio di emergenza: chiama direttamente i soccorsi. La chiamata parte dal tuo telefono, senza passare da Pokou.';

  @override
  String get hnxEmergencyByPhone => 'In base al tuo numero';

  @override
  String hnxEmergencyByPosition(String place) {
    return 'Rilevato dalla tua posizione · $place';
  }

  @override
  String get hnxEmergencyChosen => 'Scelto da te';

  @override
  String get hnxEmergencyPickCountry => 'Scegli il paese';

  @override
  String get honamCurrencyEur => 'Euro';

  @override
  String get honamCurrencyXof => 'Franco CFA';

  @override
  String get honamPlaceSearching => 'Ricerca del luogo…';

  @override
  String courierEarnRange(String min, String max) {
    return 'da $min a $max';
  }

  @override
  String get courierEarnCaption =>
      'a corsa secondo la distanza, versati sul tuo conto Mobile Money, quando vuoi, vicino a te';

  @override
  String get courierOffered => 'Offerto';

  @override
  String offiPricePerMonth(String amount) {
    return '$amount al mese';
  }

  @override
  String offiPriceLaunchPerMonth(String amount) {
    return '$amount al mese · offerta di lancio';
  }

  @override
  String offiPriceWetriThen(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Per $months mesi',
      one: 'Per 1 mese',
    );
    return '$_temp0, poi $amount al mese';
  }

  @override
  String offiPriceWetriThenFrom(int months, String amount, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'Per $months mesi',
      one: 'Per 1 mese',
    );
    return '$_temp0, poi $amount al mese dal $date';
  }

  @override
  String offiPriceWetriThenShort(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'per $months mesi',
      one: 'per 1 mese',
    );
    return '$_temp0, poi $amount al mese';
  }

  @override
  String offiPricePerYear(String amount) {
    return '$amount all’anno';
  }

  @override
  String offiPriceEpeThen(String amount, String after) {
    return '$amount per i primi 12 mesi, poi $after all’anno al rinnovo';
  }

  @override
  String offiPriceFirstYear(String amount) {
    return '$amount il primo anno';
  }

  @override
  String offiPriceEpeThenShort(String after) {
    return 'per i primi 12 mesi, poi $after all’anno al rinnovo';
  }

  @override
  String get offiPriceLaunchNote =>
      'Offerta di lancio riservata alle farmacie legalmente autorizzate a esercitare, per una prima sottoscrizione entro 90 giorni dal lancio ufficiale di Honam. Nessun pagamento nell’app: dopo la verifica, il suo commerciale le invia la fattura.';

  @override
  String get deskNavCommunities => 'Community';

  @override
  String get deskNavMedia => 'Media';

  @override
  String get deskNavStarred => 'Preferiti';

  @override
  String get deskYourCommunities => 'Le tue community';

  @override
  String get deskYouMenu => 'Opzioni dell\'account';

  @override
  String get deskMenuTheme => 'Tema';

  @override
  String get deskThemeSystem => 'Come il computer';

  @override
  String get deskThemeLight => 'Chiaro';

  @override
  String get deskThemeDark => 'Scuro';

  @override
  String get deskMenuShortcuts => 'Scorciatoie da tastiera';

  @override
  String get deskMenuLogout => 'Disconnetti questo computer';

  @override
  String get deskCollapseSidebar => 'Comprimi la barra laterale';

  @override
  String get deskExpandSidebar => 'Espandi la barra laterale';

  @override
  String get deskNewChat => 'Nuova chat';

  @override
  String get deskChatsMenu => 'Altre opzioni';

  @override
  String get deskSearchHint => 'Chiedi a Baba o cerca';

  @override
  String deskAskBaba(Object query) {
    return 'Chiedi a Baba: «$query»';
  }

  @override
  String get deskFilterAll => 'Tutte';

  @override
  String get deskFilterUnread => 'Da leggere';

  @override
  String get deskFilterFavorites => 'Preferiti';

  @override
  String get deskFilterGroups => 'Gruppi';

  @override
  String deskNoResults(Object query) {
    return 'Nessuna chat corrisponde a «$query».';
  }

  @override
  String get deskChatsEmpty => 'Ancora nessuna chat.';

  @override
  String get deskChatsError => 'Impossibile caricare le chat.';

  @override
  String get deskMissedVoiceCall => 'Chiamata vocale persa';

  @override
  String get deskPinned => 'Fissata';

  @override
  String get deskMuted => 'Silenziata';

  @override
  String get deskChatOptions => 'Opzioni della chat';

  @override
  String get deskActionOpen => 'Apri';

  @override
  String get deskActionPin => 'Fissa';

  @override
  String get deskActionUnpin => 'Rimuovi dai fissati';

  @override
  String get deskActionMarkRead => 'Segna come letta';

  @override
  String get deskActionMarkUnread => 'Segna come da leggere';

  @override
  String get deskActionMute => 'Silenzia';

  @override
  String get deskActionUnmute => 'Riattiva notifiche';

  @override
  String get deskActionFavorite => 'Aggiungi ai preferiti';

  @override
  String get deskActionUnfavorite => 'Rimuovi dai preferiti';

  @override
  String get deskActionArchive => 'Archivia';

  @override
  String get deskEmptyTitle => 'Pokou per computer';

  @override
  String get deskEmptyBody =>
      'Invia e ricevi messaggi senza prendere il telefono. Scegli una chat a sinistra per iniziare.';

  @override
  String get deskEncrypted =>
      'I tuoi messaggi personali sono crittografati end-to-end';

  @override
  String get deskVoiceCall => 'Chiamata vocale';

  @override
  String get deskVideoCall => 'Videochiamata';

  @override
  String get deskSearchInChat => 'Cerca nella chat';

  @override
  String get deskChatMenu => 'Menu della chat';

  @override
  String get deskCloseChat => 'Chiudi chat';

  @override
  String get deskComposerHint => 'Scrivi un messaggio';

  @override
  String get deskAttach => 'Allega';

  @override
  String get deskEmoji => 'Emoji';

  @override
  String get deskVoiceNote => 'Messaggio vocale';

  @override
  String get deskSend => 'Invia';

  @override
  String get deskAttachPhoto => 'Foto e video';

  @override
  String get deskAttachDocument => 'Documento';

  @override
  String get deskAttachContact => 'Contatto';

  @override
  String get deskAttachPoll => 'Sondaggio';

  @override
  String get deskMsgReply => 'Rispondi';

  @override
  String get deskMsgCopy => 'Copia';

  @override
  String get deskMsgReact => 'Reagisci';

  @override
  String get deskMsgForward => 'Inoltra';

  @override
  String get deskMsgStar => 'Aggiungi a importanti';

  @override
  String get deskMsgMenu => 'Opzioni del messaggio';

  @override
  String get deskCopied => 'Copiato';

  @override
  String deskReplyingTo(Object name) {
    return 'In risposta a $name';
  }

  @override
  String get deskYouLabel => 'Tu';

  @override
  String get deskDemoBadge => 'DEMO';

  @override
  String get deskDemoBanner =>
      'Modalità demo: dati fittizi, non viene inviato nulla.';

  @override
  String get deskNotInDemo => 'Non disponibile in modalità demo.';

  @override
  String get deskComingSoon => 'Presto su computer.';

  @override
  String get deskSelectItem => 'Scegli un elemento dall\'elenco.';

  @override
  String get deskMyStatus => 'Il mio stato';

  @override
  String get deskStatusAdd => 'Fai clic per aggiungere uno stato';

  @override
  String get deskStatusRecent => 'Recenti';

  @override
  String get deskStatusViewed => 'Visti';

  @override
  String get deskStatusOpen => 'Scegli uno stato per vederlo qui.';

  @override
  String get deskCallsRecent => 'Recenti';

  @override
  String get deskCallIncoming => 'In arrivo';

  @override
  String get deskCallOutgoing => 'In uscita';

  @override
  String get deskCallMissed => 'Persa';

  @override
  String get deskCallsHint =>
      'Le chiamate dal computer usano il suo microfono e la sua fotocamera.';

  @override
  String get deskMediaPhotos => 'Foto e video';

  @override
  String get deskMediaDocs => 'Documenti';

  @override
  String get deskMediaLinks => 'Link';

  @override
  String deskCommunityGroups(int count) {
    return 'Gruppi: $count';
  }

  @override
  String get deskBabaIntro =>
      'Fai una domanda a Baba: riassumere una chat, tradurre, scrivere un messaggio…';

  @override
  String get deskBabaHint => 'Chiedi a Baba';

  @override
  String deskBabaDemoAnswer(Object query) {
    return 'Risposta dimostrativa: davvero, Baba risponderebbe qui a «$query».';
  }

  @override
  String get deskNewChatSearch => 'Cerca un contatto';

  @override
  String get deskShortcutSend => 'Invia il messaggio';

  @override
  String get deskShortcutNewline => 'A capo';

  @override
  String get deskShortcutSearch => 'Cerca';

  @override
  String get deskShortcutNewChat => 'Nuova chat';

  @override
  String get deskShortcutClose => 'Chiudi';

  @override
  String get deskKeyEnter => 'Invio';

  @override
  String get deskKeyShift => 'Maiusc';

  @override
  String get deskKeyEscape => 'Esc';

  @override
  String get deskLinkTitle => 'Usa Pokou sul tuo computer';

  @override
  String get deskLinkStep1 => 'Apri Pokou sul telefono';

  @override
  String get deskLinkStep2 => 'Vai in Impostazioni > Dispositivi collegati';

  @override
  String get deskLinkStep3 => 'Tocca «Collega un dispositivo»';

  @override
  String get deskLinkStep4 => 'Scansiona questo codice con il telefono';

  @override
  String get deskLinkStayConnected => 'Resta connesso';

  @override
  String get deskLinkStayConnectedHint =>
      'Questo computer resta collegato anche dopo la chiusura.';

  @override
  String get deskLinkHelp => 'Serve aiuto per collegarti?';

  @override
  String get deskLinkHelpBody =>
      'Il codice cambia regolarmente. Il telefono deve essere connesso a internet. Puoi disconnettere questo computer in qualsiasi momento dal telefono, in Impostazioni > Dispositivi collegati.';

  @override
  String deskLinkRefreshIn(int seconds) {
    return 'Nuovo codice tra $seconds s';
  }

  @override
  String get deskLinkScanned => 'Codice scansionato';

  @override
  String get deskLinkAwaiting =>
      'Conferma sul telefono per collegare questo computer.';

  @override
  String get deskLinkLinked => 'Collegato';

  @override
  String get deskLinkExpired => 'Il codice è scaduto.';

  @override
  String get deskLinkReload => 'Fai clic per ricaricare il codice';

  @override
  String get deskLinkUnavailableTitle => 'Presto disponibile';

  @override
  String get deskLinkUnavailableBody =>
      'Il collegamento di un computer al tuo account non è ancora disponibile. Per proteggere i tuoi messaggi crittografati, Pokou non ti fa accedere qui via SMS: il telefono non potrebbe più leggerli.';

  @override
  String get deskLinkRejected =>
      'Il collegamento è stato rifiutato sul telefono.';

  @override
  String get deskLinkNetwork =>
      'Connessione impossibile. Controlla la connessione a internet.';

  @override
  String get deskLinkFailed => 'Collegamento non riuscito.';

  @override
  String get deskLinkSimulateScan => 'Simula una scansione (sviluppo)';

  @override
  String get deskLinkOpenDemo => 'Apri la demo';

  @override
  String get deskLinkQrLabel => 'Codice QR per collegare questo computer';

  @override
  String get linkedDevicesConnect => 'Collega un dispositivo';

  @override
  String get linkedDevicesIntro =>
      'Usa Pokou sul computer: apri Pokou sul computer, poi scansiona il codice mostrato.';

  @override
  String get linkedDevicesComputers => 'Computer collegati';

  @override
  String get linkedDevicesNone => 'Nessun computer collegato.';

  @override
  String get linkedDevicesNotReadyTitle => 'Non ancora disponibile';

  @override
  String get linkedDevicesNotReadyBody =>
      'Il collegamento di un computer arriverà presto. Nel frattempo, i tuoi messaggi restano crittografati e leggibili su questo telefono.';

  @override
  String get linkedDevicesPushRow => 'Dispositivi che ricevono le notifiche';

  @override
  String linkedDevicesLastActive(Object date) {
    return 'Attivo il $date';
  }

  @override
  String get linkedDevicesUnlink => 'Disconnetti';

  @override
  String get linkedDevicesUnlinkTitle => 'Disconnettere questo dispositivo?';

  @override
  String linkedDevicesUnlinkBody(Object device) {
    return 'Pokou si chiuderà su «$device». Potrai ricollegarlo scansionando un nuovo codice.';
  }

  @override
  String get linkedDevicesUnlinkFailed =>
      'Impossibile disconnettere questo dispositivo.';

  @override
  String get linkedDevicesScanTitle => 'Scansiona il codice';

  @override
  String get linkedDevicesScanIntro =>
      'Inquadra il codice mostrato sullo schermo del computer.';

  @override
  String get linkedDevicesScanNoCamera =>
      'Fotocamera non disponibile. Consenti l\'accesso alla fotocamera nelle impostazioni del telefono.';

  @override
  String get linkedDevicesNotAPokouCode =>
      'Questo non è un codice di collegamento Pokou.';

  @override
  String get linkedDevicesConfirmTitle => 'Collegare questo dispositivo?';

  @override
  String linkedDevicesConfirmBody(Object device) {
    return '«$device» potrà leggere e inviare messaggi a tuo nome. Scansiona solo un codice mostrato sul TUO computer.';
  }

  @override
  String get linkedDevicesConfirm => 'Collega';

  @override
  String get linkedDevicesLinked => 'Dispositivo collegato.';

  @override
  String get linkedDevicesExpired =>
      'Questo codice è scaduto. Ricaricalo sul computer.';

  @override
  String get linkedDevicesFailed => 'Collegamento non riuscito. Riprova.';

  @override
  String get linkedDevicesDevNote =>
      'Servizio di collegamento fittizio (sviluppo): non viene inviato nulla al server.';

  @override
  String get deskLinkProvisioning => 'Collegamento di questo computer…';

  @override
  String deskLinkSyncing(int count) {
    return 'Recupero dei tuoi messaggi: $count';
  }

  @override
  String get deskLinkPhoneTooOld =>
      'Aggiorna Pokou sul telefono per collegare questo computer.';

  @override
  String get deskLinkTooManyDevices =>
      'Troppi dispositivi collegati. Disconnettine uno dal telefono.';

  @override
  String get deskLinkUnlinkedRevoked =>
      'Questo computer è stato disconnesso dal telefono.';

  @override
  String get deskLinkUnlinkedInactive =>
      'Questo computer è stato disconnesso dopo un lungo periodo di inattività.';

  @override
  String get linkedDevicesNotPrimary =>
      'Solo il telefono principale può collegare un dispositivo.';

  @override
  String get linkedDevicesTooMany =>
      'Troppi dispositivi collegati. Prima disconnettine uno.';

  @override
  String get linkedDevicesMain => 'Telefono principale';

  @override
  String get foldEmptyTitle => 'Scegli una chat';

  @override
  String get foldEmptyBody => 'Si aprirà qui, accanto all\'elenco.';

  @override
  String get griotRewind => 'Indietro di 10 secondi';

  @override
  String get griotForward => 'Avanti di 10 secondi';

  @override
  String get griotPlay => 'Riproduci';

  @override
  String get griotPause => 'Metti in pausa';

  @override
  String get watchTitle => 'Orologio';

  @override
  String get watchConnected => 'Pokou è installato sul tuo orologio';

  @override
  String get watchNotInstalled => 'Installa Pokou sul tuo orologio per usarlo';

  @override
  String get watchSectionContent => 'Contenuto';

  @override
  String get watchShowContent => 'Mostra il contenuto sull\'orologio';

  @override
  String get watchShowContentNote =>
      'Se disattivato, l\'orologio mostra solo nomi, orari e messaggi non letti. Puoi comunque rispondere.';

  @override
  String get watchSectionReplies => 'Risposte rapide';

  @override
  String get watchRepliesNote =>
      'Proposte sull\'orologio e sotto «Rispondi» nelle notifiche.';

  @override
  String get watchReplyAdd => 'Aggiungi una risposta';

  @override
  String get watchReplyEdit => 'Modifica la risposta';

  @override
  String get watchReplyHint => 'La tua risposta';

  @override
  String get watchRepliesReset => 'Ripristina le risposte di Pokou';

  @override
  String get watchSectionData => 'Dati sull\'orologio';

  @override
  String get watchPurge => 'Cancella i dati dell\'orologio';

  @override
  String get watchPurgeConfirm =>
      'Le chat mostrate sull\'orologio verranno cancellate. Torneranno alla prossima sincronizzazione.';

  @override
  String get watchPurgeDone => 'Dati dell\'orologio cancellati';

  @override
  String get watchPrivacyNote =>
      'L\'orologio non ha chiavi: il telefono gli invia i messaggi già decifrati tramite il collegamento sicuro dell\'orologio. Funziona solo con il telefono vicino. I messaggi restano sull\'orologio, protetti dal suo blocco, finché non li cancelli.';

  @override
  String get watchReplyOnMyWay => 'Arrivo';

  @override
  String get watchReplyYes => 'Sì';

  @override
  String get watchReplyNo => 'No';

  @override
  String get watchReplyLater => 'Ti rispondo più tardi';

  @override
  String get watchReplyThanks => 'Grazie!';

  @override
  String get watchReplyCallMe => 'Chiamami';

  @override
  String get watchMessageLocked => '🔒 Apri questo messaggio sul telefono';

  @override
  String get watchViewOnce => '👁 Visualizza una volta';

  @override
  String watchRepliesMax(int count) {
    return 'Al massimo $count risposte';
  }

  @override
  String get shareInTitle => 'Invia a…';

  @override
  String get shareInMyStatus => 'Il mio stato';

  @override
  String get shareInMyStatusSubtitle => 'Pubblica come stato per 24 h';

  @override
  String get shareInGroups => 'Gruppi';

  @override
  String get shareInGroupsBlockedByParent =>
      'I gruppi sono disattivati dal tuo genitore.';

  @override
  String get shareInContactNotToGroup =>
      'Una scheda contatto non va in un gruppo: tutti i membri vedrebbero il numero.';

  @override
  String get shareInChooseHint => 'Scegli fino a 5 chat';

  @override
  String shareInSendTo(String names) {
    return 'Invia a $names';
  }

  @override
  String shareInSentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inviato a $count chat.',
      one: 'Inviato a 1 chat.',
    );
    return '$_temp0';
  }

  @override
  String shareInPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Invio impossibile verso $count chat.',
      one: 'Invio impossibile verso 1 chat.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooLarge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file superano i 25 MB e non verranno inviati.',
      one: '1 file supera i 25 MB e non verrà inviato.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Al massimo 30 file: $count file sono stati esclusi.',
      one: 'Al massimo 30 file: 1 file è stato escluso.',
    );
    return '$_temp0';
  }

  @override
  String get shareInTextTruncated =>
      'Il testo superava i 4000 caratteri ed è stato accorciato.';

  @override
  String get shareInNothingToSend =>
      'Niente da inviare: ogni file supera i 25 MB.';

  @override
  String get shareInCaptionHint => 'Aggiungi una didascalia…';

  @override
  String get shareInMessageHint => 'Scrivi il tuo messaggio…';

  @override
  String get shareInEncryptionBlocked =>
      'Non è stato possibile garantire la crittografia end-to-end per una chat: lì non è stato inviato nulla.';

  @override
  String shareInFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count file',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String shareInContactCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count schede contatto',
      one: '1 scheda contatto',
    );
    return '$_temp0';
  }

  @override
  String get shareInNoContactInCard =>
      'Questa scheda non contiene alcun numero: niente da inviare.';

  @override
  String get shareInNoResults => 'Nessuna chat corrisponde.';

  @override
  String get griotSearchHint => 'Titolo, serie, lingua…';

  @override
  String get griotResumeKicker => 'Riprendi';

  @override
  String griotRemainingMinSec(int minutes, int seconds) {
    return 'Ancora $minutes min $seconds';
  }

  @override
  String griotRemainingMin(int minutes) {
    return 'Ancora $minutes min';
  }

  @override
  String get griotUpNext => 'Da guardare dopo';

  @override
  String get griotNewest => 'Novità';

  @override
  String get griotMyList => 'La mia lista';

  @override
  String get griotSend => 'Invia';

  @override
  String get griotShare => 'Condividi';

  @override
  String get griotNextEpisode => 'Episodio successivo';

  @override
  String griotNextIn(int seconds) {
    return 'Tra $seconds s';
  }

  @override
  String get griotCancel => 'Annulla';

  @override
  String get griotSameSeries => 'Nella stessa serie';

  @override
  String get griotSeeSeries => 'Vedi la serie';

  @override
  String get griotSeen => 'Visto';

  @override
  String griotEpisodeInProgress(String series, int number) {
    return '$series · episodio $number · in corso';
  }

  @override
  String griotEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodi',
      one: '1 episodio',
    );
    return '$_temp0';
  }

  @override
  String griotSeriesLabel(String episodes) {
    return 'Serie · $episodes';
  }

  @override
  String griotResumeEpisode(int number) {
    return 'Riprendi l\'episodio $number';
  }

  @override
  String griotStartEpisode(int number) {
    return 'Guarda l\'episodio $number';
  }

  @override
  String get griotSeriesNote =>
      'Nell\'ordine degli episodi, la riproduzione passa al successivo. «Visto» e il punto in cui eri seguono il tuo account.';

  @override
  String get griotSortFilterTitle => 'Ordina e filtra';

  @override
  String get griotClear => 'Cancella';

  @override
  String get griotSortBy => 'Ordina per';

  @override
  String get griotSortOrder => 'Ordine degli episodi';

  @override
  String get griotSortRecent => 'Più recenti';

  @override
  String get griotSortPopular => 'Più visti';

  @override
  String get griotSortShortest => 'Più brevi';

  @override
  String get griotLanguage => 'Lingua';

  @override
  String get griotAllLanguagesShort => 'Tutte';

  @override
  String get griotAllLanguages => 'Tutte le lingue';

  @override
  String get griotDuration => 'Durata';

  @override
  String get griotDurationShort => 'Meno di 3 min';

  @override
  String get griotDurationMedium => 'Da 3 a 10 min';

  @override
  String get griotDurationLong => 'Più di 10 min';

  @override
  String griotShowEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vedi $count episodi',
      one: 'Vedi 1 episodio',
      zero: 'Nessun episodio',
    );
    return '$_temp0';
  }

  @override
  String get griotFilter => 'Filtra';

  @override
  String griotSearchSeries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serie',
      one: '1 serie',
      zero: 'Nessuna serie',
    );
    return '$_temp0';
  }

  @override
  String griotSearchSummary(String series, String episodes) {
    return '$series e $episodes';
  }

  @override
  String get griotSearchNote =>
      'La ricerca copre titoli, serie, lingue e parole chiave di ogni episodio.';

  @override
  String get griotSearchEmpty => 'Nessun risultato.';

  @override
  String get griotSearchClear => 'Cancella la ricerca';

  @override
  String get griotAddedToList => 'Aggiunto alla mia lista';

  @override
  String get griotRemovedFromList => 'Rimosso dalla mia lista';

  @override
  String griotShareText(String title, String series) {
    return '«$title» · $series, su Griot, le serie Pokou';
  }

  @override
  String get griotActionFailed => 'Impossibile al momento. Riprova.';

  @override
  String griotEpisodeNumber(int number) {
    return 'Episodio $number';
  }

  @override
  String get griotOpenMyList => 'Apri la mia lista';

  @override
  String get griotMyListEmpty =>
      'La tua lista è vuota. Tocca «La mia lista» mentre guardi un episodio per aggiungerlo.';

  @override
  String get medecinServiceName => 'Honam Medico';

  @override
  String get medecinHonamDoctors => 'Honam · medici';

  @override
  String get medecinHomeTitle => 'Honam · Medici';

  @override
  String get medecinBookTitle => 'Prendi appuntamento';

  @override
  String get medecinPrescription => 'Ricetta';

  @override
  String medecinHomeNext(String day, String time) {
    return 'Appuntamento $day · $time';
  }

  @override
  String get medecinSearchHint => 'Medico, specialità o quartiere';

  @override
  String get medecinAroundMe => 'Vicino a me';

  @override
  String get medecinTapSlot => 'Tocca un orario per prenotarlo.';

  @override
  String get medecinNoDoctor => 'Nessun medico trovato qui per ora.';

  @override
  String get medecinNoSlotSoon =>
      'Nessun orario libero nei prossimi 14 giorni.';

  @override
  String get medecinNoSlotThatDay => 'Nessun orario libero quel giorno.';

  @override
  String medecinSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liberi',
      one: '1 libero',
      zero: 'nessuno slot libero',
    );
    return '$_temp0';
  }

  @override
  String medecinDistanceKm(String km) {
    return '$km km';
  }

  @override
  String get medecinLoadFailed =>
      'Impossibile caricare. Controlla la connessione.';

  @override
  String get medecinActionFailed => 'Non ha funzionato. Riprova.';

  @override
  String get medecinSlotTaken =>
      'Questo orario non è più libero. Scegline un altro.';

  @override
  String get medecinTooLate =>
      'A meno di 2 ore dall\'appuntamento, chiama lo studio.';

  @override
  String medecinConsultationPaid(String price) {
    return 'Visita: $price, pagata allo studio';
  }

  @override
  String get medecinOnlineClosed =>
      'Questo studio al momento non accetta prenotazioni online. Chiamalo direttamente.';

  @override
  String get medecinMoveChoose => 'Scegli un altro orario';

  @override
  String get medecinMoveTitle => 'Spostare l\'appuntamento?';

  @override
  String medecinMoveBody(String when) {
    return 'Nuovo appuntamento: $when. Il medico viene avvisato.';
  }

  @override
  String get medecinMoved =>
      'Appuntamento spostato. Il medico è stato avvisato.';

  @override
  String get medecinConfirmTitle => 'Conferma';

  @override
  String get medecinConfirmButton => 'Conferma l\'appuntamento';

  @override
  String get medecinForWhom => 'Per chi?';

  @override
  String get medecinForMe => 'Io';

  @override
  String get medecinForRelative => 'Un familiare';

  @override
  String get medecinRelativeName => 'Nome del tuo familiare';

  @override
  String get medecinRelativeNameNeeded => 'Scrivi il nome del tuo familiare.';

  @override
  String get medecinCabinetSees =>
      'Lo studio vede solo il tuo nome e il tuo numero. Promemoria il giorno prima e 2 ore prima. Nessun pagamento su Pokou: la visita si paga allo studio.';

  @override
  String get medecinConsentTitle => 'Il tuo consenso prima di prenotare';

  @override
  String get medecinConsentBody =>
      'Un appuntamento dal medico può rivelare un\'informazione sulla tua salute. Pokou trasmette allo studio solo ciò che serve all\'appuntamento: il tuo nome (o quello del tuo familiare), il tuo numero, il giorno e l\'ora. Nessun motivo, nessuna cartella clinica. Gli appuntamenti vengono cancellati dopo il periodo previsto dall\'informativa sulla privacy. Puoi revocare il consenso in qualsiasi momento; gli appuntamenti già presi restano.';

  @override
  String get medecinConsentAccept => 'Accetto e prenoto';

  @override
  String get medecinAppointmentTitle => 'Appuntamento';

  @override
  String get medecinBooked => 'È prenotato';

  @override
  String get medecinReminders => 'Promemoria';

  @override
  String get medecinRemindersWhen => 'Il giorno prima e 2 ore prima';

  @override
  String get medecinDirections => 'Indicazioni';

  @override
  String get medecinChangeRule =>
      'Puoi spostare o annullare fino a 2 ore prima, da «I miei appuntamenti».';

  @override
  String get medecinAddToCalendar => 'Aggiungi al mio calendario';

  @override
  String get medecinSeeMyAppointments => 'Vedi i miei appuntamenti';

  @override
  String medecinCalendarTitle(String doctor) {
    return 'Appuntamento · $doctor';
  }

  @override
  String get medecinMyAppointments => 'I miei appuntamenti';

  @override
  String get medecinUpcoming => 'In arrivo';

  @override
  String get medecinPast => 'Passati';

  @override
  String get medecinNoUpcoming => 'Nessun appuntamento in arrivo.';

  @override
  String get medecinStatusBooked => 'Prenotato';

  @override
  String get medecinStatusCancelledByYou => 'Annullato da te';

  @override
  String get medecinStatusCancelledByPatient => 'Annullato dal paziente';

  @override
  String get medecinStatusCancelledByCabinet => 'Annullato dallo studio';

  @override
  String get medecinStatusNoShow => 'Assente';

  @override
  String medecinForName(String name) {
    return 'per $name';
  }

  @override
  String get medecinMove => 'Sposta';

  @override
  String get medecinCancelAction => 'Annulla';

  @override
  String get medecinKeep => 'Mantieni';

  @override
  String get medecinCancelTitle => 'Annullare l\'appuntamento?';

  @override
  String get medecinCancelBody =>
      'L\'orario torna libero e il medico viene avvisato.';

  @override
  String get medecinCancelled => 'Appuntamento annullato.';

  @override
  String get medecinBookAgain => 'Riprenota';

  @override
  String medecinInProgressTitle(String doctor) {
    return 'Medico · $doctor';
  }

  @override
  String get medecinTilePharmacy => 'Farmacia';

  @override
  String get medecinTilePharmacySub => 'Invia una ricetta';

  @override
  String get medecinTileDoctor => 'Medico';

  @override
  String get medecinTileDoctorSub => 'Prendi un appuntamento';

  @override
  String get medecinTileDelivery => 'Consegna';

  @override
  String get medecinTileDeliverySub => 'Fai consegnare un pacco';

  @override
  String get medecinAgendaToday => 'La mia agenda · oggi';

  @override
  String get medecinOpen => 'Apri';

  @override
  String get medecinNoNextToday => 'Nessun altro appuntamento oggi';

  @override
  String medecinNextAt(String time, String name) {
    return 'Prossimo: $time · $name';
  }

  @override
  String get medecinPatient => 'Paziente';

  @override
  String get medecinLoading => 'Caricamento…';

  @override
  String medecinAppointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appuntamenti',
      one: '1 appuntamento',
      zero: 'nessun appuntamento',
    );
    return '$_temp0';
  }

  @override
  String medecinFreeSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orari liberi',
      one: '1 orario libero',
      zero: 'nessun orario libero',
    );
    return '$_temp0';
  }

  @override
  String medecinNewOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nuovi su Pokou',
      one: '1 nuovo su Pokou',
    );
    return '$_temp0';
  }

  @override
  String get medecinSpaceTitle => 'Spazio medico';

  @override
  String get medecinSpaceSub =>
      'Pokou certificato Pro · Salute · la tua agenda';

  @override
  String get medecinMyAgenda => 'La mia agenda';

  @override
  String medecinSubOffered(String date) {
    return 'La tua agenda è offerta fino al $date.';
  }

  @override
  String medecinSubActive(String date) {
    return 'Abbonamento attivo fino al $date.';
  }

  @override
  String get medecinSubLate =>
      'Il tuo abbonamento è scaduto: il tuo commerciale Pokou ti invierà il link di pagamento.';

  @override
  String get medecinOpenAgendaTitle => 'Apri la mia agenda';

  @override
  String medecinWithCommercial(String name) {
    return 'Con $name, il tuo commerciale Pokou';
  }

  @override
  String get medecinOpenAgendaIntro =>
      'Il tuo commerciale Pokou apre la tua agenda con te, allo studio. Lo spazio medico appare solo sugli account verificati.';

  @override
  String get medecinOrdreNumber => 'Numero di iscrizione all\'Ordine';

  @override
  String medecinOrdreSeen(String name) {
    return 'Tessera dell\'Ordine vista da $name · Pokou certificato Pro · Salute';
  }

  @override
  String get medecinSpecialtyLabel => 'Specialità';

  @override
  String get medecinCabinetAddress => 'Indirizzo dello studio';

  @override
  String get medecinConsultationPrice => 'Prezzo della visita';

  @override
  String get medecinPriceHelp => 'Mostrato ai pazienti, pagato allo studio.';

  @override
  String get medecinHoursTitle => 'I miei orari';

  @override
  String get medecinDaysAndHours => 'Giorni e orari';

  @override
  String get medecinClosed => 'Chiuso';

  @override
  String get medecinAddRange => 'Aggiungi una fascia';

  @override
  String get medecinOnlineBooking => 'Prenotazione online';

  @override
  String get medecinSlotDuration => 'Durata di una visita';

  @override
  String medecinMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get medecinBookUntil => 'Prenotare fino a';

  @override
  String get medecinCutoffNone => 'Fino all\'ora stessa';

  @override
  String medecinCutoffHours(int hours) {
    return '$hours h prima';
  }

  @override
  String medecinCutoffMinutes(int minutes) {
    return '$minutes min prima';
  }

  @override
  String get medecinHoursSaved => 'Orari salvati.';

  @override
  String get medecinHoursInvalid =>
      'Controlla i tuoi orari: alcune fasce si sovrappongono o sono vuote.';

  @override
  String get medecinMonday => 'Lunedì';

  @override
  String get medecinTuesday => 'Martedì';

  @override
  String get medecinWednesday => 'Mercoledì';

  @override
  String get medecinThursday => 'Giovedì';

  @override
  String get medecinFriday => 'Venerdì';

  @override
  String get medecinSaturday => 'Sabato';

  @override
  String get medecinSunday => 'Domenica';

  @override
  String get medecinAddAbsence => 'Aggiungi un\'assenza';

  @override
  String get medecinAbsenceHelp =>
      'Ferie, formazione: gli orari si chiudono e i pazienti già prenotati vengono avvisati.';

  @override
  String get medecinAbsenceLabel => 'Motivo dell\'assenza (solo per te)';

  @override
  String medecinAbsenceCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Assenza salvata: $count pazienti avvisati.',
      one: 'Assenza salvata: 1 paziente avvisato.',
    );
    return '$_temp0';
  }

  @override
  String get medecinBlockMoment => 'Blocca un momento';

  @override
  String get medecinBlockHelp =>
      'Visita a domicilio, riunione: questo momento non si prenota più online.';

  @override
  String get medecinBlockLabel => 'Cosa vuoi leggere nella tua agenda';

  @override
  String get medecinBlockSaved => 'Momento bloccato.';

  @override
  String get medecinBlockConflict =>
      'C\'è un appuntamento in quel momento: spostalo o annullalo prima.';

  @override
  String get medecinFrom => 'Dal';

  @override
  String get medecinTo => 'Al';

  @override
  String get medecinUnblockTitle => 'Liberare questo momento?';

  @override
  String get medecinUnblock => 'Libera';

  @override
  String get medecinAddAppointment => 'Aggiungi un appuntamento';

  @override
  String get medecinAppointmentAdded => 'Appuntamento aggiunto.';

  @override
  String get medecinPatientName => 'Nome del paziente';

  @override
  String get medecinPatientPhoneOptional => 'Numero (facoltativo)';

  @override
  String get medecinPickDate => 'Scegli un giorno';

  @override
  String get medecinPreviousWeek => 'Settimana precedente';

  @override
  String get medecinNextWeek => 'Settimana successiva';

  @override
  String get medecinClosedDay => 'Studio chiuso quel giorno.';

  @override
  String get medecinFree => 'Libero';

  @override
  String get medecinBookableOnline => 'Prenotabile online';

  @override
  String get medecinNotBookable => 'Non più prenotabile online';

  @override
  String get medecinBlocked => 'Bloccato';

  @override
  String get medecinBlockedSub => 'Momento bloccato';

  @override
  String get medecinTakenByPhone => 'Preso al telefono';

  @override
  String get medecinBookedOnPokou => 'Prenotato su Pokou';

  @override
  String get medecinBookedOnPokouNew => 'Prenotato su Pokou · nuovo';

  @override
  String get medecinBookedFirstVisit => 'Prenotato su Pokou · prima visita';

  @override
  String get medecinWrite => 'Scrivi';

  @override
  String get medecinWriteSub => 'In una chat Pokou';

  @override
  String get medecinCall => 'Chiama';

  @override
  String get medecinCallSub => 'Tramite Pokou, senza vedere il suo numero';

  @override
  String medecinMoveSub(String name) {
    return '$name viene avvisato del nuovo orario';
  }

  @override
  String medecinCancelSub(String name) {
    return '$name viene avvisato subito';
  }

  @override
  String get medecinDoctorCancelBody =>
      'Il paziente viene avvisato subito e può riprenotare.';

  @override
  String get medecinAbsent => 'Assente';

  @override
  String get medecinAbsentSub => 'Da segnare dopo l\'ora dell\'appuntamento';

  @override
  String get medecinEachChangeSent =>
      'Ogni modifica viene inviata al paziente da Pokou. Nessun dato medico su Pokou.';

  @override
  String get medecinPatientWarned => 'Fatto: il paziente è stato avvisato.';

  @override
  String medecinWeekOf(String date) {
    return 'Settimana del $date';
  }

  @override
  String get medecinPickAppointment => 'Tocca un appuntamento per vederlo qui.';

  @override
  String get medecinMenuAgenda => 'Agenda';

  @override
  String get medecinMenuAppointments => 'Appuntamenti';

  @override
  String get medecinMenuAccount => 'Account';

  @override
  String get medecinOnlineOpen => 'Prenotazione online aperta';

  @override
  String get medecinOnlineClosedShort => 'Prenotazione online chiusa';

  @override
  String medecinUntilCutoff(int hours) {
    return 'Fino a $hours h prima dell\'orario';
  }

  @override
  String get medecinLegendPokou => 'Pokou';

  @override
  String get medecinLegendPhone => 'Telefono';

  @override
  String get medecinSpecGeneralist => 'Medico di base';

  @override
  String get medecinSpecPediatrician => 'Pediatra';

  @override
  String get medecinSpecGynecologist => 'Ginecologo';

  @override
  String get medecinSpecDentist => 'Dentista';

  @override
  String get medecinSpecOphthalmologist => 'Oculista';

  @override
  String get medecinSpecCardiologist => 'Cardiologo';

  @override
  String get medecinSpecDermatologist => 'Dermatologo';

  @override
  String get medecinSpecEnt => 'Otorino';

  @override
  String get medecinSpecOther => 'Altra specialità';

  @override
  String get tindaAcceptParcel => 'Accetto questo pacco';

  @override
  String get tindaAccepted =>
      'Pacco accettato: il mittente paga il peso esatto.';

  @override
  String get tindaActionFailed => 'Non ha funzionato. Riprova.';

  @override
  String get tindaAddTicket => 'Aggiungi il mio biglietto aereo';

  @override
  String get tindaAirlineAllows =>
      'La mia compagnia mi consente questi bagagli';

  @override
  String get tindaAlertCreated =>
      'Avviso creato: ti avvisiamo appena un viaggiatore pubblica questa tratta.';

  @override
  String get tindaAlertPrompt => 'Nessun volo alla tua data? Crea un avviso';

  @override
  String get tindaAlertPromptSub =>
      'Ti avvisiamo appena un viaggiatore pubblica questa tratta';

  @override
  String get tindaAll => 'Tutti';

  @override
  String tindaAllCount(int n) {
    return 'Tutti · $n';
  }

  @override
  String get tindaAlreadyCertified => 'Sei già Pokou certificato';

  @override
  String get tindaArrivalHandover => 'Consegna all\'arrivo';

  @override
  String get tindaArrivalHandoverHint => 'Lomé, Bè · 20 dic.';

  @override
  String get tindaArriveBefore => 'Arrivo desiderato entro il';

  @override
  String tindaArriveBeforeShort(String a) {
    return 'Arrivo entro il $a';
  }

  @override
  String get tindaAtHandover => 'Alla consegna';

  @override
  String tindaAvailableKg(String a) {
    return 'Su $a disponibili.';
  }

  @override
  String get tindaBackToOffer => 'Torna alla mia offerta';

  @override
  String get tindaBadgeActive =>
      'Il tuo badge Viaggiatore è attivo per il mese del viaggio.';

  @override
  String get tindaBadgeActiveFlight =>
      'Pokou certifié Viaggiatore · attivo · volo verificato';

  @override
  String get tindaBadgeAwaitingPayment =>
      'Il biglietto è verificato. Il badge si attiva appena il mese del viaggio è saldato.';

  @override
  String get tindaBadgeInactive => 'Pokou certifié Viaggiatore · non attivo';

  @override
  String get tindaBadgeInactiveSub => 'Si attiva per il mese del viaggio';

  @override
  String get tindaBadgeName => 'Pokou certifié Viaggiatore';

  @override
  String get tindaBadgeSubtitle => 'Tinda · vendita di chili';

  @override
  String get tindaBadgeTitle => 'Badge Viaggiatore';

  @override
  String get tindaBeforePublish => 'Prima di pubblicare';

  @override
  String get tindaBoat => 'Nave';

  @override
  String get tindaBoatDelay => '45-60 giorni';

  @override
  String get tindaBoatPerM3 => 'Nave · prezzo al m³';

  @override
  String get tindaBook => 'Prenota';

  @override
  String tindaBookAbout(String a) {
    return 'Prenota · circa $a';
  }

  @override
  String tindaBookKilosCta(String a, String b) {
    return 'Prenota $a · $b';
  }

  @override
  String get tindaBookKilosSubtitle => 'Da un viaggiatore con volo verificato';

  @override
  String get tindaBookKilosTitle => 'Prenota chili';

  @override
  String get tindaBookTitle => 'Prenota';

  @override
  String get tindaBooked => 'È prenotato';

  @override
  String tindaBookedAt(String a) {
    return 'Prenotato da $a';
  }

  @override
  String tindaBookedBanner(String a, String b) {
    return 'Prenotato · $a da $b';
  }

  @override
  String tindaBookedWith(String a) {
    return 'Prenotato da $a';
  }

  @override
  String get tindaC1 => 'Sei responsabile di ciò che trasporti';

  @override
  String get tindaC1Sub =>
      'Davanti alla compagnia e alle dogane, alla partenza e all\'arrivo';

  @override
  String get tindaC2 => 'Apri e controlli ogni pacco';

  @override
  String get tindaC2Sub => 'Rifiuta ogni pacco chiuso, sigillato o dubbio';

  @override
  String get tindaC3 => 'Nessun oggetto vietato';

  @override
  String get tindaC3Sub =>
      'Contanti, armi, droghe, prodotti infiammabili, contraffazioni';

  @override
  String get tindaC4 => 'I tuoi chili restano nella franchigia';

  @override
  String get tindaC4Sub => 'L\'eccedenza bagaglio è a tuo carico';

  @override
  String get tindaC5 => 'Dichiari la merce in dogana';

  @override
  String get tindaC5Sub =>
      'I pacchi destinati alla vendita si dichiarano all\'arrivo';

  @override
  String get tindaC6 => 'Consegni ogni pacco al destinatario giusto';

  @override
  String get tindaC6Sub => 'Con il suo codice, mai a qualcun altro';

  @override
  String get tindaC7 => 'Se non parti, avvisi subito';

  @override
  String get tindaC7Sub => 'I clienti sono rimborsati, tu paghi le spese Pokou';

  @override
  String get tindaCancelTrip => 'Il mio viaggio non si fa';

  @override
  String get tindaCancelTripBody =>
      'Ogni cliente è rimborsato per intero. Paghi le spese di pagamento dei rimborsi prima del prossimo viaggio; se si ripete, il badge viene sospeso.';

  @override
  String get tindaCard => 'Carta bancaria';

  @override
  String get tindaCardSub => 'Visa, Mastercard';

  @override
  String get tindaCarriers => 'Trasportatori';

  @override
  String get tindaCatClothing => 'Abbigliamento';

  @override
  String get tindaCatCosmetics => 'Cosmetici';

  @override
  String get tindaCatElectronics => 'Elettronica';

  @override
  String get tindaCatFood => 'Alimentari';

  @override
  String get tindaCatOther => 'Altro';

  @override
  String get tindaCatShoes => 'Scarpe';

  @override
  String get tindaCertifiedActive => 'Il tuo badge Pokou certificato è attivo';

  @override
  String get tindaCertifiedActiveCanBook =>
      'Il tuo badge Pokou certificato è attivo: puoi prenotare';

  @override
  String get tindaCertifiedContinues =>
      'Il badge Pokou certificato resta come prima (nome verificato, modalità prova).';

  @override
  String get tindaCertifiedIdentityOk =>
      'Pokou certificato · attivo · identità verificata';

  @override
  String get tindaCertifiedInactive => 'Pokou certificato · non attivo';

  @override
  String get tindaCertifiedInactiveSub =>
      'Il tuo account non ha ancora il badge';

  @override
  String get tindaChecksRequired =>
      'Spunta le due caselle prima di continuare.';

  @override
  String get tindaChipPaid => 'Pagato';

  @override
  String get tindaChipToDeposit => 'Da consegnare';

  @override
  String get tindaChipToPay => 'Da pagare';

  @override
  String get tindaClearFilters => 'Cancella i filtri';

  @override
  String get tindaCodeScanned => 'Codice scansionato';

  @override
  String get tindaCodeValidated => 'Codice di consegna convalidato';

  @override
  String get tindaCommission12 => 'Commissione Pokou 12% IVA esclusa';

  @override
  String get tindaCommissionVat => 'IVA sulla commissione';

  @override
  String get tindaCommitmentsAccept =>
      'Ho letto questi impegni e li rispetto. Una violazione può sospendere il mio badge Viaggiatore.';

  @override
  String get tindaCommitmentsIntro =>
      'Questi pacchi viaggiano a tuo nome. Leggi i tuoi impegni prima di pubblicare.';

  @override
  String get tindaCommitmentsSubtitle => 'I tuoi impegni di viaggiatore';

  @override
  String get tindaContentAndValue => 'Contenuto e valore';

  @override
  String get tindaContentHint => 'Vestiti, scarpe';

  @override
  String get tindaContentPhoto =>
      'Foto del contenuto, pacco aperto (modalità prova)';

  @override
  String get tindaContentPhotoOk =>
      'Foto scattata, conservata in modalità prova';

  @override
  String get tindaContest => 'Contesta la pesatura';

  @override
  String get tindaContestHint => 'Cosa non va';

  @override
  String get tindaContestSent =>
      'Contestazione inviata: il supporto decide con la foto datata.';

  @override
  String get tindaContinue => 'Continua';

  @override
  String get tindaCustomsProvision => 'Deposito doganale';

  @override
  String tindaCustomsProvisionBuyer(String a) {
    return '$a l\'ha attivato sull\'offerta. Stimato per categoria, gli viene versato sulla ricevuta doganale; la differenza ti è rimborsata o richiesta.';
  }

  @override
  String tindaCustomsProvisionTraveler(String a) {
    return 'Attivato sulla tua offerta: versato da $a, ti viene girato sulla ricevuta.';
  }

  @override
  String get tindaCustomsReceipt => 'Ricevuta doganale';

  @override
  String get tindaCustomsSwitchSub =>
      'Per merce da vendere, la versa il mittente; ti viene girata sulla ricevuta.';

  @override
  String tindaDeclared(String a, String b) {
    return '$a · dichiarato $b';
  }

  @override
  String tindaDeliveryAt(String a) {
    return 'Consegna a $a';
  }

  @override
  String tindaDepositBefore(String a, String b) {
    return 'Consegna entro il $a · $b';
  }

  @override
  String tindaDepositInfo(String a) {
    return 'Alla consegna, $a pesa e fotografa il pacco. Poi ricevi l\'importo esatto da pagare in Pokou.';
  }

  @override
  String tindaDepositLine(String a, String b) {
    return 'Consegne fino al $a · arrivo verso il $b';
  }

  @override
  String tindaDropBefore(String a) {
    return 'Consegna il pacco entro il $a.';
  }

  @override
  String get tindaEnterRecipientCode => 'Codice del destinatario';

  @override
  String tindaEscrowCarrier(String a) {
    return 'Il prestatore di pagamento custodisce il denaro e lo versa a $a alla partenza. Se il pacco non parte, sei rimborsato.';
  }

  @override
  String tindaEscrowTraveler(String a) {
    return 'Il prestatore custodisce il denaro fino al codice dato a $a, poi lo versa al viaggiatore.';
  }

  @override
  String get tindaEstimatedWeight => 'Peso stimato';

  @override
  String get tindaFillForm => 'Compila i campi richiesti.';

  @override
  String get tindaFiltersSubtitle => 'Data, peso, trasportatore';

  @override
  String get tindaFiltersTitle => 'Trova un trasporto';

  @override
  String get tindaFinalPriceHint =>
      'Il prezzo finale dipende dalla pesatura alla consegna.';

  @override
  String get tindaFlightDate => 'Data del volo';

  @override
  String tindaFlightLine(String a, String b) {
    return 'Volo del $a · $b disponibili';
  }

  @override
  String get tindaFlightNumber => 'Numero del volo';

  @override
  String get tindaFrom => 'Partenza';

  @override
  String get tindaGoodsCategory => 'Categoria della merce';

  @override
  String get tindaGoodsDeclare => 'Merce da vendere: la dichiaro all\'arrivo';

  @override
  String get tindaGoodsForSale => 'Merce da vendere: sarà dichiarata in dogana';

  @override
  String get tindaHandOver => 'Consegna';

  @override
  String tindaHandedTo(String a) {
    return 'Pacco consegnato a $a';
  }

  @override
  String tindaHandoverAt(String a) {
    return 'Consegna a $a';
  }

  @override
  String get tindaHandoverPlace => 'Consegna dei pacchi';

  @override
  String get tindaHandoverPlaceHint => 'Massy (91)';

  @override
  String get tindaHandoverUntil => 'Fino al…';

  @override
  String tindaHandoverUntilDate(String a) {
    return 'Fino al $a';
  }

  @override
  String tindaHeldUntilHandover(String a, String b) {
    return '$a · custodito dal prestatore fino alla consegna · pagato da $b';
  }

  @override
  String get tindaHonamDelivery => 'Consegna Honam a domicilio';

  @override
  String get tindaHonamDeliverySub =>
      'Pagata all\'arrivo, in base alla distanza';

  @override
  String get tindaHowItWorks => 'Come funziona';

  @override
  String get tindaK1Body =>
      'Per affidare un pacco a un viaggiatore, la tua identità deve essere verificata.';

  @override
  String get tindaK1R1 => 'Il viaggiatore sa chi sei';

  @override
  String get tindaK1R1Sub => 'Nome verificato da Pokou, come il suo';

  @override
  String get tindaK1R2 => 'Il pacco è controllato davanti a te';

  @override
  String get tindaK1R2Sub => 'Aperto, pesato e fotografato alla consegna';

  @override
  String get tindaK1R3 => 'Il tuo denaro è protetto';

  @override
  String get tindaK1R3Sub =>
      'Versato al viaggiatore solo alla consegna all\'arrivo';

  @override
  String get tindaK1Title => 'Riservato agli account certificati';

  @override
  String tindaK2bStep1(String a) {
    return '$a scansiona il tuo codice';
  }

  @override
  String get tindaK2bStep1Sub => 'La prenotazione si apre sul suo telefono';

  @override
  String get tindaK2bStep2 => 'Apre e pesa il pacco davanti a te';

  @override
  String get tindaK2bStep2Sub =>
      'Foto del contenuto, conservata in modalità prova';

  @override
  String get tindaK2bStep3 => 'Paghi il peso esatto in Pokou';

  @override
  String tindaK2bStep3Sub(String a) {
    return 'Il prestatore custodisce il denaro fino a $a';
  }

  @override
  String tindaK2bStep4(String a, String b) {
    return '$a dà il suo codice a $b';
  }

  @override
  String tindaK2bStep4Sub(String a) {
    return '$a viene pagato in quel momento';
  }

  @override
  String get tindaK3Body =>
      'Per trasportare pacchi a pagamento serve il badge Pokou certificato Viaggiatore.';

  @override
  String get tindaK3R1 => 'I tuoi clienti sanno chi sei';

  @override
  String get tindaK3R1Sub => 'Nome e volo verificati sull\'offerta';

  @override
  String get tindaK3R2 => 'Vedi ogni pacco';

  @override
  String get tindaK3R2Sub => 'Aperto e pesato davanti a te prima di accettarlo';

  @override
  String get tindaK3R3 => 'Sei pagato alla consegna';

  @override
  String get tindaK3R3Sub =>
      'Meno il 12% di commissione IVA esclusa e le spese di pagamento';

  @override
  String get tindaK3Title => 'Vendi i tuoi chili';

  @override
  String get tindaK3bBody =>
      'Per vendere i tuoi chili nel mese del viaggio. Senza impegno, senza documenti d\'impresa.';

  @override
  String get tindaK3bR1 => 'Nome e volo verificati';

  @override
  String get tindaK3bR1Sub => 'Mostrati sulla tua offerta di chili';

  @override
  String get tindaK3bR2 => 'I tuoi chili su Tinda';

  @override
  String get tindaK3bR2Sub => 'Visibili agli acquirenti certificati';

  @override
  String get tindaK3bR3 => 'Pagamento protetto';

  @override
  String get tindaK3bR3Sub => 'Versato alla consegna, con il codice';

  @override
  String get tindaK3cBody =>
      'Si aggiunge al tuo Pokou certificato nel mese del viaggio, poi si ferma da solo.';

  @override
  String get tindaK3cTitle => 'Aggiungi il badge Viaggiatore';

  @override
  String get tindaK4Info =>
      'Sei pagato quando il destinatario ti dà il codice, meno il 12% di commissione IVA esclusa (minimo 2,10 € a pacco), la sua IVA e le spese di pagamento. Se non parti, i clienti sono rimborsati e paghi le spese Pokou prima del prossimo viaggio.';

  @override
  String get tindaK7AdTitle => 'Titolo dell\'annuncio';

  @override
  String get tindaK7Body =>
      'Assimé non accetta annunci di chili o di spazio in valigia. Su Tinda ogni pacco è aperto e pesato davanti a te, e sei pagato alla consegna.';

  @override
  String get tindaK7Cta => 'Vendi i miei chili su Tinda';

  @override
  String get tindaK7Edit => 'Modifica il mio annuncio';

  @override
  String get tindaK7NewAd => 'Nuovo annuncio';

  @override
  String get tindaK7Subtitle => 'Assimé · annunci';

  @override
  String get tindaK7Title => 'I chili si vendono su Tinda';

  @override
  String get tindaKgHint => 'kg';

  @override
  String get tindaKilosBetweenTravelers => 'Vendita di chili tra viaggiatori';

  @override
  String get tindaKilosSold => 'Tinda · i tuoi chili venduti';

  @override
  String tindaKilosSummary(String a, String b, String c) {
    return '$a prenotati su $b · $c al kg';
  }

  @override
  String get tindaKilosToBook => 'Chili da prenotare';

  @override
  String get tindaKilosToSell => 'Chili da vendere';

  @override
  String get tindaLater => 'Più tardi';

  @override
  String get tindaLoadFailed =>
      'Impossibile caricare. Controlla la connessione.';

  @override
  String get tindaMobileMoney => 'Conto Mobile Money';

  @override
  String get tindaMobileMoneySub => 'T-Money, Flooz, Orange Money, Wave…';

  @override
  String get tindaMyKilos => 'I miei chili';

  @override
  String get tindaMyParcels => 'I miei pacchi';

  @override
  String get tindaNoForbidden => 'Nessun oggetto vietato';

  @override
  String get tindaNoOffers => 'Nessuna offerta su questa tratta per ora.';

  @override
  String get tindaNoParcels => 'Nessun pacco per ora.';

  @override
  String get tindaNotCarrier =>
      'Pokou mette in contatto: non è un trasportatore.';

  @override
  String get tindaOnArrival => 'All\'arrivo';

  @override
  String get tindaOpenEach => 'Apro e controllo ogni pacco prima di accettarlo';

  @override
  String tindaPaidBy(String a) {
    return 'Pagato da $a';
  }

  @override
  String get tindaPaidToYou => 'Versato a te';

  @override
  String tindaParcelFor(String a) {
    return 'Pacco per $a';
  }

  @override
  String tindaParcelForName(String a) {
    return 'Pacco per $a';
  }

  @override
  String tindaParcelOf(String a) {
    return 'Pacco di $a';
  }

  @override
  String get tindaParcelWeight => 'Peso del tuo pacco';

  @override
  String get tindaPassengerName => 'Nome sul biglietto';

  @override
  String get tindaPassengerNameHint => 'Come sul documento d\'identità';

  @override
  String tindaPayCta(String a) {
    return 'Paga $a';
  }

  @override
  String get tindaPayFailed => 'Impossibile aprire il pagamento. Riprova.';

  @override
  String get tindaPayTitle => 'Paga il trasporto';

  @override
  String get tindaPayWith => 'Paga con';

  @override
  String tindaPayWithAppStore(String a) {
    return 'Paga con l\'App Store · $a';
  }

  @override
  String get tindaPaymentFees => 'Spese di pagamento';

  @override
  String tindaPayoutInfo(String a) {
    return 'Le spese di pagamento dipendono dal metodo scelto da $a. Il prestatore ti versa l\'importo.';
  }

  @override
  String get tindaPerKg => 'al kg';

  @override
  String get tindaPerM3 => 'al m³';

  @override
  String tindaPhotoTaken(String a) {
    return 'Foto scattata il $a';
  }

  @override
  String tindaPickupAgency(String a) {
    return 'Ritiro all\'agenzia di $a';
  }

  @override
  String get tindaPickupShort => 'Ritiro in agenzia';

  @override
  String get tindaPlane => 'Aereo';

  @override
  String get tindaPlaneDelay => '7-12 giorni';

  @override
  String get tindaPlanePerKg => 'Aereo · prezzo al kg';

  @override
  String get tindaPledgeNoForbidden =>
      'Il mio pacco non contiene oggetti vietati';

  @override
  String tindaPledgeOpen(String a) {
    return 'Il pacco resta aperto fino alla consegna a $a';
  }

  @override
  String get tindaPlusSub => 'Pacchi verso casa';

  @override
  String get tindaPrice => 'Prezzo';

  @override
  String tindaPricePerKgHint(String a) {
    return '$a al kg';
  }

  @override
  String tindaPricePerM3Hint(String a) {
    return '$a al m³';
  }

  @override
  String get tindaProAddLine => 'Aggiungi';

  @override
  String get tindaProAmountSent => 'Importo inviato al cliente.';

  @override
  String get tindaProArrivalAbout => 'Arrivo verso';

  @override
  String get tindaProArrivalAgency => 'Agenzia all\'arrivo';

  @override
  String get tindaProCapacity => 'Capacità';

  @override
  String tindaProCardSub(String a) {
    return 'Pokou certificato Pro · Trasporto · $a';
  }

  @override
  String get tindaProClientMessage => 'Messaggio ai clienti (facoltativo)';

  @override
  String get tindaProClientMessageHint =>
      'Volo partito alle 23:40, arrivo il 29.';

  @override
  String get tindaProCommission => 'Commissione Pokou · 8% per pacco pagato';

  @override
  String get tindaProCommissionSub =>
      'Spese di pagamento escluse · trattenuta alla partenza del pacco';

  @override
  String get tindaProDeparture => 'Partenza';

  @override
  String tindaProDepartureOf(String a) {
    return 'Partenza del $a';
  }

  @override
  String get tindaProDepositEnd => 'Fine consegne';

  @override
  String get tindaProDepositPoint => 'Punto di consegna';

  @override
  String tindaProDepositedOf(int n, int m) {
    return '$n pacchi · $m consegnati';
  }

  @override
  String get tindaProLine => 'Linea';

  @override
  String get tindaProLines => 'Linee servite';

  @override
  String get tindaProNewDeparture => 'Nuova partenza';

  @override
  String get tindaProNoBooking => 'Nessuna prenotazione.';

  @override
  String get tindaProNoDeparture => 'Nessuna partenza pubblicata.';

  @override
  String get tindaProNoMoreCalls =>
      'Basta chiamate per sapere dov\'è il pacco: ognuno vede la tappa in Pokou.';

  @override
  String tindaProNotified(int n) {
    return '$n clienti avvisati.';
  }

  @override
  String get tindaProOpenIntro =>
      'Tinda Pro si apre solo con un commerciale Pokou, per le società di trasporto registrate. Lo spazio compare solo sul tuo account.';

  @override
  String get tindaProOpenTitle => 'Apri Tinda Pro';

  @override
  String get tindaProOpenedVerified => 'Pacco aperto e contenuto verificato';

  @override
  String tindaProPaidInPokou(String a) {
    return 'Pagato da $a in Pokou';
  }

  @override
  String tindaProParcelCode(String a) {
    return 'Pacco $a';
  }

  @override
  String get tindaProParcelPhoto => 'Foto del pacco (inviata al cliente)';

  @override
  String get tindaProParcelPhotoOk => 'Foto del pacco · inviata al cliente';

  @override
  String tindaProParcelsCount(int n) {
    return '$n pacchi';
  }

  @override
  String get tindaProPickParcel => 'Scansiona o scegli un pacco da pesare.';

  @override
  String get tindaProPublish => 'Pubblica la partenza';

  @override
  String tindaProReservedOf(String a, String b) {
    return '$a prenotati su $b';
  }

  @override
  String get tindaProScan => 'Scansiona un pacco';

  @override
  String tindaProScannedAt(String a) {
    return 'Scansionato al punto di $a';
  }

  @override
  String tindaProSendAmount(String a) {
    return 'Invia l\'importo a $a';
  }

  @override
  String get tindaProSpace => 'Spazio Tinda Pro';

  @override
  String tindaProStageArrived(String a) {
    return 'Arrivato a $a';
  }

  @override
  String tindaProStageDeparted(String a) {
    return 'Partito da $a';
  }

  @override
  String tindaProStageDepartedSub(String a) {
    return 'Il pagamento dei pacchi è versato a $a';
  }

  @override
  String get tindaProStageIntro =>
      'Scegli la tappa raggiunta dalla partenza. Tutti i clienti e i destinatari sono avvisati insieme.';

  @override
  String get tindaProStageReady => 'Pronto per il ritiro in agenzia';

  @override
  String get tindaProStageReadySub => 'I destinatari ricevono il loro codice';

  @override
  String get tindaProUpdateDeparture => 'Aggiorna la partenza';

  @override
  String get tindaProUpdateStatus => 'Aggiorna lo stato';

  @override
  String get tindaProValidateOpening => 'Conferma l\'apertura';

  @override
  String get tindaProVolume => 'Volume';

  @override
  String get tindaProVolumeHint =>
      'Prezzo al m³ del volume misurato alla consegna.';

  @override
  String get tindaProVolumetric => 'Peso volumetrico (kg, facoltativo)';

  @override
  String tindaProWarnClients(int n) {
    return 'Avvisa i $n clienti';
  }

  @override
  String get tindaProWeighingNow => 'Pesatura in corso';

  @override
  String get tindaProWeightHint =>
      'Peso reale o volumetrico, il più alto dei due.';

  @override
  String get tindaProWithRep => 'Con il tuo commerciale Pokou';

  @override
  String tindaProWithRepName(String a) {
    return 'Con $a, il tuo commerciale Pokou';
  }

  @override
  String get tindaPublishKilos => 'Pubblica i miei chili';

  @override
  String get tindaPublished => 'I tuoi chili sono online.';

  @override
  String tindaRate(String a) {
    return 'Valuta $a';
  }

  @override
  String tindaReceiptAmount(String a) {
    return 'Importo della ricevuta ($a)';
  }

  @override
  String get tindaReceiptSent =>
      'Ricevuta inviata: il deposito ti viene girato dopo la verifica.';

  @override
  String get tindaReceived => 'Per te';

  @override
  String get tindaRecipient => 'Destinatario';

  @override
  String tindaRecipientAt(String a) {
    return 'Destinatario a $a';
  }

  @override
  String tindaRecipientCode(String a) {
    return 'Codice di consegna: $a';
  }

  @override
  String get tindaRecipientCodeHint =>
      'Dallo solo quando hai il pacco in mano.';

  @override
  String tindaRecipientCodeSender(String a) {
    return 'Giralo a $a: lo dà alla consegna, e solo allora.';
  }

  @override
  String get tindaRecipientFollows =>
      'Il destinatario segue il pacco in Pokou se ha un account.';

  @override
  String get tindaRecipientName => 'Nome del destinatario';

  @override
  String get tindaRecipientPhone => 'Il suo numero (facoltativo)';

  @override
  String get tindaRefuseParcel => 'Rifiuta il pacco';

  @override
  String get tindaRefusedAtDeposit => 'Rifiutato alla consegna';

  @override
  String get tindaRefusedAtHandover => 'Rifiutato alla consegna';

  @override
  String tindaReservedKg(String a) {
    return 'Prenotato: $a';
  }

  @override
  String tindaReviews(int n) {
    return '$n recensioni';
  }

  @override
  String get tindaScanManual => 'Oppure digita il codice';

  @override
  String get tindaScanNoCamera =>
      'Fotocamera non disponibile: digita il codice.';

  @override
  String get tindaScanParcel => 'Scansiona un pacco';

  @override
  String get tindaScanSubtitle => 'Il codice TND o TNK del cliente';

  @override
  String get tindaScanTitle => 'Scansiona il codice';

  @override
  String get tindaSeeBadge => 'Vedi il badge Viaggiatore';

  @override
  String get tindaSeeCertified => 'Vedi Pokou certificato';

  @override
  String get tindaSeeMyParcels => 'Vedi i miei pacchi';

  @override
  String get tindaSeeOffers => 'Vedi le offerte';

  @override
  String get tindaSeePayout => 'Vedi';

  @override
  String get tindaSeeTravelers => 'Vedi i viaggiatori';

  @override
  String get tindaSeenAll => 'Ho visto tutto il contenuto';

  @override
  String get tindaSellMyKilos => 'Vendi i miei chili';

  @override
  String get tindaSellPrompt => 'Viaggi? Vendi i tuoi chili';

  @override
  String get tindaSellPromptSub => 'Con il badge Pokou certificato Viaggiatore';

  @override
  String get tindaSend => 'Invia';

  @override
  String get tindaSendTicket => 'Invia il mio biglietto';

  @override
  String get tindaSent => 'Inviati';

  @override
  String get tindaShowCodeDeposit => 'Mostra questo codice alla consegna';

  @override
  String tindaShowCodeTraveler(String a) {
    return 'Mostra questo codice a $a alla consegna';
  }

  @override
  String get tindaSortBy => 'Ordina per';

  @override
  String get tindaSortDate => 'Data del volo';

  @override
  String get tindaSortPrice => 'Prezzo al chilo';

  @override
  String get tindaSortRating => 'Valutazione';

  @override
  String get tindaStArrived => 'Arrivato';

  @override
  String get tindaStCancelled => 'Annullato';

  @override
  String get tindaStCleared => 'Sdoganato';

  @override
  String get tindaStContested => 'Pesatura contestata';

  @override
  String get tindaStDelivered => 'Consegnato con il codice';

  @override
  String get tindaStDeparted => 'Partito';

  @override
  String get tindaStPaid => 'Pagato';

  @override
  String get tindaStReady => 'Pronto per il ritiro';

  @override
  String get tindaStRefunded => 'Rimborsato';

  @override
  String get tindaStRefused => 'Rifiutato';

  @override
  String get tindaStReserved => 'Prenotato';

  @override
  String get tindaStWeighed => 'Consegnato e pesato';

  @override
  String get tindaStartVerification => 'Inizia la verifica';

  @override
  String get tindaStepActive => 'Il tuo badge si attiva';

  @override
  String get tindaStepActiveSub =>
      'Per il mese del viaggio · niente da pagare prima della convalida';

  @override
  String get tindaStepActiveSubCertified =>
      'Per il mese del viaggio, oltre a Pokou certificato';

  @override
  String get tindaStepId => 'Il tuo documento d\'identità';

  @override
  String get tindaStepIdDone => 'Già verificato: niente da rifare';

  @override
  String get tindaStepIdSub => 'Verificato da Pokou, senza selfie';

  @override
  String get tindaStepTicket => 'Il tuo biglietto aereo';

  @override
  String get tindaStepTicketSub => 'Nome e data del volo verificati';

  @override
  String get tindaSubtitle => 'Spedisci un pacco a casa';

  @override
  String get tindaSuspended =>
      'Il tuo badge Viaggiatore è sospeso. Scrivi al supporto.';

  @override
  String get tindaSwap => 'Inverti';

  @override
  String get tindaTagTraveler => 'Viaggiatore';

  @override
  String get tindaTagVerified => 'Verificato';

  @override
  String get tindaThanks => 'Grazie!';

  @override
  String get tindaTicketHint =>
      'Il nome sul biglietto deve essere quello del documento. Il badge vale per il mese del volo.';

  @override
  String get tindaTicketPending =>
      'Il biglietto è in verifica. Ti avvisiamo appena è fatto.';

  @override
  String get tindaTicketPhoto => 'Foto o screenshot del biglietto';

  @override
  String get tindaTicketPhotoOk => 'Biglietto aggiunto';

  @override
  String tindaTicketRejected(String a) {
    return 'Non è stato possibile verificare il biglietto: $a';
  }

  @override
  String get tindaTicketSent =>
      'Biglietto inviato: ti avvisiamo appena è verificato.';

  @override
  String get tindaTo => 'Arrivo';

  @override
  String tindaToDepositCount(int n) {
    return 'Da consegnare · $n';
  }

  @override
  String get tindaToPay => 'Da pagare';

  @override
  String tindaToPayCount(int n) {
    return 'Da pagare · $n';
  }

  @override
  String tindaTrackInfo(String a) {
    return 'Anche $a segue il pacco e riceve il codice di consegna. Ogni tappa ti è notificata in Pokou.';
  }

  @override
  String get tindaTravelerSubtitle => 'Tinda · viaggiatore';

  @override
  String get tindaTravelers => 'Viaggiatori';

  @override
  String tindaTravelersTitle(String a, String b) {
    return 'Viaggiatori · $a → $b';
  }

  @override
  String tindaTrips(int n) {
    return '$n viaggi';
  }

  @override
  String get tindaUnknownCode => 'Codice sconosciuto per le tue partenze.';

  @override
  String get tindaUploadFailed => 'Impossibile inviare la foto. Riprova.';

  @override
  String get tindaValidate => 'Conferma';

  @override
  String get tindaValueCap =>
      'Al massimo 500 € per pacco affidato a un viaggiatore.';

  @override
  String get tindaValueCapError =>
      'Oltre 500 €: passa da un trasportatore Tinda Pro.';

  @override
  String tindaValueHint(String a) {
    return 'Valore dichiarato ($a)';
  }

  @override
  String get tindaWarned =>
      'Avviso: un viaggio è stato annullato. Se si ripete, il badge Viaggiatore viene sospeso.';

  @override
  String get tindaWeighedAtDeposit => 'Pesato alla consegna';

  @override
  String get tindaWeighedAtHandover =>
      'Basta una stima; il pacco è pesato alla consegna.';

  @override
  String get tindaWeighedAtHandoverShort => 'Pesato alla consegna';

  @override
  String get tindaWeight => 'Peso';

  @override
  String get tindaWhatsLeft => 'Cosa resta da fare';

  @override
  String get tindaWhoCarries => 'Chi trasporta?';

  @override
  String get tindaWithCode => 'Con il codice di consegna';

  @override
  String get tindaWrite => 'Scrivi';

  @override
  String tindaWriteTo(String a) {
    return 'Scrivi a $a';
  }

  @override
  String get tindaWrongCode => 'Codice errato.';

  @override
  String get tindaYourFlight => 'Il tuo volo';

  @override
  String livraisonAbsentInfo(String name) {
    return 'Assente? $name aspetta 10 minuti e ti chiama due volte, poi riporta l\'articolo. Andata e ritorno restano a tuo carico.';
  }

  @override
  String livraisonAbsentRuleAssime(String shop, String buyer) {
    return 'Dopo 10 minuti e due chiamate, puoi ripartire. Vieni pagato per andata e ritorno, l\'articolo torna a $shop e $buyer viene rimborsata del resto.';
  }

  @override
  String get livraisonAbsentRuleColis =>
      'Dopo 10 minuti e due chiamate, puoi ripartire e riportare il pacco: vieni pagato per la corsa.';

  @override
  String get livraisonAccept => 'Accetta';

  @override
  String get livraisonAck =>
      'Il mio pacco non contiene nulla di vietato e lo imballo prima dell\'arrivo del corriere.';

  @override
  String livraisonAfterPickup(String km) {
    return '$km km dopo il ritiro';
  }

  @override
  String get livraisonAgreedOnce =>
      'Una sola volta per conversazione: l\'acquirente sceglie poi di incontrarsi o farlo consegnare.';

  @override
  String livraisonAgreedPrice(String price) {
    return 'Prezzo concordato: $price';
  }

  @override
  String get livraisonAgreedSellerBoth =>
      'L\'acquirente può incontrarti o farlo consegnare.';

  @override
  String get livraisonAgreedSellerHand =>
      'Consegna di persona: attiva Honam Consegna nel tuo annuncio per proporre la consegna.';

  @override
  String get livraisonAllGood => 'Tutto è conforme';

  @override
  String get livraisonAllRidesCount => 'Tutte le corse insieme';

  @override
  String livraisonAlreadyPaid(String payer, String recipient) {
    return 'Già pagata da $payer: la somma è bloccata e ti viene versata quando $recipient ti dà il suo codice.';
  }

  @override
  String get livraisonAnswerIn30 => 'Rispondi entro 30 secondi';

  @override
  String get livraisonArrivedTitle => 'Il tuo articolo è arrivato';

  @override
  String livraisonArrivesIn(String name, int minutes) {
    return '$name arriva tra circa $minutes min';
  }

  @override
  String livraisonAskCode(String name) {
    return 'Codice di consegna dato da $name';
  }

  @override
  String get livraisonAskPickupCode => 'Codice di ritiro dato dalla venditrice';

  @override
  String get livraisonAssimeOrderTitle => 'Fai consegnare l\'articolo';

  @override
  String get livraisonAssimeRefuseInfo =>
      'Articolo diverso dall\'annuncio? Rifiutalo davanti al corriere: vieni rimborsata e il negozio paga la corsa.';

  @override
  String livraisonAssimeSecure(String shop) {
    return 'Pagamento sicuro: il denaro resta bloccato presso il nostro fornitore autorizzato. $shop e il corriere vengono pagati quando dai il tuo codice, dopo aver verificato l\'articolo.';
  }

  @override
  String get livraisonAtHome => 'da te';

  @override
  String livraisonAtPickup(String name, String address) {
    return 'Sei da $name, a $address. Verifica prima di partire: una volta ritirato, il pacco è sotto la tua responsabilità.';
  }

  @override
  String get livraisonBeforeLeaving => 'Prima di partire';

  @override
  String get livraisonCall => 'Chiama';

  @override
  String get livraisonCallDone => 'senza risposta';

  @override
  String livraisonCallN(int n) {
    return 'Chiamata $n';
  }

  @override
  String livraisonCallName(String name) {
    return 'Chiama $name';
  }

  @override
  String get livraisonCallToDo => 'da fare';

  @override
  String get livraisonCancel => 'Annulla la spedizione';

  @override
  String get livraisonCancelRequest => 'Annulla la richiesta';

  @override
  String livraisonCardAssime(String title) {
    return 'Consegna · acquisto Assimé, $title';
  }

  @override
  String livraisonCardFor(String name) {
    return 'Consegna · pacco per $name';
  }

  @override
  String livraisonCardFrom(String name) {
    return 'Consegna · pacco da $name';
  }

  @override
  String get livraisonCheckCourier =>
      'Verifico il nome e la foto del corriere in Pokou.';

  @override
  String get livraisonChipAssime => 'Honam Consegna · acquisto Assimé';

  @override
  String livraisonChipColis(String size) {
    return 'Honam Consegna · pacco $size';
  }

  @override
  String get livraisonChoose => 'Conferma';

  @override
  String get livraisonChosen => 'Scelto';

  @override
  String get livraisonCodeOnlyInHand =>
      'Chiedi il codice solo dopo aver consegnato il pacco in mano.';

  @override
  String get livraisonConfirmPosition => 'Conferma la mia posizione';

  @override
  String get livraisonConfirmPositionBody =>
      'Conferma dove ti trovi perché il corriere ti trovi. Solo lui vedrà la tua posizione, fino alla consegna.';

  @override
  String get livraisonContentHint => 'Vestiti, libri…';

  @override
  String get livraisonContinue => 'Continua';

  @override
  String livraisonCourierAtDoor(String name) {
    return '$name è davanti a casa tua';
  }

  @override
  String get livraisonCourierMayCheck =>
      'Il corriere può chiedere di vedere il contenuto.';

  @override
  String get livraisonCourierMyRides => 'I miei pacchi e acquisti in corso';

  @override
  String livraisonCourierPaidOnCode(String amount) {
    return 'Corsa terminata: ti spettano $amount, versati dal fornitore di pagamento.';
  }

  @override
  String livraisonCourierTypesSummary(int colis, int assime, String total) {
    return 'Ricette, pacchi, acquisti · questo mese: $colis pacchi, $assime acquisti, $total';
  }

  @override
  String get livraisonCourierTypesTitle => 'Corse che accetti';

  @override
  String get livraisonCourierVerified => 'corriere verificato';

  @override
  String livraisonCourseHeld(String amount, String name) {
    return 'Corsa già pagata: $amount bloccati per te, versati quando $name ti dà il suo codice.';
  }

  @override
  String get livraisonCourseLabel => 'Corsa';

  @override
  String livraisonCourseTier(int from, int to) {
    return 'Corsa · fascia da $from a $to km';
  }

  @override
  String get livraisonCreditRule => '1 credito per corsa, 2 oltre i 10 km.';

  @override
  String livraisonCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count crediti',
      one: '1 credito',
    );
    return '$_temp0';
  }

  @override
  String get livraisonDeclareAbsent => 'Dichiara l\'assenza';

  @override
  String livraisonDeclareAbsentIn(String time) {
    return 'Dichiara l\'assenza · tra $time';
  }

  @override
  String get livraisonDeliverIt => 'Fai consegnare';

  @override
  String get livraisonDeliveredTitle => 'Pacco consegnato';

  @override
  String livraisonDeliveredTo(String name) {
    return 'Pacco consegnato a $name';
  }

  @override
  String livraisonDeliveryTo(String name) {
    return 'Consegna a $name';
  }

  @override
  String livraisonDropoffLine(String name) {
    return 'Consegna: $name';
  }

  @override
  String livraisonEarningsByType(int pharmacy, int colis, int assime) {
    return '$pharmacy ricette · $colis pacchi · $assime acquisti';
  }

  @override
  String get livraisonEndCancelled =>
      'Spedizione annullata. Se avevi pagato, vieni rimborsato.';

  @override
  String get livraisonEndRefusedDelivery =>
      'L\'articolo è stato rifiutato: torna al negozio e l\'acquirente viene rimborsata.';

  @override
  String get livraisonEndRefusedPickup =>
      'Il corriere ha rifiutato il pacco al ritiro. Il denaro bloccato ti viene rimborsato.';

  @override
  String get livraisonEndReturned =>
      'Il destinatario era assente: l\'articolo torna al punto di ritiro e il resto viene rimborsato.';

  @override
  String livraisonEtaMinutes(int minutes) {
    return 'arrivo tra $minutes min';
  }

  @override
  String get livraisonForYouTitle => 'Un pacco per te';

  @override
  String get livraisonForbiddenIntro =>
      'Il corriere può chiedere di vedere il contenuto e rifiutare un pacco. Un rifiuto per contenuto vietato conta come una segnalazione.';

  @override
  String get livraisonForbiddenTitle => 'Cosa non consegniamo';

  @override
  String livraisonFromYou(String km) {
    return 'a $km km da te';
  }

  @override
  String get livraisonGiveCodeNow => 'Ora dai il tuo codice al corriere.';

  @override
  String get livraisonGiveCodeOnlyInHand =>
      'Dai questo codice solo quando il pacco è nelle tue mani.';

  @override
  String get livraisonGivesCodeInHand => 'Lo dà al corriere, pacco in mano';

  @override
  String get livraisonHandOnly => 'Solo di persona';

  @override
  String get livraisonHandOnlySub => 'Incontro in un luogo pubblico';

  @override
  String get livraisonHandOrDelivery => 'Di persona o tramite Honam Consegna';

  @override
  String get livraisonHandOrDeliverySub =>
      'L\'acquirente può farlo consegnare, a sue spese';

  @override
  String get livraisonHowWasIt => 'Com\'è andata la corsa?';

  @override
  String get livraisonIncidentBehaviour => 'Comportamento del corriere';

  @override
  String get livraisonIncidentDamaged => 'Pacco danneggiato';

  @override
  String get livraisonIncidentLate => 'Grande ritardo';

  @override
  String get livraisonIncidentNotDelivered => 'Pacco non consegnato';

  @override
  String get livraisonIncidentOther => 'Altro';

  @override
  String get livraisonIncidentSent => 'Grazie: il supporto Pokou se ne occupa.';

  @override
  String livraisonItemLine(String shop) {
    return 'Articolo, $shop';
  }

  @override
  String get livraisonItemReady => 'Articolo pronto';

  @override
  String get livraisonKindAssime => 'Acquisto Assimé';

  @override
  String livraisonKindColis(String size) {
    return 'Pacco $size';
  }

  @override
  String livraisonKm(String km) {
    return '$km km';
  }

  @override
  String get livraisonLandmarkHint =>
      'Punto di riferimento: cancello blu di fronte al chiosco';

  @override
  String get livraisonLargeLine => 'Pacco grande';

  @override
  String get livraisonLocating => 'Ricerca della tua posizione…';

  @override
  String get livraisonMedicineTitle => 'Niente medicinali';

  @override
  String get livraisonMedicineWarning =>
      'Medicinali: passa da Honam Farmacia. Honam Consegna non trasporta medicinali.';

  @override
  String get livraisonMeet => 'Incontrarsi';

  @override
  String get livraisonMeetInfo =>
      'Di persona, nulla cambia: vi incontrate, senza commissione.';

  @override
  String get livraisonMonthEarnings => 'Guadagni del mese';

  @override
  String get livraisonMyPosition => 'La mia posizione';

  @override
  String get livraisonName => 'Honam Consegna';

  @override
  String get livraisonNewAssimeRide => 'Nuova corsa · acquisto Assimé';

  @override
  String get livraisonNewColisRide => 'Nuova corsa · pacco';

  @override
  String get livraisonNewRide => 'Nuova corsa';

  @override
  String get livraisonNoAnimals => 'Animali vivi';

  @override
  String livraisonNoAnswerTitle(String name) {
    return '$name non risponde';
  }

  @override
  String get livraisonNoCourier =>
      'Nessuno ha accettato in 10 minuti. Riprova o annulla senza costi: vieni rimborsato.';

  @override
  String get livraisonNoFood => 'Piatti e prodotti freschi';

  @override
  String get livraisonNoFoodSub => 'Non in questa prima versione';

  @override
  String get livraisonNoGas => 'Gas e prodotti infiammabili';

  @override
  String get livraisonNoGasSub => 'Bombole di gas, carburante';

  @override
  String get livraisonNoIllegal => 'Tutto ciò che la legge vieta';

  @override
  String get livraisonNoIllegalSub =>
      'Oggetti rubati, contraffazioni, contenuti per adulti';

  @override
  String get livraisonNoMedicines => 'Medicinali';

  @override
  String get livraisonNoMedicinesSub =>
      'Solo tramite Honam Farmacia, con ricetta';

  @override
  String get livraisonNoPosition =>
      'Posizione non disponibile: consenti la localizzazione';

  @override
  String get livraisonNoValuables => 'Contanti, gioielli, documenti ufficiali';

  @override
  String get livraisonNoValuablesSub =>
      'Pokou non assicura il contenuto dei pacchi';

  @override
  String get livraisonNoWeapons => 'Armi, droghe, prodotti pericolosi';

  @override
  String get livraisonNoWeaponsSub => 'Gas, carburante, prodotti infiammabili';

  @override
  String get livraisonNothingForbidden =>
      'Niente di vietato. In caso di dubbio, chiedi di vedere il contenuto.';

  @override
  String livraisonOfferTier(int from, int to, int credits) {
    String _temp0 = intl.Intl.pluralLogic(
      credits,
      locale: localeName,
      other: '$credits crediti',
      one: '1 credito',
    );
    return 'Fascia da $from a $to km · $_temp0 del tuo pacchetto';
  }

  @override
  String get livraisonOpenAndCheck =>
      'Apri il pacco davanti a lui e verifica l\'articolo.';

  @override
  String get livraisonOpenMaps => 'Apri nelle mappe';

  @override
  String get livraisonOtherAddress => 'Scegli un altro indirizzo';

  @override
  String get livraisonOtherAddressHelp =>
      'Il corriere viene alla tua posizione attuale; precisa l\'indirizzo qui.';

  @override
  String livraisonPackLine(String pack, int left, int total) {
    return 'Pacchetto $pack: $left crediti su $total';
  }

  @override
  String livraisonPackedWithName(String name) {
    return 'L\'ho imballato, con il nome di $name sopra.';
  }

  @override
  String get livraisonPaidChip => 'Consegna pagata · vedi';

  @override
  String get livraisonPaidHeld => 'Pagato: il denaro è bloccato fino al codice';

  @override
  String get livraisonPaidTitle => 'Consegna pagata';

  @override
  String livraisonPaidTo(String name) {
    return 'Versata a $name alla consegna del codice';
  }

  @override
  String get livraisonPaidToCourierOnCode =>
      'Versato al corriere alla consegna del codice';

  @override
  String livraisonParcelFor(String name) {
    return 'Pacco per $name';
  }

  @override
  String get livraisonParcelTitle => 'Il tuo pacco';

  @override
  String get livraisonPass => 'Passa';

  @override
  String livraisonPayAmount(String amount) {
    return 'Paga $amount';
  }

  @override
  String get livraisonPayCard => 'Carta bancaria';

  @override
  String get livraisonPayMobileMoney => 'Conto Mobile Money';

  @override
  String get livraisonPayMobileMoneySub => 'Flooz, T-Money, Moov Africa…';

  @override
  String get livraisonPayerMe => 'Io, adesso';

  @override
  String livraisonPayerRecipient(String name) {
    return '$name, prima della partenza del corriere';
  }

  @override
  String get livraisonPayerRecipientSub => 'Riceve una richiesta di pagamento';

  @override
  String get livraisonPickedUp => 'Pacco ritirato';

  @override
  String livraisonPickupAt(String name) {
    return 'Ritiro da $name';
  }

  @override
  String get livraisonPickupCode => 'Codice di ritiro, da dare al corriere';

  @override
  String get livraisonPickupCodeSub =>
      'Lo inserisce prendendo l\'articolo: hai la prova che l\'ha ricevuto.';

  @override
  String get livraisonPickupLandmark => 'Punto di riferimento per il ritiro';

  @override
  String get livraisonPickupLandmarkSub => 'Visibile solo al corriere';

  @override
  String livraisonPickupLine(String name) {
    return 'Ritiro: $name';
  }

  @override
  String get livraisonPokouContact => 'Altro contatto Pokou';

  @override
  String get livraisonPositionConfirmed =>
      'Hai confermato l\'indirizzo di consegna. Solo il corriere vede la tua posizione, fino alla consegna.';

  @override
  String get livraisonPositionRecorded =>
      'Sei davanti a casa sua; la tua posizione è registrata.';

  @override
  String get livraisonProblem => 'Un problema con questo pacco?';

  @override
  String livraisonRatingNote(String name) {
    return 'Il voto resta anonimo per $name. Tre mancanze di consegna sospendono un corriere, come per Honam Farmacia.';
  }

  @override
  String livraisonReceives(String name) {
    return '$name riceve';
  }

  @override
  String get livraisonRecipientConfirms => 'Conferma la sua posizione';

  @override
  String livraisonRecipientHasCode(String name) {
    return '$name ha il codice di consegna';
  }

  @override
  String livraisonRecipientInfo(String name) {
    return '$name riceve un messaggio: conferma dove si trova e tiene il codice di consegna. Senza Pokou, riceve un SMS.';
  }

  @override
  String get livraisonRecipientName => 'Nome del destinatario';

  @override
  String livraisonRecipientNoAnswer(String name) {
    return '$name non risponde';
  }

  @override
  String get livraisonRecipientPhone => 'Numero del destinatario';

  @override
  String get livraisonRefuseForbidden => 'Contenuto vietato';

  @override
  String get livraisonRefuseItem => 'Rifiuta l\'articolo';

  @override
  String get livraisonRefuseItemBody =>
      'L\'articolo torna al negozio con il corriere. Vieni rimborsata e il negozio paga la corsa.';

  @override
  String get livraisonRefuseNotShown => 'Rifiuto di mostrare il contenuto';

  @override
  String get livraisonRefusePackaging => 'Imballato male';

  @override
  String get livraisonRefuseParcel => 'Rifiuta il pacco';

  @override
  String get livraisonRefuseParcelBody =>
      'Troppo grande, imballato male, contenuto vietato o rifiuto di mostrarlo. Il rifiuto non conta come mancanza per te.';

  @override
  String get livraisonRefuseTooBig => 'Troppo grande per la moto';

  @override
  String get livraisonRefuseWithReason => 'Rifiuta con un motivo';

  @override
  String get livraisonRelayedCallNote =>
      'Chiamata inoltrata da Pokou: il tuo numero resta nascosto. La tua posizione non è più condivisa dal ritiro.';

  @override
  String get livraisonRemiseHandNote =>
      'Di persona, nulla cambia: nessuna commissione, e l\'acquirente paga vedendo l\'articolo.';

  @override
  String get livraisonRemiseSaved => 'Consegna salvata';

  @override
  String get livraisonRemiseSecure =>
      'Con Honam Consegna, l\'acquirente paga all\'ordine. Il denaro resta bloccato presso il nostro fornitore autorizzato e ti viene versato appena dà il suo codice, meno il 10% di commissione Pokou e i costi di pagamento.';

  @override
  String get livraisonRemiseSub => 'Di persona, o anche tramite Honam Consegna';

  @override
  String get livraisonRemiseTitle => 'Consegna dell\'articolo';

  @override
  String get livraisonReportProblem => 'Segnala un problema';

  @override
  String get livraisonRetry => 'Riprova';

  @override
  String livraisonReturnBody(String name) {
    return 'Riporta l\'articolo da $name. Vieni pagato per andata e ritorno.';
  }

  @override
  String get livraisonReturnTitle => 'Ritorno dell\'articolo';

  @override
  String get livraisonReturnedButton => 'Articolo restituito';

  @override
  String get livraisonRidesYouAccept => 'Corse che accetti';

  @override
  String get livraisonSave => 'Salva';

  @override
  String get livraisonSearchingBody =>
      'La corsa viene proposta prima al più vicino, che ha 30 secondi per rispondere.';

  @override
  String get livraisonSearchingHead => 'Cerchiamo un corriere';

  @override
  String get livraisonSearchingTitle => 'Ricerca in corso';

  @override
  String livraisonSecureNotice(String name) {
    return 'Pagamento sicuro: il denaro resta bloccato presso il nostro fornitore di pagamento autorizzato. Il corriere viene pagato quando $name dà il suo codice; altrimenti vieni rimborsato.';
  }

  @override
  String get livraisonSecurePayment => 'Pagamento sicuro';

  @override
  String get livraisonSeeDelivery => 'Vedi la consegna';

  @override
  String livraisonSellerHeld(
    String buyer,
    String held,
    String receives,
    String commission,
    String fees,
  ) {
    return '$buyer ha pagato. $held sono bloccati per te: ricevi $receives appena dà il suo codice (il prezzo meno il 10% di commissione, $commission, e $fees di costi di pagamento).';
  }

  @override
  String get livraisonSendRating => 'Invia il voto';

  @override
  String get livraisonSendTitle => 'Fai consegnare un pacco';

  @override
  String livraisonSendsYou(String name, String size) {
    return '$name ti invia un pacco $size';
  }

  @override
  String get livraisonServiceFee => 'Costi di servizio';

  @override
  String get livraisonSetAgreedPrice => 'Fissa il prezzo concordato';

  @override
  String get livraisonSizeLarge => 'grande';

  @override
  String get livraisonSizeLargeSub => 'Scatola che sta sulla moto';

  @override
  String get livraisonSizeLargeTitle => 'Grande';

  @override
  String livraisonSizeMatches(String size) {
    return 'La dimensione corrisponde: pacco $size, sta sulla moto.';
  }

  @override
  String get livraisonSizeMedium => 'medio';

  @override
  String get livraisonSizeMediumSub => 'Borsa o scatola da scarpe';

  @override
  String get livraisonSizeMediumTitle => 'Medio';

  @override
  String get livraisonSizeSmall => 'piccolo';

  @override
  String get livraisonSizeSmallSub =>
      'Sta in una mano: busta, telefono, chiavi';

  @override
  String get livraisonSizeSmallTitle => 'Piccolo';

  @override
  String get livraisonStAssigned => 'Corriere in arrivo';

  @override
  String get livraisonStAwaitingPayment => 'Da pagare';

  @override
  String get livraisonStAwaitingRecipient => 'Posizione del destinatario';

  @override
  String get livraisonStCancelled => 'Annullato';

  @override
  String get livraisonStDelivered => 'Consegnato';

  @override
  String get livraisonStPickedUp => 'In viaggio';

  @override
  String get livraisonStRefusedDelivery => 'Articolo rifiutato';

  @override
  String get livraisonStRefusedPickup => 'Rifiutato al ritiro';

  @override
  String get livraisonStReturned => 'Tornato al ritiro';

  @override
  String get livraisonStReturning => 'Ritorno in corso';

  @override
  String get livraisonStSearching => 'Ricerca di un corriere';

  @override
  String livraisonStepOf(int step, int total) {
    return 'Honam Consegna · passo $step di $total';
  }

  @override
  String get livraisonStepParcel => 'Pacco';

  @override
  String get livraisonStepPayment => 'Pagamento';

  @override
  String get livraisonStepRoute => 'Tragitto';

  @override
  String get livraisonSummaryTitle => 'Riepilogo';

  @override
  String get livraisonTenMinutes =>
      'Se nessuno accetta entro 10 min, ti proponiamo di riprovare o annullare, senza costi.';

  @override
  String get livraisonTileDelivery => 'Consegna';

  @override
  String get livraisonTileDeliverySub => 'Fai consegnare un pacco';

  @override
  String get livraisonTilePharmacy => 'Farmacia';

  @override
  String get livraisonTilePharmacySub => 'Invia una ricetta';

  @override
  String get livraisonTotal => 'Totale';

  @override
  String get livraisonTrackDelivered => 'Consegnato';

  @override
  String get livraisonTrackOnTheWay => 'In viaggio';

  @override
  String get livraisonTrackPaid => 'Pagato';

  @override
  String get livraisonTrackPicked => 'Ritirato';

  @override
  String get livraisonTypeAssime => 'Honam Consegna · acquisti Assimé';

  @override
  String get livraisonTypeAssimeSub =>
      'Pagati in anticipo, versati alla consegna del codice';

  @override
  String get livraisonTypeColis => 'Honam Consegna · pacchi';

  @override
  String get livraisonTypeColisSub => 'Tra due persone, nella tua città';

  @override
  String get livraisonTypeNumber => 'Inserisci un numero';

  @override
  String get livraisonTypePharmacy => 'Honam Farmacia';

  @override
  String get livraisonTypePharmacySub => 'Ricette, sempre proposte per prime';

  @override
  String get livraisonUnderstood => 'Ho capito';

  @override
  String get livraisonValidateCode => 'Convalida il codice';

  @override
  String get livraisonValuablesNote =>
      'Per un oggetto di valore, consegnalo tu stesso: Pokou organizza il trasporto ma non assicura il contenuto.';

  @override
  String livraisonWaitingPositionPokou(String name) {
    return '$name ha ricevuto un messaggio: il prezzo si fissa appena conferma dove si trova.';
  }

  @override
  String livraisonWaitingPositionSms(String name) {
    return '$name ha ricevuto un SMS con un link: il prezzo si fissa appena conferma dove si trova.';
  }

  @override
  String get livraisonWhatInside => 'Cosa contiene';

  @override
  String get livraisonWherePickup => 'Dove ritirare il pacco?';

  @override
  String get livraisonWhichSize => 'Che dimensione?';

  @override
  String get livraisonWhoPays => 'Chi paga?';

  @override
  String get livraisonWhoReceives => 'A chi consegnarlo?';

  @override
  String get livraisonYourCodeIfOk =>
      'Il tuo codice, da dare se tutto è conforme';

  @override
  String get djembeTitle => 'Djembé';

  @override
  String get djembeSubtitle => 'Spettacoli, concerti, festival';

  @override
  String get djembeFromPosition => 'In base alla tua posizione';

  @override
  String get djembeChange => 'Cambia';

  @override
  String get djembeAllCities => 'Tutte le città';

  @override
  String get djembeSearchHint => 'Un artista, un luogo, uno spettacolo';

  @override
  String get djembeThisWeek => 'Questa settimana';

  @override
  String get djembeCatConcert => 'Concerti';

  @override
  String get djembeCatHumour => 'Comicità';

  @override
  String get djembeCatTheatre => 'Teatro';

  @override
  String get djembeCatFestival => 'Festival';

  @override
  String get djembeCatOther => 'Altro';

  @override
  String djembeFrom(String amount) {
    return 'Da $amount';
  }

  @override
  String get djembeFreeBooking => 'Gratuito, su prenotazione';

  @override
  String get djembeOrganizersCertified =>
      'Ogni organizzatore è un account Pokou certificato Pro.';

  @override
  String get djembeEmpty => 'Nessuno spettacolo per ora';

  @override
  String get djembeEmptyBody =>
      'Gli spettacoli della tua città appariranno qui.';

  @override
  String get djembeMyTickets => 'I miei biglietti';

  @override
  String get djembeYourTickets => 'I tuoi biglietti';

  @override
  String get djembeCertifiedPro => 'Pokou certificato Pro';

  @override
  String get djembeTicketCount => 'Numero di biglietti';

  @override
  String get djembePriceIsPaid =>
      'Il prezzo indicato è il prezzo pagato, senza costi aggiuntivi.';

  @override
  String djembeBuyCta(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biglietti',
      one: '1 biglietto',
    );
    return '$_temp0 · $amount';
  }

  @override
  String get djembeSoldOut => 'Esaurito';

  @override
  String get djembeSalesClosed => 'Biglietteria chiusa';

  @override
  String djembePostponed(String date) {
    return 'Rinviato al $date';
  }

  @override
  String get djembeCancelled => 'Spettacolo annullato';

  @override
  String djembeRemaining(int count) {
    return '$count posti';
  }

  @override
  String get djembePayTitle => 'Paga i tuoi biglietti';

  @override
  String get djembeToPay => 'Da pagare';

  @override
  String get djembeForWhom => 'Per chi?';

  @override
  String get djembeForMe => 'Per me';

  @override
  String get djembeForMeHint => 'I biglietti arrivano in I miei biglietti';

  @override
  String get djembeGift => 'Regala a una persona cara';

  @override
  String get djembeGiftHint => 'Riceve i biglietti su Pokou, a suo nome';

  @override
  String get djembeChooseContact => 'Scegli la persona';

  @override
  String get djembePayWith => 'Paga con';

  @override
  String get djembeMobileMoney => 'Conto Mobile Money';

  @override
  String get djembeMobileMoneyHint => 'Il conto collegato al tuo profilo';

  @override
  String get djembeCard => 'Carta bancaria';

  @override
  String get djembeCardHint => 'Anche dall\'estero';

  @override
  String get djembeEscrowNote =>
      'Il fornitore di pagamento trattiene il denaro fino allo spettacolo. Se viene annullato, sei rimborsato per intero.';

  @override
  String djembePayCta(String amount) {
    return 'Paga $amount';
  }

  @override
  String get djembeBookCta => 'Prenota';

  @override
  String get djembeBooked => 'Biglietti prenotati: sono in I miei biglietti.';

  @override
  String get djembePaymentPending =>
      'Pagamento in corso. I biglietti arrivano appena confermato.';

  @override
  String djembeTicketOf(int seq, int count, String category) {
    return 'Biglietto $seq di $count · $category';
  }

  @override
  String get djembeCodeChanges => 'Il codice cambia ogni 30 secondi';

  @override
  String djembeDoors(String date, String time) {
    return '$date · apertura porte alle $time';
  }

  @override
  String get djembeScreenshotNote =>
      'Uno screenshot non vale all\'ingresso: il codice è valido solo in Pokou.';

  @override
  String get djembeGiveTicket => 'Dai questo biglietto a un contatto';

  @override
  String get djembeGiveHint =>
      'Lo riceve a suo nome, gratis; la rivendita fuori da Pokou è vietata';

  @override
  String get djembeGiven => 'Biglietto dato.';

  @override
  String get djembeReceivedFrom => 'Ricevuto in regalo';

  @override
  String get djembeTicketUsed => 'Biglietto usato';

  @override
  String get djembeTicketCancelled => 'Biglietto annullato: sei rimborsato';

  @override
  String get djembeNoTickets => 'Nessun biglietto';

  @override
  String get djembeNoTicketsBody =>
      'I tuoi biglietti appariranno qui, anche offline.';

  @override
  String get djembeRequestRefund => 'Chiedi il rimborso';

  @override
  String get djembeRefundRequested => 'Rimborso richiesto.';

  @override
  String get djembeOrganizerSpace => 'Spazio organizzatore · Djembé';

  @override
  String get djembeOrganizerOpened =>
      'Pokou certificato Pro · spazio aperto dal tuo commerciale';

  @override
  String djembeSold(int count) {
    return '$count biglietti venduti';
  }

  @override
  String djembeOutOf(int count) {
    return 'su $count';
  }

  @override
  String get djembeSales => 'Vendite';

  @override
  String get djembeCommission => 'Commissione Pokou 8%';

  @override
  String get djembePaymentFees => 'Costi di pagamento';

  @override
  String get djembePaidAfter => 'Versato dopo lo spettacolo';

  @override
  String get djembePayoutNote =>
      'Il fornitore di pagamento ti versa l\'importo 48 h dopo lo spettacolo. Se lo annulli, ogni acquirente è rimborsato per intero e devi comunque l\'8% e i costi dei rimborsi.';

  @override
  String djembeFirstYear(String date) {
    return 'Fino al $date: solo la commissione. Poi Pokou certificato Pro nei mesi di biglietteria aperta.';
  }

  @override
  String djembeOwed(String amount) {
    return 'Devi $amount dopo un annullamento: nessuna nuova biglietteria prima del pagamento.';
  }

  @override
  String get djembeCreateShow => 'Crea uno spettacolo';

  @override
  String get djembeShare => 'Condividi';

  @override
  String get djembeControlEntries => 'Controlla gli ingressi';

  @override
  String get djembeCancelShow => 'Annulla lo spettacolo';

  @override
  String get djembeCancelReason => 'Perché annulli?';

  @override
  String get djembeConfirm => 'Conferma';

  @override
  String get djembeNoShowsYet => 'Nessuno spettacolo: crea il primo.';

  @override
  String get djembeFieldTitle => 'Titolo dello spettacolo';

  @override
  String get djembeFieldArtist => 'Artista';

  @override
  String get djembeFieldVenue => 'Luogo';

  @override
  String get djembeFieldCity => 'Città';

  @override
  String get djembeFieldDate => 'Data e ora';

  @override
  String get djembeFieldType => 'Genere';

  @override
  String get djembeFieldCategory => 'Categoria (Standard, VIP…)';

  @override
  String get djembeFieldPrice => 'Prezzo in FCFA (0 = gratuito)';

  @override
  String get djembeFieldCapacity => 'Posti';

  @override
  String get djembeAddCategory => 'Aggiungi una categoria';

  @override
  String get djembeOpenBoxOffice => 'Apri la biglietteria';

  @override
  String get djembeFillAll =>
      'Compila titolo, luogo, città, data e almeno una categoria.';

  @override
  String get djembeFreeCommission =>
      'Gratuito su prenotazione: senza commissione.';

  @override
  String get djembeControlTitle => 'Controllo ingressi';

  @override
  String get djembeGateDefault => 'Porta 1';

  @override
  String get djembeAimCode => 'Inquadra il codice del biglietto';

  @override
  String get djembeValid => 'Biglietto valido';

  @override
  String get djembeAlreadyUsed => 'Biglietto già usato';

  @override
  String djembeAlreadyUsedAt(String time, String gate) {
    return 'Rifiutato, entrato alle $time da $gate';
  }

  @override
  String get djembeInvalid => 'Codice rifiutato';

  @override
  String get djembeInvalidHint =>
      'Screenshot, altro spettacolo o biglietto ceduto nel frattempo.';

  @override
  String get djembeEntries => 'Ingressi';

  @override
  String djembeEntriesCount(int entered, int total) {
    return '$entered su $total';
  }

  @override
  String get djembeOfflineNote =>
      'Funziona anche offline: l\'elenco dei biglietti si carica prima dell\'apertura.';

  @override
  String get djembeLoadList => 'Carica l\'elenco dei biglietti';

  @override
  String get djembeListNotYet =>
      'L\'elenco si carica da 24 h prima dello spettacolo.';

  @override
  String djembePendingSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ingressi da inviare',
      one: '1 ingresso da inviare',
    );
    return '$_temp0';
  }

  @override
  String get djembeSyncNow => 'Invia';

  @override
  String djembeEntryValidated(String time) {
    return '$time · ingresso convalidato';
  }

  @override
  String djembeEntryRefused(String time) {
    return '$time · rifiutato';
  }

  @override
  String get djembeTypeCode => 'Inserisci il codice';

  @override
  String get djembeOrganizerEntry => 'Spazio organizzatore';

  @override
  String get djembeOrganizerEntryHint =>
      'Vendite, versamento e controllo ingressi';

  @override
  String get djembeNoContacts => 'Nessun contatto Pokou in rubrica.';

  @override
  String get groceryTitle => 'Grocery';

  @override
  String get grocerySubtitle => 'La tua spesa, consegnata da Win Pokou';

  @override
  String get groceryStep1 => 'Invia la tua lista al negozio';

  @override
  String get groceryStep1b => 'Scritta, in foto o con un messaggio vocale';

  @override
  String get groceryStep2 => 'Ti risponde con l\'importo';

  @override
  String get groceryStep2b => 'E cosa manca, o un equivalente';

  @override
  String get groceryStep3 => 'Paghi su Pokou';

  @override
  String get groceryStep3b => 'Conto Mobile Money o carta';

  @override
  String get groceryStep4 => 'Un corriere Win Pokou consegna';

  @override
  String get groceryStep4b => 'A casa tua, o da una persona cara';

  @override
  String get groceryStores => 'Negozi partner';

  @override
  String groceryStoresIn(String city) {
    return 'Negozi partner a $city';
  }

  @override
  String groceryRespondsIn(String area, int minutes) {
    return '$area · risponde in $minutes min';
  }

  @override
  String get groceryMyList => 'La mia lista';

  @override
  String get groceryNoCatalog =>
      'Nessun catalogo: è il negozio a dirti cosa ha e a che prezzo. Pokou non tocca la tua spesa, si occupa della consegna.';

  @override
  String get groceryNoStores => 'Nessun negozio partner qui per ora';

  @override
  String get groceryMyOrders => 'La mia spesa';

  @override
  String get groceryNoOrders => 'Nessun ordine';

  @override
  String get groceryYourList => 'La tua lista';

  @override
  String groceryFor(String name) {
    return 'Per $name';
  }

  @override
  String get groceryListHint => 'Riso profumato 5 kg\nOlio vegetale 1 L × 2…';

  @override
  String get groceryPhoto => 'Foto della mia lista';

  @override
  String get groceryVoice => 'Messaggio vocale';

  @override
  String get groceryVoiceStop => 'Interrompi la registrazione';

  @override
  String get groceryAttached => 'allegata';

  @override
  String get groceryDeliverTo => 'Consegna a';

  @override
  String get groceryMyPosition => 'La mia posizione';

  @override
  String get groceryOtherAddress => 'Un altro indirizzo';

  @override
  String get groceryRelative => 'Una persona cara';

  @override
  String get groceryRecipientName => 'Nome della persona';

  @override
  String get groceryRecipientPhone => 'Il suo numero';

  @override
  String get groceryAddress => 'Indirizzo o punto di riferimento';

  @override
  String get grocerySlot => 'Fascia oraria';

  @override
  String get grocerySlotHint => 'Oggi, dalle 17 alle 18';

  @override
  String get groceryEquivalent => 'Accetta un equivalente';

  @override
  String get groceryEquivalentHint =>
      'Se manca un prodotto, il negozio ne propone un altro';

  @override
  String grocerySendTo(String store) {
    return 'Invia a $store';
  }

  @override
  String get grocerySent => 'Lista inviata: il negozio ti risponde qui.';

  @override
  String get groceryWaitingAnswer => 'Il negozio prepara la risposta';

  @override
  String groceryAnswerFrom(String store) {
    return 'Risposta di $store';
  }

  @override
  String groceryAnswerValid(String time) {
    return 'Ricevuta alle $time · valida 1 h';
  }

  @override
  String get groceryStepSent => 'Inviata';

  @override
  String get groceryStepAnswer => 'Risposta';

  @override
  String get groceryStepPaid => 'Pagata';

  @override
  String get groceryStepReady => 'Pronta';

  @override
  String get groceryStepOnWay => 'In arrivo';

  @override
  String get groceryStepDelivered => 'Consegnata';

  @override
  String get groceryEquivalentTag => 'Equivalente';

  @override
  String get groceryMissingTag => 'Esaurito';

  @override
  String get groceryItemOk => 'Disponibile';

  @override
  String groceryGroceries(String kg) {
    return 'Spesa · $kg kg';
  }

  @override
  String groceryGroceriesStore(String store) {
    return 'Spesa · $store';
  }

  @override
  String get groceryCourse => 'Consegna Win Pokou';

  @override
  String get groceryCourseHeavy => 'Consegna, carrello oltre 10 kg';

  @override
  String get groceryHeavy => 'Carrello oltre 10 kg';

  @override
  String get groceryVeryHeavy => 'Carrello oltre 25 kg (auto)';

  @override
  String get groceryServiceFee => 'Costi di servizio';

  @override
  String get groceryTotal => 'Totale da pagare';

  @override
  String get groceryEscrowNote =>
      'Paghi su Pokou; il fornitore di pagamento trattiene il denaro fino alla consegna.';

  @override
  String get groceryRefuse => 'Rifiuta';

  @override
  String get groceryExpired => 'La risposta è scaduta: rinvia la tua lista.';

  @override
  String get groceryPayTitle => 'Paga la tua spesa';

  @override
  String get groceryPaymentPending =>
      'Pagamento in corso. Il negozio prepara appena confermato.';

  @override
  String groceryDeliveredTo(String name, String address) {
    return 'Consegnato a $name · $address';
  }

  @override
  String get groceryCodeHolder => 'il destinatario riceve il codice';

  @override
  String get groceryPayEscrow =>
      'Il fornitore di pagamento trattiene il denaro. Quando il destinatario dà il suo codice, paga il corriere e il negozio. Se la consegna non avviene, sei rimborsato.';

  @override
  String groceryTrackTitle(String store) {
    return 'Spesa da $store';
  }

  @override
  String groceryCourierOnWay(String name) {
    return '$name si occupa della tua spesa';
  }

  @override
  String get groceryDeliveryCode => 'Codice di consegna';

  @override
  String get groceryCodeNote =>
      'Il destinatario lo dà al corriere quando ha la spesa in mano.';

  @override
  String groceryPaidNote(String amount) {
    return 'Hai pagato $amount su Pokou. Il fornitore trattiene il denaro: paga il negozio e il corriere quando il destinatario dà il suo codice.';
  }

  @override
  String get groceryFailed =>
      'Consegna non riuscita: sei rimborsato per intero.';

  @override
  String get groceryCancelledStore => 'Ordine annullato.';

  @override
  String get groceryStoreSpace => 'Liste e consegne · spazio negozio';

  @override
  String get groceryStoreOpened =>
      'Partner Pokou · spazio aperto dal tuo commerciale';

  @override
  String get groceryStoreEntry => 'Spazio negozio';

  @override
  String get groceryStoreEntryHint =>
      'Liste dei clienti, consegne e versamenti';

  @override
  String get groceryNewLists => 'Nuove liste';

  @override
  String get groceryNothingNew => 'Niente per ora.';

  @override
  String get groceryTagNew => 'Nuova';

  @override
  String get groceryToDeliver => 'Da consegnare';

  @override
  String get groceryCourierComing => 'Corriere in arrivo';

  @override
  String get groceryMarkReady => 'Pronta';

  @override
  String groceryDeliveredAt(String time) {
    return 'Consegnata alle $time · codice dato';
  }

  @override
  String get groceryPayouts => 'Versamenti';

  @override
  String get groceryTonightPayout => 'Versamento di stasera';

  @override
  String groceryOrdersDelivered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ordini consegnati',
      one: '1 ordine consegnato',
    );
    return '$_temp0';
  }

  @override
  String get groceryNothingToPay =>
      'Non hai nulla da pagare: il fornitore paga il corriere e le tue vendite arrivano in un versamento al giorno.';

  @override
  String get groceryAnswerWithAmount => 'Rispondi con l\'importo';

  @override
  String get groceryItemName => 'Prodotto';

  @override
  String get groceryItemDetail => 'Quantità';

  @override
  String get groceryItemPrice => 'Prezzo';

  @override
  String get groceryAddItem => 'Aggiungi un prodotto';

  @override
  String get groceryWeight => 'Peso del carrello (kg)';

  @override
  String get groceryNote => 'Una nota per il cliente';

  @override
  String get grocerySendAnswer => 'Invia la risposta';

  @override
  String get groceryAnswerIncomplete =>
      'Indica almeno un prezzo e il peso del carrello.';

  @override
  String get groceryAnswerNote =>
      'Pokou aggiunge la consegna, il supplemento per carrello pesante e 200 FCFA di costi di servizio. La tua risposta vale 1 h.';

  @override
  String get groceryPaidTonight => 'Versato stasera alle 20';

  @override
  String groceryOnAccount(String account) {
    return 'Sul tuo conto $account';
  }

  @override
  String grocerySalesDelivered(int count) {
    return 'Vendite consegnate · $count ordini';
  }

  @override
  String groceryPokouFee(int count) {
    return 'Forfait Pokou · $count × 200 FCFA';
  }

  @override
  String get groceryPaid => 'Versato';

  @override
  String get groceryDayOrders => 'Ordini della giornata';

  @override
  String get groceryPayoutNote =>
      'Ogni sera il fornitore di pagamento ti versa gli ordini consegnati in giornata. I corrieri sono pagati a parte. Il forfait Pokou e i costi sono già detratti: nessuna fattura da pagare.';

  @override
  String get groceryRidesTitle => 'Consegne Grocery';

  @override
  String get groceryNoRides => 'Nessuna consegna Grocery per ora';

  @override
  String get groceryMyRides => 'Le mie consegne Grocery';

  @override
  String groceryCourierCard(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count consegne Grocery',
      one: '1 consegna Grocery',
      zero: 'Consegne Grocery',
    );
    return '$_temp0';
  }

  @override
  String get groceryNewRide => 'Nuova consegna · rispondi entro 30 secondi';

  @override
  String groceryRideCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count crediti',
      one: '1 credito',
    );
    return '$_temp0';
  }

  @override
  String groceryRideTag(String kg) {
    return 'Grocery · spesa di $kg kg';
  }

  @override
  String groceryPickupAt(String store) {
    return 'Ritiro: $store';
  }

  @override
  String groceryDeliverAt(String name, String address) {
    return 'Consegna: $name, $address';
  }

  @override
  String get groceryHeavyNote =>
      'Oltre 10 kg: moto con bauletto o auto, con supplemento; oltre 25 kg: solo auto. Il fornitore ti paga appena il destinatario dà il suo codice.';

  @override
  String get groceryPass => 'Passa';

  @override
  String get groceryAccept => 'Accetta';

  @override
  String get groceryPickedUp => 'Ho la spesa';

  @override
  String get groceryEnterCode => 'Codice del destinatario';

  @override
  String get groceryDeliver => 'Conferma la consegna';

  @override
  String get groceryFail => 'Consegna impossibile';

  @override
  String get pharmaTabletBrand => 'Honam Farmacia';

  @override
  String get pharmaTabletCouriers => 'Corrieri';

  @override
  String get pharmaTabletOpenTitle => 'Farmacia aperta';

  @override
  String get pharmaTabletOpenBody => 'I pazienti vicini la vedono';

  @override
  String get pharmaTabletHiddenTitle => 'Farmacia non visibile';

  @override
  String get pharmaTabletSelect => 'Scelga un ordine';

  @override
  String get pharmaTabletSelectBody =>
      'Il dettaglio appare qui, accanto all\'elenco.';

  @override
  String tindaRateStar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stelle',
      one: '1 stella',
    );
    return '$_temp0';
  }

  @override
  String get mapsItinerary => 'Percorso';

  @override
  String get mapsCall => 'Chiama';

  @override
  String get mapsMessage => 'Messaggio';

  @override
  String mapsDistance(String distance) {
    return '$distance km';
  }

  @override
  String mapsDistanceDuration(String distance, int minutes) {
    return '$distance km · $minutes min';
  }

  @override
  String get mapsAsTheCrowFlies => 'in linea d\'aria';

  @override
  String get mapsNextPickup => 'prossima tappa: ritiro';

  @override
  String get mapsNextDropoff => 'prossima tappa: consegna';

  @override
  String get mapsCourier => 'Corriere';

  @override
  String get mapsPickup => 'Punto di ritiro';

  @override
  String get mapsDropoff => 'Punto di consegna';

  @override
  String get mapsDirectionsFailed => 'Impossibile aprire Google Maps';

  @override
  String get mapsPlaceSearchTitle => 'Cerca un indirizzo';

  @override
  String get mapsPlaceSearchHint => 'Quartiere, via, punto di riferimento…';

  @override
  String get mapsPlaceNone =>
      'Nessun luogo trovato. Prova un quartiere o un punto di riferimento.';

  @override
  String get mapsPlaceFailed =>
      'Al momento questo luogo non si trova. Riprova.';

  @override
  String get mapsSearchAddress => 'Cerca l\'indirizzo';

  @override
  String get mapsCourierComesToAddress =>
      'Il corriere verrà a questo indirizzo.';
}
