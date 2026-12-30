// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LEn extends L {
  LEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Pokou';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionConfirm => 'Confirm';

  @override
  String get actionSave => 'Save';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionClose => 'Close';

  @override
  String get actionShare => 'Share';

  @override
  String get actionSearch => 'Search';

  @override
  String get actionAdd => 'Add';

  @override
  String get actionRemove => 'Remove';

  @override
  String get actionSend => 'Send';

  @override
  String get actionJoin => 'Join';

  @override
  String get actionCreate => 'Create';

  @override
  String get navChats => 'Chats';

  @override
  String get navStatus => 'Status';

  @override
  String get navCalls => 'Calls';

  @override
  String get navMarket => 'Market';

  @override
  String get chatsEmptyTitle => 'No chats yet';

  @override
  String get chatsEmptyBody => 'Your conversations will show up here.';

  @override
  String get chatsSearchHint => 'Search';

  @override
  String get chatsTyping => 'typing…';

  @override
  String chatsTypingNamed(String name) {
    return '$name is typing…';
  }

  @override
  String get chatsUnknownContact => 'not in your contacts';

  @override
  String get chatsNoMessageYet => 'No messages yet';

  @override
  String chatsYouPrefix(String message) {
    return 'You: $message';
  }

  @override
  String chatsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups',
      one: '1 group',
      zero: 'No groups',
    );
    return '$_temp0';
  }

  @override
  String get newChatTitle => 'New chat';

  @override
  String get newChatSearchHint => 'Search a contact';

  @override
  String get newChatNewGroup => 'New group';

  @override
  String get newChatNewCommunity => 'New community';

  @override
  String get newChatJoinByLink => 'Join with a link';

  @override
  String get newChatOnPokou => 'On Pokou Messenger';

  @override
  String get newChatInvite => 'Invite to Pokou Messenger';

  @override
  String get newChatNoMatch => 'No contact matches.';

  @override
  String get newChatNoRegisteredContact =>
      'None of your contacts are on Pokou yet.';

  @override
  String conversationSayHello(String name) {
    return 'Say hello to $name.';
  }

  @override
  String get conversationMessageHint => 'Message';

  @override
  String get conversationEdit => 'Edit';

  @override
  String get conversationForward => 'Forward';

  @override
  String get conversationReply => 'Reply';

  @override
  String get conversationEditWindowOver =>
      'This message can no longer be edited.';

  @override
  String get mediaPhoto => 'Photo';

  @override
  String get mediaVideo => 'Video';

  @override
  String get mediaVoice => 'Voice message';

  @override
  String get mediaDocument => 'Document';

  @override
  String get mediaLocation => 'Location';

  @override
  String get offlineTitle => 'Offline';

  @override
  String get offlineBody =>
      'You\'ll see what is already on this device. The rest arrives when the network comes back.';

  @override
  String get offlineNothingCached => 'Nothing is saved on this device yet.';

  @override
  String get offlineSending => 'Waiting to send';

  @override
  String get errorNetwork => 'Can\'t connect. Check your network.';

  @override
  String get twoStepTitle => 'Two-step verification';

  @override
  String get twoStepBody =>
      'This account is protected by a PIN. Enter it to finish signing in.';

  @override
  String get twoStepHint => 'Account PIN';

  @override
  String get errorGeneric => 'Something went wrong.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileLanguageSystem => 'Phone language';

  @override
  String get profileLanguageSubtitle => 'Choose the app language';

  @override
  String get languageFrench => 'French';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Spanish';

  @override
  String get languageRussian => 'Russian';

  @override
  String get languageArabic => 'Arabic';

  @override
  String get languageItalian => 'Italian';

  @override
  String get sparkTitle => 'Spark';

  @override
  String get sparkSubtitle => 'Today\'s date';

  @override
  String get sparkTabDiscover => 'Discover';

  @override
  String get sparkTabMatches => 'Matches';

  @override
  String get sparkTabDates => 'Dates';

  @override
  String get sparkTabMe => 'Me';

  @override
  String get sparkAddPhoto => 'Add a photo';

  @override
  String get sparkNoPhotoWarning =>
      'Add a photo — without one, almost nobody likes';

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
  String get sparkLike => 'Like';

  @override
  String get sparkPass => 'Pass';

  @override
  String get sparkAgeRestricted => 'Spark is for 18 and over.';

  @override
  String get navProfile => 'Profile';

  @override
  String get authWelcome => 'Welcome to Pokou';

  @override
  String get authSubtitle =>
      'Enter your number and we\'ll send you a code. New to Pokou? Your account is created at this step.';

  @override
  String get authPhoneHint => 'Your number';

  @override
  String get authPrivacyNote =>
      'Secure sign-in. Your number is only used to verify who you are.';

  @override
  String get authVerifyTitle => 'Verification';

  @override
  String authCodeSentTo(String phone) {
    return 'Enter the 6-digit code sent to $phone';
  }

  @override
  String get authChangeNumber => 'Change number';

  @override
  String authResendIn(String time) {
    return 'Resend the code in $time';
  }

  @override
  String get authResendSms => 'Resend by SMS';

  @override
  String get authResendWhatsapp => 'Resend via WhatsApp';

  @override
  String get authCodeSentSms => 'A new code was sent by SMS.';

  @override
  String get authCodeSentWhatsapp => 'A new code was sent on WhatsApp.';

  @override
  String get otpCallByPhone => 'Get the code by phone call';

  @override
  String otpCallByPhoneIn(String time) {
    return 'Get the code by phone call (in $time)';
  }

  @override
  String get otpCallSent => 'You will get a call that reads out the code.';

  @override
  String get chatsPin => 'Pin';

  @override
  String get chatsUnpin => 'Unpin';

  @override
  String get chatsArchive => 'Archive';

  @override
  String get chatsUnarchive => 'Unarchive';

  @override
  String get chatsMute => 'Mute';

  @override
  String get chatsUnmute => 'Unmute';

  @override
  String get chatsTag => 'Tag';

  @override
  String chatsTagNamed(String name) {
    return 'Tag $name';
  }

  @override
  String get chatsBlock => 'Block';

  @override
  String chatsBlockTitle(String name) {
    return 'Block $name?';
  }

  @override
  String get chatsBlockBody =>
      'This person won\'t be able to message or call you. They won\'t be told.';

  @override
  String get chatsPinLimit => 'Three pinned chats at most.';

  @override
  String get chatsMute8h => '8 hours';

  @override
  String get chatsMute1w => '1 week';

  @override
  String get chatsMuteAlways => 'Always';

  @override
  String get chatsAddContact => 'Add to my contacts';

  @override
  String get chatsActionFailed => 'That didn\'t work right now.';

  @override
  String get chatsNoResult => 'No results.';

  @override
  String get chatsConnectFailed => 'Can\'t connect.';

  @override
  String get navModules => 'Modules';

  @override
  String get navBroadcasts => 'Broadcast lists';

  @override
  String get navYou => 'You';

  @override
  String get convProductFallback => 'Product';

  @override
  String get convOrderUpdated => 'Order updated';

  @override
  String get convReactionFailed => 'Couldn\'t react.';

  @override
  String get convPermissionDenied => 'Permission denied.';

  @override
  String get convAttachDocument => 'Document';

  @override
  String get convAttachGallery => 'Photo (gallery)';

  @override
  String get convAttachVideo => 'Video (gallery)';

  @override
  String get convAttachCamera => 'Camera';

  @override
  String get convEditTitle => 'Edit message';

  @override
  String get convEditHint => 'Your message';

  @override
  String convForwarded(String name) {
    return 'Message forwarded to $name.';
  }

  @override
  String get convForwardFailed => 'Couldn\'t forward.';

  @override
  String get convRecordVoice => 'Record a voice note';

  @override
  String get mediaVoiceNote => 'Voice note';

  @override
  String get mediaMessage => 'Message';

  @override
  String get newChatInviteAction => 'Invite';

  @override
  String get profileGallery => 'Gallery';

  @override
  String get profileCamera => 'Camera';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get profileFullName => 'Full name';

  @override
  String get profileAbout => 'About';

  @override
  String get profileUpdateFailed => 'Couldn\'t update.';

  @override
  String get profileVerifiedPhone => 'Identity verified by phone';

  @override
  String get profilePrivacySecurity => 'Privacy & Security';

  @override
  String get profileShieldMode => 'Shield Mode';

  @override
  String get profileShieldOn => 'Shield Mode on';

  @override
  String get profileShieldOff => 'Shield Mode off';

  @override
  String get profileConnection => 'Connection';

  @override
  String get profileEncryptedTls => 'Encrypted (TLS)';

  @override
  String get profileStatusVisibility => 'Status visibility';

  @override
  String get commonEnabled => 'On';

  @override
  String get commonDisabled => 'Off';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get profileDevices => 'Linked devices';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileStorage => 'Storage and data';

  @override
  String get profileDataSaver => 'Data saver';

  @override
  String get profileSystemPrefs => 'System preferences';

  @override
  String get profileSignOut => 'Sign out';

  @override
  String modulesActivated(String name) {
    return '$name is on.';
  }

  @override
  String get modulesUnavailable => 'Modules unavailable';

  @override
  String get modulesCheckNetwork => 'Check your connection and try again.';

  @override
  String get modulesEmptyTitle => 'Nothing to add yet';

  @override
  String get modulesEmptyBody =>
      'New modules will show up here. Nothing to do in the meantime.';

  @override
  String get modulesMine => 'My apps';

  @override
  String get modulesRecommended => 'Recommended';

  @override
  String get modulesRecommendedBy => 'Picked by our team';

  @override
  String get modulesPopular => 'Popular';

  @override
  String get modulesPopularSub => 'Most switched on right now';

  @override
  String get modulesEnable => 'Turn on';

  @override
  String get modulesDisable => 'Turn off';

  @override
  String get modulesEnableFailed => 'Couldn\'t turn it on.';

  @override
  String modulesComingSoon(String name) {
    return '$name is coming soon. Update the app to get it as soon as it lands.';
  }

  @override
  String modulesUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people use it',
      one: '1 person uses it',
    );
    return '$_temp0';
  }

  @override
  String get sparkEnableLocation => 'Turn on location on your phone.';

  @override
  String get sparkLocationNeeded =>
      'Without location, Spark can\'t tell who is around you.';

  @override
  String get sparkLocationFailed => 'Couldn\'t get your location.';

  @override
  String get sparkFeedUnavailable => 'Feed unavailable';

  @override
  String get sparkPickIntentTitle => 'Pick today\'s card';

  @override
  String get sparkPickIntentBody =>
      'Say what you\'re after today to see who wants the same.';

  @override
  String get sparkLocationStale => 'Your location isn\'t current';

  @override
  String get sparkLocationStaleBody =>
      'Spark only shows people within 5 km. Without a fresh location it can\'t show anything.';

  @override
  String get sparkShareLocation => 'Share my location';

  @override
  String get sparkQuotaTitle => 'You\'ve seen today\'s profiles';

  @override
  String get sparkQuotaBody =>
      'Come back tomorrow, or get Spark+ to browse without a limit.';

  @override
  String get sparkNobodyTitle => 'Nobody right now';

  @override
  String get sparkNobodyBody =>
      'Few people want the same thing here and now. Try later — or change your card.';

  @override
  String get sparkPickCard => 'Pick your card';

  @override
  String get sparkTodayLooking => 'What you\'re after today';

  @override
  String get sparkCardExpired => 'Your card has expired';

  @override
  String sparkHoursLeft(int hours) {
    return '${hours}h left';
  }

  @override
  String sparkMinutesLeft(int minutes) {
    return '$minutes min left';
  }

  @override
  String get sparkIntentSheetTitle => 'Today, I\'m after';

  @override
  String get sparkIntentSheetBody =>
      'Your card expires in 24 h. You\'ll only see people who picked the same.';

  @override
  String get sparkLikesExhausted =>
      'You\'re out of likes for today. Get a pack in \"Me\".';

  @override
  String get sparkMatchesUnavailable => 'Matches unavailable';

  @override
  String get sparkNoMatchTitle => 'No match yet';

  @override
  String get sparkNoMatchBody =>
      'When you both like each other, a ten-minute room opens. That is where it plays out.';

  @override
  String get sparkOpenRooms => 'Open rooms';

  @override
  String get sparkRoomsClose => 'They close on their own';

  @override
  String get sparkMyMatches => 'My matches';

  @override
  String get sparkNext => 'Next';

  @override
  String get sparkPhotoFailed => 'Couldn\'t add the photo.';

  @override
  String get sparkGoFaster => 'Move faster';

  @override
  String get sparkNoExpiry => 'Never expires';

  @override
  String get sparkPlusActive => 'Active — extends your subscription';

  @override
  String get sparkPlusPitch => 'Unlimited profiles, one month';

  @override
  String get sparkBoost => 'Top Profile';

  @override
  String get sparkBoostPitch => 'At the top of the feed for an hour';

  @override
  String get sparkAroundMe => 'Around me';

  @override
  String get sparkSafety => 'Safety';

  @override
  String get sparkSafetyPitch => 'Quiet alert and circle of trust';

  @override
  String get sparkWingman => 'My friends\' take';

  @override
  String get sparkWingmanPitch => 'Profiles someone asked you about';

  @override
  String get sparkUploading => 'Uploading…';

  @override
  String get sparkKarma => 'Street Cred';

  @override
  String get sparkCanInvite => 'You can invite';

  @override
  String get sparkCannotInvite => 'Too low to invite. Keep your dates.';

  @override
  String sparkLikersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people liked you',
      one: 'One person liked you',
    );
    return '$_temp0';
  }

  @override
  String get sparkSeeWho => 'See who';

  @override
  String get sparkFindInDiscover => 'Find them in Discover.';

  @override
  String get sparkPaymentPendingLikers =>
      'The list opens as soon as the payment is confirmed.';

  @override
  String get sparkPaymentPendingLikes =>
      'Your likes arrive as soon as the payment is confirmed.';

  @override
  String get sparkPaymentPendingPlus =>
      'Spark+ turns on as soon as the payment is confirmed.';

  @override
  String get sparkPaymentPendingBoost =>
      'Your profile moves up as soon as the payment is confirmed.';

  @override
  String get sparkBirthDateLabel => 'Your date of birth';

  @override
  String get sparkNameAndBirthNeeded =>
      'A first name and a date of birth, at least.';

  @override
  String get sparkProfileFailed => 'Couldn\'t create the profile.';

  @override
  String get sparkCreateProfile => 'Create your profile';

  @override
  String get sparkStep1Title => 'You say what you\'re after, today';

  @override
  String get sparkStep1Body =>
      'Your card expires in 24 h. You only see people after the same thing, within 5 km.';

  @override
  String get sparkStep2Title => 'Ten minutes of voice before typing';

  @override
  String get sparkStep2Body =>
      'After a match, a room opens: voice and stickers only. Fake profiles don\'t get past it.';

  @override
  String get sparkStep3Title => 'Your people know where you are';

  @override
  String get sparkStep3Body =>
      'A quiet gesture alerts your circle with your location. We also ask if you\'re all right during the date.';

  @override
  String get sparkSeparateTitle => 'Your profile is separate from Pokou';

  @override
  String get sparkSeparateBody =>
      'Your Pokou name and number are never shown here. Choose what you want to display.';

  @override
  String get sparkDisplayName => 'Display name';

  @override
  String get sparkNameExample => 'e.g. Ama';

  @override
  String get sparkBirthDate => 'Date of birth';

  @override
  String get sparkBirthDateLocked => 'It can\'t be changed afterwards.';

  @override
  String get sparkChoose => 'Choose';

  @override
  String get sparkYouAre => 'You are';

  @override
  String get sparkWoman => 'A woman';

  @override
  String get sparkMan => 'A man';

  @override
  String get sparkOther => 'Other';

  @override
  String get sparkBioLabel => 'A line about you (optional)';

  @override
  String get sparkBioHint => 'What\'s worth knowing before meeting you';

  @override
  String get sparkCreateAction => 'Create my profile';

  @override
  String get truthSubtitle => 'A paid question, a free answer';

  @override
  String get truthAsk => 'Ask a question';

  @override
  String get truthForMe => 'For me';

  @override
  String get truthMine => 'My questions';

  @override
  String get truthUnavailable => 'Questions unavailable';

  @override
  String get truthEmptyTitle => 'No questions yet';

  @override
  String get truthEmptyBody =>
      'When someone pays to ask you a question, it shows up here. You stay free to decline.';

  @override
  String get truthYourAnswer => 'Your answer';

  @override
  String get truthAnswerPrivacy =>
      'It only goes to the person who paid. Pokou republishes it nowhere.';

  @override
  String get truthWhatToSay => 'What you want to say';

  @override
  String get truthSendAnswer => 'Send my answer';

  @override
  String get truthAskedAnon => 'Asked anonymously';

  @override
  String get truthDecline => 'Decline';

  @override
  String get truthAnswer => 'Answer';

  @override
  String get truthDeclineFree =>
      'Declining costs you nothing. You\'re only paid for answering.';

  @override
  String get truthHistoryUnavailable => 'History unavailable';

  @override
  String get truthNothingAsked => 'You haven\'t asked anything yet';

  @override
  String get truthNothingAskedBody =>
      'Ask someone a question: they\'ll see the amount and the question, never your name.';

  @override
  String get truthAnswered => 'Answered';

  @override
  String get truthDeclined => 'Declined';

  @override
  String get truthPending => 'Pending';

  @override
  String truthToSomeone(String name) {
    return 'To $name';
  }

  @override
  String get truthSomeone => 'someone';

  @override
  String get truthPreferredNot => 'They chose not to answer.';

  @override
  String get truthAwaitingAnswer => 'Waiting for an answer.';

  @override
  String get truthToWhom => 'To whom?';

  @override
  String truthQuestionTo(String name) {
    return 'A question for $name';
  }

  @override
  String get truthAnonTitle => 'Your name isn\'t shown';

  @override
  String get truthAnonBody =>
      'They see the amount and the question, never who sent them.';

  @override
  String get truthFreeTitle => 'They stay free to decline';

  @override
  String get truthFreeBody =>
      'Declining earns them nothing: they\'re only paid for answering.';

  @override
  String get truthPrivateTitle => 'The answer goes only to you';

  @override
  String get truthPrivateBody =>
      'Pokou republishes it nowhere, and it expires after seven days without an answer.';

  @override
  String get truthYourQuestion => 'Your question';

  @override
  String get truthQuestionHint => 'What you\'d really like to know';

  @override
  String get truthHowMuch => 'How much you\'re offering';

  @override
  String truthAskForAmount(int amount) {
    return 'Ask the question — $amount FCFA';
  }

  @override
  String get truthWriteFirst => 'Write your question first.';

  @override
  String get truthPaymentPending =>
      'Your question goes out as soon as the payment is confirmed.';

  @override
  String get hypeFinished => 'Finished';

  @override
  String get hypeSubtitle => 'One goal, the whole room';

  @override
  String get hypeLaunch => 'Launch a goal';

  @override
  String get hypeOngoing => 'Live';

  @override
  String get hypeMine => 'Mine';

  @override
  String get hypeNoneTitle => 'No goal running';

  @override
  String get hypeNoneBody =>
      'When a creator launches a goal, it shows here until the bar is hit.';

  @override
  String get hypeMineEmpty => 'Nothing yet';

  @override
  String get hypeMineEmptyBody =>
      'Your goals and the ones you backed will show up here.';

  @override
  String get hypeUnavailable => 'Goals unavailable';

  @override
  String get hypeCreator => 'Creator';

  @override
  String get hypeTierReached => 'Goal reached';

  @override
  String get hypeGoal => 'Goal';

  @override
  String get hypeNotFound => 'Goal not found';

  @override
  String get hypeMaybeRemoved => 'It may have been taken down.';

  @override
  String get hypeUnlocked => 'The bar is hit. The promise is unlocked.';

  @override
  String get hypeContribute => 'Move the bar';

  @override
  String get hypePushers => 'Who\'s pushing';

  @override
  String get hypeBeFirst => 'Nobody yet. Be the first.';

  @override
  String get hypeContributor => 'Contributor';

  @override
  String commonDueToYou(int amount) {
    return 'Owed to you: $amount FCFA';
  }

  @override
  String get commonManualPayout =>
      'Payouts are made by the Pokou team, on request.';

  @override
  String get hypeStepTogetherTitle => 'Everyone pushes together';

  @override
  String get hypeStepTogetherBody =>
      'Every contribution raises the bar, and everyone sees it hit at the same time.';

  @override
  String get hypeStepPromiseTitle => 'What you promise';

  @override
  String get hypeStepPromiseBody =>
      'Visible before anyone pays. It\'s your commitment if the goal is met.';

  @override
  String get hypeStepOneTitle => 'One goal at a time';

  @override
  String get hypeStepOneBody =>
      'Two goals at once would put your backers in competition with themselves.';

  @override
  String get commonTitle => 'Title';

  @override
  String get hypeTitleExample => 'e.g. 100,000 and I sing';

  @override
  String get hypePromiseLabel => 'What you unlock if the goal is met';

  @override
  String get hypePromiseHint =>
      'Be specific: this is what your backers are buying.';

  @override
  String get hypeGoalAmount => 'Goal in FCFA';

  @override
  String get commonDuration => 'Duration';

  @override
  String get hypeLaunchAction => 'Launch';

  @override
  String get hypeFieldsNeeded => 'Title, promise and goal are required.';

  @override
  String get hypeAlreadyRunning => 'You already have a goal running.';

  @override
  String get hypeContributeNote =>
      'Your contribution moves the bar and unlocks content. It is not refundable.';

  @override
  String get commonAmount => 'Amount';

  @override
  String hypeJoinForAmount(int amount) {
    return 'Chip in — $amount FCFA';
  }

  @override
  String get hypePaymentPending =>
      'The bar moves as soon as the payment is confirmed.';

  @override
  String get ceremonyWedding => 'Wedding';

  @override
  String get ceremonyBaptism => 'Christening';

  @override
  String get ceremonyFuneral => 'Funeral';

  @override
  String get ceremonyOther => 'Other';

  @override
  String get ceremonyTitle => 'Pots';

  @override
  String get ceremonySubtitle => 'Contributions, without the chasing';

  @override
  String get ceremonyNew => 'New pot';

  @override
  String get ceremonyUnavailable => 'Pots unavailable';

  @override
  String get ceremonyNone => 'No pots';

  @override
  String get ceremonyNoneBody =>
      'Wedding, christening, funeral: create the pot, invite, and everyone gives what they can.';

  @override
  String ceremonyGoalHint(int amount) {
    return 'Indicative goal: $amount FCFA';
  }

  @override
  String get ceremonyOne => 'Pot';

  @override
  String get ceremonyNotFound => 'Pot not found';

  @override
  String get ceremonyMaybeClosed => 'It may have been closed.';

  @override
  String get ceremonyJoin => 'Chip in';

  @override
  String get ceremonyClose => 'Close the pot';

  @override
  String get ceremonyContributions => 'Contributions';

  @override
  String get ceremonyNobodyYet => 'Nobody has chipped in yet.';

  @override
  String get ceremonyAnonGift => 'Anonymous contribution';

  @override
  String get ceremonyContributor => 'Contributor';

  @override
  String get ceremonyCollected => 'collected';

  @override
  String get ceremonyYouOrganize => 'you\'re organizing';

  @override
  String get ceremonyNewSubtitle =>
      'You follow the contributions. Pokou never chases those who haven\'t given.';

  @override
  String get ceremonyOccasion => 'Occasion';

  @override
  String get ceremonyTitleExample => 'e.g. Kossi and Ama\'s wedding';

  @override
  String get ceremonyFewWords => 'A few words (optional)';

  @override
  String get ceremonyFewWordsHint =>
      'The date, the place, what the money is for.';

  @override
  String get ceremonyGoalOptional => 'Goal in FCFA (optional)';

  @override
  String get ceremonyGoalNote =>
      'Indicative: the pot keeps accepting beyond it.';

  @override
  String get ceremonyCreate => 'Create the pot';

  @override
  String get ceremonyNeedTitle => 'Give the pot a title.';

  @override
  String ceremonyJoinTo(String title) {
    return 'Chip in — $title';
  }

  @override
  String get ceremonyOtherAmount => 'Or another amount';

  @override
  String get ceremonyWordOptional => 'A word (optional)';

  @override
  String get ceremonyWordHint => 'What you want to tell them';

  @override
  String get ceremonyAnonToggle => 'Contribute anonymously';

  @override
  String get ceremonyAnonNote =>
      'Your name is hidden. The amount still counts in the total.';

  @override
  String ceremonyJoinAmount(int amount) {
    return 'Chip in — $amount FCFA';
  }

  @override
  String get ceremonyMinimum => 'The minimum is 100 FCFA.';

  @override
  String get ceremonyPaymentPending =>
      'Your contribution shows as soon as the payment is confirmed.';

  @override
  String get vipSubtitle => 'Your subscribers, your space';

  @override
  String get vipDiscover => 'Discover';

  @override
  String get vipMySubs => 'My subscriptions';

  @override
  String get vipMyRoom => 'My room';

  @override
  String get vipNoRoomOpen => 'No rooms open';

  @override
  String get vipNoRoomOpenBody => 'Rooms that creators open will show up here.';

  @override
  String get vipNoSub => 'No subscriptions';

  @override
  String get vipNoSubBody =>
      'Subscribe to a room to find everything its creator posts here.';

  @override
  String get vipUnavailable => 'Rooms unavailable';

  @override
  String get vipCreator => 'Creator';

  @override
  String vipUntil(String date) {
    return 'Until $date';
  }

  @override
  String get vipPaymentPending =>
      'The room opens as soon as the payment is confirmed.';

  @override
  String get vipRoom => 'Room';

  @override
  String get vipNotFound => 'Room not found';

  @override
  String get vipMaybeClosed => 'It may have been closed.';

  @override
  String get vipStepAllTitle => 'Everything posted here';

  @override
  String get vipStepAllBody =>
      'You immediately see what\'s already posted, and everything that follows.';

  @override
  String get vipStepDaysTitle => 'Thirty days';

  @override
  String get vipStepDaysBody =>
      'Access stops on its own at the end. Nothing continues unless you decide it.';

  @override
  String get vipStepNoRenewTitle => 'No automatic renewal';

  @override
  String get vipStepNoRenewBody =>
      'Pokou doesn\'t keep your payment method. To continue, you pay again, once.';

  @override
  String vipSubscribeFor(int amount) {
    return 'Subscribe — $amount FCFA';
  }

  @override
  String get vipLockedTitle => 'Subscribers-only content';

  @override
  String get vipLockedBody =>
      'The rest of the room opens as soon as the payment is confirmed.';

  @override
  String get vipNothingYet => 'Nothing yet';

  @override
  String get vipNothingYetBody => 'This room has no posts yet.';

  @override
  String get vipPosts => 'Posts';

  @override
  String get vipRoomUnavailable => 'Room unavailable';

  @override
  String get vipOpenYourRoom => 'Open your room';

  @override
  String get vipOpenYourRoomBody =>
      'Subscribers pay once for thirty days and see everything you post here. You set the price.';

  @override
  String get vipOpenAction => 'Open my room';

  @override
  String get vipPublish => 'Post';

  @override
  String get vipSeeMyRoom => 'See my room';

  @override
  String get vipOpen => 'Open';

  @override
  String get vipClosed => 'Closed';

  @override
  String get vipEarnings => 'Your earnings';

  @override
  String vipCollected(int amount) {
    return '$amount FCFA collected';
  }

  @override
  String get vipDueNote =>
      'The amount owed to you. Payouts are made by the Pokou team, on request.';

  @override
  String get vipEditRoom => 'Edit my room';

  @override
  String get vipPriceNote =>
      'A new price only applies to future subscriptions: everyone paid theirs upfront.';

  @override
  String get vipRoomName => 'Room name';

  @override
  String get vipRoomNameHint => 'e.g. Behind the scenes';

  @override
  String get vipPitchLabel => 'What subscribers will find there';

  @override
  String get vipPitchNote =>
      'Shown before paying — it\'s what makes people subscribe.';

  @override
  String get vipPitchHint => 'Photos, announcements, voice notes…';

  @override
  String get vipMonthlyPrice => 'Monthly price in FCFA';

  @override
  String get vipAcceptNew => 'Accept new subscribers';

  @override
  String get vipAcceptNewNote =>
      'Current subscribers keep their access until it ends.';

  @override
  String get vipFieldsNeeded => 'Name, description and price are required.';

  @override
  String get vipPublishTitle => 'Post in my room';

  @override
  String get vipPublishNote => 'Visible only to your current subscribers.';

  @override
  String get vipYourMessage => 'Your message';

  @override
  String get vipShareHint => 'What you want to share';

  @override
  String vipEarningsSummary(int count, int amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subscriptions',
      one: '1 subscription',
    );
    return '$_temp0 • $amount FCFA collected';
  }

  @override
  String get datesUnavailable => 'Dates unavailable';

  @override
  String get datesNone => 'No dates planned';

  @override
  String get datesNoneBody =>
      'Once past the room, suggest a place. You pay upfront, and the money is only released once you both confirm.';

  @override
  String get datesNotNow => 'That\'s not possible right now.';

  @override
  String get datesCancelTitle => 'Cancel the date?';

  @override
  String get datesCancelFree =>
      'You\'re more than 24 h out: you\'ll be fully refunded.';

  @override
  String get datesCancelLate =>
      'Less than 24 h left. The venue has already booked; your payment stays with them.';

  @override
  String get datesKeep => 'Keep it';

  @override
  String get datesCancelAction => 'Cancel the date';

  @override
  String get datesAwaitingPayment => 'Awaiting payment';

  @override
  String get datesPaidToConfirm => 'Paid — to confirm';

  @override
  String get datesDone => 'Done';

  @override
  String get datesRefunded => 'Refunded';

  @override
  String get datesNoShow => 'No-show reported';

  @override
  String get datesCancelled => 'Cancelled';

  @override
  String get datesOne => 'Date';

  @override
  String datesWithPeer(String venue, String name) {
    return '$venue • with $name';
  }

  @override
  String get datesYourMatch => 'your match';

  @override
  String get datesWentWell => 'It went well';

  @override
  String get datesYouConfirmed =>
      'You\'ve confirmed. We\'re waiting on the other side.';

  @override
  String get datesNoShowAction => 'They didn\'t show';

  @override
  String get datesVoucher => 'Your voucher, to give on site';

  @override
  String get datesPickBoth => 'Pick a package and a time.';

  @override
  String get datesVoucherPending =>
      'Your voucher is issued as soon as the payment is confirmed.';

  @override
  String get datesBookingFailed => 'The booking didn\'t go through.';

  @override
  String get datesWhereTo => 'Where are you going?';

  @override
  String get datesStepPayTitle => 'You pay upfront, nothing is released';

  @override
  String get datesStepPayBody =>
      'The money is held. It only reaches the venue if you both confirm.';

  @override
  String get datesStepCancelTitle => 'Free cancellation over 24 h ahead';

  @override
  String get datesStepCancelBody =>
      'Full refund. Under that, the venue has already booked and keeps your payment.';

  @override
  String get datesStepNoShowTitle => 'If they don\'t show';

  @override
  String get datesStepNoShowBody =>
      'Half comes back to you. The app takes nothing on a missed date.';

  @override
  String get datesThePackage => 'The package';

  @override
  String get datesPacksUnavailable => 'Packages aren\'t available right now.';

  @override
  String get datesNoPackNearby => 'No packages are offered near you yet.';

  @override
  String get datesWhen => 'When?';

  @override
  String get datesPickWhen => 'Pick the date and time';

  @override
  String get datesBook => 'Book';

  @override
  String datesBookAmount(int amount) {
    return 'Book — $amount FCFA';
  }

  @override
  String get roomNeedMic =>
      'Without a mic there are only stickers — the room is voice.';

  @override
  String get roomVoiceFailed => 'The voice note didn\'t send.';

  @override
  String get roomBothYes => 'You\'re on. You can suggest a date now.';

  @override
  String get roomWaitingOther =>
      'Noted. We\'re waiting on their answer before the countdown ends.';

  @override
  String get roomExtendPending =>
      'Ten more minutes as soon as the payment is confirmed.';

  @override
  String get roomTitle => 'Entry room';

  @override
  String get roomNotFound => 'Room not found';

  @override
  String get roomMaybeClosed => 'It may have closed.';

  @override
  String get roomVoiceOnly => 'Voice and stickers only';

  @override
  String get roomTimeUp => 'Time\'s up.';

  @override
  String roomTimeLeft(String clock) {
    return '$clock left to decide together';
  }

  @override
  String get roomSaySomething => 'Say something';

  @override
  String get roomNoTextBody =>
      'No text here: a voice note or a sticker. That\'s what tells a real person from a copied message.';

  @override
  String get roomVoice => 'Voice';

  @override
  String get roomWaitingReply => 'Waiting for their answer';

  @override
  String roomExtendFor(int amount) {
    return 'Ten more minutes — $amount FCFA';
  }

  @override
  String get roomBothSaidYes => 'You both said yes.';

  @override
  String get roomSaved => 'The match is saved. You can suggest a date.';

  @override
  String get roomClosedNoAnswer => 'The room closed with no answer.';

  @override
  String get roomSuggestDate => 'Suggest a date';

  @override
  String get safetyCheckin => 'All good?';

  @override
  String get safetyCheckinBody =>
      'Without a reply within five minutes, your safety circle is alerted with your location.';

  @override
  String get safetyAllGood => 'Yes, all good';

  @override
  String get safetyCircleAlerted => 'Your circle has been alerted.';

  @override
  String get safetyNoCircle =>
      'Alert recorded. Add people close to you so they\'re alerted next time.';

  @override
  String get safetyWhoToAlert => 'Who to alert?';

  @override
  String get safetyWhoToAlertBody =>
      'These people get your live location if you raise an alert.';

  @override
  String get safetyTitle => 'Safety';

  @override
  String get safetySubtitle => 'Who gets told if things go wrong';

  @override
  String get safetyQuietAlert => 'Quiet alert';

  @override
  String get safetyQuietAlertBody =>
      'Alerts your circle with your location. Nothing shows on your phone screen.';

  @override
  String get safetyTrigger => 'Raise an alert';

  @override
  String get safetyMyCircle => 'My circle';

  @override
  String get safetyThreeEnough => 'Three people is enough';

  @override
  String get safetyNobodyYet =>
      'Nobody yet. Without a circle, an alert is recorded but tells no one.';

  @override
  String get safetyAddSomeone => 'Add someone';

  @override
  String get wingmanTitle => 'Friends\' take';

  @override
  String get wingmanAnon => 'Your take stays anonymous';

  @override
  String get wingmanUnavailable => 'Requests unavailable';

  @override
  String get wingmanNothing => 'Nothing to weigh in on';

  @override
  String get wingmanNothingBody =>
      'When a friend asks what you think of a profile, it shows up here.';

  @override
  String wingmanAsksYou(String name) {
    return '$name is asking what you think';
  }

  @override
  String get wingmanMeh => 'Meh';

  @override
  String get wingmanWorthIt => 'Worth it';

  @override
  String get wingmanPrivacy =>
      'Your friend only sees whether the group approves, never who said what.';

  @override
  String get marketLocationOff => 'Location services are off.';

  @override
  String get marketGpsDenied => 'Location permission denied.';

  @override
  String get marketGpsApplied => 'GPS location applied.';

  @override
  String get marketGpsFailed => 'Couldn\'t get your location.';

  @override
  String get marketYourArea => 'Your area';

  @override
  String get marketCityOrArea => 'City and area';

  @override
  String get marketLocationCleared => 'Location cleared.';

  @override
  String get marketUseGps => 'Use my GPS location';

  @override
  String get marketApply => 'Apply';

  @override
  String marketRemoveProduct(String name) {
    return 'Remove \"$name\"?';
  }

  @override
  String get marketProductUnavailable => 'Product unavailable.';

  @override
  String get marketPaymentUnavailable => 'Mobile Money payment unavailable.';

  @override
  String get marketCheckoutUnreachable => 'Mobile Money checkout unreachable.';

  @override
  String get marketBoostDone => 'Payment done: listing sponsored.';

  @override
  String get marketBoostPending => 'Boost payment pending.';

  @override
  String get marketBoostFailed => 'Can\'t boost right now.';

  @override
  String get marketTitle => 'Assimé';

  @override
  String get marketBecomeSeller => 'Become a verified seller';

  @override
  String get marketAddProduct => 'Add a product';

  @override
  String get marketAroundYou => 'Around you';

  @override
  String get marketMyGps => 'My GPS location';

  @override
  String get marketPickArea => 'Pick an area';

  @override
  String get marketNearYou => 'Products near you';

  @override
  String get marketUnavailable => 'Marketplace unavailable.';

  @override
  String get marketNoProduct => 'No products posted.';

  @override
  String get marketNoMatch => 'No product matches this search.';

  @override
  String get marketAllShown => 'All products are shown';

  @override
  String get marketMyCatalogue => 'My catalogue';

  @override
  String get marketSwipeCatalogue => 'Swipe to see all your products';

  @override
  String get marketCatalogueEmpty => 'Your catalogue is empty';

  @override
  String get marketCatalogueEmptyBody =>
      'Add your first product to start selling!';

  @override
  String get marketBoosted => 'Sponsored';

  @override
  String get vitrineSeeProduct => 'View item';

  @override
  String get vitrineHint => 'Tap the item to open it';

  @override
  String get vitrineTitle => 'Marketplace showcase';

  @override
  String get versesMorning => 'Morning verse';

  @override
  String get versesEvening => 'Evening verse';

  @override
  String get versesChannel => 'Daily verses';

  @override
  String get versesChannelDesc => 'Your 6 am and 6 pm verses';

  @override
  String get versesSchedule => 'Every day at 6 am and 6 pm';

  @override
  String get versesThisMorning => 'This morning';

  @override
  String get versesThisEvening => 'This evening';

  @override
  String get versesBibleTitle => 'Bible verses';

  @override
  String get versesQuranTitle => 'Quran verses';

  @override
  String get versesShare => 'Share';

  @override
  String get versesOfflineHint =>
      'Verses arrive even offline: they are already on your phone.';

  @override
  String get marketBoosted48h => 'Sponsored';

  @override
  String get marketBoost => 'Feature';

  @override
  String get marketRemove => 'Remove';

  @override
  String get marketGpsSaved => 'GPS location saved.';

  @override
  String get marketNameAndPrice => 'A name and a price are required.';

  @override
  String get marketEditProduct => 'Edit product';

  @override
  String get marketMainPhoto => 'Main photo';

  @override
  String get marketOtherPhotos => 'Other photos';

  @override
  String get marketDescription => 'Description';

  @override
  String get marketCurrency => 'Currency';

  @override
  String get marketCategory => 'Category';

  @override
  String get marketPickCategory => 'Pick a category';

  @override
  String get marketSpecifyCategory => 'Specify the category';

  @override
  String marketGpsCoords(String lat, String lon) {
    return 'GPS coordinates: $lat, $lon';
  }

  @override
  String get marketUploadingPhoto => 'Uploading the photo…';

  @override
  String get marketAddPhoto => 'Add a photo';

  @override
  String get groupEditName => 'Edit name';

  @override
  String get groupAddPhoto => 'Add a photo';

  @override
  String get groupChangePhoto => 'Change photo';

  @override
  String get groupRemovePhoto => 'Remove photo';

  @override
  String get groupNoLink => 'No active link';

  @override
  String get groupLinkActive => 'A link is active';

  @override
  String get groupCreator => 'Creator';

  @override
  String get groupAdmin => 'Admin';

  @override
  String get groupAddMembers => 'Add participants';

  @override
  String get groupLeave => 'Leave the group';

  @override
  String get groupName => 'Group name';

  @override
  String get groupCopyLink => 'Copy the link';

  @override
  String get groupRegenLink => 'Regenerate the link';

  @override
  String get groupDisableLink => 'Disable the link';

  @override
  String get groupLinkCopied => 'Link copied.';

  @override
  String get groupLinkDisabled => 'Link disabled.';

  @override
  String get groupAllContactsIn =>
      'All your Pokou contacts are already in this group.';

  @override
  String get groupAddToGroup => 'Add to the group';

  @override
  String groupMembersAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants added.',
      one: 'Participant added.',
    );
    return '$_temp0';
  }

  @override
  String get groupLeaveTitle => 'Leave the group?';

  @override
  String groupLeaveBody(String name) {
    return 'You\'ll stop receiving messages from \"$name\".';
  }

  @override
  String get groupLeaveAction => 'Leave';

  @override
  String get groupNoMessage => 'No messages. Start the conversation.';

  @override
  String get groupNotEncryptedNotice =>
      'End-to-end encrypted: only members can read these messages.';

  @override
  String get botLabel => 'Bot';

  @override
  String get botConversationNotice =>
      'You are writing to a business\'s bot. These messages are not end-to-end encrypted: the business reads what you send.';

  @override
  String get groupAdminsOnly => 'Admins only';

  @override
  String get groupCallOngoing => 'Call in progress';

  @override
  String get communityEdit => 'Edit the community';

  @override
  String get commonName => 'Name';

  @override
  String get communityEditFailed => 'Couldn\'t save the change.';

  @override
  String get communityAddGroup => 'Add a group';

  @override
  String get communityNewGroup => 'Create a new group';

  @override
  String get communityAttachGroup => 'Attach an existing group';

  @override
  String communityDetachTitle(String name) {
    return 'Detach \"$name\"?';
  }

  @override
  String get communityDetachBody =>
      'The group leaves the community but keeps existing: its chat and members don\'t change.';

  @override
  String get communityDetach => 'Detach';

  @override
  String get communityDetachFailed => 'Couldn\'t detach this group.';

  @override
  String get communityLinkNote =>
      'Anyone with this link joins the community and its Announcements group — not the other groups, which are joined one by one.';

  @override
  String get communityActionFailed => 'That didn\'t work.';

  @override
  String get communityLeaveTitle => 'Leave the community?';

  @override
  String get communityLeaveBody =>
      'You\'ll stop getting its announcements. The groups you joined stay yours.';

  @override
  String get communityLeave => 'Leave the community';

  @override
  String get communityLeaveFailed => 'Couldn\'t leave the community.';

  @override
  String get communityOne => 'Community';

  @override
  String get communityUnavailable =>
      'Community unavailable — check your connection.';

  @override
  String get communityGroups => 'GROUPS';

  @override
  String get communityAnnouncements => 'Announcements · admins only';

  @override
  String get communityOnlyAdminGroups =>
      'Only groups you administer can join a community.';

  @override
  String get channelPostsUnavailable => 'Posts unavailable.';

  @override
  String get channelReactionFailed => 'Reaction not saved.';

  @override
  String get channelPostFailed => 'Couldn\'t post.';

  @override
  String get channelEditPost => 'Edit the post';

  @override
  String get channelEditTooOld => 'Can\'t edit — the post is too old.';

  @override
  String get channelDeletePost => 'Delete the post?';

  @override
  String get channelDeleteBody => 'It disappears for every subscriber.';

  @override
  String get channelDeleteFailed => 'Couldn\'t delete.';

  @override
  String get channelLinkCopied => 'Channel link copied.';

  @override
  String get channelLinkUnavailable => 'Link unavailable.';

  @override
  String get channelEdit => 'Edit the channel';

  @override
  String get channelPublish => 'Post';

  @override
  String channelFollowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subscribers',
      one: '1 subscriber',
    );
    return '$_temp0';
  }

  @override
  String get channelFollowing => 'Following';

  @override
  String get channelEdited => '· edited';

  @override
  String get channelImageFailed => 'Image not sent.';

  @override
  String get channelNewPost => 'New post';

  @override
  String get channelPostHint => 'Your announcement…';

  @override
  String pollAnswerN(int index) {
    return 'Answer $index';
  }

  @override
  String get pollAddAnswer => 'Add an answer';

  @override
  String get pollMultiple => 'Multiple answers allowed';

  @override
  String get pollAddImage => 'Add an image';

  @override
  String get pollRemove => 'Remove the poll';

  @override
  String get pollOne => 'Poll';

  @override
  String get pollQuestion => 'Your question';

  @override
  String get commonSending => 'Sending…';

  @override
  String channelPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posts',
      one: '1 post',
    );
    return '$_temp0';
  }

  @override
  String get lockChooseCode => 'Choose a code';

  @override
  String get lockCodeRule =>
      '4 to 8 digits. The code never leaves this device and cannot be recovered — if you forget it, the lock is released by verifying your phone number.';

  @override
  String get lockCode => 'Code';

  @override
  String get lockConfirmCode => 'Confirm the code';

  @override
  String get lockTooShort => 'The code must be at least 4 digits.';

  @override
  String get lockMismatch => 'The two codes do not match.';

  @override
  String get lockCurrentCode => 'Current code';

  @override
  String get lockValidate => 'Validate';

  @override
  String get lockEnabledToast => 'Lock enabled.';

  @override
  String get lockSaveFailed => 'Could not save the code.';

  @override
  String get lockEnterCurrent => 'Enter the current code';

  @override
  String get lockWrongCode => 'Wrong code.';

  @override
  String get lockCodeChanged => 'Code changed.';

  @override
  String get lockEnterToDisable => 'Enter the code to disable';

  @override
  String get lockDisabledToast => 'Lock disabled.';

  @override
  String get lockTitle => 'App lock';

  @override
  String get lockByCode => 'Lock with a code';

  @override
  String get lockOn => 'On';

  @override
  String get lockOff => 'Off';

  @override
  String get lockChangeCode => 'Change the code';

  @override
  String get lockFootnoteKeystore =>
      'Pokou asks for the code every time it returns to the foreground. The code is kept in the system\'s secure store (Keystore), not sent to the server: it protects the screen, not the data on the device itself.';

  @override
  String get lockFootnoteBiometrics =>
      'Fingerprint unlock is not offered yet — it requires an Android configuration change (FlutterFragmentActivity and the USE_BIOMETRIC permission).';

  @override
  String get lockScreenTitle => 'Pokou is locked';

  @override
  String get lockEnterToContinue => 'Enter your code to continue.';

  @override
  String get lockUnlock => 'Unlock';

  @override
  String get lockForgotQuestion => 'Forgot your code?';

  @override
  String get lockSendFailed => 'Could not send — check your connection.';

  @override
  String get lockRemovedToast =>
      'Lock removed. You can choose a new code in Profile.';

  @override
  String get lockVerifyFailed => 'Verification failed — check your connection.';

  @override
  String get lockLogoutQuestion => 'Log out?';

  @override
  String get lockLogoutBody =>
      'Use this if you no longer have access to this number. Your conversations stay on the server, but you will need a reachable number to sign back in.';

  @override
  String get lockLogout => 'Log out';

  @override
  String get lockForgotTitle => 'Forgotten code';

  @override
  String get lockNoPhoneOnDevice =>
      'Could not find your number on this device.';

  @override
  String lockEnterSentCode(String phone) {
    return 'Enter the code sent to $phone by SMS and WhatsApp.';
  }

  @override
  String lockForgotExplain(String phone) {
    return 'The lock code is stored only on this device and cannot be recovered. To remove the lock, verify your number $phone.';
  }

  @override
  String get lockLift => 'Remove the lock';

  @override
  String get lockSendCode => 'Send a code';

  @override
  String get lockResendCode => 'Resend the code';

  @override
  String get lockNoAccessToNumber => 'I no longer have access to this number';

  @override
  String get notifInApp => 'In the app';

  @override
  String get notifMessages => 'Messages';

  @override
  String get notifMessagesSub => 'One-to-one chats';

  @override
  String get notifMessagesSemantic => 'Message notifications';

  @override
  String get notifGroups => 'Groups';

  @override
  String get notifGroupsSub => 'Group chats';

  @override
  String get notifGroupsSemantic => 'Group notifications';

  @override
  String get notifCallsSub => 'Incoming audio and video calls';

  @override
  String get notifCallsSemantic => 'Call notifications';

  @override
  String get notifSound => 'Sound and vibration';

  @override
  String get notifSoundSemantic => 'Notification sound';

  @override
  String get notifCallsFootnote =>
      'Turning calls off here only removes the banner shown while Pokou is open: an incoming call still rings full screen, otherwise you would miss calls without knowing.';

  @override
  String get notifSystem => 'System';

  @override
  String get notifWebEnable => 'Enable browser notifications';

  @override
  String get notifWebEnableSub =>
      'Allow this browser to receive Pokou notifications.';

  @override
  String get notifWebEnabled => 'Browser notifications enabled.';

  @override
  String get notifWebEnableFailed =>
      'Could not enable notifications. Check this site\'s browser settings.';

  @override
  String get notifAndroidSettings => 'Android settings';

  @override
  String get notifAndroidSettingsSub =>
      'Permission, channels, per-channel sound';

  @override
  String get notifSystemFootnote =>
      'When Pokou is closed, Android displays incoming notifications itself, without running the app: only the system settings above can change them.';

  @override
  String get devicesRemoveTitle => 'Remove this device?';

  @override
  String get devicesRemoveCurrentBody =>
      'This device will stop receiving notifications until you open Pokou again.';

  @override
  String get devicesRemoveOtherBody =>
      'This device will stop receiving notifications. It stays signed in until it next logs out.';

  @override
  String get devicesRemove => 'Remove';

  @override
  String get devicesRemoveFailed => 'Could not remove this device.';

  @override
  String get devicesTitle => 'Connected devices';

  @override
  String get devicesUnavailable =>
      'List unavailable — check your connection, then pull to refresh.';

  @override
  String get devicesEmpty =>
      'No device registered for notifications. They turn on the first time Pokou is opened on a device.';

  @override
  String get devicesThisDevice => ' · this device';

  @override
  String devicesLastSeen(String date, String hint) {
    return 'Active $date · …$hint';
  }

  @override
  String get devicesFootnote =>
      'A device shows up here as soon as it registers for push notifications. Removing it cuts its notifications; it does not end its session, which expires on its own.';

  @override
  String get devicesBrowser => 'Browser';

  @override
  String devicesTodayAt(String time) {
    return 'today at $time';
  }

  @override
  String get storageNoCachedMedia => 'No cached media.';

  @override
  String storageFilesCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files removed from the cache.',
      one: '1 file removed from the cache.',
    );
    return '$_temp0';
  }

  @override
  String get storageTitle => 'Storage and data';

  @override
  String get storageCachedMedia => 'Cached media';

  @override
  String get storageMediaLabel => 'Photos, videos and voice notes';

  @override
  String get storageComputing => 'Calculating…';

  @override
  String get storageNoFile => 'No file';

  @override
  String storageFileCount(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0 · $size';
  }

  @override
  String get storageClearCache => 'Clear the cache';

  @override
  String get storageClearFootnote =>
      'Cleared files are downloaded again on demand when you reopen the chat: nothing is lost, only freed.';

  @override
  String get storageMobileData => 'On mobile data';

  @override
  String get storageDataSaver => 'Data saver';

  @override
  String get storageDataSaverSub => 'Do not download media automatically';

  @override
  String get storageDataSaverFootnote =>
      'When on, incoming photos and videos wait for you to tap them before downloading, and the photos you send are compressed more.';

  @override
  String get profileAvatarFailed => 'Could not update the profile picture.';

  @override
  String get profileChooseMonitor => 'Choose a monitor';

  @override
  String get profileBabaMessaging => 'Baba messaging';

  @override
  String profileMonitorAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alerts from $count monitors',
      one: 'Alerts from 1 monitor',
    );
    return '$_temp0';
  }

  @override
  String get profileBabaAssistant => 'Baba assistant';

  @override
  String get profileShieldModeBody =>
      'Holds calls and dims non-priority chats while you are focused. Contacts tagged Business, Client, Supplier or Boss always get through.';

  @override
  String get contactConnectFailed => 'Connection failed.';

  @override
  String get contactCallFailed => 'Cannot call right now.';

  @override
  String contactBlockTitle(String name) {
    return 'Block $name?';
  }

  @override
  String get contactBlockBody =>
      'This person will no longer be able to message or call you. They will not be told.';

  @override
  String get contactActionFailed => 'Action not possible right now.';

  @override
  String get contactSavedToast => 'Contact saved';

  @override
  String get contactCall => 'Call';

  @override
  String get contactSharedTitle => 'Shared items';

  @override
  String get contactSharedMedia => 'Media';

  @override
  String get contactSharedDocuments => 'Documents';

  @override
  String get contactSharedLinks => 'Links';

  @override
  String get contactNoMedia => 'No photos or videos shared.';

  @override
  String get contactNoDocuments => 'No documents shared.';

  @override
  String get contactNoLinks => 'No links shared.';

  @override
  String contactCommonGroups(int count) {
    return 'Groups in common ($count)';
  }

  @override
  String contactCatalog(int count) {
    return 'Catalogue ($count)';
  }

  @override
  String contactUnblockName(String name) {
    return 'Unblock $name';
  }

  @override
  String contactBlockName(String name) {
    return 'Block $name';
  }

  @override
  String get contactUnblockHint =>
      'This person can message and call you again.';

  @override
  String get contactBlockHint =>
      'They will no longer be able to message or call you, and will not be told.';

  @override
  String get adNeedTitleBody => 'Give your ad a title and a message.';

  @override
  String get adSendFailed => 'The request could not be sent.';

  @override
  String get adCreateTitle => 'Create an ad';

  @override
  String get adWhoSeesTitle => 'Who will see it';

  @override
  String get adWhoSeesBody =>
      'All Pokou Messenger users in the Market tab, or between two statuses — your choice.';

  @override
  String get adReviewTitle => 'A review before it runs';

  @override
  String get adReviewBody =>
      'Our team reads every campaign before it goes out. Allow a few hours.';

  @override
  String get adCountdownTitle => 'The countdown starts at approval';

  @override
  String get adCountdownBody =>
      'Your run days start once the campaign is accepted, not at payment.';

  @override
  String get adRefundTitle => 'Rejected? You get a refund';

  @override
  String get adRefundBody =>
      'If the campaign cannot run, contact us: the amount is returned to you.';

  @override
  String get adTitleHint => 'E.g. CIMTOGO cement on sale';

  @override
  String get adBodyHint => 'What you are offering, and how to reach you.';

  @override
  String get adMediaLabel => 'Photo or video (optional)';

  @override
  String get adMediaHint =>
      'A video of 30 seconds at most. Without an image, only the text runs.';

  @override
  String get adVideo30s => 'Video 30 s';

  @override
  String get adPlacement => 'Placement';

  @override
  String get adPlacementMarket => 'Market tab';

  @override
  String get adPlacementStatus => 'Between statuses';

  @override
  String get adDuration => 'Duration';

  @override
  String get adOneWeek => '1 week';

  @override
  String get adTwoWeeks => '2 weeks';

  @override
  String get adOneMonth => '1 month';

  @override
  String get adPayCaption => 'Mobile Money payment';

  @override
  String get adPayAction => 'Pay and send';

  @override
  String productInterestedMessage(String name, String price, String currency) {
    return 'Hello, I am interested in your $name at $price $currency. Is it available?';
  }

  @override
  String get productWriteFailed => 'Cannot message the seller right now.';

  @override
  String get productCallFirstWrite => 'Cannot call — message them first.';

  @override
  String get productRateSeller => 'Rate this seller';

  @override
  String get productEditReview => 'Edit my review';

  @override
  String get productReviewScope =>
      'The review is about the SELLER, not a product: what counts is trust in the person, and it stays even if the item leaves the catalogue.';

  @override
  String get productReviewHint => 'Your comment (optional)';

  @override
  String get productDeleteReview => 'Delete my review';

  @override
  String get productReviewFailed => 'Review not saved.';

  @override
  String get productTitle => 'Product';

  @override
  String get productOpening => 'Opening…';

  @override
  String get productDiscuss => 'Chat';

  @override
  String get productCallAction => 'Call';

  @override
  String get productReviews => 'Reviews';

  @override
  String get productNoReviewYet => 'No reviews yet';

  @override
  String productRatingSummary(String rating, int reviews) {
    String _temp0 = intl.Intl.pluralLogic(
      reviews,
      locale: localeName,
      other: '$reviews reviews',
      one: '1 review',
    );
    return '$rating ★ · $_temp0';
  }

  @override
  String productCountSuffix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products',
      one: '1 product',
    );
    return ' · $_temp0';
  }

  @override
  String get productCertified => 'Account verified by the Pokou team.';

  @override
  String get productReviewMine => 'You';

  @override
  String get verifNeedDocument => 'Add a photo of your ID document.';

  @override
  String get verifTitle => 'Become a verified seller';

  @override
  String get verifBadgeTitle => 'A blue badge on your listings';

  @override
  String get verifBadgeBody =>
      'Buyers can see that your identity was verified by our team.';

  @override
  String get verifWhyTitle => 'Why it changes everything';

  @override
  String get verifWhyBody =>
      'A buyer sends Mobile Money more readily to someone whose identity is confirmed than to a stranger.';

  @override
  String get verifNeedTitle => 'What you need to provide';

  @override
  String get verifNeedBody =>
      'A sharp photo of your ID card, passport or licence. The name must be readable.';

  @override
  String get verifUseTitle => 'What we do with it';

  @override
  String get verifUseBody =>
      'It is read by our team for verification only, never appears on your profile, and is shown to no buyer.';

  @override
  String get verifOneYearTitle => 'Valid for one year';

  @override
  String get verifOneYearBody =>
      'The badge lasts twelve months. Allow a few days for the review.';

  @override
  String get verifDocumentLabel => 'Your ID document';

  @override
  String get verifPayCaption => 'Mobile Money payment · 1 year';

  @override
  String get verifChoosePhoto => 'Choose a photo';

  @override
  String get verifChange => 'Change';

  @override
  String get marketRemoveBody =>
      'The listing disappears from the market. Your chats about it stay readable, and buyers who already received it keep their history.';

  @override
  String get marketRemoveFailed => 'The listing could not be removed.';

  @override
  String get marketImageFailed => 'Image not sent — try again.';

  @override
  String get marketMainPhotoHint =>
      'This is the one that illustrates the product in the list.';

  @override
  String get marketName => 'Name';

  @override
  String get marketPrice => 'Price';

  @override
  String get marketNoReviewYet => 'no reviews yet';

  @override
  String get marketSearchHint => 'Search for an ad';

  @override
  String get callLogEmpty => 'No calls yet.';

  @override
  String get callLogUnknownUser => 'User';

  @override
  String get callStatusMissed => 'Missed';

  @override
  String get callStatusNoAnswer => 'No answer';

  @override
  String get callStatusDeclined => 'Declined';

  @override
  String get callStatusReceived => 'Received';

  @override
  String get callStatusEnded => 'Ended';

  @override
  String get callStatusOngoing => 'Ongoing';

  @override
  String get callStatusOutgoing => 'Called';

  @override
  String get callVideoTitle => 'Video call';

  @override
  String get callAudioTitle => 'Audio call';

  @override
  String callRedialQuestion(String name) {
    return 'Call $name back?';
  }

  @override
  String get callJoinFailed => 'Could not join the call.';

  @override
  String get callNobodyToAdd => 'Nobody else to add.';

  @override
  String get callAddToCall => 'Add to the call';

  @override
  String get callAdd => 'Add';

  @override
  String get callAddFailed => 'Could not add this participant.';

  @override
  String get callReactionFailed => 'Could not send this reaction.';

  @override
  String get callLeaveConfirmTitle => 'Leave the call?';

  @override
  String get callLeaveConfirmBody =>
      'Other participants may still be talking. You can return to the call banner instead of hanging up.';

  @override
  String get callYou => 'You';

  @override
  String get callContact => 'Contact';

  @override
  String get callConnecting => 'Connecting to the call…';

  @override
  String get callPreparing => 'The call is being set up';

  @override
  String get callWaiting => 'Waiting…';

  @override
  String get callJoinImpossible => 'Could not join the call.';

  @override
  String get callEncryptedJoinFailed =>
      'This encrypted call couldn\'t be opened on this phone. The caller has been told.';

  @override
  String get callIncoming => 'Incoming call';

  @override
  String callIncomingFrom(String name) {
    return '$name is calling you';
  }

  @override
  String get callIncomingGroup => 'Incoming group call';

  @override
  String get streakSubtitle => 'One missed day, a few minutes to catch it up';

  @override
  String get streakUnavailable => 'Streaks unavailable';

  @override
  String get streakCheckConnection => 'Check your connection and try again.';

  @override
  String get streakEmptyTitle => 'No streak yet';

  @override
  String get streakEmptyBody =>
      'Exchange a message every day with the same person: the streak starts at the first round trip.';

  @override
  String get streakToRescue => 'To rescue now';

  @override
  String get streakToRescueSub =>
      'Past the deadline, the streak restarts from zero';

  @override
  String get streakMine => 'My streaks';

  @override
  String get streakRunning => 'Running';

  @override
  String streakRecord(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'Record: $_temp0';
  }

  @override
  String get streakLongest => 'Your longest streak';

  @override
  String get streakRestorePending =>
      'Your streak will restart as soon as the payment is confirmed.';

  @override
  String get streakDeadlinePassed => 'The deadline may have passed.';

  @override
  String streakBroken(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days-day streak broken',
      one: '1-day streak broken',
    );
    return '$_temp0';
  }

  @override
  String get streakExpired =>
      'The deadline has passed. The streak restarts from zero.';

  @override
  String streakCountdown(String time) {
    return '$time left to save it';
  }

  @override
  String streakRescueAction(int amount) {
    return 'Save the streak — $amount FCFA';
  }

  @override
  String get leagueSubtitle => 'Your league rises with what you receive';

  @override
  String get leagueUnavailable => 'Ranking unavailable';

  @override
  String get leagueRanking => 'Ranking';

  @override
  String get leagueProtectPending =>
      'Your protection becomes active as soon as the payment is confirmed.';

  @override
  String get leaguePaymentFailed => 'The payment could not be started.';

  @override
  String get leagueAtTop => 'You are at the top of the ranking.';

  @override
  String leaguePointsNeeded(int points, String label) {
    return '$points more points to reach $label.';
  }

  @override
  String get leagueProtected =>
      'Your points are protected. Nothing drops this week.';

  @override
  String get leagueDecayNow => 'Your points drop at the next pass.';

  @override
  String leagueDecayIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Your points drop in $days days without activity.',
      one: 'Your points drop in 1 day without activity.',
    );
    return '$_temp0';
  }

  @override
  String get leagueProtectAction => 'Protect my points — 500 FCFA';

  @override
  String get leagueNobodyRanked => 'Nobody is ranked yet. Be the first.';

  @override
  String leagueMyRank(int rank, int points) {
    return 'You are #$rank with $points points.';
  }

  @override
  String get reactWith => 'React with…';

  @override
  String get reactPickEmoji => 'Pick an emoji on the keyboard';

  @override
  String get reactAction => 'React';

  @override
  String get mediaPoll => 'Poll';

  @override
  String get mediaContact => 'Contact';

  @override
  String get mediaSharedContact => 'Shared contact';

  @override
  String get convEdited => '· edited';

  @override
  String get convFallbackName => 'Conversation';

  @override
  String get convSomeone => 'Someone';

  @override
  String get contactsTagFailed => 'Could not update the label.';

  @override
  String get contactsTag => 'Label';

  @override
  String get contactsTitle => 'Contacts';

  @override
  String get contactsTyping => 'typing…';

  @override
  String contactsTypingNamed(String name) {
    return '$name is typing…';
  }

  @override
  String contactsPreviewMine(String preview) {
    return 'You: $preview';
  }

  @override
  String contactsPreviewSender(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String contactsNotInContacts(String preview) {
    return '$preview · not in your contacts';
  }

  @override
  String get contactsAssistantSub => 'Your AI assistant';

  @override
  String get addContactTitle => 'Add a contact';

  @override
  String get addContactName => 'Name';

  @override
  String get addContactAction => 'Add';

  @override
  String get addContactFirstName => 'First name';

  @override
  String get addContactLastName => 'Last name';

  @override
  String get addContactPhone => 'Phone number';

  @override
  String get addContactPhoneLocked =>
      'The number from this chat. It can\'t be changed.';

  @override
  String get addContactSaveToPhone => 'Also save to this phone';

  @override
  String get addContactSaveToPhoneHint =>
      'The contact will appear in your phone\'s Contacts app.';

  @override
  String get addContactNameRequired =>
      'Enter at least a first name or a last name.';

  @override
  String get addContactInvalidPhone => 'This number doesn\'t look valid.';

  @override
  String get addContactPhoneDenied =>
      'Contact saved on Pokou, but not on your phone: Pokou doesn\'t have access to your contacts. You can allow it in Settings.';

  @override
  String get addContactPhoneFailed =>
      'Contact saved on Pokou, but your phone couldn\'t add it to its contacts.';

  @override
  String get addContactOpenSettings => 'Settings';

  @override
  String get addContactPhoneHidden =>
      'This person has hidden their number, so you can\'t save them to your contacts. You can still reply to them.';

  @override
  String get joinLinkTitle => 'Join by link';

  @override
  String get joinLinkBody =>
      'Paste the link you were sent. Group or community, we recognise which.';

  @override
  String get joinLinkContinue => 'Continue';

  @override
  String get joinLinkUnreadable => 'Invitation link unreadable.';

  @override
  String joinAlreadyMember(String name) {
    return 'You are already in “$name”.';
  }

  @override
  String joinGroupQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '1 participant',
    );
    return '$_temp0. Join this group?';
  }

  @override
  String get joinAction => 'Join';

  @override
  String get joinGroupFailed => 'Could not join this group.';

  @override
  String joinCommunityCounts(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members members',
      one: '1 member',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups groups',
      one: '1 group',
    );
    return '$_temp0 · $_temp1.';
  }

  @override
  String get joinCommunityBody =>
      'You will receive its announcements. The other groups still have to be joined one by one.';

  @override
  String get joinCommunityFailed => 'Could not join this community.';

  @override
  String get newChatOwnNumber => 'That is your own number.';

  @override
  String get phoneLookupFailed => 'Invalid number, or it could not be checked.';

  @override
  String get phoneNotOnPokou => 'This number is not on Pokou yet.';

  @override
  String get phoneInviteWhatsApp => 'Invite via WhatsApp';

  @override
  String get phoneInviteText =>
      'Hi! I\'m inviting you to try Pokou, a private messenger — download the app and add me.';

  @override
  String get contactCardTitle => 'Contact card';

  @override
  String get viewOnceSeen => 'Viewed';

  @override
  String get viewOnceTapToSee => 'View once — tap to see';

  @override
  String get audioPlayFailed => 'Playback failed';

  @override
  String mediaPhotoSize(Object size) {
    return 'Photo · $size';
  }

  @override
  String get mediaTapToDownload => 'Tap to download';

  @override
  String get mediaVideoUnavailable => 'Video unavailable';

  @override
  String get mediaOpenDocFailed => 'Could not open this document.';

  @override
  String get mediaOpenRetry => 'Opening failed — tap to retry';

  @override
  String get dayToday => 'Today';

  @override
  String get dayYesterday => 'Yesterday';

  @override
  String get weekdayMonday => 'Monday';

  @override
  String get weekdayTuesday => 'Tuesday';

  @override
  String get weekdayWednesday => 'Wednesday';

  @override
  String get weekdayThursday => 'Thursday';

  @override
  String get weekdayFriday => 'Friday';

  @override
  String get weekdaySaturday => 'Saturday';

  @override
  String get weekdaySunday => 'Sunday';

  @override
  String liveHoursLeft(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours h left',
      one: '1 h left',
    );
    return '$_temp0';
  }

  @override
  String liveMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes min left',
      one: '1 min left',
    );
    return '$_temp0';
  }

  @override
  String get liveAlmostOver => 'almost over';

  @override
  String liveLocation(String remaining) {
    return 'Live · $remaining';
  }

  @override
  String get openInMaps => 'Open in Maps';

  @override
  String get composerEditPhoto => 'Edit the photo';

  @override
  String get composerEditorFailed => 'The editor could not open.';

  @override
  String get composerCropRotate => 'Crop or rotate';

  @override
  String get composerCaptionHint => 'Add a caption…';

  @override
  String composerTo(String name) {
    return 'to $name';
  }

  @override
  String get composerSend => 'Send';

  @override
  String get convOfflineNotCached =>
      'Offline — this conversation is not cached yet.';

  @override
  String get convLoadFailed => 'Could not load the conversation.';

  @override
  String get convEmptyEdit => 'An empty message cannot replace a text.';

  @override
  String get convEditFailed => 'Edit failed — check your connection.';

  @override
  String get convOrderUpdateFailed => 'Could not update the order.';

  @override
  String get convDeleteFailed => 'Could not delete the message.';

  @override
  String get convForwardFailedMsg => 'Could not forward the message.';

  @override
  String get convOfflineAttachment =>
      'Offline — attachments need a connection.';

  @override
  String get convAttachmentFailed => 'Attachment not sent — try again.';

  @override
  String get groupOfflineNotCached => 'Offline — this group is not cached yet.';

  @override
  String get groupLoadFailed => 'Could not load the group.';

  @override
  String get groupRenameFailed => 'Could not rename the group.';

  @override
  String get groupPhotoFailed => 'Group photo not saved.';

  @override
  String get groupClearPhotoFailed => 'Could not remove the photo.';

  @override
  String get groupRoleFailed => 'Could not change this role.';

  @override
  String get groupInviteCreateFailed => 'Could not create the invitation link.';

  @override
  String get groupInviteRevokeFailed => 'Could not disable the link.';

  @override
  String get groupLeaveFailed => 'Could not leave the group.';

  @override
  String get groupRemoveMemberFailed => 'Could not remove this member.';

  @override
  String get apiNetworkSilent => 'The network is not responding';

  @override
  String apiError(int code) {
    return 'Error ($code)';
  }

  @override
  String get orderProductDiscussed => 'Item discussed';

  @override
  String get orderValidate => 'Confirm the order';

  @override
  String get orderMarkShipped => 'Mark as shipped';

  @override
  String get orderMarkDelivered => 'Mark as delivered';

  @override
  String get orderBuyerWaiting => 'This buyer is waiting for your answer.';

  @override
  String get orderNextStep => 'Next step of the order.';

  @override
  String get msgNotSentRetry => 'Not sent · Retry';

  @override
  String get msgPendingSend => 'Waiting to be sent';

  @override
  String convSearchHint(String name) {
    return 'Search in $name…';
  }

  @override
  String get convSearchPrompt =>
      'Type a word to find a message in this conversation.';

  @override
  String get convSearchEmpty => 'No message found.';

  @override
  String get commonUnknownName => 'Unknown';

  @override
  String get groupInviteLink => 'Invitation link';

  @override
  String get groupDemoteAdmin => 'Remove admin rights';

  @override
  String get groupPromoteAdmin => 'Make admin';

  @override
  String get groupInviteLinkBody =>
      'Anyone who opens this link joins the group directly, with no further step. Regenerate it to invalidate the one already shared.';

  @override
  String get groupNewLinkCreated =>
      'New link created — the old one no longer works.';

  @override
  String get groupAddFailed => 'Could not add.';

  @override
  String get groupCreateFailed => 'Could not create the group.';

  @override
  String get groupNewTitle => 'New group';

  @override
  String get groupCreateAction => 'Create';

  @override
  String get groupNameHint => 'Group name';

  @override
  String get groupPickParticipants => 'Choose the participants';

  @override
  String groupSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants selected',
      one: '1 participant selected',
    );
    return '$_temp0';
  }

  @override
  String get pushIncomingVideoCall => 'Incoming video call';

  @override
  String get pushIncomingAudioCall => 'Incoming audio call';

  @override
  String get pushAnswer => 'Answer';

  @override
  String get pushDecline => 'Decline';

  @override
  String get pushMessagesChannel => 'Messages';

  @override
  String get pushMessagesChannelDesc => 'Notifications for new Pokou messages';

  @override
  String get pushCallsChannel => 'Calls';

  @override
  String get pushCallsChannelDesc => 'Notifications for incoming Pokou calls';

  @override
  String get pushGroupFallback => 'Group';

  @override
  String get notifNewMessage => 'New message';

  @override
  String get notifPhoto => '📷 Photo';

  @override
  String get notifVideo => '🎥 Video';

  @override
  String get notifVoice => '🎤 Voice message';

  @override
  String get notifDocument => '📄 Document';

  @override
  String get notifSticker => 'Sticker';

  @override
  String get notifLocation => '📍 Location';

  @override
  String get notifContact => '👤 Contact';

  @override
  String get notifPoll => '📊 Poll';

  @override
  String get notifMe => 'Me';

  @override
  String get notifReply => 'Reply';

  @override
  String get notifReplyHint => 'Your message';

  @override
  String get notifMarkRead => 'Mark as read';

  @override
  String get notifReplyQueued => 'sends when Pokou opens';

  @override
  String get notifReplyFailed => 'Reply not sent — open Pokou to try again';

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
  String get audienceContacts => 'My contacts';

  @override
  String get audienceNobody => 'Nobody';

  @override
  String get audienceExcept => 'My contacts except…';

  @override
  String get audienceOnly => 'Only share with…';

  @override
  String get audienceContactsDesc => 'All the contacts saved on your phone';

  @override
  String get audienceNobodyDesc => 'Your statuses will be visible to you only';

  @override
  String get audienceExceptDesc => 'Your contacts, except those you pick';

  @override
  String get audienceOnlyDesc => 'Only the people you pick';

  @override
  String get statusViewerFallback => 'User';

  @override
  String get statusPrivacySaved => 'Visibility saved.';

  @override
  String get statusPrivacySaveFailed =>
      'Could not save — check your connection.';

  @override
  String get statusPrivacyTitle => 'Status visibility';

  @override
  String get statusExcludePeople => 'People to exclude';

  @override
  String get statusAllowedPeople => 'Allowed people';

  @override
  String get statusNoContactToOffer => 'No Pokou contact to offer right now.';

  @override
  String get statusExceptFootnote =>
      'These people will not see your statuses, even if they are in your contacts.';

  @override
  String get statusOnlyFootnote =>
      'Only these people will see your statuses. They do not need to have you in their contacts.';

  @override
  String get status24hFootnote =>
      'A status disappears after 24 hours anyway, for everyone.';

  @override
  String get statusGallery => 'Gallery';

  @override
  String get statusCamera => 'Camera';

  @override
  String get statusNewTitle => 'New status';

  @override
  String get statusText => 'Text';

  @override
  String get statusTypeHint => 'Type your status…';

  @override
  String get statusPublish => 'Publish';

  @override
  String get statusFeedTitle => 'Statuses';

  @override
  String get statusFeedUnavailable => 'Statuses unavailable — retry';

  @override
  String get statusSection => 'Statuses';

  @override
  String get statusMine => 'Me';

  @override
  String get channelsSection => 'Channels';

  @override
  String get bcastNeedName => 'Give this list a name.';

  @override
  String get bcastNeedRecipient => 'Choose at least one recipient.';

  @override
  String get bcastSaveFailed => 'Could not save.';

  @override
  String get bcastNewTitle => 'New broadcast';

  @override
  String get bcastEditTitle => 'Edit the list';

  @override
  String get bcastNameHint => 'List name (visible to you only)';

  @override
  String get bcastNoRecipient => 'No recipient';

  @override
  String bcastRecipientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recipients',
      one: '1 recipient',
    );
    return '$_temp0';
  }

  @override
  String get bcastContactsUnavailable => 'Contacts unavailable.';

  @override
  String get bcastNobodyOnPokou =>
      'None of your contacts is on Pokou Messenger yet.';

  @override
  String get bcastNewList => 'New list';

  @override
  String get bcastListsTitle => 'Broadcast lists';

  @override
  String get bcastListsUnavailable => 'Lists unavailable.';

  @override
  String bcastDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get bcastDeleteBody =>
      'Messages already sent stay with their recipients. Only the list disappears.';

  @override
  String get bcastEmptyTitle => 'Announce once, to many';

  @override
  String get bcastEmptyBody =>
      'Each recipient gets the message in their private chat. They do not see the others, and reply to you alone — unlike a group, where everyone sees everyone.';

  @override
  String bcastSentTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sent to $count recipients.',
      one: 'Sent to 1 recipient.',
    );
    return '$_temp0';
  }

  @override
  String bcastSentPartly(int sent, int total, int skipped) {
    return 'Sent to $sent of $total — $skipped no longer receive your messages.';
  }

  @override
  String get bcastSendFailed => 'Sending failed.';

  @override
  String get bcastEditRecipients => 'Edit the recipients';

  @override
  String get bcastHistoryUnavailable => 'History unavailable.';

  @override
  String get bcastNothingSent => 'Nothing has been broadcast yet.';

  @override
  String get bcastMessageHint => 'Message to broadcast';

  @override
  String get bcastPrivacyNotice =>
      'Each recipient gets this message privately. They do not see the others, and their reply reaches you in your chat with them.';

  @override
  String get channelNameRequired => 'The channel name is required.';

  @override
  String get channelSaveFailed => 'Could not save the channel.';

  @override
  String get channelEditTitle => 'Edit the channel';

  @override
  String get channelNewTitle => 'New channel';

  @override
  String get channelAddImage => 'Add an image';

  @override
  String get channelChangeImage => 'Change the image';

  @override
  String get channelRemoveImage => 'Remove the image';

  @override
  String get channelNameLabel => 'Channel name';

  @override
  String get channelNameHint => 'E.g. My company news';

  @override
  String get channelDescriptionLabel => 'Description';

  @override
  String get channelDescriptionHint => 'Introduce your channel';

  @override
  String get channelSaveChanges => 'Save changes';

  @override
  String get channelCreateAction => 'Create the channel';

  @override
  String get channelLinkCopiedClipboard => 'Link copied to the clipboard.';

  @override
  String get channelLinkUnavailableShort => 'Link unavailable.';

  @override
  String get channelSearchTooltip => 'Search for a channel';

  @override
  String get channelCreateTooltip => 'Create a channel';

  @override
  String get channelEmptyHint => 'Create a channel to share your news.';

  @override
  String get channelGenerateLink => 'Generate a link';

  @override
  String get channelEditTooltip => 'Edit';

  @override
  String get channelSearchHint => 'Search for a channel…';

  @override
  String get channelSearchPrompt =>
      'Search by name or description. Verified channels appear first.';

  @override
  String get channelSearchEmpty => 'No channel found.';

  @override
  String get channelNothingPublishedAdmin =>
      'Nothing published yet — tap + for your first post.';

  @override
  String get channelNothingPublished =>
      'This channel has not published anything yet.';

  @override
  String get channelFollow => 'Follow';

  @override
  String get channelFallbackName => 'Channel';

  @override
  String get communityNewTitle => 'New community';

  @override
  String get communityNewBody =>
      'A community brings several groups together around the same people. An “Announcements” group is created with it: you alone write there, all its members read.';

  @override
  String get communityNameHint => 'Community name';

  @override
  String get communityDescriptionHint => 'Description (optional)';

  @override
  String get communityCreateAction => 'Create';

  @override
  String get communityCreateFailed => 'Could not create.';

  @override
  String get communityNoGroupToAttach =>
      'You have no other group to attach. Only groups you administer can join a community.';

  @override
  String get communityAddGroupFailed => 'Could not add this group.';

  @override
  String get communityLinkFailed => 'Could not create the link.';

  @override
  String get communityCreateLink => 'Create a link';

  @override
  String get sparkOpenRoomsSub => 'They close on their own';

  @override
  String get sparkMore => 'More';

  @override
  String sparkRoomOpen(String time) {
    return 'Room open — $time';
  }

  @override
  String get sparkBothYes => 'You both said yes';

  @override
  String get sparkMatchSaved => 'Match saved';

  @override
  String get sparkRoomClosed => 'Room closed';

  @override
  String get sparkMatch => 'Match';

  @override
  String get sparkUnavailable => 'Spark is unavailable';

  @override
  String get sparkTodaysDate => 'Today\'s date';

  @override
  String get sparkTabOutings => 'Outings';

  @override
  String sparkPersonAge(String name, int age) {
    return '$name, $age';
  }

  @override
  String get aiSuggestSummary => 'Summary';

  @override
  String get aiSuggestSummarySub => 'A quick overview';

  @override
  String get aiSuggestSummaryPrompt =>
      'Give me a summary of the current situation.';

  @override
  String get aiSuggestTrend => 'Trend';

  @override
  String get aiSuggestTrendSub => 'Analyse a change';

  @override
  String get aiSuggestTrendPrompt => 'What is the trend over the last 7 days?';

  @override
  String get aiSuggestAlerts => 'Alerts';

  @override
  String get aiSuggestAlertsSub => 'Latest signals';

  @override
  String get aiSuggestAlertsPrompt =>
      'Are there any recent alerts I should know about?';

  @override
  String get aiSuggestAdvice => 'Advice';

  @override
  String get aiSuggestAdviceSub => 'Ask for an idea';

  @override
  String get aiSuggestAdvicePrompt =>
      'Give me some advice for organising my day.';

  @override
  String get aiSuggestWrite => 'Write';

  @override
  String get aiSuggestWriteSub => 'Write a text';

  @override
  String get aiSuggestWritePrompt => 'Help me write a message.';

  @override
  String get aiSuggestQuestion => 'Question';

  @override
  String get aiSuggestQuestionSub => 'Anything at all';

  @override
  String get aiSuggestQuestionPrompt => 'I have a question for you.';

  @override
  String get aiMessageHint => 'Message…';

  @override
  String get aiHowCanIHelp => 'How can I help you?';

  @override
  String get aiAskAnything => 'Ask me anything.';

  @override
  String get aiAskAboutData => 'Ask a question about your connected data.';

  @override
  String get aiThinking => 'Baba is thinking';

  @override
  String aiHelloIm(String name) {
    return 'Hello, I\'m $name';
  }

  @override
  String get aiPartner => 'Your digital partner';

  @override
  String get aiGreetMorning => 'Good morning';

  @override
  String get aiGreetAfternoon => 'Good afternoon';

  @override
  String get aiGreetEvening => 'Good evening';

  @override
  String get aiNewChat => 'New chat';

  @override
  String get aiCopy => 'Copy';

  @override
  String get aiCopied => 'Copied';

  @override
  String get aiGenerated => 'AI-generated';

  @override
  String get aiVoiceListening => 'I\'m listening…';

  @override
  String get aiVoiceTranscribing => 'Transcribing…';

  @override
  String get aiVoiceFailed => 'I couldn\'t hear you. Try again.';

  @override
  String get aiVoiceSpeak => 'Talk to the assistant';

  @override
  String get aiVoiceRestart => 'Start over';

  @override
  String get aiVoiceSend => 'Send';

  @override
  String get aiVoiceStop => 'Done';

  @override
  String get aiSendFailed => 'Message not sent — try again.';

  @override
  String get digestTitle => 'Today\'s recap';

  @override
  String get digestUnread => 'Unread messages:';

  @override
  String get digestMissedCalls => 'Missed calls:';

  @override
  String get digestVideoSuffix => ' (video)';

  @override
  String digestShieldDeferred(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages held by Shield Mode.',
      one: '1 message held by Shield Mode.',
    );
    return '$_temp0';
  }

  @override
  String digestMonitorSignals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count signals from your monitors to review.',
      one: '1 signal from your monitors to review.',
    );
    return '$_temp0';
  }

  @override
  String get digestNothing => 'Nothing to report today — have a good evening!';

  @override
  String get shieldUnknownNumber => 'Unknown number';

  @override
  String shieldFlushSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages held during your meeting.',
      one: '1 message held during your meeting.',
    );
    return '$_temp0';
  }

  @override
  String get shieldPendingMessages => 'Held messages';

  @override
  String shieldHandleSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages held by Shield Mode — swipe down to show them',
      one: '1 message held by Shield Mode — swipe down to show it',
    );
    return '$_temp0';
  }

  @override
  String shieldCallFrom(Object name) {
    return 'Call from $name';
  }

  @override
  String get shieldCallHeld => 'On hold — Shield Mode';

  @override
  String get statusViewersUnavailable => 'Viewer list unavailable.';

  @override
  String statusRewrapPending(String name) {
    return 'This status was posted before you changed phones. It will appear as soon as $name opens Pokou.';
  }

  @override
  String get statusRewrapUnavailable =>
      'This status is no longer available on this phone.';

  @override
  String statusSeenBy(int count) {
    return 'Seen by $count';
  }

  @override
  String get statusNobodySeen => 'Nobody has seen it yet.';

  @override
  String get statusDeleteTitle => 'Delete this status?';

  @override
  String get statusDeleteBody =>
      'It will disappear for everyone who can see it.';

  @override
  String get statusDeleteFailed => 'Couldn\'t delete — check your connection.';

  @override
  String get statusPublishFailed =>
      'Couldn\'t publish — check your connection and try again.';

  @override
  String get modulesSubtitle => 'Add what serves you, leave the rest';

  @override
  String get modulePaymentFailed => 'The payment could not be started.';

  @override
  String deeplinkFollowedChannel(String name) {
    return 'Subscribed to the channel “$name”';
  }

  @override
  String get deeplinkOpenFailed =>
      'This invitation link could not be opened right now.';

  @override
  String get cropTitle => 'Crop';

  @override
  String get cropHint => 'Pinch to zoom, drag to frame';

  @override
  String get cropConfirm => 'Confirm';

  @override
  String get inviteJoinMe => 'Join me on Pokou Messenger';

  @override
  String inviteJoinMeNamed(String name) {
    return '$name, join me on Pokou Messenger';
  }

  @override
  String get otpNoCodeReceived => 'Didn\'t get a code?';

  @override
  String get countryDialCode => 'Country dialling code';

  @override
  String get countrySearchHint => 'Country or code (e.g. Benin, 229)';

  @override
  String get countryNoneFound => 'No country found.';

  @override
  String get presenceSomeone => 'Someone';

  @override
  String atTime(String time) {
    return 'at $time';
  }

  @override
  String dateAtTime(String date, String time) {
    return '$date at $time';
  }

  @override
  String truthAskedTo(String name) {
    return 'To $name';
  }

  @override
  String get devicesNoPushHere => 'This device is not receiving notifications.';

  @override
  String get devicesNoPushHereBody =>
      'It could not register with the notification service. Tap to try again.';

  @override
  String get devicesRetryDone => 'This device now receives notifications.';

  @override
  String get devicesRetryFailed =>
      'Still could not register — try again later.';

  @override
  String get chatsProfileMissing =>
      'Profile unavailable — check your connection, then try again.';

  @override
  String get recSlideToCancel => 'Slide to cancel';

  @override
  String get recReleaseToCancel => 'Release to cancel';

  @override
  String get recLocked => 'Locked';

  @override
  String get recSlideUpToLock => 'Slide up to lock';

  @override
  String get recDelete => 'Delete the recording';

  @override
  String get recHoldToRecord => 'Hold to record';

  @override
  String get composerViewOnce => 'View once';

  @override
  String get composerViewOnceOn =>
      'View once on — the photo will disappear after it is opened.';

  @override
  String get composerViewOnceOff => 'View once off.';

  @override
  String get channelSuggestedTitle => 'Channels to follow';

  @override
  String get channelSuggestedBody =>
      'You don\'t follow any yet. Here are a few.';

  @override
  String get channelSuggestedNone => 'No channel to suggest right now.';

  @override
  String channelFollowed(String name) {
    return 'Following “$name”';
  }

  @override
  String get channelFollowFailed => 'Could not follow — check your connection.';

  @override
  String get certifyTitle => 'Verified channel';

  @override
  String get certifyWhyTitle => 'A badge, and the top of the suggestions';

  @override
  String get certifyWhyBody =>
      'Verified channels appear first to anyone looking for something to follow, and the badge shows on every post you publish.';

  @override
  String get certifyReviewTitle => 'A review, not a purchase';

  @override
  String get certifyReviewBody =>
      'Our team reads your channel before granting the badge. A badge you could simply buy would be worth nothing — that is what gives it value.';

  @override
  String get certifyRefundTitle => 'Rejected? You get a refund';

  @override
  String get certifyRefundBody =>
      'If the badge cannot be granted, contact us: the amount is returned to you.';

  @override
  String get certifyRenewTitle => 'A subscription, not a permanent right';

  @override
  String get certifyRenewBody =>
      'The badge lasts as long as the plan you choose. Renewing before it expires extends it without losing anything.';

  @override
  String get certifyPlanMonthly => 'Monthly — 3,000 FCFA';

  @override
  String get certifyPlanAnnual => 'Annual — 30,000 FCFA (two months free)';

  @override
  String get certifyAction => 'Pay and send the request';

  @override
  String get certifyPending =>
      'Your request reaches the team as soon as the payment is confirmed.';

  @override
  String get certifyFailed => 'Request failed — try again.';

  @override
  String get certifyAlready => 'This channel is verified';

  @override
  String get certifyTooltip => 'Get this channel verified';

  @override
  String get chatsStartTitle => 'Start a conversation';

  @override
  String get chatsStartBody =>
      'Your contacts are already on Pokou. Tap a name to write to them.';

  @override
  String get chatsSeeAllContacts => 'See all my contacts';

  @override
  String get chatsNoNetworkTitle => 'Your network isn\'t on Pokou yet';

  @override
  String get chatsNoNetworkBody =>
      'Invite someone, or follow a channel while you wait for a reply.';

  @override
  String get chatsInviteContacts => 'Invite contacts';

  @override
  String get chatsDiscoverChannels => 'Discover channels';

  @override
  String get e2eeEncrypted => 'End-to-end encrypted';

  @override
  String get e2eeNotEncrypted => 'Not encrypted';

  @override
  String get e2eeNotEncryptedBody =>
      'This person needs to update Pokou for encryption.';

  @override
  String get e2eeIdentityChangedTitle =>
      'This contact\'s security information has changed';

  @override
  String e2eeIdentityChangedBody(String name) {
    return '$name\'s security key changed (new phone or reinstall). If in doubt, check with $name.';
  }

  @override
  String get e2eeIdentityAccept => 'I\'ve verified, continue';

  @override
  String get e2eeBlockedTitle => 'Message not sent';

  @override
  String get e2eeBlockedLookup =>
      'Could not retrieve the encryption key. The message was not sent — Pokou will never send it unencrypted without telling you.';

  @override
  String get e2eeBlockedInvalid =>
      'The key received is unusable. The message was not sent, as a precaution.';

  @override
  String get e2eeBlockedIdentity =>
      'This contact\'s key has changed. Verify their identity before sending.';

  @override
  String get e2eeBlockedCrypto =>
      'Encryption failed. The message was not sent.';

  @override
  String get e2eeRetry => 'Try again';

  @override
  String get profileTheme => 'Appearance';

  @override
  String get themeSystem => 'Match the phone';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeHint =>
      'Dark mode is easier on the eyes at night and saves battery on OLED screens.';

  @override
  String get a11yBack => 'Back';

  @override
  String get a11yRefresh => 'Refresh';

  @override
  String get a11yMoreOptions => 'More options';

  @override
  String get a11yVoiceCall => 'Voice call';

  @override
  String get a11yVideoCall => 'Video call';

  @override
  String get a11yAttach => 'Attach a file';

  @override
  String get a11yRate => 'Rate';

  @override
  String get a11yAudioLevel => 'Audio level';

  @override
  String get marketCreateAd => 'Create an ad';

  @override
  String get adSponsored => 'Sponsored';

  @override
  String get adYours => 'Your ad';

  @override
  String get adContact => 'Contact';

  @override
  String get adContactFailed => 'Couldn\'t contact the advertiser.';

  @override
  String get mediaSaveToPhone => 'Save to phone';

  @override
  String get mediaUndecryptable =>
      'Encrypted attachment can\'t be opened on this phone.';

  @override
  String get mediaSaved => 'Saved to your gallery';

  @override
  String get mediaExported => 'Choose where to save it';

  @override
  String get mediaSavePermission =>
      'Pokou needs access to your photos to save this file.';

  @override
  String get mediaSaveNoSpace => 'Not enough space on the phone.';

  @override
  String get mediaSaveFailed => 'Could not save.';

  @override
  String get composerEmoji => 'Emojis';

  @override
  String get convAttachGif => 'GIF';

  @override
  String get stickerTabEmoji => 'Emoji';

  @override
  String get stickerTabStickers => 'Stickers';

  @override
  String get stickerSearchHint => 'Search for a sticker';

  @override
  String get stickerRecents => 'Recent';

  @override
  String get stickerFavorites => 'Favourites';

  @override
  String get stickerNoResult => 'No sticker found';

  @override
  String get stickerEmptyPanel => 'No stickers yet';

  @override
  String get stickerBrowsePacks => 'Browse packs';

  @override
  String get stickerManagePacks => 'Manage packs';

  @override
  String get stickerPacksTitle => 'Sticker packs';

  @override
  String get stickerPackAdd => 'Add';

  @override
  String get stickerPackAdded => 'Added';

  @override
  String get stickerPackRemove => 'Remove';

  @override
  String get stickerPackDelete => 'Delete pack';

  @override
  String get stickerPackDeleteConfirm =>
      'Delete this pack and all its stickers?';

  @override
  String get stickerMyPackName => 'My stickers';

  @override
  String get stickerCreateFromPhoto => 'Create from a photo';

  @override
  String get stickerCreated => 'Sticker added to your stickers';

  @override
  String get stickerLimitReached => 'Your personal pack is full';

  @override
  String get stickerSendFailed => 'Sticker not sent — try again';

  @override
  String get stickerLabel => 'Sticker';

  @override
  String get stickerFavoriteAdded => 'Added to favourites';

  @override
  String get stickerFavoriteRemoved => 'Removed from favourites';

  @override
  String get stickerStoreEmpty => 'No packs available yet';

  @override
  String get stickerSaveToMine => 'Add to my stickers';

  @override
  String get stickerSaved => 'Sticker added to your stickers';

  @override
  String get navBaba => 'Baba';

  @override
  String get appBarOnline => 'Online';

  @override
  String get appBarOffline => 'Offline';

  @override
  String get marketNegotiate => 'Negotiate';

  @override
  String get callsCallBack => 'Call back';

  @override
  String get callsFilterMissed => 'Missed';

  @override
  String get callsFilterAll => 'All';

  @override
  String get chatsFilterAll => 'All';

  @override
  String get chatsFilterUnread => 'Unread';

  @override
  String get chatsFilterGroups => 'Groups';

  @override
  String get chatsSearchOrAsk => 'Search or ask Baba…';

  @override
  String get convEncryptedHint => 'Encrypted message…';

  @override
  String get chatsArchivedSection => 'Archived chats';

  @override
  String get statusMineTitle => 'My status';

  @override
  String get statusMineBody => 'Tap to post an update (24 h)';

  @override
  String get statusMineVisibility => 'Visible to: My contacts';

  @override
  String get callLeaveConference => 'Leave the call';

  @override
  String get callQualityExcellent => 'Excellent';

  @override
  String get callQualityGood => 'Good';

  @override
  String get callQualityPoor => 'Poor';

  @override
  String get callYouShort => 'You';

  @override
  String get callMutedShort => 'Muted';

  @override
  String get callMuteLabel => 'Mic';

  @override
  String get callCameraLabel => 'Camera';

  @override
  String get callSpeakerLabel => 'Speaker';

  @override
  String get callFlipCamera => 'Flip camera';

  @override
  String get callFlipCameraFailed => 'Couldn\'t switch camera.';

  @override
  String get callNoAnswer => 'No answer.';

  @override
  String callOngoingBanner(String duration) {
    return 'Call in progress · $duration — tap to return';
  }

  @override
  String get callOngoingBannerRinging => 'Call in progress — tap to return';

  @override
  String get callHangUp => 'Hang up';

  @override
  String get callInviteLabel => 'Invite';

  @override
  String get e2eeReassurance =>
      'End-to-end encrypted: no one else, not even Pokou, can read these messages.';

  @override
  String get chatsEncryptionFooter => 'Your chats are end-to-end encrypted.';

  @override
  String get callsRecentSection => 'RECENT';

  @override
  String get callsGroupChip => 'Group';

  @override
  String get callGroupNotEncrypted =>
      'Standard group call — not end-to-end encrypted';

  @override
  String get marketCatalogueSeeAll => 'See all';

  @override
  String get marketCatalogueOpen => 'Open my catalogue';

  @override
  String get marketCatalogueTotal => 'Listings';

  @override
  String get marketCatalogueOnline => 'Online';

  @override
  String get marketCatalogueBoostedLabel => 'Boosted';

  @override
  String get marketCatalogueWithdrawn => 'Withdrawn';

  @override
  String get marketFilterAll => 'All';

  @override
  String get marketCertifiedSellers => 'Certified sellers';

  @override
  String get marketCatalogueNoneInFilter => 'No listing matches this filter.';

  @override
  String get marketStatusModerated => 'Removed from the marketplace';

  @override
  String get marketStatusModeratedBody =>
      'Buyers can no longer see it. Contact support if you think this is a mistake.';

  @override
  String get callsFilterDirect => 'One-to-one';

  @override
  String get profileMyAccount => 'My account';

  @override
  String get profileVerifyAccount => 'Verify my account';

  @override
  String get profileVerifyAccountBody =>
      'Get the verified seller badge on the Market';

  @override
  String get profileCertificationPending => 'Certification pending';

  @override
  String get profileCertificationPendingBody =>
      'Your request is being reviewed.';

  @override
  String get profileCertificationActive => 'Certified account';

  @override
  String get profileCertificationActiveBody =>
      'The certification badge appears next to your name.';

  @override
  String get profileSellerCertified => 'Verified seller';

  @override
  String profileSellerCertifiedUntil(String date) {
    return 'Seller badge active until $date.';
  }

  @override
  String get verifPlanLabel => 'Choose your plan';

  @override
  String get callEventAudio => 'Voice call';

  @override
  String get callEventVideo => 'Video call';

  @override
  String get callEventGroup => 'Group call';

  @override
  String get callEventMissed => 'Missed call';

  @override
  String get callEventNoAnswer => 'No answer';

  @override
  String get callEventDeclined => 'Declined';

  @override
  String get callEventYouDeclined => 'You declined';

  @override
  String get callEventEnded => 'Ended';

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
  String get mediaCall => 'Call';

  @override
  String get mediaSticker => 'Sticker';

  @override
  String get identityVerifiedAccount => 'Verified account';

  @override
  String get privacyTitle => 'Privacy';

  @override
  String get privacyIntro =>
      'These settings are enforced by the server: what you hide is not sent to others, not merely hidden in the app.';

  @override
  String get privacySectionWhoSees => 'Who can see my information';

  @override
  String get privacySectionMessages => 'Messages';

  @override
  String get privacySectionGroups => 'Groups';

  @override
  String get privacyLastSeen => 'Last seen';

  @override
  String get privacyLastSeenBody => 'When you were last connected.';

  @override
  String get privacyOnline => 'Online presence';

  @override
  String get privacyOnlineBody =>
      'The green dot that says you are reachable now. Independent from last seen.';

  @override
  String get privacyProfilePhoto => 'Profile photo';

  @override
  String get privacyProfilePhotoBody => 'Your photo, everywhere it appears.';

  @override
  String get privacyProfileInfo => 'Profile info';

  @override
  String get privacyProfileInfoBody =>
      'Your description and what you filled in about yourself.';

  @override
  String get privacyReadReceipts => 'Read receipts';

  @override
  String get privacyReadReceiptsBody =>
      'Turning them off also hides other people\'s. Delivery ticks stay visible.';

  @override
  String get privacyGroupInvites => 'Who can invite me to a group';

  @override
  String get privacyGroupInvitesBody =>
      'Allowing is not accepting: you keep the final say on every invitation.';

  @override
  String get privacyGroupMembership => 'Who can see my group memberships';

  @override
  String get privacyGroupMembershipBody =>
      'Who can see which groups you are in. Members of a group still know each other.';

  @override
  String get privacyEveryone => 'Everyone';

  @override
  String get privacyMyContacts => 'My contacts';

  @override
  String get privacyNobody => 'Nobody';

  @override
  String get privacySaveFailed => 'Setting not saved — try again.';

  @override
  String get privacyUnavailable => 'Privacy settings unavailable.';

  @override
  String get privacyStatusesNote =>
      'Status privacy is set from the Updates tab, where you can also exclude specific people.';

  @override
  String groupInvitesSent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations sent',
      one: 'Invitation sent',
      zero: 'No invitation sent',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationTitle => 'Group invitation';

  @override
  String groupInvitationFrom(Object name) {
    return '$name invites you';
  }

  @override
  String groupInvitationMembers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationAccept => 'Join';

  @override
  String get groupInvitationReject => 'Decline';

  @override
  String groupInvitationExpires(Object hours) {
    return 'Expires in $hours h';
  }

  @override
  String get groupInvitationExpiresSoon => 'Expires soon';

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
      'Action failed — the invitation may no longer be valid.';

  @override
  String get mediaStatePreparing => 'Preparing…';

  @override
  String get mediaStateSending => 'Sending…';

  @override
  String mediaStateSendingPercent(Object percent) {
    return 'Sending · $percent %';
  }

  @override
  String get mediaStateWaitingNetwork => 'Waiting for connection';

  @override
  String get mediaStateFailed => 'Could not send';

  @override
  String get mediaStateFileGone => 'File no longer on this device';

  @override
  String get channelPrivateLabel => 'Private channel';

  @override
  String get channelPrivateBody =>
      'Not discoverable by search. Only people you give the link to can join and read its posts. This cannot be changed later.';

  @override
  String get channelPrivateBadge => 'Private';

  @override
  String get mahizuConnectTitle => 'Connect your Mahizu account';

  @override
  String mahizuConnectBody(String phone) {
    return 'The assistant is a Mahizu service, separate from Pokou. To use it, link your Mahizu account: a code will be sent to $phone.';
  }

  @override
  String get mahizuSendCode => 'Get the code';

  @override
  String get mahizuCodeLabel => 'Code received';

  @override
  String get mahizuPinLabel => 'Your Mahizu account PIN';

  @override
  String get mahizuConfirm => 'Connect';

  @override
  String get mahizuRestart => 'Start over';

  @override
  String get navHome => 'Home';

  @override
  String get navKory => 'Kory';

  @override
  String get navMore => 'More';

  @override
  String homeGreeting(String name) {
    return 'Hello $name';
  }

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeNoChats => 'No chats yet';

  @override
  String get homeKoryEmpty => 'No active pot';

  @override
  String get homeSearchHint => 'Search a chat';

  @override
  String get moreCertifiedTitle => 'Pokou certified';

  @override
  String get moreCertifiedSub =>
      'Verified name and proof mode · one-month trial';

  @override
  String get accountEmailTitle => 'E-mail address';

  @override
  String get accountEmailSub => 'Optional · so we can reach you if needed';

  @override
  String get accountEmailAdd => 'Add';

  @override
  String get accountEmailHint => 'your.address@example.com';

  @override
  String get accountEmailSave => 'Save';

  @override
  String get accountEmailRemove => 'Remove address';

  @override
  String get accountEmailSaved => 'E-mail address saved.';

  @override
  String get accountEmailRemoved => 'E-mail address removed.';

  @override
  String get moreCertifiedBody =>
      'Verified identity and proof mode: coming soon.';

  @override
  String get moreSectionServices => 'Services';

  @override
  String get moreSectionSettings => 'Settings';

  @override
  String get moreAccount => 'Account and security';

  @override
  String get moreEdit => 'Edit';

  @override
  String get koryTitle => 'Kory';

  @override
  String get korySubtitle => 'Group pots & savings circles';

  @override
  String get koryMyPots => 'My pots';

  @override
  String get koryMonthTotal => 'My confirmed contributions this month';

  @override
  String get koryNoMoney =>
      'Pokou never touches the money: it goes straight from your Mobile Money account to the collector\'s.';

  @override
  String get koryCreate => 'Create a pot';

  @override
  String get koryJoin => 'Join';

  @override
  String get koryJournalTab => 'Log';

  @override
  String get koryJoinTitle => 'Join with a code';

  @override
  String get koryJoinHint => 'Pot code';

  @override
  String get koryJoinUnknown => 'Unknown code or closed pot.';

  @override
  String get koryNone => 'No active pot';

  @override
  String get koryNoneBody =>
      'Create a pot for a wedding, a baptism or a regular contribution, or join one with its code.';

  @override
  String get koryUnavailable => 'Kory is unavailable';

  @override
  String get koryKindCagnotte => 'Pot';

  @override
  String get koryKindCotisation => 'Contribution';

  @override
  String get koryTotalConfirmed => 'Confirmed total';

  @override
  String koryGoal(String amount) {
    return 'Goal: $amount';
  }

  @override
  String koryDue(String date) {
    return 'Due: $date';
  }

  @override
  String koryMyShare(String amount) {
    return 'My confirmed share: $amount';
  }

  @override
  String koryToReview(String count) {
    return 'To confirm: $count';
  }

  @override
  String get koryClosed => 'Closed';

  @override
  String get koryOpen => 'Open';

  @override
  String koryCollector(String name) {
    return 'Collector: $name';
  }

  @override
  String koryPayTo(String phone) {
    return 'Send your contribution from your Mobile Money account to $phone, then declare it here.';
  }

  @override
  String koryPerMember(String amount, String period) {
    return '$amount per member, $period';
  }

  @override
  String get koryDeclare => 'I contributed';

  @override
  String get koryDeclareTitle => 'Declare my contribution';

  @override
  String get koryAmount => 'Amount (FCFA)';

  @override
  String get koryWalletRef => 'Transaction reference (optional)';

  @override
  String get koryWalletRefHelp =>
      'It\'s in your operator\'s SMS. Only you and the collector can see it.';

  @override
  String get koryNote => 'Message (optional)';

  @override
  String get koryPeriodLabel => 'Period covered (e.g. 2026-11)';

  @override
  String get koryJournal => 'Contribution log';

  @override
  String get koryJournalEmpty => 'No contribution declared yet.';

  @override
  String get koryStatusDeclared => 'Waiting for the collector';

  @override
  String get koryStatusConfirmed => 'Confirmed';

  @override
  String get koryStatusRejected => 'Disputed';

  @override
  String get koryConfirm => 'Received';

  @override
  String get koryReject => 'Not received';

  @override
  String get koryCloseAction => 'Close';

  @override
  String get koryCloseConfirm =>
      'Close the pot? Nobody will be able to declare a contribution anymore.';

  @override
  String koryShareCode(String code) {
    return 'Code: $code';
  }

  @override
  String koryShareText(String title, String code) {
    return 'Join the pot “$title” on Pokou with the code $code.';
  }

  @override
  String get koryCreateTitle => 'New collection';

  @override
  String get koryFieldTitle => 'Title';

  @override
  String get koryFieldDescription => 'Description (optional)';

  @override
  String get koryFieldGoal => 'Goal in FCFA (optional)';

  @override
  String get koryFieldPerMember => 'Amount per member (FCFA)';

  @override
  String get koryPeriodMonthly => 'every month';

  @override
  String get koryPeriodWeekly => 'every week';

  @override
  String get koryFieldDue => 'Due date (optional)';

  @override
  String get koryNeedTitle => 'Give it a title (at least 3 characters).';

  @override
  String get koryNeedAmount => 'Enter an amount of at least 100 FCFA.';

  @override
  String get koryCollectorIsYou =>
      'You are the collector: contributions arrive in your Mobile Money account, and you confirm them.';

  @override
  String get koryYou => 'You';

  @override
  String get koryTontinePlus =>
      'Rotating savings circle: coming with Kory Plus';

  @override
  String get koryDeclared =>
      'Contribution declared. The collector will confirm it.';

  @override
  String get koryCopyPhone => 'Copy number';

  @override
  String get koryCopied => 'Copied';

  @override
  String get koryActionFailed => 'That didn\'t work. Try again.';

  @override
  String get welcomePromise => 'More than a messenger, a community.';

  @override
  String get welcomeSignature => 'Stronger together.';

  @override
  String get welcomeServiceChats => 'Chats, groups and calls';

  @override
  String get welcomeServiceKory => 'Group pots & savings circles';

  @override
  String get legalPrivacy => 'Privacy';

  @override
  String get legalTerms => 'Terms of use';

  @override
  String get legalSales => 'Terms of sale';

  @override
  String get legalUnavailable => 'Document unavailable for now.';

  @override
  String onbStep(String step) {
    return 'Step $step of 3';
  }

  @override
  String get onbProfileTitle => 'Your profile';

  @override
  String get onbProfileBody =>
      'Your first name or a nickname, 25 characters at most. The photo is optional.';

  @override
  String get onbDisplayName => 'Display name';

  @override
  String get onbNameRequired => 'Enter a name (at least 2 characters).';

  @override
  String get onbPhotoLater => 'You can add a photo later from your profile.';

  @override
  String get onbContinue => 'Continue';

  @override
  String get onbTermsTitle => 'Before you start';

  @override
  String get onbAcceptTerms =>
      'I have read and accept the terms of use and the privacy policy.';

  @override
  String get onbAge => 'I am old enough to use Pokou.';

  @override
  String get onbOptional => 'Optional';

  @override
  String get onbAnalytics => 'Usage statistics';

  @override
  String get onbMarketing => 'Pokou news';

  @override
  String get onbFinish => 'Finish';

  @override
  String get onbFailed => 'Saving failed. Try again.';

  @override
  String get moreConsents => 'Statistics and communications';

  @override
  String get navHonam => 'Honam';

  @override
  String get honamSubtitle => 'Pharmacies & delivery';

  @override
  String get honamIntro =>
      'A nearby pharmacy sends you a quote. Pay from your Mobile Money account and a courier delivers it to you.';

  @override
  String get honamSend => 'Send a prescription';

  @override
  String get honamPhotograph => 'Photograph the prescription';

  @override
  String get honamFromGallery => 'Choose a photo';

  @override
  String get honamUrgent => 'Emergency';

  @override
  String get honamNotEmergency => 'Pokou is not an emergency service.';

  @override
  String get honamNearby => 'Nearby pharmacies';

  @override
  String get honamOnDuty => 'On duty';

  @override
  String get honamNoPharmacy => 'No partner pharmacy yet.';

  @override
  String get honamCurrentOrder => 'Current order';

  @override
  String get honamMyOrders => 'My orders';

  @override
  String get honamChoosePharmacy => 'Choose the pharmacy';

  @override
  String get honamAddress => 'Delivery address';

  @override
  String get honamNote => 'Note for the pharmacist (optional)';

  @override
  String get honamSubmit => 'Send to the pharmacy';

  @override
  String get honamNeedPhoto => 'Add the prescription photo.';

  @override
  String get honamNeedAddress => 'Enter the delivery address.';

  @override
  String get honamFailed => 'That didn\'t work. Try again.';

  @override
  String honamOrderTitle(String id) {
    return 'Order #$id';
  }

  @override
  String get honamStSubmitted => 'Sent, waiting for the pharmacist';

  @override
  String get honamStQuoted => 'Quote received';

  @override
  String get honamStAccepted => 'Quote accepted, to pay';

  @override
  String get honamStPaid => 'Paid, being prepared';

  @override
  String get honamStReady => 'Ready, waiting for a courier';

  @override
  String get honamStInDelivery => 'Out for delivery';

  @override
  String get honamStDelivered => 'Delivered';

  @override
  String get honamStRejected => 'Prescription refused';

  @override
  String get honamStExpired => 'Quote expired';

  @override
  String get honamStCancelled => 'Cancelled';

  @override
  String get honamQuote => 'Quote';

  @override
  String get honamUnavailableItem => 'Unavailable';

  @override
  String get honamMedicines => 'Medicines';

  @override
  String get honamDelivery => 'Delivery';

  @override
  String get honamTotal => 'Total to pay';

  @override
  String get honamAcceptQuote => 'Accept the quote';

  @override
  String honamPayTo(String amount, String phone) {
    return 'Send $amount from your Mobile Money account to $phone (the pharmacy), then confirm.';
  }

  @override
  String get honamDeclarePaid => 'I paid the pharmacy';

  @override
  String get honamPaidDeclared =>
      'Payment reported: the pharmacy will confirm it.';

  @override
  String get honamPaymentNotReceived =>
      'The pharmacy hasn\'t received your payment. Check the number and amount.';

  @override
  String get honamCode => 'Your handover code';

  @override
  String get honamCodeHelp =>
      'Give this code to the courier only once you have the parcel in hand.';

  @override
  String get honamOriginal =>
      'The courier will collect the original prescription.';

  @override
  String honamRefundDue(String amount, String reason) {
    return 'The pharmacy owes you $amount: $reason';
  }

  @override
  String get honamRefundReceived => 'I received the refund';

  @override
  String get honamCancel => 'Cancel the order';

  @override
  String get honamResend => 'Send to another pharmacy';

  @override
  String honamReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get honamTimeline => 'Tracking';

  @override
  String get honamOrderMessages => 'Order messages';

  @override
  String get honamWriteMessage => 'Write a message';

  @override
  String get honamCourierMode => 'Courier mode';

  @override
  String get honamCourierJoin => 'Join Win Pokou';

  @override
  String get honamCourierJoinBody =>
      '5 trial rides without commission for a month. Then: Win Pokou membership and a prepaid ride pack.';

  @override
  String honamRidesLeft(String count) {
    return 'Rides left: $count';
  }

  @override
  String get honamUnlimited => 'Unlimited rides';

  @override
  String honamMembership(String amount) {
    return 'Win Pokou membership: $amount excl. VAT / month';
  }

  @override
  String get honamPayMembership => 'Pay the membership';

  @override
  String get honamPacks => 'Ride packs';

  @override
  String honamPackPrice(String amount) {
    return '$amount excl. VAT';
  }

  @override
  String get honamAvailableRides => 'Available rides';

  @override
  String get honamMyRides => 'My rides';

  @override
  String get honamNoRides => 'No rides for now.';

  @override
  String get honamAcceptRide => 'Accept the ride';

  @override
  String get honamPickup => 'Parcel picked up';

  @override
  String get honamDeliver => 'Confirm handover';

  @override
  String get honamEnterCode => 'Code given by the patient';

  @override
  String get honamCoursePaid => 'I received the ride payment';

  @override
  String get honamPaymentLinkOpened =>
      'Finish the payment on the page that opens.';

  @override
  String get honamCourierSuspended =>
      'Courier account suspended after 3 delivery failures. Contact support to appeal.';

  @override
  String get honamPriceNote => 'Prices excl. VAT; local VAT applies.';

  @override
  String get certTitle => 'Pokou certified';

  @override
  String get certPitch =>
      'Your verified name, and a record of what people write to you.';

  @override
  String get certHowItWorks =>
      'Your identity is verified by the name of the Mobile Money account holder who pays.';

  @override
  String certStartTrial(String days) {
    String _temp0 = intl.Intl.selectLogic(days, {
      '30': 'Start the one-month trial',
      'other': 'Start the $days-day trial',
    });
    return '$_temp0';
  }

  @override
  String get certTrialNote =>
      'During the trial, proof mode is available. The badge shows at the first payment, which verifies your name.';

  @override
  String certPlanPrice(String ht, String ttc) {
    return '$ht excl. VAT · $ttc incl. VAT';
  }

  @override
  String get certSubscribe => 'Choose';

  @override
  String get certActive => 'Badge active';

  @override
  String certTrialUntil(String date) {
    return 'Trial until $date';
  }

  @override
  String certActiveUntil(String date) {
    return 'Active until $date';
  }

  @override
  String get certExpired => 'Subscription expired';

  @override
  String get certMismatchTitle => 'The names don\'t match';

  @override
  String get certMismatchBody =>
      'The name entered doesn\'t match the holder of the Mobile Money account that paid. Correct it as it appears on their ID.';

  @override
  String get proofModeTitle => 'Proof mode';

  @override
  String get proofModeOnBanner =>
      'Proof mode on. Deleted messages stay visible, struck through, for everyone.';

  @override
  String get proofModeEnable => 'Turn on proof mode';

  @override
  String get proofModeDisable => 'Turn off proof mode';

  @override
  String get proofModeNeedsCert =>
      'Proof mode requires Pokou certified (free trial available).';

  @override
  String get deleteForAll => 'Delete for everyone';

  @override
  String get deleteProofWarning =>
      'Proof mode is on. Your message will stay visible, struck through, for all participants, with the time it was deleted.';

  @override
  String get deletedKept => 'Deleted message, kept by proof mode';

  @override
  String get certCorrectName => 'Holder\'s full name';

  @override
  String get certRetryName => 'Check this name';

  @override
  String get certStillMismatch => 'This name still doesn\'t match.';

  @override
  String get proofExport => 'Export the chat as PDF';

  @override
  String proofModeOn(String name) {
    return '$name turned on proof mode';
  }

  @override
  String proofModeOff(String name) {
    return '$name turned off proof mode';
  }

  @override
  String proofOriginal(String text) {
    return 'Original version: $text';
  }

  @override
  String get proofDisableReserved =>
      'Only the person who turned it on, or an admin with a paid badge, can turn it off.';

  @override
  String get marketBoost3 => '3 days · 600 FCFA';

  @override
  String get marketBoost7 => '7 days · 1,300 FCFA';

  @override
  String get marketUseHonam => 'Medicines can\'t be sold on Assimé: use Honam.';

  @override
  String get honamMissingTitle => 'A product is missing';

  @override
  String honamMissingBody(String amount, String reason) {
    return '$amount is missing: $reason. What do you prefer?';
  }

  @override
  String get honamKeepRest => 'Receive the rest';

  @override
  String get honamCancelAll => 'Cancel everything';

  @override
  String get honamRefundDelay =>
      'The pharmacy refunds you within 2 hours, to the number that paid.';

  @override
  String get honamZones => 'Areas and hours (e.g. Bè, Tokoin — evenings)';

  @override
  String get honamWallet =>
      'Mobile Money account number that receives ride payments';

  @override
  String get honamRules =>
      'I accept the golden rules: I hand over the parcel only against the code, I don\'t look at prescriptions, I stay polite.';

  @override
  String get honamApply => 'Send my application';

  @override
  String get honamPending =>
      'Application sent: the Pokou team is reviewing it.';

  @override
  String get honamLaunch =>
      'City opening: 2 months of membership offered and 5 free rides, then your pack.';

  @override
  String get honamQueenLocked =>
      'Queen Pokou unlocks after a month without delivery failures.';

  @override
  String koryDeclaredTotal(String amount) {
    return 'Declared total: $amount';
  }

  @override
  String koryRemaining(String amount) {
    return 'Left to collect: $amount';
  }

  @override
  String get onbBabaWelcome =>
      'Welcome to Pokou! I\'m Baba, the app\'s assistant. What should your loved ones call you?';

  @override
  String get onbContactsTitle => 'Find your loved ones';

  @override
  String get onbContactsBody =>
      'I can look for which of your contacts are already on Pokou. Their numbers are compared without your address book being kept. You can change your mind in Privacy.';

  @override
  String get onbContactsAllow => 'Yes, find them';

  @override
  String get onbLater => 'Later';

  @override
  String get proofModeDirectHint =>
      'Everything written stays provable: a deleted message stays struck through, an edit keeps the original. Only you will be able to turn it off.';

  @override
  String get proofDisableReservedDirect =>
      'Only the person who turned on proof mode can turn it off.';

  @override
  String get proofExportMe => 'Me';

  @override
  String get proofExportTitle => 'Pokou — proof mode export';

  @override
  String proofExportBetween(String me, String contact) {
    return 'Conversation between $me and $contact';
  }

  @override
  String proofExportPeriod(String since, String now) {
    return 'Proof mode on since $since · exported on $now from this phone';
  }

  @override
  String proofExportFooter(String page, String pages) {
    return 'Page $page of $pages — produced on the device: the Pokou server has no access to encrypted messages.';
  }

  @override
  String get proofExportAttachment => '[attachment]';

  @override
  String proofExportEdited(String at) {
    return 'Edited on $at';
  }

  @override
  String proofExportDeleted(String at) {
    return 'Deleted on $at, kept by proof mode';
  }

  @override
  String get proTitle => 'Pokou certified Pro';

  @override
  String get proTeaser => 'For a business: trade name and “Managed by”';

  @override
  String get proPitch =>
      'Your trade name shows first, with “Managed by” and your verified name. The Pro profile will host your Assimé listings.';

  @override
  String proSteps(String hours) {
    return '1. You send your proof. 2. Support checks it within $hours h. 3. You only pay after approval.';
  }

  @override
  String proPending(String due) {
    return 'Verification in progress. Answer by $due at the latest.';
  }

  @override
  String get proApproved =>
      'Proof approved: you can activate Pokou certified Pro.';

  @override
  String get proPay => 'Pay for Pokou certified Pro';

  @override
  String get proCorrection => 'Proof needs correcting';

  @override
  String get proRejected => 'Application declined';

  @override
  String get proActivity => 'Your business';

  @override
  String get proBusinessName => 'Trade name';

  @override
  String get proActivityField => 'Activity (tailoring, shop, transport…)';

  @override
  String get proDocument => 'Add the proof document';

  @override
  String get proDocumentChosen => 'Document added — tap to change';

  @override
  String get proDocumentNote =>
      'Trade register, professional card or business licence. Seen by support only, never displayed.';

  @override
  String get proSend => 'Send for verification';

  @override
  String proManagedBy(String name) {
    return 'Managed by $name';
  }

  @override
  String get proProfileNote => 'This is how others see your Pro profile.';

  @override
  String get actionDone => 'Done';

  @override
  String get badgeProLabel => 'Pokou certified Pro';

  @override
  String get certAdvantageNameTitle => 'A verified name';

  @override
  String get certAdvantageNameBody =>
      'Your badge shows you are really you, thanks to the Mobile Money account that pays.';

  @override
  String get certAdvantageProofTitle => 'Proof mode';

  @override
  String get certAdvantageProofBody =>
      'In a conversation, deleted messages stay visible, struck through, for everyone.';

  @override
  String get certAdvantageExportTitle => 'Dated export';

  @override
  String get certAdvantageExportBody =>
      'Keep a conversation as a PDF, with dates and times.';

  @override
  String get certFormulaLabel => 'Plan';

  @override
  String get certMonthlyLabel => 'Monthly';

  @override
  String get certYearlyLabel => 'Yearly';

  @override
  String certMonthsOffered(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months free',
      two: 'Two months free',
      one: 'One month free',
    );
    return '$_temp0';
  }

  @override
  String certTtcPerMonth(String amount) {
    return '$amount incl. VAT per month';
  }

  @override
  String certTtcPerYear(String amount) {
    return '$amount incl. VAT per year';
  }

  @override
  String get certSeeProOffer => 'Professional? See Pokou certified Pro';

  @override
  String get certPayNowShowBadge => 'Pay now and show my badge';

  @override
  String get certPayTitle => 'Verify and pay';

  @override
  String get certNameFieldLabel => 'First and last name, as on your ID';

  @override
  String get certNameFieldHelp =>
      'Pokou compares it with the Mobile Money account holder\'s name, already verified by your operator. This name will be shown with your badge.';

  @override
  String get certPayWith => 'Pay with';

  @override
  String get certOwnWallet => 'This number\'s Mobile Money account';

  @override
  String get certOtherWallet => 'Another Mobile Money account';

  @override
  String get certOtherWalletHint => 'Mobile Money account number';

  @override
  String certVatLabel(String rate) {
    return 'VAT $rate%';
  }

  @override
  String get certTotalLabel => 'Total';

  @override
  String get certPaymentNote =>
      'Secure payment on pokou.app. Invoice available in your account.';

  @override
  String certVerifyAndPay(String amount) {
    return 'Verify and pay $amount';
  }

  @override
  String get certMismatchAlertBody =>
      'The name of the holder of this Mobile Money account doesn\'t match your name. Correct your name or pay from your own Mobile Money account.';

  @override
  String get certNameNeverShown =>
      'The holder\'s name is never shown. Your trial and proof mode carry on in the meantime.';

  @override
  String get certBadgeActiveTitle => 'Your badge is active';

  @override
  String get certBadgeActiveBody => 'Your contacts now see your verified name.';

  @override
  String certNameVerifiedBy(String operator) {
    return 'Name verified by $operator';
  }

  @override
  String get certNextPaymentLabel => 'Next payment';

  @override
  String get certDownloadInvoice => 'Download the invoice';

  @override
  String get proofModeActivatesAnywhere =>
      'Proof mode can be turned on in any of your chats, one-to-one or group.';

  @override
  String certTrialEndingTitle(String days, String date) {
    return 'Your trial ends in $days days, on $date.';
  }

  @override
  String get certIfYouPay => 'If you pay';

  @override
  String get certIfYouPayBadge =>
      'Your badge shows, your name is verified by your Mobile Money account';

  @override
  String get certIfYouPayProof => 'Proof mode and dated export carry on';

  @override
  String get certWithoutPayment => 'Without payment';

  @override
  String get certWithoutPaymentActivate =>
      'You can no longer turn on proof mode in a new chat';

  @override
  String get certWithoutPaymentTraces =>
      'What has already been recorded stays visible to everyone';

  @override
  String get certPayAndShowBadge => 'Pay and show my badge';

  @override
  String get certLater => 'Later';

  @override
  String get certPausedScreenTitle => 'Badge paused';

  @override
  String get proofLearnMore => 'Learn more';

  @override
  String get proofLearnMoreBody =>
      'Proof mode is never hidden: a system message announces it and a banner stays at the top of the chat. A message deleted by its author stays visible, struck through, for everyone, with the deletion time; an edited message keeps its original version. The record stays with the other participants even if someone deletes the chat, leaves the group or changes phone. You can export the chat as a dated PDF.';

  @override
  String get proofDirectHeaderSubtitle => 'One-to-one chat · proof mode on';

  @override
  String proofGroupHeaderSubtitle(String count) {
    return '$count members · proof mode on';
  }

  @override
  String get proofActivateTitle => 'Turn on proof mode?';

  @override
  String proofActivateGroupBody(String name, String count) {
    return 'In “$name”, a message deleted by its author will stay visible, struck through, for the $count members, with the deletion time.';
  }

  @override
  String proofActivateGroupBodyAll(String name) {
    return 'In “$name”, a message deleted by its author will stay visible, struck through, for all members, with the deletion time.';
  }

  @override
  String proofActivateDirectBody(String name) {
    return 'In your chat with $name, a message deleted by its author will stay visible, struck through, for both of you, with the deletion time.';
  }

  @override
  String get proofActivateBulletGroupNotice =>
      'All members are told: a message in the group and a permanent banner.';

  @override
  String proofActivateBulletDirectNotice(String name) {
    return '$name is told: a message in the chat and a permanent banner.';
  }

  @override
  String get proofActivateBulletFromNow =>
      'Only messages sent from now on are covered.';

  @override
  String get proofActivateBulletCanDisable =>
      'You can turn it off; messages sent while it was on keep the rule.';

  @override
  String get proofDeactivateTitle => 'Turn off proof mode?';

  @override
  String get proofDeactivateBulletNotice =>
      'Participants are told by a message in the chat.';

  @override
  String get proofDeactivateBulletKeepsRule =>
      'Messages sent while it was on keep the rule: their original version stays visible.';

  @override
  String get proofDeactivateBulletReenable =>
      'You can turn it back on whenever you like.';

  @override
  String get proofKeepMode => 'Keep proof mode';

  @override
  String get proofReservedTitle => 'Turn off proof mode';

  @override
  String get proofReservedBody =>
      'In a group, it can be turned off by the person who turned it on or by an admin with a paid badge, Pokou certified or Pro. The trial isn\'t enough.';

  @override
  String get proofReservedYourBadge => 'Your badge';

  @override
  String get proofReservedLevelRequired => 'Required level';

  @override
  String get proofReservedPaidBadge => 'Paid badge';

  @override
  String get proofReservedTrial => 'Trial';

  @override
  String get proofReservedNote =>
      'Payment verifies your name and shows your badge; you can then turn off proof mode. Traders and associations can choose Pokou certified Pro.';

  @override
  String get proofDeleteTitle => 'Delete this message?';

  @override
  String get proofDeleteWarningTitle => 'Proof mode is on.';

  @override
  String get proofDeleteForMeOnly => 'Delete for me only';

  @override
  String proofBannerBy(String name) {
    return 'Proof mode turned on by $name.';
  }

  @override
  String get proofBannerRule =>
      'Deleted messages stay visible, struck through, for everyone.';

  @override
  String get proofChooseDiscussion => 'Choose a chat';

  @override
  String get proofChooseDiscussionNote =>
      'With your badge, proof mode can be turned on in any chat: one-to-one or group, whether or not you\'re an admin. Participants are always told.';

  @override
  String get proofSearchDiscussion => 'Search a chat';

  @override
  String get proofDirectSubtitle => 'One-to-one chat';

  @override
  String get proofGroupSubtitle => 'Group';

  @override
  String proofActivatedFor(String name) {
    return 'Proof mode on in “$name”';
  }

  @override
  String get proofExportOptionsTitle => 'Export the chat';

  @override
  String get proofExportPeriodLabel => 'Period';

  @override
  String get proofExportSinceActivation => 'Since proof mode was turned on';

  @override
  String get proofExportAllDiscussion => 'The whole chat';

  @override
  String get proofExportCustomDates => 'Choose dates';

  @override
  String get proofIncludeMedia => 'Include photos and documents';

  @override
  String get proofIncludeMediaNote => 'The PDF will be larger';

  @override
  String get proofExportContains => 'The PDF contains';

  @override
  String get proofExportContainsDates => 'Date and time of each message';

  @override
  String get proofExportContainsDeleted =>
      'Deleted or edited messages, with their original version';

  @override
  String get proofExportContainsHash => 'File integrity fingerprint (SHA-256)';

  @override
  String get proofExportLegalNote =>
      'The PDF is created on your phone; Pokou keeps no copy. Its legal value is for the judge to assess.';

  @override
  String get proofCreatePdf => 'Create the PDF';

  @override
  String get proofReadyTitle => 'PDF ready';

  @override
  String proofReadySubtitle(String name, String size) {
    return '$name · $size KB';
  }

  @override
  String get proofReadyPreviewNote =>
      'The PDF lists each message with its date and time, deleted messages struck through and original versions.';

  @override
  String get proofIntegrityHash => 'Integrity fingerprint (SHA-256)';

  @override
  String get proofIntegrityNote =>
      'Keep the file as is: the slightest change alters the fingerprint.';

  @override
  String get proOfferTitle => 'For traders and organisations';

  @override
  String get proOfferAudience => 'Traders, sellers, businesses, associations';

  @override
  String get proOfferPointName =>
      'Your verified trading name, with the Pro badge';

  @override
  String get proOfferPointProfile =>
      'A Pro profile: address, opening hours, activity';

  @override
  String get proOfferPointBadge =>
      'The Pro badge on your statuses, then on your Assimé listings';

  @override
  String get proOfferPointBadgeLot1 =>
      'The Pro badge on your profile and statuses';

  @override
  String get proOfferPointProof =>
      'Proof mode and dated export, like Pokou certified';

  @override
  String get proPerMonth => 'per month';

  @override
  String proPriceTtcCancel(String amount) {
    return '$amount incl. VAT · cancel any time';
  }

  @override
  String get proHowItWorks => 'How it works';

  @override
  String get proStepSendTitle => 'Send your proof document';

  @override
  String get proStepSendBody => 'RCCM, NIF or association receipt';

  @override
  String proStepCheckTitle(String hours) {
    return 'Pokou checks within $hours h';
  }

  @override
  String get proStepCheckBody => 'You\'re told as soon as it\'s decided';

  @override
  String get proStepPayTitle => 'You pay and your badge shows';

  @override
  String get proStepPayBody => 'No payment before approval';

  @override
  String get proStart => 'Start';

  @override
  String proStepOf(String step) {
    return 'Pokou certified Pro · step $step of 3';
  }

  @override
  String get proActivityLabel => 'Activity';

  @override
  String get proAddressLabel => 'Address or landmark';

  @override
  String get proDocumentLabel => 'Proof document';

  @override
  String get proDocRccm => 'RCCM';

  @override
  String get proDocNif => 'NIF';

  @override
  String get proDocRecepisse => 'Receipt';

  @override
  String proDocumentSize(String size) {
    return 'Photo · $size MB';
  }

  @override
  String get proChange => 'Change';

  @override
  String get proDocumentNameNote =>
      'The trading name must appear on the document. Your verified name stays visible under the trading name: “Managed by…”.';

  @override
  String get proPendingTitle => 'Verification in progress';

  @override
  String proPendingBody(String hours) {
    return 'Pokou support checks your document within $hours h. You get a notification as soon as it\'s decided.';
  }

  @override
  String get proStepSent => 'Document sent';

  @override
  String get proStepSupport => 'Check by support';

  @override
  String proAtTheLatest(String date) {
    return 'By $date at the latest';
  }

  @override
  String get proStepPayBadge => 'Payment and Pro badge';

  @override
  String get proAfterValidation => 'After approval';

  @override
  String get proPendingKeep =>
      'Meanwhile, you keep your Pokou certified badge, your chats and proof mode.';

  @override
  String get proNameMismatchTitle => 'The name doesn\'t match';

  @override
  String get proWhatToDo => 'What do you want to do?';

  @override
  String proUseDocumentName(String name) {
    return 'Use “$name”';
  }

  @override
  String proNameOnDocument(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'The name on your NIF',
      'RECEPISSE': 'The name on your receipt',
      'other': 'The name on your RCCM',
    });
    return '$_temp0';
  }

  @override
  String get proSendOtherDocument => 'Send another document';

  @override
  String get proNoPaymentTaken =>
      'No payment has been taken. You can resend as many times as needed.';

  @override
  String get proCorrectAndResend => 'Correct and resend';

  @override
  String get proContactSupport => 'Contact support';

  @override
  String get proSupportHint =>
      'Reply to the decision notification: it reaches support.';

  @override
  String proGoodNews(String name) {
    return 'Good news: $name is verified.';
  }

  @override
  String proDocumentVerifiedBySupport(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'NIF verified by support',
      'RECEPISSE': 'Receipt verified by support',
      'other': 'RCCM verified by support',
    });
    return '$_temp0';
  }

  @override
  String get proNameShownAfterPayment =>
      'Your trading name shows as soon as you pay';

  @override
  String get proReplacesCertified =>
      'Your Pokou certified badge stops: the Pro badge replaces it, with no double payment.';

  @override
  String proPayTtc(String amount) {
    return 'Pay $amount incl. VAT';
  }

  @override
  String get proProfileTitle => 'Profile';

  @override
  String proManagedByVerified(String name) {
    return 'Managed by $name · verified name';
  }

  @override
  String get proDeclaredAddress => 'Declared address';

  @override
  String proHoursLine(String days, String open, String close) {
    return '$days, $open to $close';
  }

  @override
  String get proOpenNow => 'Open';

  @override
  String get proClosedNow => 'Closed';

  @override
  String proSinceDate(String date) {
    return 'Pokou certified Pro since $date';
  }

  @override
  String contactReport(String name) {
    return 'Report $name';
  }

  @override
  String get contactReportReasonHint => 'What\'s wrong';

  @override
  String get contactReportSend => 'Report';

  @override
  String get contactReportSent => 'Report sent to the Pokou team.';

  @override
  String get honamCity => 'City';

  @override
  String get honamOtherCity => 'Another city';

  @override
  String get honamYourCity => 'Your city';

  @override
  String get honamNotServed =>
      'Honam doesn\'t deliver in this city yet. Sign up: we\'ll let you know when it opens.';

  @override
  String get honamJoinWaitlist => 'Join the waiting list';

  @override
  String honamWaitlistDone(String city) {
    return 'On the list for $city';
  }

  @override
  String get honamWaitlistBody =>
      'We\'ll tell you as soon as Honam delivers in your city. Nothing else.';

  @override
  String get honamReferralCodeField => 'Referral code (optional)';

  @override
  String get honamReferralTitle => 'Invite a courier';

  @override
  String honamReferralBody(String rides) {
    return '$rides free rides when your referral completes their first delivery.';
  }

  @override
  String get honamReferralShare => 'Share my code';

  @override
  String honamReferralMessage(String code) {
    return 'Deliver for Honam with Pokou: use my referral code $code in courier mode.';
  }

  @override
  String honamReferralCount(String count) {
    return 'Referrals: $count';
  }

  @override
  String get honamTrialEnded => 'Your trial is over';

  @override
  String honamRecommendedPack(String pack) {
    return 'Based on this month\'s rides, the $pack pack is enough for you.';
  }

  @override
  String get honamNavigate => 'Directions in my maps app';

  @override
  String get honamLocationShared =>
      'Your location is shared every 15 s during the ride, never after.';

  @override
  String get honamLocationDenied =>
      'Allow location so the patient can follow the delivery.';

  @override
  String get honamCourier => 'the courier';

  @override
  String honamTrackingTitle(String name) {
    return '$name is on the way';
  }

  @override
  String get honamTrackingWaiting => 'Location not received yet.';

  @override
  String honamTrackingDistance(String km) {
    return '$km km from you';
  }

  @override
  String honamTrackingUpdated(String minutes) {
    return 'Updated $minutes min ago';
  }

  @override
  String get honamTrackingStale => 'Location not up to date';

  @override
  String get honamTrackingShowMap => 'Show the map';

  @override
  String get honamTrackingMapDataSaver => 'Show on the map (uses data)';

  @override
  String get assimeFavoritesAlerts => 'Favourites and alerts';

  @override
  String get assimeFavorites => 'Favourites';

  @override
  String get assimeAlerts => 'Alerts';

  @override
  String get assimeNoFavorites => 'No favourites';

  @override
  String get assimeFavoritesHint =>
      'Tap the heart on a listing to keep it here.';

  @override
  String get assimeAddFavorite => 'Add to favourites';

  @override
  String get assimeRemoveFavorite => 'Remove from favourites';

  @override
  String get assimeNewAlert => 'New alert';

  @override
  String get assimeAlertQuery => 'What you\'re looking for';

  @override
  String get assimeAlertMaxPrice => 'Maximum price (optional)';

  @override
  String get assimeAlertNote =>
      'We\'ll notify you when a listing matches. The alert only reads listings, never your messages.';

  @override
  String get assimeNoAlerts => 'No alerts yet.';

  @override
  String assimeAlertUpTo(String price) {
    return 'up to $price FCFA';
  }

  @override
  String assimeAlertMatches(String count) {
    return '$count listing(s) found';
  }

  @override
  String get assimeSponsored => 'Sponsored';

  @override
  String get assimeWhyTitle => 'Why am I seeing this ad?';

  @override
  String get assimeWhyNotSponsored => 'This listing is no longer promoted.';

  @override
  String get assimeReportTitle => 'Promotion report';

  @override
  String get assimeReportEmpty => 'No promotion for this listing yet.';

  @override
  String assimeReportPeriod(String days, String start, String end) {
    return '$days days · $start to $end';
  }

  @override
  String assimeReportImpressions(String count) {
    return 'Shown at the top of results: $count times';
  }

  @override
  String assimeReportStatusViews(String count) {
    return 'Seen in statuses: $count times';
  }

  @override
  String assimeReportContacts(String count) {
    return 'People who contacted you: $count';
  }

  @override
  String get assimeStatusPending => 'Status spot: under moderation review';

  @override
  String get assimeStatusRejected => 'Status spot declined by moderation';

  @override
  String get koryKindTontine => 'Tontine';

  @override
  String get koryFieldStake => 'Each member\'s stake per round (FCFA)';

  @override
  String get koryRotation => 'Order of rounds';

  @override
  String get koryRotationHint =>
      'Drag to reorder. The order is fixed at opening and won\'t change.';

  @override
  String get koryRemoveFromRotation => 'Remove from the tontine';

  @override
  String get koryNeedRotation => 'A tontine needs at least two participants.';

  @override
  String get koryTontineNote =>
      'Each round, everyone sends their stake to the beneficiary\'s Mobile Money account, and the beneficiary confirms what they received. Pokou never touches the money.';

  @override
  String get koryRounds => 'Rounds';

  @override
  String koryRoundNumber(String number) {
    return 'Round $number';
  }

  @override
  String koryRoundConfirmed(String confirmed, String expected) {
    return '$confirmed confirmed of $expected';
  }

  @override
  String get koryNextRound => 'Move to the next round';

  @override
  String get koryNextRoundBody =>
      'The current round ends. Contributions already declared remain to be confirmed by its beneficiary.';

  @override
  String get koryLastRoundBody =>
      'That was the last round: the tontine will be closed. The log stays available.';

  @override
  String get welcomeStart => 'Get started';

  @override
  String get authAcceptAndContinue => 'Accept and continue';

  @override
  String get authAcceptNotice =>
      'By tapping “Accept and continue”, you accept the terms of use and the privacy policy, and confirm you are old enough.';

  @override
  String get deleteAccountTitle => 'Delete my account';

  @override
  String get deleteAccountWarning => 'This action is permanent.';

  @override
  String get deleteAccountRemovedTitle => 'What is deleted';

  @override
  String get deleteAccountRemovedProfile => 'Your profile, photo and backup';

  @override
  String get deleteAccountRemovedChats => 'Your chats on this phone';

  @override
  String get deleteAccountRemovedBadge =>
      'Your badge, with no refund for the current month';

  @override
  String get deleteAccountKeptTitle => 'What remains';

  @override
  String get deleteAccountKeptMessages =>
      'Messages your contacts have already received';

  @override
  String get deleteAccountKeptProof =>
      'Proof mode records held by other participants';

  @override
  String get deleteAccountKeptKory =>
      'The Kory pot log, which cannot be erased';

  @override
  String get deleteAccountConfirmLabel => 'Confirm your number';

  @override
  String get deleteAccountMismatch =>
      'This number doesn\'t match your account.';

  @override
  String get deleteAccountFailed => 'Deletion failed. Try again.';

  @override
  String get helpTitle => 'Help and support';

  @override
  String get helpSearchHint => 'Search help';

  @override
  String get helpAskBaba => 'Ask Baba';

  @override
  String get helpAskBabaSub => 'The AI assistant answers right away';

  @override
  String get helpFaqTitle => 'Frequently asked questions';

  @override
  String get helpQMoney => 'Does Pokou handle my money?';

  @override
  String get helpAMoney =>
      'No. Pots, pharmacies and couriers are paid from one Mobile Money account to another. Pokou never holds your money.';

  @override
  String get helpQProof => 'How does proof mode work?';

  @override
  String get helpAProof =>
      'Turned on by a Pokou certified holder, it keeps deleted or edited messages visible, struck through. It is always shown at the top of the chat.';

  @override
  String get helpQSms => 'I don\'t receive the SMS code';

  @override
  String get helpASms =>
      'Check the number and network, then wait for the countdown to request a new code. Pokou will never ask you for this code, by message or call.';

  @override
  String get helpQCourier => 'How do I join Win Pokou?';

  @override
  String get helpACourier =>
      'In More, open the Win Pokou card: identity, zones, Mobile Money account and golden rules. Win Pokou opens city by city.';

  @override
  String get helpQScam => 'How do I spot a scam?';

  @override
  String get helpAScam =>
      'Beware of anyone asking for an SMS code, your PIN or an urgent payment. Pokou never does. Block and report the contact.';

  @override
  String get helpSupport => 'Contact support';

  @override
  String get helpSupportSub => 'Answer in the app';

  @override
  String get helpReport => 'Report a problem';

  @override
  String get supportContactIntro =>
      'Ask your question: the Pokou team replies here, in the app.';

  @override
  String get supportMessageHint => 'Your message';

  @override
  String get supportSend => 'Send';

  @override
  String get supportSent => 'Message sent to support.';

  @override
  String get supportMyRequests => 'My requests';

  @override
  String get supportNoRequests => 'No requests yet.';

  @override
  String get supportStatusOpen => 'Pending';

  @override
  String get supportStatusAnswered => 'Answered';

  @override
  String get supportStatusClosed => 'Closed';

  @override
  String get supportKindQuestion => 'Question to support';

  @override
  String get supportKindProblem => 'Problem reported';

  @override
  String get supportReplyLabel => 'Team reply';

  @override
  String supportSentOn(String date) {
    return 'Sent on $date';
  }

  @override
  String get supportTooShort => 'Write at least 10 characters.';

  @override
  String get supportTooMany =>
      'You’ve already sent several requests. The team is on it: try again later.';

  @override
  String get supportFailed =>
      'Couldn’t send. Check your connection and try again.';

  @override
  String get supportLoadFailed => 'Couldn’t load your requests.';

  @override
  String get supportProblemIntro =>
      'Tell us what isn’t working: the Pokou team will look into it.';

  @override
  String get supportCategoryLabel => 'Category';

  @override
  String get supportCategoryAccount => 'Account and sign-in';

  @override
  String get supportCategoryMessages => 'Messages';

  @override
  String get supportCategoryCalls => 'Calls';

  @override
  String get supportCategoryNotifications => 'Notifications';

  @override
  String get supportCategoryCrash => 'The app closes or freezes';

  @override
  String get supportCategoryOther => 'Other';

  @override
  String get supportDescriptionLabel => 'Description';

  @override
  String get supportDescriptionHint => 'What happened? What did you expect?';

  @override
  String get supportScreenshotAdd => 'Add a screenshot';

  @override
  String get supportScreenshotOptional => 'Optional';

  @override
  String get supportScreenshotRemove => 'Remove';

  @override
  String get supportDiagnosticsNote =>
      'The app version and your phone’s system are attached, nothing else. Your messages stay encrypted: the team can’t see them.';

  @override
  String get supportProblemSentTitle => 'Thanks, it’s been sent';

  @override
  String get supportProblemSentBody =>
      'The Pokou team will look at your report. You can follow it in “Contact support”.';

  @override
  String get supportDone => 'Done';

  @override
  String get helpNoResult => 'No matching question. Ask Baba.';

  @override
  String get aboutTitle => 'About Pokou';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutTagline => 'The Pan-African super app';

  @override
  String get aboutIntro =>
      'Pokou brings together your conversations, community, and everyday services in one app. You can chat, pool money together, get medicines delivered, and buy or sell near you.\n\nPokou was born from our African cultures and is made for all peoples of the world. It is built for everyone.';

  @override
  String get aboutNamesTitle => 'What our names mean';

  @override
  String get aboutPokou =>
      'the name of Queen Abla Pokou, Akan queen, daughter of King Osei Tutu of Ghana, who became the founding figure of the Baoulé people.';

  @override
  String get aboutKory =>
      'the cowrie shell, an ancestral symbol of exchange and sharing. It is the group pot and tontine service.';

  @override
  String get aboutHonam =>
      '“help me” in Ewe. It is the service for accessing pharmacies and medicine delivery.';

  @override
  String get aboutAssime =>
      '“at the market” in Ewe. It is the classifieds marketplace service.';

  @override
  String get aboutKimia => '“peace” in Lingala.';

  @override
  String get aboutKomi => 'refers in Ewe to people born on Saturday.';

  @override
  String get aboutNanaOhene =>
      'pronounced “Nana Ohini” in Akan (Ghana), meaning “grandfather, the wise one”.';

  @override
  String get aboutNanaOhemaa => 'means “Queen mother, grandmother, ancestor”.';

  @override
  String get aboutNana => 'is a royal title meaning “Your Highness”.';

  @override
  String get aboutWetri => '“month”, in Ewe';

  @override
  String get aboutEpe => '“year”, in Ewe';

  @override
  String get aboutNextNames =>
      'This is only the beginning: each new service will also carry a name from an African language.';

  @override
  String get aboutCommitmentTitle => 'Our commitment';

  @override
  String get aboutCommitmentBody =>
      'Pokou is a digital services ecosystem operated by P & ASSOCIÉS.\n\nPokou does not issue electronic money, hold payment accounts, or store any funds. Your payments go directly from your Mobile Money account through licensed payment service providers.\n\nHONAM does not sell medicines. It facilitates sending your prescriptions and organizing delivery, under the responsibility of your pharmacist.';

  @override
  String get aboutContactTitle => 'Contact us';

  @override
  String get aboutContactSupport => 'Customer support';

  @override
  String get aboutContactGeneral => 'Contact';

  @override
  String get aboutContactPrivacy => 'Data protection';

  @override
  String get aboutContactPhone => 'Phone & Pokou';

  @override
  String get aboutLicenses => 'Open-source licenses';

  @override
  String get legalEssentials => 'The essentials';

  @override
  String get legalFullText => 'Full text';

  @override
  String get termsE1 =>
      'Pokou never handles money: pots, pharmacies and couriers are paid from one Mobile Money account to another.';

  @override
  String get termsE2 =>
      'Proof mode keeps a record of deleted messages, and this is always shown.';

  @override
  String get termsE3 => 'Honam is not an emergency service.';

  @override
  String get termsE4 => 'Paid badges can be cancelled at any time.';

  @override
  String get privacyE1 =>
      'Your number is never shown to a seller or a courier.';

  @override
  String get privacyE2 =>
      'Pokou doesn\'t read your messages. A report only sends the last 5 to support.';

  @override
  String get privacyE3 => 'The courier\'s location is not kept after delivery.';

  @override
  String get privacyE4 =>
      'Sponsored ads are targeted by city, never from your messages.';

  @override
  String get languageNote =>
      'The app language doesn\'t change the language of your messages. The names Pokou, Kory, Honam and Assimé stay the same in every language.';

  @override
  String get securityPinWarning =>
      'Pokou will never ask for your PIN or the SMS code, by message or by call.';

  @override
  String get statusReplyPrivate =>
      'Your reply arrives privately, in your one-to-one chat.';

  @override
  String get statusViewersNote =>
      'Only you see this list. Replies arrive privately, in your chats.';

  @override
  String get statusWhoSees => 'Who sees my statuses';

  @override
  String get attachCompressNote =>
      'Photos and videos are compressed before sending to save your data.';

  @override
  String get otpTitle => 'Enter the code';

  @override
  String get pinForgot => 'Forgot your PIN?';

  @override
  String get pinTitle => 'Your PIN';

  @override
  String statusReplyHint(String name) {
    return 'Reply to $name…';
  }

  @override
  String get statusReplyQuote => '↩ Replying to your status';

  @override
  String get statusReplySent => 'Reply sent privately.';

  @override
  String get changeNumberTitle => 'Change number';

  @override
  String get changeNumberOld => 'Old number';

  @override
  String get changeNumberNew => 'New number';

  @override
  String get changeNumberNotify => 'Notify my contacts';

  @override
  String get changeNumberNotifyAll => 'All my contacts';

  @override
  String get changeNumberNotifyChatted => 'People I\'ve chatted with';

  @override
  String get changeNumberNotifyNone => 'Nobody';

  @override
  String get changeNumberNotifyNoneSub => 'Your groups are always notified';

  @override
  String get changeNumberInfo =>
      'Your account, chats, Pokou certified badge and Kory pots follow you. A code is sent to the new number.';

  @override
  String get changeNumberKoryWarning =>
      'If you collect a pot, your collection number doesn\'t change by itself: update it in Kory, members will be notified.';

  @override
  String get changeNumberSendCode => 'Send the code';

  @override
  String get changeNumberCodeLabel => 'Code received by SMS';

  @override
  String get changeNumberConfirm => 'Confirm the change';

  @override
  String get changeNumberDone => 'Your number has been changed.';

  @override
  String get pinForgotIntro =>
      'Without your PIN, here’s how you get your account back:';

  @override
  String get pinForgotWait => 'Wait 7 days';

  @override
  String get pinForgotWaitSub =>
      'Then you sign in without a PIN using the SMS code, as long as you keep your number';

  @override
  String get pinForgotWarning =>
      'The 7-day delay stops someone who stole your SIM card from taking your account right away.';

  @override
  String get pinForgotMeanwhile =>
      'While you wait, your contacts still see you and your messages wait for you.';

  @override
  String get pinForgotContinue => 'Continue';

  @override
  String pinForgotScheduled(String date) {
    return 'Noted. From $date, the SMS code will be enough to sign in.';
  }

  @override
  String get groupDelete => 'Delete group';

  @override
  String groupDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get groupDeleteBody =>
      'The group disappears for all its members, with its messages. This cannot be undone.';

  @override
  String get groupDeleteFailed => 'Couldn\'t delete — try again.';

  @override
  String get groupManageTitle => 'Manage group';

  @override
  String get groupManageSubtitle =>
      'Permissions, new members, disappearing messages';

  @override
  String get groupPermissions => 'Permissions';

  @override
  String get groupEditInfoSetting => 'Edit name and photo';

  @override
  String get groupSendSetting => 'Send messages';

  @override
  String get groupApproveSetting => 'Approve new members';

  @override
  String get groupApproveSettingSub => 'An admin approves each join by link';

  @override
  String get groupAllMembers => 'All members';

  @override
  String get groupDisappearing => 'Disappearing messages';

  @override
  String get groupDisappearingOff => 'Off';

  @override
  String get groupDisappearing24h => '24 hours';

  @override
  String get groupDisappearing7d => '7 days';

  @override
  String get groupDisappearing90d => '90 days';

  @override
  String get groupJoinRequests => 'Join requests';

  @override
  String get groupNoJoinRequest => 'No pending requests.';

  @override
  String get groupApprove => 'Approve';

  @override
  String get groupReject => 'Decline';

  @override
  String get groupJoinPending =>
      'Request sent: an admin must approve your entry.';

  @override
  String get groupSettingsSaveFailed => 'Setting not saved — try again.';

  @override
  String get groupLeaveKoryNote =>
      'Leaving the group doesn\'t delete the ongoing pot: your contributions stay in the Kory log.';

  @override
  String get messageWaiting => 'Waiting for this message…';

  @override
  String get messageUnavailable => 'This message is no longer available';

  @override
  String get messageWaitingTitle => 'Waiting for this message';

  @override
  String get messageWaitingHelp =>
      'This message is end-to-end encrypted and your phone couldn’t open it, for example after reinstalling. Pokou asked the sender to send it again: it will appear as soon as their phone is online.';

  @override
  String get messageUnavailableHelp =>
      'The sender can no longer resend this message: it’s no longer on their phone, or you weren’t in the group yet when it was written. You can ask them to write it again.';

  @override
  String get messageWaitingRetry => 'Ask again';

  @override
  String get callWaitingNotice =>
      'You\'re already on a call. Decline to keep it; accept to end it.';

  @override
  String get callEndAndAccept => 'End and accept';

  @override
  String get koryOverline => 'Solidarity savings';

  @override
  String koryActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active',
      one: '1 active',
    );
    return '$_temp0';
  }

  @override
  String get searchIntro =>
      'Search your messages, channels and Assimé listings.';

  @override
  String get searchRecent => 'Recent searches';

  @override
  String get homeTagline => 'Everything that matters, in one place.';

  @override
  String get homeWhatToDo => 'What would you like to do?';

  @override
  String get homeInProgress => 'In progress';

  @override
  String get homeKoryPitch =>
      'Pool money together for a project, an event or a savings circle.';

  @override
  String get homeHonamPitch =>
      'Send your prescription and get quotes from nearby pharmacies.';

  @override
  String get homeAssimeTitle => 'Assimé';

  @override
  String get homeAssimeSubtitle => 'Classifieds';

  @override
  String get homeAssimePitch => 'Buy and sell near you, with confidence.';

  @override
  String get homeAssimeCta => 'Browse listings';

  @override
  String get koryPledgeTitle => 'I pledge';

  @override
  String koryPledgeSubtitleDue(Object date, Object title) {
    return '$title · closes on $date';
  }

  @override
  String get koryPledgeStart => 'Starting amount';

  @override
  String get koryPledgeDailyToggle => 'Add a daily amount';

  @override
  String get koryPledgeDailyToggleSub =>
      'Added to your pledge every day until closing';

  @override
  String get koryPledgePerDay => 'Amount per day';

  @override
  String get koryPledgeStartRow => 'Start';

  @override
  String koryPledgeDailyRow(Object amount, Object days) {
    return '$amount × $days days';
  }

  @override
  String koryPledgeTotalAt(Object date) {
    return 'Total pledged by $date';
  }

  @override
  String get koryPledgeEditableNotice =>
      'You can change your pledge for 8 hours. After that it becomes firm: it is recorded in the log and the collector sees it.';

  @override
  String get koryPledgeConfirm => 'Confirm my pledge';

  @override
  String get koryPledgeNeedDue => 'A daily amount needs an end date.';

  @override
  String get koryMyPledgeTitle => 'My pledge';

  @override
  String koryEditableFor(Object duration) {
    return 'Editable for $duration more';
  }

  @override
  String koryFirmToday(Object time) {
    return 'Becomes firm today at $time';
  }

  @override
  String koryFirmOn(Object date, Object time) {
    return 'Becomes firm on $date at $time';
  }

  @override
  String get koryDailyRow => 'Daily amount';

  @override
  String koryPerDay(Object amount) {
    return '$amount per day';
  }

  @override
  String get koryPledgeEdit => 'Edit my pledge';

  @override
  String get koryTimelineSaved => 'Pledge saved';

  @override
  String get koryTimelineEditable => 'Editable for 8 hours';

  @override
  String koryTimelineUntil(Object time) {
    return 'Until $time · the collector can’t see it yet';
  }

  @override
  String get koryTimelineFirm => 'Firm pledge';

  @override
  String get koryTimelineFirmSub =>
      'Recorded in the log, visible to the collector';

  @override
  String get koryPayNowOrLater =>
      'You can pay now or wait for closing: Pokou will remind you what remains to pay.';

  @override
  String get koryPayNow => 'Pay now';

  @override
  String koryFirmSince(Object date) {
    return 'Firm since $date';
  }

  @override
  String get koryPaidConfirmed => 'Paid and confirmed';

  @override
  String get koryRemainingToPay => 'Left to pay';

  @override
  String koryNextDailyAdd(Object amount) {
    return 'Next daily addition: tomorrow, +$amount';
  }

  @override
  String get koryFirmNotice =>
      'A firm pledge can no longer be changed. If something comes up, write to the collector: only they can cancel it, and it is recorded in the log.';

  @override
  String koryPayAmount(Object amount) {
    return 'Pay $amount';
  }

  @override
  String koryWriteTo(Object name) {
    return 'Write to $name';
  }

  @override
  String koryMyPledgeTotal(Object amount) {
    return 'Pledged: $amount';
  }

  @override
  String get koryContestedTitle => 'Disputed contribution';

  @override
  String koryContestedHead(Object name) {
    return '$name did not see your payment';
  }

  @override
  String koryContestedDeclared(Object amount, Object time) {
    return '$amount declared at $time';
  }

  @override
  String koryContestedReason(Object reason) {
    return 'Reason: “$reason”';
  }

  @override
  String get koryCheckReference => 'Check the reference';

  @override
  String get koryAddSmsCapture => 'Add a screenshot of the SMS';

  @override
  String get koryContestedOperatorNotice =>
      'If you sent it to another number, only your operator can recover the money: it never goes through Pokou.';

  @override
  String get koryResubmitted => 'Sent back to the collector to check again.';

  @override
  String get koryRejectReasonTitle => 'Why didn’t you receive it?';

  @override
  String get koryRejectReasonHint =>
      'E.g. Nothing received in my Mobile Money account at that time.';

  @override
  String get koryFinishTitle => 'End of the collection';

  @override
  String koryFinishSubtitle(Object title) {
    return '$title · collector’s view';
  }

  @override
  String get koryFinishDueNotice =>
      'The end date has been reached: it’s up to you to close or extend.';

  @override
  String get koryEngaged => 'Pledged';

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
  String get koryConfirmedLabel => 'Confirmed';

  @override
  String koryOnGoal(Object amount) {
    return 'of $amount';
  }

  @override
  String get koryToConfirmLabel => 'To confirm';

  @override
  String koryDeclarationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count declarations',
      one: '1 declaration',
    );
    return '$_temp0';
  }

  @override
  String get koryWhatDoYouDo => 'What will you do?';

  @override
  String get koryCloseCollect => 'Close the collection';

  @override
  String get koryCloseCollectSub =>
      'Everyone receives what they still have to pay, and the link to their Mobile Money account';

  @override
  String get koryExtend => 'Extend';

  @override
  String koryExtendSub(Object date) {
    return 'New end date: $date · pledges stay firm';
  }

  @override
  String get koryFinishJournalNote =>
      'Participants are notified. The log keeps the date and your choice.';

  @override
  String koryCloseAndNotify(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Close and notify the $count participants',
      one: 'Close and notify the participant',
    );
    return '$_temp0';
  }

  @override
  String koryExtendTo(Object date) {
    return 'Extend until $date';
  }

  @override
  String get koryFinishCta => 'Close or extend';

  @override
  String get koryClosedTitle => 'Collection closed';

  @override
  String koryClosedSubtitle(Object title) {
    return '$title · participant’s view';
  }

  @override
  String koryClosedBody(Object date, Object name) {
    return '$name closed the collection on $date. You still have to pay the rest of your pledge.';
  }

  @override
  String get koryAlreadyConfirmed => 'Already confirmed';

  @override
  String get koryToPay => 'To pay';

  @override
  String get korySendTo => 'Send to';

  @override
  String koryReferenceToGive(Object reference) {
    return 'Reference to include $reference';
  }

  @override
  String get koryCopyReference => 'Copy the reference';

  @override
  String koryPayFromWallet(Object amount) {
    return 'Pay $amount from my Mobile Money account';
  }

  @override
  String get koryAlreadySent => 'I’ve already sent it';

  @override
  String get notifCenterTitle => 'Notifications';

  @override
  String get notifReadAll => 'Mark all read';

  @override
  String get notifToday => 'Today';

  @override
  String get notifYesterday => 'Yesterday';

  @override
  String get notifEarlier => 'Earlier';

  @override
  String get notifMessagesElsewhere =>
      'Messages don’t appear here: they stay in Chats.';

  @override
  String get notifEmpty => 'No notifications yet.';

  @override
  String get notifServiceCertified => 'Pokou certified';

  @override
  String get notifSettings => 'Notification settings';

  @override
  String get certPausedTitle => 'Badge paused';

  @override
  String certPausedBody(Object days, Object due, Object since) {
    return 'The payment of $due didn’t go through. Your badge has been hidden since $since, after $days days of grace.';
  }

  @override
  String get certWhatRemains => 'What stays';

  @override
  String get certRemainsChats => 'Your chats and contacts';

  @override
  String get certRemainsTraces => 'The records already kept by proof mode';

  @override
  String get certWhatPaused => 'What is paused';

  @override
  String get certPausedBadge => 'The badge and the verified name';

  @override
  String get certPausedProof =>
      'Proof mode for new messages and the dated export';

  @override
  String get certPausedWallet =>
      'Payment is made from your Mobile Money account. If your balance was too low, top it up and try again.';

  @override
  String certPausedPay(Object amount) {
    return 'Pay $amount and show my badge again';
  }

  @override
  String get certChangePlan => 'Change plan';

  @override
  String get annSoldTitle => 'Mark as sold';

  @override
  String get annSoldWho =>
      'Who did you sell it to? This person will be able to rate the transaction.';

  @override
  String annSoldDiscussionOf(Object date) {
    return 'Chat of $date';
  }

  @override
  String get annSoldOutside => 'Someone outside Pokou';

  @override
  String get annSoldOutsideSub => 'No rating possible for this sale';

  @override
  String get annSoldFinalPrice => 'Final price';

  @override
  String get annSoldPriceHelp => 'Visible only to you and the buyer';

  @override
  String get annSoldConfirm => 'Confirm the sale';

  @override
  String get annSoldBadge => 'Sold';

  @override
  String get annSoldDone => 'Sale recorded.';

  @override
  String get annRateTitle => 'Rate the transaction';

  @override
  String get annRateHow => 'How did your transaction go?';

  @override
  String get annRate1 => 'Disappointing';

  @override
  String get annRate2 => 'Fair';

  @override
  String get annRate3 => 'Good';

  @override
  String get annRate4 => 'Very good';

  @override
  String get annRate5 => 'Excellent';

  @override
  String annRateStars(Object count) {
    return '$count stars out of 5';
  }

  @override
  String get annRateWentWell => 'What went well';

  @override
  String get annTagAsDescribed => 'As described';

  @override
  String get annTagPunctual => 'On time';

  @override
  String get annTagFairPrice => 'Price respected';

  @override
  String get annTagFriendly => 'Friendly';

  @override
  String get annTagCommunication => 'Good communication';

  @override
  String get annRateComment => 'Your review (optional)';

  @override
  String get annRateNotice =>
      'Your review shows your first name and the initial of your last name. Only a sale confirmed by the seller can be rated, once.';

  @override
  String get annRatePublish => 'Publish my review';

  @override
  String get annRatePublished => 'Thanks, your review is published.';

  @override
  String get annRateAlready => 'You’ve already rated this sale.';

  @override
  String annRateSubtitle(Object product, Object seller) {
    return '$seller · $product';
  }

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupWhere => 'Pokou, encrypted on your phone';

  @override
  String get backupLast => 'Last backup';

  @override
  String get backupContent => 'Content';

  @override
  String backupContentValue(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chats',
      one: '1 chat',
    );
    return '$_temp0 · $size';
  }

  @override
  String get backupNever => 'Never';

  @override
  String get backupExplain =>
      'Your chats are encrypted on this phone with your password before being sent. Without it, nobody can read them, not even Pokou: keep it safe.';

  @override
  String get backupSetPassword => 'Choose a password';

  @override
  String get backupChangePassword => 'Change the password';

  @override
  String get backupPasswordLabel => 'Backup password';

  @override
  String get backupPasswordConfirm => 'Confirm the password';

  @override
  String get backupPasswordTooShort => 'At least 8 characters.';

  @override
  String get backupPasswordMismatch => 'The two passwords don’t match.';

  @override
  String get backupNow => 'Back up now';

  @override
  String get backupDone => 'Backup complete.';

  @override
  String get backupDaily => 'A backup is made every day when Pokou opens.';

  @override
  String get backupDelete => 'Delete the backup';

  @override
  String get backupFailed => 'The backup didn’t complete. Try again.';

  @override
  String welcomeBackBaba(Object name) {
    return 'Welcome back, $name! I found your account and your backup. Your groups, Kory pots and badge come with you.';
  }

  @override
  String get welcomeBackOrder =>
      'Chats and proof-mode state first; photos and videos afterwards, over Wi-Fi.';

  @override
  String get welcomeBackOldPhone => 'Your old phone will be signed out.';

  @override
  String get welcomeBackRestore => 'Restore';

  @override
  String get welcomeBackSkip => 'Continue without restoring';

  @override
  String get restoreWrongPassword => 'This password doesn’t match the backup.';

  @override
  String get restoreCardTitle => 'Restoring your chats';

  @override
  String restoreCardBody(Object done, Object total) {
    return '$done of $total chats. Photos and videos afterwards, over Wi‑Fi.';
  }

  @override
  String get restoreDone => 'Your chats are back.';

  @override
  String get koryParticipantsTitle => 'Participants';

  @override
  String koryStepOf(Object step, Object title, Object total) {
    return '$title · step $step of $total';
  }

  @override
  String get koryLastName => 'Last name';

  @override
  String get koryFirstName => 'First name';

  @override
  String get koryPhoneField => 'Number';

  @override
  String get koryAddParticipant => 'Add';

  @override
  String koryAddedCount(Object count) {
    return 'Added · $count';
  }

  @override
  String get koryFromContacts => 'From my contacts';

  @override
  String get koryOnPokou => 'On Pokou';

  @override
  String get koryInvitedChip => 'Invited';

  @override
  String get koryCollectorChip => 'Collector';

  @override
  String koryRemoveParticipant(Object name) {
    return 'Remove $name';
  }

  @override
  String get koryInviteNote =>
      'Without Pokou, the person gets an invitation SMS. They stay “Invited” until they sign up, then pledge like everyone else.';

  @override
  String koryContinueWith(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Continue with $count participants',
      one: 'Continue with 1 participant',
      zero: 'Continue without participants',
    );
    return '$_temp0';
  }

  @override
  String get koryInvalidPhone => 'This number isn’t valid.';

  @override
  String get storageManage => 'Manage storage';

  @override
  String get storageBigFiles => 'Files over 5 MB';

  @override
  String get storageAutoDownload => 'Automatic download';

  @override
  String get storageOnWifi => 'On Wi-Fi';

  @override
  String get autoDownloadNone => 'Nothing';

  @override
  String get autoDownloadPhotos => 'Photos';

  @override
  String get autoDownloadPhotosVideos => 'Photos and videos';

  @override
  String get autoDownloadAll => 'Everything';

  @override
  String get storageCallSaver => 'Save data during calls';

  @override
  String get storageCallSaverSub => 'Lower quality, more stable call';

  @override
  String storagePokouUses(Object size) {
    return 'Pokou · $size';
  }

  @override
  String get storageOtherDiscussion => 'Other files';

  @override
  String get callReconnecting => 'Reconnecting…';

  @override
  String get homeSearchEverything => 'Search a contact, a service, an ad';

  @override
  String get homeBabaTitle => 'Need a hand?';

  @override
  String get homeBabaSub => 'Ask Baba, he takes care of the rest.';

  @override
  String homeAlertsActive(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active alerts',
      one: '1 active alert',
    );
    return '$_temp0';
  }

  @override
  String homeSeeAllUnread(Object count) {
    return 'See all ($count unread)';
  }

  @override
  String get homeServicesSub =>
      'Simple services, designed for your everyday life.';

  @override
  String get homeKoryOverline => 'POTS & SAVINGS CIRCLES';

  @override
  String get homeHonamOverline => '“HELP ME”';

  @override
  String get homeAssimeOverline => '“AT THE MARKET”';

  @override
  String get homeKoryInProgress => 'KORY • POT';

  @override
  String get homeHonamInProgress => 'HONAM • HEALTH';

  @override
  String get homeKoryNoMoney => 'Pokou never touches the money';

  @override
  String get discussionsStatusesNews => 'STATUSES';

  @override
  String get statusMyStatus => 'My status';

  @override
  String get babaAlwaysThere =>
      'Always here to translate, summarize or answer your questions.';

  @override
  String get koryHeadline => 'Kory · The cowrie';

  @override
  String get koryWalletChip => 'FROM ONE MOBILE MONEY ACCOUNT TO ANOTHER';

  @override
  String get koryNeverTouches =>
      'Pokou never touches your money. Contributions go directly from one Mobile Money account to another, with no intermediary.';

  @override
  String get koryMonthActivity => 'THIS MONTH’S ACTIVITY';

  @override
  String get backupDestTitle => 'Where to back up';

  @override
  String get backupDestDrive => 'Google Drive';

  @override
  String get backupDestDriveSub =>
      'On your Google account, in a hidden folder only Pokou can read';

  @override
  String get backupDestPokou => 'Pokou';

  @override
  String get backupGoogleAccount => 'Google account';

  @override
  String get backupChangeAccount => 'Change account';

  @override
  String get backupNoAccount => 'No account chosen';

  @override
  String backupWhereDrive(Object email) {
    return 'Google Drive · $email';
  }

  @override
  String get restoreFindDrive => 'Find my Google Drive backup';

  @override
  String get restoreNoDrive => 'No Pokou backup on this Google account.';

  @override
  String get restoreWelcomeNoBackup =>
      'Welcome back! If you backed up your chats to Google Drive, find them here.';

  @override
  String get marketPriceInvalid =>
      'This price is not valid. Enter just the amount, for example 5000.';

  @override
  String get marketPublishFailed =>
      'The listing could not be published. Nothing is lost: check your connection and try again.';

  @override
  String get statusChangeFont => 'Change font';

  @override
  String get statusChangeBackground => 'Change background';

  @override
  String statusBackgroundNumber(String number) {
    return 'Background $number';
  }

  @override
  String get statusVisible24h =>
      'Visible for 24 hours to the contacts you chose.';

  @override
  String homeUnreadSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread messages',
      one: '1 unread message',
    );
    return '$_temp0';
  }

  @override
  String get homeServicesTitle => 'Services';

  @override
  String get homeKoryShort => 'Group pots and tontines';

  @override
  String get homeHonamShort => 'Your medicines delivered';

  @override
  String get homeAssimeShort => 'Buy and sell near you';

  @override
  String homeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
      zero: 'Due today',
    );
    return '$_temp0';
  }

  @override
  String get emojiNoRecents => 'Your recent emojis will appear here.';

  @override
  String get emojiSearchHint => 'Search emoji';

  @override
  String get composerBackspace => 'Delete';

  @override
  String get messageCopy => 'Copy';

  @override
  String get messageCopied => 'Message copied';

  @override
  String get messageSelectText => 'Select text';

  @override
  String get messageSelectHint =>
      'Long-press a word to select it, then drag to extend.';

  @override
  String get messageCopyAll => 'Copy all';

  @override
  String get honamUiFilterToReceive => 'To receive';

  @override
  String get honamUiFilterCompleted => 'Completed';

  @override
  String get honamUiFilterCancelled => 'Cancelled';

  @override
  String honamUiInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orders in progress',
      one: '1 order in progress',
    );
    return '$_temp0';
  }

  @override
  String honamUiOrderNo(String id) {
    return 'No. $id';
  }

  @override
  String get honamUiPrescription => 'Prescription';

  @override
  String get honamUiQuotePending => 'Quote pending';

  @override
  String get honamUiQuotePendingBody =>
      'The pharmacist has not sent a quote yet.';

  @override
  String honamUiItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get honamUiSeeMore => 'See more';

  @override
  String get honamUiSeeLess => 'See less';

  @override
  String get honamUiSeeOrder => 'View order';

  @override
  String honamUiDateAt(String date, String time) {
    return '$date at $time';
  }

  @override
  String honamUiSubmittedOn(String date) {
    return 'Sent on $date';
  }

  @override
  String honamUiQuotedOn(String date) {
    return 'Quote received on $date';
  }

  @override
  String honamUiDeliveredOn(String date) {
    return 'Delivered on $date';
  }

  @override
  String honamUiRejectedOn(String date) {
    return 'Refused on $date';
  }

  @override
  String honamUiExpiredOn(String date) {
    return 'Quote expired on $date';
  }

  @override
  String honamUiCancelledOn(String date) {
    return 'Cancelled on $date';
  }

  @override
  String honamUiStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get honamUiEmptyTitle => 'No orders';

  @override
  String get honamUiEmptyBody =>
      'Take a photo of your prescription: a nearby pharmacy sends you a quote, and a courier delivers.';

  @override
  String get honamUiEmptyCompleted => 'No completed order yet.';

  @override
  String get honamUiEmptyCancelled => 'No cancelled order.';

  @override
  String get honamUiOrdersError => 'Could not load your orders';

  @override
  String get honamUiPharmaciesError => 'Could not load pharmacies';

  @override
  String honamUiKm(String km) {
    return '$km km';
  }

  @override
  String honamUiCall(String name) {
    return 'Call $name';
  }

  @override
  String get honamUiSamu => 'Ambulance';

  @override
  String get honamUiFire => 'Fire brigade';

  @override
  String get honamUiPolice => 'Police';

  @override
  String get honamUiHeadSubmitted => 'Prescription sent';

  @override
  String get honamUiHelpSubmitted =>
      'The pharmacist is preparing your quote. We will let you know as soon as it arrives.';

  @override
  String get honamUiHeadQuoted => 'Your quote has arrived';

  @override
  String get honamUiHelpQuoted =>
      'Check the items and the total, then accept the quote.';

  @override
  String get honamUiHeadAccepted => 'Pay the pharmacy';

  @override
  String get honamUiHelpAccepted =>
      'Send the amount from your Mobile Money account, then confirm your payment.';

  @override
  String get honamUiHeadPaid => 'Order being prepared';

  @override
  String get honamUiHelpPaid =>
      'The pharmacy is preparing your parcel. Keep your handover code at hand.';

  @override
  String get honamUiHeadReady => 'Your parcel is ready';

  @override
  String get honamUiHelpReady =>
      'A courier is on the way to collect it from the pharmacy.';

  @override
  String get honamUiHeadInDelivery => 'Your order is on its way';

  @override
  String get honamUiHelpInDelivery =>
      'Give your code to the courier only once you have the parcel in hand.';

  @override
  String get honamUiHeadDelivered => 'Order delivered!';

  @override
  String get honamUiHelpDelivered =>
      'Thank you for ordering with Honam. Take care of yourself.';

  @override
  String get honamUiHeadRejected => 'Prescription refused';

  @override
  String get honamUiHelpRejected => 'You can send it to another pharmacy.';

  @override
  String get honamUiHeadExpired => 'Quote expired';

  @override
  String get honamUiHelpExpired =>
      'The quote was not accepted in time. You can send your prescription again.';

  @override
  String get honamUiHeadCancelled => 'Order cancelled';

  @override
  String get honamUiHelpCancelled => 'This order will not go any further.';

  @override
  String get honamUiDeliveryInfo => 'Delivery tracking';

  @override
  String get honamUiNoSteps => 'No step recorded yet.';

  @override
  String get honamUiItemsTitle => 'Items in order';

  @override
  String get honamUiOrderId => 'Order number';

  @override
  String get honamUiCopy => 'Copy';

  @override
  String get honamUiOrderIdCopied => 'Order number copied';

  @override
  String get honamUiOrderTime => 'Order placed';

  @override
  String get honamUiQuoteTime => 'Quote received';

  @override
  String get honamUiPaymentTime => 'Payment confirmed';

  @override
  String get honamUiShipTime => 'Courier departure';

  @override
  String get honamUiDeliveredTime => 'Parcel handed over';

  @override
  String get honamUiClosedTime => 'Order closed';

  @override
  String get honamUiPharmacy => 'Pharmacy';

  @override
  String get honamUiCourier => 'Courier';

  @override
  String get honamUiNoMessages => 'No message yet.';

  @override
  String get honamUiTrack => 'Track my order';

  @override
  String get honamUiRefundTitle => 'Refund';

  @override
  String honamUiUnitPrice(String price) {
    return '$price each';
  }

  @override
  String get koryHomeNewPot => 'New pot';

  @override
  String koryHomeActivePots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active pots',
      one: '1 active pot',
      zero: 'No active pot',
    );
    return '$_temp0';
  }

  @override
  String koryHomeCollected(String amount) {
    return '$amount raised';
  }

  @override
  String get koryHomeSearchHint => 'Find a pot';

  @override
  String get koryHomeSearchClear => 'Clear search';

  @override
  String get koryHomeFilterAll => 'All';

  @override
  String get koryHomeFilterCagnottes => 'Pots';

  @override
  String get koryHomeFilterCotisations => 'Contributions';

  @override
  String get koryHomeFilterTontines => 'Tontines';

  @override
  String get koryHomeFilterOpen => 'Ongoing';

  @override
  String get koryHomeFilterClosed => 'Closed';

  @override
  String get koryHomeFeatured => 'Featured';

  @override
  String koryHomeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
      zero: 'Last day today',
    );
    return '$_temp0';
  }

  @override
  String get koryHomeOverdue => 'Past due date';

  @override
  String get koryHomeContribute => 'Contribute';

  @override
  String get koryHomeView => 'View';

  @override
  String koryHomeRoundOf(String current, String total) {
    return 'Round $current of $total';
  }

  @override
  String koryHomeBeneficiary(String name) {
    return 'Beneficiary: $name';
  }

  @override
  String get koryHomeNoMatch => 'No pot matches';

  @override
  String get koryHomeNoMatchBody => 'Try another name, or remove the filter.';

  @override
  String get koryHomeShowAll => 'Show all';

  @override
  String koryHomePercent(String percent) {
    return '$percent%';
  }

  @override
  String get groupClosedDeleted => 'This group was deleted.';

  @override
  String get groupClosedRemoved => 'You are no longer in this group.';

  @override
  String get statusVideoTooLong =>
      'Video too long: a status is limited to 60 seconds.';

  @override
  String get statusVideoLimitHint => 'Videos up to 60 seconds';

  @override
  String get homeAdLabel => 'Sponsored';

  @override
  String get homeAdCta => 'Find out more';

  @override
  String get homeBabaHello => 'Hi, I’m Baba.';

  @override
  String get homeBabaCta => 'Talk to Baba';

  @override
  String get koryXAcceptInvite => 'Accept the invitation';

  @override
  String get koryXAcceptSwap => 'Accept the swap';

  @override
  String get koryXAccepted => 'Accepted';

  @override
  String koryXAcceptedOf(String accepted, String total) {
    return 'Accepted: $accepted of $total';
  }

  @override
  String get koryXAcceptedToast => 'Noted: you’re in the tontine.';

  @override
  String get koryXAddMemberHint =>
      'Add a member: they pay from the next due date';

  @override
  String koryXAdminOnly(String title) {
    return '$title · administrator only';
  }

  @override
  String koryXAdminWithDeputy(String admin, String deputy) {
    return '$admin · deputy $deputy';
  }

  @override
  String get koryXAdministrator => 'Administrator';

  @override
  String koryXAllAccepted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count members have accepted. The tontine is open.',
      one: 'The member has accepted. The tontine is open.',
    );
    return '$_temp0';
  }

  @override
  String get koryXAllGroupMembers => 'All members of the chat';

  @override
  String get koryXAllPaid => 'You’re up to date: nothing due for now.';

  @override
  String get koryXAmount => 'Amount';

  @override
  String get koryXAmountHidden => 'a hidden amount';

  @override
  String get koryXAmountLabel => 'Amount';

  @override
  String koryXAmountPer(String amount, String period) {
    return '$amount, $period';
  }

  @override
  String koryXAmountTo(String amount, String name) {
    return '$amount to $name';
  }

  @override
  String get koryXAmountsLabel => 'Individual amounts';

  @override
  String get koryXApproveSwap => 'Approve the swap';

  @override
  String get koryXBeneficiary => 'Beneficiary';

  @override
  String get koryXBeneficiaryField => 'Beneficiary (optional)';

  @override
  String get koryXCalendar => 'Round calendar';

  @override
  String koryXCalendarDay(String day) {
    return 'Round calendar · payout on day $day';
  }

  @override
  String get koryXCalendarUpdated => 'Swap approved: the calendar is updated.';

  @override
  String get koryXCancelled => 'Cancelled';

  @override
  String get koryXCancelledRounds => 'Cancelled rounds';

  @override
  String get koryXCaptureAdded => 'SMS screenshot added';

  @override
  String get koryXChangeAmount => 'Change the amount';

  @override
  String get koryXChangeCollector => 'Change collector';

  @override
  String get koryXChangeCollectorSub =>
      'A member of the contribution; everyone is notified';

  @override
  String get koryXCheckAndCreate => 'Check and create';

  @override
  String get koryXCheckWallet =>
      'Check in your Mobile Money app or in the operator’s SMS. Every answer is time-stamped in the log.';

  @override
  String get koryXCheckWalletShort =>
      'Check your Mobile Money account, then answer';

  @override
  String get koryXChoose => 'Choose';

  @override
  String get koryXChooseMembers => 'Choose members';

  @override
  String get koryXChooseMembersSub =>
      'For example, only the adults in the group';

  @override
  String koryXClosesOn(String date) {
    return 'closes on $date';
  }

  @override
  String get koryXClosing => 'Closing date';

  @override
  String get koryXCoOrganizer => 'Co-organizer · confirms';

  @override
  String get koryXCollectType => 'Collection type';

  @override
  String get koryXCollectorLabel => 'Collector';

  @override
  String koryXCollectorWallet(String wallet) {
    return 'Collector · $wallet';
  }

  @override
  String koryXConcernedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Members included · $count',
      one: 'Member included · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXConfirmReceipts => 'Confirm receipts';

  @override
  String koryXConfirmedOf(String done, String total) {
    return 'Confirmed: $done of $total';
  }

  @override
  String koryXConfirmedOnExpected(String expected) {
    return 'confirmed out of $expected expected';
  }

  @override
  String koryXConfirmedOnPlanned(String planned) {
    return 'confirmed out of $planned planned';
  }

  @override
  String koryXContestedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count disputed',
      one: '1 disputed',
    );
    return '$_temp0';
  }

  @override
  String get koryXContestedThenConfirmed => 'disputed, then confirmed';

  @override
  String get koryXContinue => 'Continue';

  @override
  String koryXContinueWithMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Continue with $count members',
      one: 'Continue with 1 member',
    );
    return '$_temp0';
  }

  @override
  String koryXContributeAmount(String amount) {
    return 'Contribute $amount';
  }

  @override
  String koryXContributionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contributions',
      one: '1 contribution',
      zero: 'No contributions',
    );
    return '$_temp0';
  }

  @override
  String get koryXCotisationJournal => 'Contribution log';

  @override
  String get koryXCotisationStopped =>
      'This contribution has stopped. The log remains available.';

  @override
  String get koryXCreateCagnotte => 'Create the pot';

  @override
  String get koryXCreateCotisation => 'Create the contribution';

  @override
  String get koryXCsvAmount => 'Amount (FCFA)';

  @override
  String get koryXCsvDate => 'Date';

  @override
  String get koryXCsvEvent => 'Event';

  @override
  String get koryXCsvPerson => 'Person';

  @override
  String get koryXCsvReference => 'Reference';

  @override
  String get koryXCsvStatus => 'Status';

  @override
  String get koryXDeclared => 'Declared';

  @override
  String get koryXDeclaredLabel => 'Total declared';

  @override
  String koryXDeclaredUntil(String name) {
    return 'Your contribution stays “Declared” until $name confirms receiving it. You’re notified as soon as they confirm or dispute it.';
  }

  @override
  String get koryXDeclineConfirm =>
      'You won’t be part of the tontine. The administrator is notified.';

  @override
  String get koryXDeclineInvite => 'Decline the invitation';

  @override
  String get koryXDeclinedInvite => 'Declined';

  @override
  String get koryXDeputy => 'Deputy';

  @override
  String koryXDeputyIs(String name) {
    return 'Administrator’s deputy: $name';
  }

  @override
  String koryXDeputyNotice(String name) {
    return '$name has the same rights as you over the tontine: send reminders, approve a month swap, move to the next round, dissolve.';
  }

  @override
  String koryXDialUssd(String operator) {
    return 'Dial the $operator USSD code';
  }

  @override
  String get koryXDissolve => 'Dissolve the tontine';

  @override
  String get koryXDissolveFinal =>
      'Dissolving stops the tontine for everyone. It’s final.';

  @override
  String get koryXDissolveNoMoreRounds => 'No more rounds are called.';

  @override
  String koryXDissolveNotified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count members are notified, with the reason.',
      one: 'The member is notified, with the reason.',
    );
    return '$_temp0';
  }

  @override
  String get koryXDissolveSettle =>
      'What was paid between members is settled among you: Pokou never touched the money.';

  @override
  String get koryXDissolved => 'Dissolved';

  @override
  String koryXDissolvedReason(String reason) {
    return 'Reason: “$reason”. The log and the report remain available.';
  }

  @override
  String get koryXDissolvedTitle => 'Tontine dissolved';

  @override
  String koryXDrawAt(String date, String time) {
    return 'Draw · $date, $time';
  }

  @override
  String get koryXDrawAtStart => 'Draw at the start';

  @override
  String get koryXDrawAtStartSub => 'Done by Pokou, logged, cannot be replayed';

  @override
  String get koryXDrawLogged => 'Logged draw';

  @override
  String koryXDrawnOn(String date) {
    return 'Order drawn on $date, logged.';
  }

  @override
  String get koryXDue => 'Upcoming';

  @override
  String koryXDueOn(String month, String day) {
    return '$month · due $day';
  }

  @override
  String koryXEach(String amount) {
    return '$amount each';
  }

  @override
  String get koryXEditCotisation => 'Change or stop the contribution';

  @override
  String get koryXEditCotisationTitle => 'Change the contribution';

  @override
  String koryXEditNotice(int count, String month) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'What is due for $month remains due, and past months stay in the log. All $count members are notified.',
      one:
          'What is due for $month remains due, and past months stay in the log. The member is notified.',
    );
    return '$_temp0';
  }

  @override
  String koryXEditableRemaining(String amount) {
    return 'Editable · $amount left to pay';
  }

  @override
  String get koryXEnd => 'End';

  @override
  String get koryXEveryFortnight => 'Every two weeks';

  @override
  String get koryXEveryMonth => 'Every month';

  @override
  String get koryXEveryQuarter => 'Every quarter';

  @override
  String get koryXEveryWeek => 'Every week';

  @override
  String get koryXEvtClosed => 'The collection is closed.';

  @override
  String koryXEvtConfirmed(String reviewer, String amount, String who) {
    return '$reviewer confirmed $amount from $who';
  }

  @override
  String koryXEvtContested(String reviewer, String amount, String who) {
    return '$reviewer disputed $amount from $who';
  }

  @override
  String koryXEvtContestedReason(
    String reviewer,
    String amount,
    String who,
    String reason,
  ) {
    return '$reviewer disputed $amount from $who: “$reason”';
  }

  @override
  String koryXEvtCreated(String name, String kind) {
    return '$name created the collection ($kind)';
  }

  @override
  String koryXEvtDeclared(String who, String amount) {
    return '$who declared $amount';
  }

  @override
  String koryXEvtDeclaredRef(String who, String amount, String ref) {
    return '$who declared $amount · ref. $ref';
  }

  @override
  String koryXEvtDissolved(String reason) {
    return 'The tontine is dissolved: “$reason”';
  }

  @override
  String koryXEvtDrawn(String seal) {
    return 'Pokou drew the round order · fingerprint $seal';
  }

  @override
  String koryXEvtExtended(String date) {
    return 'The collection is extended until $date';
  }

  @override
  String get koryXEvtOrderFixed => 'The round order is set; the tontine starts';

  @override
  String koryXEvtSwap(String a, String b) {
    return '$a and $b swapped their months';
  }

  @override
  String get koryXExportCsv => 'Export as CSV';

  @override
  String get koryXExportPdf => 'Export as PDF';

  @override
  String get koryXFilterAll => 'All';

  @override
  String get koryXFilterConfirmed => 'Confirmed';

  @override
  String get koryXFilterContested => 'Disputed';

  @override
  String koryXFirmRemaining(String amount) {
    return 'Firm · $amount left to pay';
  }

  @override
  String get koryXFirstDue => 'First due date';

  @override
  String get koryXFirstRound => 'First round';

  @override
  String get koryXFixOrder => 'I set the order myself';

  @override
  String get koryXFixOrderSub => 'Everyone sees their month from the start';

  @override
  String koryXFixedAt(String date) {
    return 'Order set by the administrator · $date';
  }

  @override
  String koryXFixedOn(String date) {
    return 'Order set by the administrator on $date, logged.';
  }

  @override
  String get koryXFixedOrder => 'Order set by the administrator';

  @override
  String get koryXFreeNotice =>
      'Free. Pokou never touches the money: everyone pays the collector from their own Mobile Money account.';

  @override
  String koryXFromDueOf(String date) {
    return 'From the $date due date';
  }

  @override
  String get koryXGoalLabel => 'Goal';

  @override
  String koryXGroupPeople(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count people',
      one: '$name · 1 person',
    );
    return '$_temp0';
  }

  @override
  String koryXHaveContributed(String done, String total) {
    return 'Paid: $done of $total';
  }

  @override
  String koryXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h ago',
      one: '1 h ago',
    );
    return '$_temp0';
  }

  @override
  String get koryXISent => 'I’ve sent it';

  @override
  String get koryXInProgress => 'in progress';

  @override
  String koryXIncludingYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count, including you',
      one: 'Just you',
    );
    return '$_temp0';
  }

  @override
  String get koryXIndividualAmounts => 'Individual amounts';

  @override
  String get koryXInvitation => 'Invitation';

  @override
  String get koryXJoinAndPledge => 'Join and pledge';

  @override
  String get koryXJoinNotice =>
      'Pokou never touches the money. You pledge an amount, then pay the collector from your Mobile Money account and declare your payment.';

  @override
  String get koryXJournalLocked =>
      'Every action is time-stamped and cannot be erased, not even by the organizer.';

  @override
  String get koryXKoryPlus => 'Kory Plus';

  @override
  String get koryXLastDue => 'Last due date';

  @override
  String koryXLastDueOn(String date) {
    return 'Last due date: $date';
  }

  @override
  String get koryXLate => 'Late';

  @override
  String koryXLateCount(String count) {
    return 'Late · $count';
  }

  @override
  String koryXLeveeCaption(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members × $amount',
      one: '1 member × $amount',
    );
    return '$_temp0';
  }

  @override
  String get koryXLeveePerRound => 'Payout per round';

  @override
  String koryXLinkFrom(String name) {
    return 'Organized by $name';
  }

  @override
  String get koryXLinkedChat => 'Linked chat';

  @override
  String get koryXMakeCoOrganizer => 'Make co-organizer';

  @override
  String get koryXMakeDeputy => 'Make deputy';

  @override
  String get koryXMembersAndOrder => 'Members and order';

  @override
  String get koryXMembersAndRounds => 'Members and rounds';

  @override
  String koryXMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Members · $count',
      one: 'Members · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersLabel => 'Members';

  @override
  String get koryXMembersNoticeAlone =>
      'You confirm receipts. Someone who joins the group later doesn’t pay automatically: you add them from the contribution, and they pay from the next due date.';

  @override
  String koryXMembersNoticeWith(String name) {
    return 'You and $name confirm receipts. Someone who joins the group later doesn’t pay automatically: you add them from the contribution, and they pay from the next due date.';
  }

  @override
  String koryXMembersTimes(int count, String amount, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members × $amount, $period',
      one: '1 member × $amount, $period',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersTitle => 'Members';

  @override
  String get koryXMessageOptional => 'Message (optional)';

  @override
  String koryXMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min ago',
      one: '1 min ago',
    );
    return '$_temp0';
  }

  @override
  String get koryXMoreActions => 'More actions';

  @override
  String get koryXMyDues => 'My due dates';

  @override
  String get koryXMyLevee => 'My payout';

  @override
  String koryXMyLeveeOf(String month) {
    return 'Your $month payout';
  }

  @override
  String koryXMyPledgeAmount(String amount) {
    return 'My pledge · $amount';
  }

  @override
  String get koryXName => 'Name';

  @override
  String get koryXNeedFirstDue => 'Pick the first due date.';

  @override
  String get koryXNeedGroup =>
      'A tontine is opened from a group chat: pick one.';

  @override
  String get koryXNewAmountPerMember => 'New amount per member';

  @override
  String get koryXNewCotisation => 'New contribution';

  @override
  String get koryXNewTontine => 'New tontine';

  @override
  String koryXNextDueIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Next due date · $date, in $days days',
      one: 'Next due date · $date, tomorrow',
      zero: 'Next due date · $date, today',
    );
    return '$_temp0';
  }

  @override
  String get koryXNextDues => 'Next due dates';

  @override
  String get koryXNextRounds => 'Next rounds';

  @override
  String get koryXNoDeputyNotice =>
      'Without a deputy, only you run the tontine: reminders, month swaps, next round, dissolution.';

  @override
  String get koryXNoDueYet =>
      'No due date yet: the schedule starts on the first date chosen.';

  @override
  String get koryXNoEnd => 'No end date';

  @override
  String get koryXNoGroups => 'No group chat yet.';

  @override
  String get koryXNoLinkedChat => 'No chat';

  @override
  String get koryXNoSwapPossible => 'No upcoming month can be swapped.';

  @override
  String get koryXNoTransferNotice =>
      'Pokou doesn’t transfer the money. Check the recipient’s name shown by your operator before confirming. Your operator’s fees apply.';

  @override
  String get koryXNotNow => 'Not now';

  @override
  String get koryXNothingToConfirm => 'Nothing to confirm for now.';

  @override
  String koryXOfWhichToConfirm(String amount) {
    return 'of which $amount to confirm';
  }

  @override
  String koryXOnDay(String date) {
    return 'on $date';
  }

  @override
  String koryXOnGoalOf(String amount) {
    return 'out of a $amount goal';
  }

  @override
  String get koryXOnlyYouConfirm =>
      'Check in your Mobile Money app or in the operator’s SMS. Only you confirm what you received; every answer is time-stamped in the log.';

  @override
  String get koryXOnlyYouConfirmShort => 'It’s your payout: only you confirm';

  @override
  String koryXOpenAndInvite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Open and invite $count members',
      one: 'Open and invite 1 member',
    );
    return '$_temp0';
  }

  @override
  String get koryXOpenPot => 'Open the collection';

  @override
  String get koryXOrganizerCollector => 'Organizer · collector';

  @override
  String get koryXOrganizerSide => 'organizer’s view';

  @override
  String koryXOrganizerView(String title) {
    return '$title · organizer’s view';
  }

  @override
  String koryXOutOf(String done, String total) {
    return '$done of $total';
  }

  @override
  String koryXOverdueSince(String date) {
    return 'Due date of $date passed';
  }

  @override
  String koryXPaidOf(String paid, String total) {
    return 'Up to date: $paid of $total';
  }

  @override
  String get koryXParticipants => 'Participants';

  @override
  String get koryXPastRounds => 'Past rounds';

  @override
  String get koryXPause => 'Pause';

  @override
  String koryXPauseSub(String date) {
    return 'No due date on $date; resumes at the next one';
  }

  @override
  String koryXPendingSubtitle(String group) {
    return 'Kory Plus · $group · waiting for members';
  }

  @override
  String koryXPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get koryXPeriodBiweekly => 'every two weeks';

  @override
  String koryXPeriodCounts(String up, String pending, String late) {
    return 'Up to date: $up · to confirm: $pending · late: $late';
  }

  @override
  String get koryXPeriodQuarterly => 'every quarter';

  @override
  String get koryXPeriodicity => 'Frequency';

  @override
  String get koryXPickCollector => 'Pick the new collector.';

  @override
  String get koryXPlannedPerDue => 'Total planned per due date';

  @override
  String koryXPlannedTo(String name) {
    return 'Planned · to pay to $name';
  }

  @override
  String get koryXPreviousDues => 'Previous due dates';

  @override
  String get koryXReasonRequired => 'Reason (required)';

  @override
  String koryXRecapNotice(int count, String group) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count members are notified from “$group”.',
      one: 'The member is notified from “$group”.',
    );
    return '$_temp0';
  }

  @override
  String get koryXRecapNoticeAlone =>
      'Next, add members by their number, or share the contribution link.';

  @override
  String koryXRefShort(String ref) {
    return 'ref. $ref';
  }

  @override
  String get koryXReferenceLabel => 'Reference to include';

  @override
  String get koryXRefuse => 'Refuse';

  @override
  String get koryXRejectNeedsReason =>
      '“Not received” needs a reason; the contribution becomes “Disputed” and the person is notified.';

  @override
  String get koryXRemainingLabel => 'Left to collect';

  @override
  String get koryXRemindHint => 'Remind them: each gets a notification.';

  @override
  String get koryXRemindLate => 'Remind late payers';

  @override
  String koryXRemindMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remind $count members',
      one: 'Remind 1 member',
      zero: 'Everyone has answered',
    );
    return '$_temp0';
  }

  @override
  String get koryXRemindTooSoon =>
      'A reminder was already sent less than 12 h ago.';

  @override
  String koryXReminded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people reminded.',
      one: '1 person reminded.',
      zero: 'Nobody to remind.',
    );
    return '$_temp0';
  }

  @override
  String koryXRemindedAt(String date, String time) {
    return 'Reminded on $date at $time; everyone can mute their notifications.';
  }

  @override
  String get koryXRemoveCapture => 'Remove the screenshot';

  @override
  String get koryXReport => 'Report';

  @override
  String get koryXReportKept =>
      'The report and the log remain viewable and exportable by everyone, even if the tontine is dissolved.';

  @override
  String get koryXReportMeaning =>
      '“Has paid” means “confirmed by the round’s beneficiary”: Pokou never sees the money.';

  @override
  String get koryXReportTitle => 'Tontine report';

  @override
  String get koryXRequestSent => 'Request sent.';

  @override
  String koryXRoundCounts(String confirmed, String declared, String late) {
    return 'Confirmed: $confirmed · declared: $declared · late: $late';
  }

  @override
  String koryXRoundOfMonth(String number, String total, String month) {
    return 'Round $number of $total · $month';
  }

  @override
  String koryXRoundsSpan(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count · from $from to $to',
      one: '1 · in $from',
    );
    return '$_temp0';
  }

  @override
  String koryXSaveAndNotify(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Save and notify all $count members',
      one: 'Save and notify the member',
    );
    return '$_temp0';
  }

  @override
  String get koryXSavedAndNotified => 'Saved. Members are notified.';

  @override
  String koryXSeal(String seal) {
    return 'Done by Pokou, logged, cannot be replayed · fingerprint $seal';
  }

  @override
  String get koryXSeeJournal => 'See the whole log';

  @override
  String get koryXSeeReport => 'See the tontine report';

  @override
  String get koryXSendRequest => 'Send the request';

  @override
  String koryXSendRequestTo(String name) {
    return 'Send the request to $name';
  }

  @override
  String get koryXSentAt => 'Sent';

  @override
  String get koryXShareLink => 'Share the link';

  @override
  String get koryXSmsCaptureAttached => 'SMS screenshot attached';

  @override
  String get koryXSomeoneDeclined =>
      'Someone declined: once everyone else has accepted, you can start without them, or dissolve.';

  @override
  String koryXStakeDue(String amount, String date) {
    return '$amount per member · due $date';
  }

  @override
  String get koryXStakeLabel => 'Stake per member';

  @override
  String get koryXStakePerMember => 'Stake per member';

  @override
  String koryXStartWithout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Start without the $count people who declined',
      one: 'Start without the person who declined',
    );
    return '$_temp0';
  }

  @override
  String get koryXStartsWhenAllAccept =>
      'The tontine starts when every member has accepted the invitation. Everyone is notified, and the round order is then set.';

  @override
  String get koryXStatusAfter => 'Status after declaring';

  @override
  String get koryXStepParams => 'Step 1 of 3 · settings';

  @override
  String get koryXStopConfirm =>
      'No more due dates after the current one. What is due remains due, and the log stays available.';

  @override
  String get koryXStopCotisation => 'Stop the contribution';

  @override
  String get koryXSwapCalendarNotice =>
      'The calendar changes for everyone; it’s recorded in the log.';

  @override
  String get koryXSwapMyMonth => 'Swap my month';

  @override
  String get koryXSwapNotice =>
      'Everyone sees this calendar. A month swap happens between two members, with the administrator’s approval.';

  @override
  String koryXSwapRequest(String a, String b) {
    return 'Month swap between $a and $b';
  }

  @override
  String koryXSwapRounds(String a, String b) {
    return 'Round $a for round $b';
  }

  @override
  String get koryXSwapStep1 => 'You send the request';

  @override
  String koryXSwapStep2(String name) {
    return '$name accepts';
  }

  @override
  String koryXSwapStep3(String name) {
    return '$name, the administrator, approves';
  }

  @override
  String get koryXSwapWaitingAdmin =>
      'Accepted · waiting for the administrator';

  @override
  String koryXSwapWaitingMember(String name) {
    return 'Waiting for $name to answer';
  }

  @override
  String get koryXThisRound => 'This round';

  @override
  String koryXToConfirmCount(String count) {
    return 'To confirm · $count';
  }

  @override
  String koryXTodayAt(String time) {
    return 'Today, $time';
  }

  @override
  String get koryXTontineDone =>
      'The tontine is over: every round has taken place.';

  @override
  String koryXTontineInviteFrom(String name) {
    return 'Kory Plus tontine · invitation from $name';
  }

  @override
  String get koryXTontinePlus => 'Tontine Plus';

  @override
  String get koryXTontineStarts => 'The tontine starts';

  @override
  String koryXTontineStep(String step) {
    return 'Kory Plus · step $step of 3';
  }

  @override
  String koryXTontineStepOf(String title, String step) {
    return '$title · step $step of 3';
  }

  @override
  String get koryXTransactionRef => 'Transaction reference';

  @override
  String get koryXTransactionRefHelp =>
      'It appears in your operator’s confirmation SMS.';

  @override
  String get koryXUpcoming => 'Upcoming';

  @override
  String get koryXVisibleToAll => 'Visible to everyone';

  @override
  String koryXVisibleToAllMembers(String title) {
    return '$title · visible to all members';
  }

  @override
  String get koryXVisibleToCollector => 'Visible to the collector only';

  @override
  String get koryXWaiting => 'Waiting';

  @override
  String get koryXWhatHappensNext => 'What happens next';

  @override
  String get koryXWhatToChange => 'What do you want to change?';

  @override
  String get koryXWhichJournal => 'Which log to open?';

  @override
  String get koryXWithAnotherMember => 'with another member';

  @override
  String get koryXWithWhom => 'With whom?';

  @override
  String get koryXWithdrawRequest => 'Withdraw my request';

  @override
  String get koryXYouAccepted =>
      'You’ve accepted. The tontine starts as soon as everyone has answered.';

  @override
  String koryXYouAnd(String name) {
    return 'You and $name';
  }

  @override
  String get koryXYouDeclined => 'You declined this invitation.';

  @override
  String get koryXYouReceive => 'You receive this round’s payout';

  @override
  String get koryXYourContributions => 'Your payments';

  @override
  String get koryXYourMonth => 'Your month';

  @override
  String get koryXUpToDate => 'Up to date';

  @override
  String get koryXPlusFeeTitle => 'Kory Plus opening fee';

  @override
  String koryXPlusFeeBody(String ht, String ttc) {
    return '$ht excl. VAT ($ttc incl. VAT) per member, once, by mobile money or card.';
  }

  @override
  String koryXPlusFeePaidOf(String paid, String total) {
    return '$paid of $total members have paid';
  }

  @override
  String koryXPayAndJoin(String amount) {
    return 'Pay $amount and join';
  }

  @override
  String koryXPayMyFee(String amount) {
    return 'Pay my fee · $amount';
  }

  @override
  String get koryXFeePaymentPending =>
      'Payment being confirmed. This page updates as soon as it is received.';

  @override
  String get koryXFeePaid => 'Paid';

  @override
  String get koryXFeeYouPaid =>
      'Your fee is paid: you are in the savings circle.';

  @override
  String get koryXStartsWhenAllPaid =>
      'The savings circle starts as soon as every member has paid the opening fee.';

  @override
  String get linkCall => 'Call';

  @override
  String get linkWriteOnPokou => 'Message on Pokou';

  @override
  String get linkCopy => 'Copy';

  @override
  String get linkCopied => 'Copied';

  @override
  String get linkDial => 'Dial this code';

  @override
  String get linkOpen => 'Open link';

  @override
  String get linkSendEmail => 'Send an email';

  @override
  String get linkOpenFailed => 'This link can’t be opened on this phone.';

  @override
  String get koryFrozenTitle => 'Collection suspended by the Pokou team';

  @override
  String koryFrozenBody(String reason) {
    return 'While it is being checked, you can view it but nothing can change. Reason: $reason';
  }

  @override
  String get courierStatusRejected => 'Application declined';

  @override
  String get courierRejectedBody =>
      'The Pokou team did not accept your courier application. You can contact support to learn more.';

  @override
  String get welcomeServiceStatus => 'Share your statuses, visible for 24 h';

  @override
  String get welcomeServiceProof => 'Keep proof of your conversations';

  @override
  String get authPhoneGenericHint => 'Phone number';

  @override
  String get authContactsNotice =>
      'People who already have your number in their contacts will be able to find you on Pokou.';

  @override
  String get authAcceptIntro =>
      'By continuing, you confirm you are at least 13 years old and accept the ';

  @override
  String get authAcceptAnd => ' and the ';

  @override
  String get authAcceptEnd => '.';

  @override
  String get authVerifyButton => 'Verify';

  @override
  String get otpDigitsLabel => '6-digit code';

  @override
  String get otpAutoFilled => 'Code filled in automatically';

  @override
  String get otpAutoVerifyNote =>
      'As soon as the 6 digits are entered, verification starts on its own.';

  @override
  String get otpErrorHint =>
      'Check the latest SMS you received. After the 5th failure, entry is blocked for 15 minutes.';

  @override
  String otpWrongAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wrong code. You have $count attempts left.',
      one: 'Wrong code. You have 1 attempt left.',
    );
    return '$_temp0';
  }

  @override
  String get twoStepPinLabel => '6-digit PIN';

  @override
  String get twoStepRecoveryNote =>
      'Without your PIN, you can still sign back in after 7 days. This delay stops someone who got hold of your number.';

  @override
  String get homeKoryCardSubtitle => 'Group funds';

  @override
  String get homeHonamCardSubtitle => 'Pharmacies';

  @override
  String get marketSubtitle => 'Classified ads';

  @override
  String get onbAnalyticsSub => 'Anonymous, to improve the app';

  @override
  String get onbMarketingSub => 'By notification or SMS';

  @override
  String get onbStart => 'Let\'s go';

  @override
  String get onbAiTag => 'AI';

  @override
  String get onbBabaRole => 'Pokou assistant';

  @override
  String get onbBabaAiNotice =>
      'Baba is an artificial intelligence: only the messages you write to it are sent to its AI service, with your consent. It does not read your other chats and will never ask you for a code received by SMS.';

  @override
  String onbBabaReady(String name) {
    return 'Your account is ready, $name! I\'m here to help you get started with Pokou.';
  }

  @override
  String onbFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Done! $count of your contacts are already on Pokou:',
      one: 'Done! 1 of your contacts is already on Pokou:',
    );
    return '$_temp0';
  }

  @override
  String onbSeeAllFound(int count) {
    return 'See the $count contacts';
  }

  @override
  String get onbWrite => 'Write';

  @override
  String get onbInviteOthers =>
      'For the others, I can prepare an invitation to send by SMS or WhatsApp, if you like.';

  @override
  String get onbInviteMine => 'Invite my loved ones';

  @override
  String get onbGoToChats => 'Go to my chats';

  @override
  String get emptyChatsTitle => 'Your chats will show up here';

  @override
  String get emptyChatsBody =>
      'Find the people who already have Pokou, or invite the others by SMS.';

  @override
  String get emptyChatsFind => 'Find my loved ones';

  @override
  String get emptyChatsInviteSms => 'Invite by SMS';

  @override
  String get emptyKoryTitle => 'No group fund yet';

  @override
  String get emptyKoryBody =>
      'A birthday, a wedding, a savings circle with colleagues: everyone commits, then pays from their own Mobile Money account.';

  @override
  String get emptyKoryJoinLink => 'Join with a link';

  @override
  String get emptyKoryNoMoney =>
      'Pokou never touches the money and takes no commission on group funds.';

  @override
  String get emptyHonamNotEmergency =>
      'Honam is not an emergency service. In an emergency, call the emergency services.';

  @override
  String get emptyAssimeTitle => 'No ads';

  @override
  String emptyAssimeTitleIn(String city) {
    return 'No ads in $city';
  }

  @override
  String emptyAssimeBody(String query) {
    return 'Nobody is selling “$query” near you right now.';
  }

  @override
  String get emptyAssimeAlert => 'Create an alert';

  @override
  String get emptyAssimeAlertDone =>
      'Alert created: you\'ll be notified as soon as an ad matches.';

  @override
  String emptyAssimeWholeCountry(String country) {
    return 'Search all of $country';
  }

  @override
  String get emptyAssimeEverywhere => 'Search everywhere';

  @override
  String get emptyAssimeAlertNote =>
      'The alert sends you at most one notification a day.';

  @override
  String get lot1SoonTitle => 'Coming soon: Kory, Honam, Assimé';

  @override
  String get lot1SoonBody =>
      'Group funds, pharmacy and classified ads are arriving city by city.';

  @override
  String get lot1SoonNotify => 'Notify me';

  @override
  String get lot1SoonNoted =>
      'Noted: you\'ll be told as soon as it opens in your city.';

  @override
  String welcomeBackBabaLot1(String name) {
    return 'Welcome back, $name! I found your account and your backup. Your groups, your chats and your badge come with you.';
  }

  @override
  String get notifDirect => 'One-to-one chats';

  @override
  String get notifPreview => 'Message preview';

  @override
  String get notifPreviewSub => 'The text doesn\'t appear on the lock screen';

  @override
  String get notifReactions => 'Reactions';

  @override
  String get notifRingtone => 'Ringtone';

  @override
  String get notifVibrate => 'Vibrate';

  @override
  String get notifModules => 'Modules';

  @override
  String get notifModuleKorySub => 'Pledges, payment reminders, closings';

  @override
  String get notifModuleHonamSub => 'Quotes, delivery, handover code';

  @override
  String get notifModuleAssimeSub => 'Search alerts, at most one a day';

  @override
  String get notifRingtoneNote =>
      'Pokou\'s ringtone is the only one available for now.';

  @override
  String get accountSecurityTitle => 'Account and security';

  @override
  String get accountSecurityWarning =>
      'Pokou will never ask for your PIN or the code you got by SMS, neither by message nor by call.';

  @override
  String get accountPinTitle => 'PIN';

  @override
  String get accountPinRowSub => 'Asked on a new phone';

  @override
  String get accountPinOn => 'On';

  @override
  String get accountPinOff => 'Off';

  @override
  String get accountPinUnknown => 'Unavailable';

  @override
  String get accountPinIntro =>
      'Choose a 6-digit code. It\'s asked when your number signs in on a new phone.';

  @override
  String get accountPinCurrent => 'Your current code';

  @override
  String get accountPinChoose => 'Choose your code';

  @override
  String get accountPinConfirm => 'Confirm your code';

  @override
  String get accountPinMismatch =>
      'The two codes don\'t match. Choose it again.';

  @override
  String get accountPinReminder => 'Ask me again from time to time';

  @override
  String get accountPinReminderSub => 'So you don\'t forget it';

  @override
  String get accountPinNote =>
      'Your PIN protects your account if someone gets hold of your SIM card. Don\'t write it down in your phone.';

  @override
  String get accountPinEnable => 'Turn on PIN';

  @override
  String get accountPinSave => 'Save PIN';

  @override
  String get accountPinEnabled => 'PIN turned on.';

  @override
  String get accountPinChanged => 'PIN changed.';

  @override
  String get accountPinChange => 'Change PIN';

  @override
  String get accountPinDisable => 'Turn off PIN';

  @override
  String get accountPinDisableConfirm => 'Turn off';

  @override
  String get accountPinDisabled => 'PIN turned off.';

  @override
  String get accountPinReminderTitle => 'Your PIN';

  @override
  String get accountPinReminderBody =>
      'Enter your PIN to check you still remember it.';

  @override
  String get accountPinReminderLater => 'Later';

  @override
  String get accountPinReminderOk => 'That\'s your code.';

  @override
  String get accountExport => 'Download my data';

  @override
  String get accountExportSub => 'Profile, contacts and settings, as a file';

  @override
  String get accountExportFailed => 'Export failed — check your connection.';

  @override
  String get privacyWhoCanSee => 'Who can see';

  @override
  String get privacySeenAt => 'Last seen';

  @override
  String get privacyStatuses => 'Statuses';

  @override
  String get privacyReadReceiptsTitle => 'Read receipts';

  @override
  String get privacyReadReceiptsSub =>
      'When off, you no longer see other people\'s';

  @override
  String get privacyGroupsAndStrangers => 'Groups and strangers';

  @override
  String get privacyGroupAdd => 'Who can add me to groups';

  @override
  String get privacyGroupAddSub => 'Others send you an invitation';

  @override
  String get privacySilenceUnknown => 'Silence unknown callers';

  @override
  String get privacySilenceUnknownSub => 'They stay in the call list';

  @override
  String get privacyBlocked => 'Blocked';

  @override
  String get privacyBlockedEmpty => 'Nobody is blocked.';

  @override
  String get privacyBlockedNote =>
      'A blocked person can no longer message or call you. They are not told.';

  @override
  String get privacyUnblock => 'Unblock';

  @override
  String storagePhone(Object size) {
    return 'Phone · $size';
  }

  @override
  String storagePokouOnly(Object size) {
    return 'Pokou · $size';
  }

  @override
  String storageFreeSpace(Object size) {
    return '$size free';
  }

  @override
  String get storageOthers => 'Other';

  @override
  String get storageFreeLabel => 'Free';

  @override
  String storageFree(Object size) {
    return 'Free up $size';
  }

  @override
  String storageFreed(Object size) {
    return '$size freed.';
  }

  @override
  String get storageFreeBody =>
      'This chat\'s photos, videos and documents are removed from the phone. They\'ll download again if you reopen them; messages stay.';

  @override
  String get languageNoteLot1 =>
      'The app\'s language doesn\'t change the language of your messages. The name Pokou stays the same in every language.';

  @override
  String get helpQCertified => 'How do I pay for Pokou certified?';

  @override
  String get helpACertified =>
      'In Settings, tap \"Pokou certified\" and pick your plan. Payment is made from your Mobile Money account: your identity is checked against the account holder\'s name. You can cancel the badge at any time.';

  @override
  String get helpQBlock => 'How do I block a stranger?';

  @override
  String get helpABlock =>
      'Open the chat, tap their name at the top, then \"Block\". They can no longer message or call you, and aren\'t told. In Settings › Privacy you can also silence unknown callers.';

  @override
  String get aboutNameTitle => 'What our name means';

  @override
  String get legalPrivacyPolicy => 'Privacy policy';

  @override
  String legalUpdatedOn(Object date) {
    return 'Updated: $date';
  }

  @override
  String get legalDownloadPdf => 'Download as PDF';

  @override
  String get legalPdfFailed => 'Couldn\'t create the PDF for now.';

  @override
  String get termsLot1Messaging =>
      'Pokou is a messaging app: everyone remains responsible for what they send.';

  @override
  String get privacyLot1Numbers => 'No phone number is shown in group chats.';

  @override
  String get privacyLot1Codes =>
      'A request for a secret code is spotted on your phone, without Pokou reading the message.';

  @override
  String get actionEdit => 'Edit';

  @override
  String statusVisibleBy(Object audience) {
    return 'Visible to: $audience';
  }

  @override
  String get statusFeedSubtitle => 'Visible for 24 h, then they disappear';

  @override
  String get statusRecent => 'Recent';

  @override
  String get statusSeen => 'Seen';

  @override
  String get statusNoneYet => 'No statuses yet.';

  @override
  String get statusJustNow => 'Just now';

  @override
  String statusMinutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String statusHoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String statusYesterdayAt(Object time) {
    return 'Yesterday, $time';
  }

  @override
  String get statusLikeAction => 'Like';

  @override
  String statusReportBody(Object name) {
    return 'Report $name\'s status to the Pokou team?';
  }

  @override
  String get statusReportSent => 'Status reported.';

  @override
  String get changeNumberHint => 'Number';

  @override
  String get changeNumberInfoLot1 =>
      'Your account, your chats and your Pokou certified badge follow you. A code is sent to the new number.';

  @override
  String statusExcludedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts excluded',
      one: '1 contact excluded',
      zero: 'No contact excluded',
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
      zero: 'Nobody yet',
    );
    return '$_temp0';
  }

  @override
  String get statusRule24h => 'A status disappears after 24 h';

  @override
  String get statusRuleViewers => 'Only you see who viewed your statuses';

  @override
  String get statusRuleViewersSub => 'Nobody else sees this number';

  @override
  String get statusRuleReply => 'A reply arrives privately';

  @override
  String get statusRuleReplySub => 'In your one-to-one chat';

  @override
  String get statusRuleReport => 'Any status can be reported';

  @override
  String get statusProofNote =>
      'Statuses aren\'t chat messages: proof mode doesn\'t apply to them.';

  @override
  String get koryMqVerified => 'verified';

  @override
  String koryMqCollectorLine(String name, String wallet) {
    return 'Collector: $name · $wallet · verified by code';
  }

  @override
  String koryMqBeneficiaryLine(String name) {
    return 'Beneficiary: $name';
  }

  @override
  String koryMqOpenOperatorApp(String operator) {
    return 'Open the $operator app';
  }

  @override
  String get koryMqDialUssd => 'Dial the USSD code';

  @override
  String get koryMqPrefilled => 'prefilled';

  @override
  String koryMqCheckWalletOf(String operator) {
    return 'Check in your $operator app or in the operator’s SMS. Every answer is timestamped in the log.';
  }

  @override
  String koryMqRoundSubtitle(String title, String current, String total) {
    return '$title · round $current of $total';
  }

  @override
  String koryMqAmountConfirmed(String amount) {
    return '$amount confirmed';
  }

  @override
  String koryMqOnExpected(String amount) {
    return 'out of $amount expected';
  }

  @override
  String koryMqTimesStake(String count, String amount) {
    return '$count × $amount';
  }

  @override
  String koryMqLeveeCounts(String confirmed, String toConfirm, String late) {
    return '$confirmed confirmed · $toConfirm to confirm · $late late';
  }

  @override
  String koryMqReminded(String when) {
    return 'reminded $when';
  }

  @override
  String get koryMqThisMorning => 'this morning';

  @override
  String koryMqTodayAt(String time) {
    return 'today at $time';
  }

  @override
  String get koryMqYesterday => 'yesterday';

  @override
  String koryMqOnDay(String day) {
    return 'on $day';
  }

  @override
  String get koryMqLeveeDay => 'Payout day';

  @override
  String get koryMqDueDay => 'Due day';

  @override
  String get koryMqDue => 'Due date';

  @override
  String koryMqEveryWeekday(String weekday) {
    return 'every $weekday';
  }

  @override
  String koryMqDayOfMonth(String day) {
    return 'on day $day of the month';
  }

  @override
  String get koryMqBeneficiary => 'Beneficiary';

  @override
  String get koryMqGoalOptional => 'Goal (optional)';

  @override
  String get koryMqAmountPerMember => 'Amount per member';

  @override
  String get koryMqMembers => 'Members';

  @override
  String get koryMqRounds => 'Rounds';

  @override
  String koryMqPlusFeeNotice(String ht, String ttc) {
    return 'Kory Plus · $ht excl. VAT ($ttc incl. VAT) per member, once, at opening. Contributions go straight to each round’s beneficiary.';
  }

  @override
  String get koryMqFreeNoticeDue =>
      'No fees. Pokou never touches the money: at each due date, everyone pays from their Mobile Money account to the collector.';

  @override
  String koryMqRoundCounts(String confirmed, String declared, String late) {
    return '$confirmed confirmed · $declared declared · $late late';
  }

  @override
  String get koryMqStake => 'Contribution';

  @override
  String koryMqTtc(String amount) {
    return '$amount incl. VAT';
  }

  @override
  String koryMqFeeHtOnce(String amount) {
    return '$amount excl. VAT, once, by mobile money or card';
  }

  @override
  String koryMqPayForRemaining(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pay for the $count remaining · $amount incl. VAT',
      one: 'Pay for the last one · $amount incl. VAT',
    );
    return '$_temp0';
  }

  @override
  String koryMqPayTtcByCashPay(String amount) {
    return 'Pay $amount incl. VAT';
  }

  @override
  String get koryMqStartsWhenAllPaid =>
      'The tontine starts once everyone has paid their fee and accepted. Fees are non-refundable once the tontine is open.';

  @override
  String get koryMqAdd => 'Add';

  @override
  String get koryMqAddMember => 'Add a member';

  @override
  String get koryMqEveryoneIn =>
      'Everyone in the chat is already in the tontine.';

  @override
  String get koryMqOnPokou => 'On Pokou';

  @override
  String get koryMqRemoveDeputy => 'Remove deputy role';

  @override
  String get koryMqRemoveMember => 'Remove from the tontine';

  @override
  String koryMqAndOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'and $count others',
      one: 'and 1 other',
    );
    return '$_temp0';
  }

  @override
  String get koryMqRemindersTitle => 'Reminders for this contribution';

  @override
  String get koryMqRemindersSub =>
      '2 days before, on the day, and a nudge the day after';

  @override
  String koryMqConfirmedOf(String done, String total) {
    return '$done confirmed of $total';
  }

  @override
  String get koryMqUpToDate => 'Up to date';

  @override
  String koryMqConfirmedDeclared(String confirmed, String declared) {
    return '$confirmed confirmed · $declared declared';
  }

  @override
  String koryMqLateCount(int count) {
    return '$count late';
  }

  @override
  String koryMqHaveContributed(String done, String total) {
    return '$done of $total paid';
  }

  @override
  String get koryMqPlusFeeNotRefunded => 'Kory Plus fees are not refunded.';

  @override
  String get koryMqSeeTontine => 'See the tontine';

  @override
  String koryMqAllPaid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All $count members paid their fee. The tontine is open.',
      one: 'The member paid their fee. The tontine is open.',
    );
    return '$_temp0';
  }

  @override
  String get koryMqAmounts => 'Amounts';

  @override
  String get koryMqVerifiedByCode => 'verified by code';

  @override
  String koryMqOnPlanned(String amount) {
    return 'out of $amount planned';
  }

  @override
  String koryMqPeriodCounts(String up, String pending, String late) {
    return '$up up to date · $pending to confirm · $late late';
  }

  @override
  String get koryMqPreviousMonths => 'Previous months';

  @override
  String koryMqAmountMonthlyOn(String amount, String day) {
    return '$amount, on day $day of each month';
  }

  @override
  String get koryMqOutsidersAfter => 'Outside the group: after creating';

  @override
  String get koryMqAddOutside => 'Add from outside the group';

  @override
  String get koryMqConfirms => 'Confirms';

  @override
  String koryMqAndOtherMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'and $count other members',
      one: 'and 1 other member',
    );
    return '$_temp0';
  }

  @override
  String koryMqDueFrom(String day, String date) {
    return '$day, from $date';
  }

  @override
  String get koryMqRemindersNotice =>
      'Reminders 2 days before and on the day, a nudge the day after if nothing is declared; everyone can turn them off for themselves.';

  @override
  String get koryMqChangeCollectorSub =>
      'New number verified by code; everyone is notified';

  @override
  String get offiEntryTitle => 'Pharmacy space';

  @override
  String offiEntryToDo(String pharmacy, int count) {
    return '$pharmacy · $count to handle';
  }

  @override
  String get offiNotStaffTitle => 'No pharmacy on this account';

  @override
  String get offiNotStaffBody =>
      'This number is not part of any Honam pharmacy team.';

  @override
  String get offiTabOrders => 'Orders';

  @override
  String get offiTabHistory => 'History';

  @override
  String get offiTabSubscription => 'Subscription';

  @override
  String get offiTabAccount => 'Account';

  @override
  String get offiLeave => 'Leave the pharmacy space';

  @override
  String get offiOpen => 'Open';

  @override
  String get offiHidden => 'Not visible';

  @override
  String offiSuspended(String reason) {
    return 'Pharmacy suspended: $reason';
  }

  @override
  String get offiWalletNotVerified =>
      'Patients cannot see you yet: your Mobile Money account must be verified by the Pokou team.';

  @override
  String get offiRenewToShow =>
      'Patients can no longer see you: renew your subscription or credit.';

  @override
  String get offiPatient => 'Patient';

  @override
  String get offiAgoNow => 'just now';

  @override
  String offiAgoMinutes(int minutes) {
    return '$minutes min ago';
  }

  @override
  String offiAgoHours(int hours) {
    return '$hours h ago';
  }

  @override
  String get offiStepReceived => 'Received';

  @override
  String get offiStepQuote => 'Quote';

  @override
  String get offiStepPaid => 'Paid';

  @override
  String get offiStepReady => 'Ready';

  @override
  String get offiStepDelivered => 'Delivered';

  @override
  String offiStepSemantics(String step) {
    return 'Current step: $step';
  }

  @override
  String get offiTimelineQuoted => 'Quote sent';

  @override
  String get offiTimelineAccepted => 'Quote accepted';

  @override
  String get offiOrdersTitle => 'Orders';

  @override
  String offiSegToDo(int count) {
    return 'To handle · $count';
  }

  @override
  String offiSegOngoing(int count) {
    return 'Ongoing · $count';
  }

  @override
  String offiSegDelivered(int count) {
    return 'Delivered · $count';
  }

  @override
  String get offiEmptyToDo => 'Nothing to handle';

  @override
  String get offiEmptyOngoing => 'No ongoing order';

  @override
  String get offiEmptyDelivered => 'No delivered order';

  @override
  String get offiEmptyBody =>
      'New prescriptions appear here as soon as a patient sends them to you.';

  @override
  String get offiTagNew => 'New prescription';

  @override
  String get offiTagQuoteSent => 'Quote sent';

  @override
  String get offiTagPaymentToConfirm => 'Payment to confirm';

  @override
  String get offiTagPaymentAwaited => 'Payment awaited';

  @override
  String get offiTagMissingChoice => 'Awaiting the patient’s choice';

  @override
  String get offiTagReadyToGo => 'Ready to go';

  @override
  String get offiTagSearching => 'Looking for a courier';

  @override
  String get offiTagCourierComing => 'Courier on the way';

  @override
  String get offiTagInDelivery => 'Out for delivery';

  @override
  String get offiTagCourseToPay => 'Ride to pay';

  @override
  String get offiTagDelivered => 'Delivered';

  @override
  String get offiTagCancelled => 'Cancelled';

  @override
  String get offiTagRejected => 'Rejected';

  @override
  String get offiTagExpired => 'Expired';

  @override
  String get offiTagRefunded => 'Refunded';

  @override
  String offiAwaitedOnWallet(String amount) {
    return '$amount expected in your Mobile Money account';
  }

  @override
  String offiPaidAt(String amount, String time) {
    return 'Paid $amount at $time';
  }

  @override
  String get offiNoCourierYet => 'No courier yet';

  @override
  String offiDeliveredBy(String time, String courier) {
    return 'Delivered at $time · $courier';
  }

  @override
  String get offiMakeQuote => 'Write the quote';

  @override
  String get offiCheckPayment => 'Check the payment';

  @override
  String get offiAskCourier => 'Request a courier';

  @override
  String offiQuoteTitle(String patient) {
    return 'Quote for $patient';
  }

  @override
  String offiReceivedAt(String time) {
    return 'received at $time';
  }

  @override
  String offiPrescriptionOf(String patient) {
    return '$patient’s prescription';
  }

  @override
  String get offiZoom => 'Enlarge';

  @override
  String get offiOriginalToCollect => 'Original prescription to collect';

  @override
  String offiOriginalNotice(String patient) {
    return '$patient will be told: “Have your original prescription ready for the courier.” The courier brings it back to the pharmacy.';
  }

  @override
  String get offiProducts => 'Products';

  @override
  String get offiAddProduct => 'Add a product';

  @override
  String get offiAddProductTitle => 'Add a product';

  @override
  String get offiEditProduct => 'Edit the product';

  @override
  String get offiRemoveProduct => 'Remove the product';

  @override
  String get offiProductName => 'Product';

  @override
  String get offiProductNameHint => 'e.g. Amoxicillin 500 mg, 12 capsules';

  @override
  String get offiProductQuantity => 'Quantity';

  @override
  String get offiProductUnitPrice => 'Unit price';

  @override
  String get offiAvailable => 'Available';

  @override
  String get offiUnavailable => 'Unavailable';

  @override
  String get offiAvailableHint =>
      'An unavailable product stays on the quote without being charged.';

  @override
  String offiQuantity(int count) {
    return '× $count';
  }

  @override
  String get offiSave => 'Save';

  @override
  String get offiMedicines => 'Medicines';

  @override
  String get offiCourseAddedByHonam => 'Ride, added by Honam';

  @override
  String get offiOriginalReturn => 'Return of the original';

  @override
  String get offiTotalToPay => 'Total to pay';

  @override
  String get offiCourseNote =>
      'The ride price is set by Honam for the country; you pay it to the courier after delivery.';

  @override
  String offiQuoteSend(String patient) {
    return 'Send the quote to $patient';
  }

  @override
  String get offiQuoteUpdate => 'Update the quote';

  @override
  String offiQuoteSent(String patient) {
    return 'Quote sent to $patient';
  }

  @override
  String get offiQuoteNothingAvailable =>
      'No product available: reject the prescription instead.';

  @override
  String offiQuoteWaiting(String patient, String date) {
    return 'Quote sent: $patient has until $date to accept it.';
  }

  @override
  String get offiRejectPrescription => 'Reject the prescription';

  @override
  String get offiRejectTitle => 'Reject the prescription';

  @override
  String offiPatientReceivedAt(String patient, String time) {
    return '$patient · received at $time';
  }

  @override
  String get offiReason => 'Reason';

  @override
  String get offiReasonUnavailable => 'Products unavailable';

  @override
  String offiReasonUnavailableHint(String patient) {
    return '$patient will see other pharmacies nearby';
  }

  @override
  String get offiReasonIllegible => 'Prescription illegible or incomplete';

  @override
  String get offiReasonIllegibleHint => 'A new photo is often enough';

  @override
  String get offiReasonInPerson => 'Must be dispensed in person';

  @override
  String offiReasonInPersonHint(String patient) {
    return '$patient can collect it at the pharmacy';
  }

  @override
  String get offiReasonExpired => 'Prescription expired or doubtful';

  @override
  String get offiReasonExpiredHint => 'To be shown in person to a pharmacist';

  @override
  String get offiReasonOutOfZone => 'Outside your delivery area';

  @override
  String offiReasonOutOfZoneHint(String patient) {
    return '$patient will see closer pharmacies';
  }

  @override
  String get offiReasonOther => 'Other reason';

  @override
  String get offiReasonOtherHint => 'Explain it in the message';

  @override
  String offiMessageFor(String patient) {
    return 'Message for $patient';
  }

  @override
  String offiRejectMsgUnavailable(String patient) {
    return 'Hello $patient, we don’t have all the products on your prescription today. Honam suggests nearby pharmacies that can serve you.';
  }

  @override
  String offiRejectMsgIllegible(String patient) {
    return 'Hello $patient, your prescription is illegible or incomplete in the photo. Could you send it again, flat and sharp?';
  }

  @override
  String offiRejectMsgInPerson(String patient) {
    return 'Hello $patient, this treatment must be dispensed in person. You can collect it at the pharmacy.';
  }

  @override
  String offiRejectMsgExpired(String patient) {
    return 'Hello $patient, this prescription has expired or we cannot validate it remotely. Please show it in person to a pharmacist.';
  }

  @override
  String offiRejectMsgOutOfZone(String patient) {
    return 'Hello $patient, your address is outside our delivery area. Honam suggests closer pharmacies.';
  }

  @override
  String offiRejectMsgOther(String patient) {
    return 'Hello $patient, we cannot fill this prescription: ';
  }

  @override
  String get offiAskNewPhoto => 'Ask for a new photo instead';

  @override
  String offiAskPhotoMessage(String patient) {
    return 'Hello $patient, the photo of your prescription is not readable. Could you send a new one, flat and sharp?';
  }

  @override
  String offiMessageSentTo(String patient) {
    return 'Message sent to $patient';
  }

  @override
  String offiRejectAndNotify(String patient) {
    return 'Reject and notify $patient';
  }

  @override
  String get offiRejectedTitle => 'Prescription rejected';

  @override
  String get offiExpiredTitle => 'Quote expired';

  @override
  String get offiExpiredBody =>
      'The quote was not accepted in time: the order is closed, with nothing to refund.';

  @override
  String offiPatientNotifiedAt(String patient, String time) {
    return '$patient · notified at $time';
  }

  @override
  String offiRejectedNothingPaid(String patient) {
    return '$patient paid nothing: there is nothing to refund.';
  }

  @override
  String offiMessageSentToTitle(String patient) {
    return 'Message sent to $patient';
  }

  @override
  String get offiWhatNext => 'What happens next';

  @override
  String offiNext1(String patient) {
    return '$patient receives your message and the reason.';
  }

  @override
  String get offiNext2 =>
      'Honam suggests the nearest open pharmacies: she can resend her prescription in one tap.';

  @override
  String get offiNext3 => 'The order moves to your history, with its reason.';

  @override
  String offiPaymentTitle(String patient) {
    return '$patient’s payment';
  }

  @override
  String get offiPaymentPendingTitle => 'Payment pending';

  @override
  String offiQuoteSentAt(String time) {
    return 'Quote sent at $time';
  }

  @override
  String offiPatientRemindedAt(String patient, String time) {
    return '$patient · reminded at $time';
  }

  @override
  String get offiAmountAwaited => 'Amount expected';

  @override
  String offiOnYourWallet(String wallet) {
    return 'To your Mobile Money account · $wallet';
  }

  @override
  String get offiPending => 'Pending';

  @override
  String offiPatientDeclaredPaid(String patient, String time) {
    return '$patient reported paying at $time';
  }

  @override
  String get offiCheckBeforeValidating =>
      'Check receipt in your Mobile Money app or the operator’s SMS before confirming. The money does not go through Pokou.';

  @override
  String get offiFollowUp => 'Timeline';

  @override
  String get offiOrder => 'Order';

  @override
  String get offiCourse => 'Ride';

  @override
  String offiOtherNumberNote(String patient) {
    return 'If $patient paid to another number, only her operator can recover the money: it never goes through Pokou.';
  }

  @override
  String get offiPaymentReceived => 'Payment received, I’ll prepare';

  @override
  String get offiPaymentFinallyReceived => 'Payment received after all';

  @override
  String get offiNotYetReceived => 'Not received yet';

  @override
  String get offiConfirmPaymentTitle => 'Payment received?';

  @override
  String offiConfirmPaymentBody(String amount) {
    return 'Do you confirm you received $amount on your Mobile Money account? The order moves to preparation and 100 FCFA is taken from your credit.';
  }

  @override
  String get offiConfirmPaymentYes => 'Yes, received';

  @override
  String get offiCancelOrder => 'Cancel the order';

  @override
  String get offiCancelOrderTitle => 'Cancel the order?';

  @override
  String get offiCancelOrderYes => 'Cancel the order';

  @override
  String get offiCancelUnpaidBody =>
      'Nothing was received: the order is closed without refund, and the patient is notified.';

  @override
  String get offiCancelUnpaidReason => 'Payment not received by the pharmacy';

  @override
  String get offiPaymentMissingTitle => 'Payment not received';

  @override
  String offiPatientAwaits(String patient, String amount) {
    return '$patient · $amount expected';
  }

  @override
  String offiWhatPatientSaid(String patient) {
    return 'What $patient reported';
  }

  @override
  String get offiTime => 'Time';

  @override
  String get offiAmount => 'Amount';

  @override
  String get offiWhatYouSee => 'What you see';

  @override
  String get offiNothingReceived => 'Nothing received';

  @override
  String offiNothingReceivedHint(String patient) {
    return '$patient must check the number and the amount';
  }

  @override
  String get offiDifferentAmount => 'Different amount received';

  @override
  String offiDifferentAmountHint(String patient) {
    return 'Enter it: $patient will have to pay the rest';
  }

  @override
  String get offiAmountReceived => 'Amount received';

  @override
  String get offiDontPrepareYet =>
      'Don’t prepare anything until the money shows on your account. A screenshot or a forwarded SMS does not prove a payment.';

  @override
  String offiNotifyPatient(String patient) {
    return 'Notify $patient';
  }

  @override
  String get offiWaitMore => 'Wait a little longer';

  @override
  String offiNotReceivedMessage(String patient, String amount, String wallet) {
    return 'Hello $patient, the pharmacy has not received your $amount on $wallet. Please check the number and the amount, then send the payment reference again.';
  }

  @override
  String offiDifferentAmountMessage(
    String patient,
    String received,
    String expected,
    String rest,
  ) {
    return 'Hello $patient, the pharmacy received $received instead of $expected. $rest is still due before we prepare your order.';
  }

  @override
  String offiPreparationTitle(String patient) {
    return 'Preparing $patient’s order';
  }

  @override
  String get offiProductsToPrepare => 'Products to prepare';

  @override
  String get offiMissing => 'Missing';

  @override
  String get offiMissingProduct => 'Missing product';

  @override
  String offiMissingReason(String names) {
    return 'Missing: $names';
  }

  @override
  String offiHonamProposes(String patient) {
    return 'Honam offers $patient';
  }

  @override
  String get offiReceiveRest => 'Receive the rest';

  @override
  String get offiReceiveRestHint => 'The other products are delivered';

  @override
  String get offiCancelAll => 'Cancel everything';

  @override
  String get offiCancelAllHint => 'And order elsewhere';

  @override
  String get offiRefunded => 'refunded';

  @override
  String offiWaitingChoice(String patient) {
    return 'Waiting for $patient’s choice';
  }

  @override
  String get offiWaitingChoiceShort => 'Choice pending';

  @override
  String get offiPatientKeeps => 'Receives the rest';

  @override
  String offiRefundToDo(String amount, String patient) {
    return 'Refund $amount to $patient';
  }

  @override
  String offiRefundConfirmedShort(String amount) {
    return 'Refund of $amount confirmed';
  }

  @override
  String get offiNoCourierYetNote =>
      'No courier has been called yet: one is only called once the order is ready. Report a missing product now, not later.';

  @override
  String get offiCancelWholeOrder => 'Cancel the whole order';

  @override
  String offiCancelPaidBody(String patient, String amount) {
    return '$patient will be refunded $amount in full, within 2 h, only to the number that paid.';
  }

  @override
  String get offiCancelPaidReason =>
      'Order cancelled by the pharmacy; full refund';

  @override
  String offiRefundTitle(String patient) {
    return 'Refund $patient';
  }

  @override
  String offiCancelledAt(String time) {
    return 'Order cancelled at $time';
  }

  @override
  String offiRequestedAt(String time) {
    return 'Requested at $time';
  }

  @override
  String offiPatientKeepsRest(String patient) {
    return '$patient receives the rest';
  }

  @override
  String offiPatientCancelsAll(String patient) {
    return '$patient prefers to cancel everything';
  }

  @override
  String get offiToRefund => 'To refund';

  @override
  String offiOnTheirNumber(String phone) {
    return 'To their number · $phone';
  }

  @override
  String get offiTheNumberThatPaid => 'The number that paid you';

  @override
  String get offiCopyNumber => 'Copy the number';

  @override
  String get offiRefundOnlyThisNumber =>
      'Refund only this number, even if someone gives you another one.';

  @override
  String get offiTransferReference => 'Transfer reference';

  @override
  String get offiTransferReferenceHint => 'It is in the confirmation SMS';

  @override
  String offiRefundBefore(String time, String patient, String amount) {
    return 'To do before $time. $patient must receive $amount: any fees are on you.';
  }

  @override
  String offiIRefunded(String patient) {
    return 'I refunded $patient';
  }

  @override
  String offiWaitingPatientConfirm(String patient) {
    return 'Waiting for $patient to confirm';
  }

  @override
  String get offiCancelledTitle => 'Order cancelled';

  @override
  String offiPatientCancelledAt(String patient, String time) {
    return '$patient · cancelled at $time';
  }

  @override
  String get offiRefundConfirmed => 'Refund confirmed';

  @override
  String offiRefundSentTo(String amount, String patient) {
    return '$amount sent to $patient';
  }

  @override
  String offiRefundSentToAt(String amount, String patient, String time) {
    return '$amount sent to $patient at $time';
  }

  @override
  String offiReference(String reference) {
    return 'Ref. $reference';
  }

  @override
  String offiPatientConfirmedAt(String patient, String time) {
    return '$patient confirmed receipt at $time';
  }

  @override
  String get offiCancelledNothingPaid =>
      'Order cancelled before payment: nothing to refund.';

  @override
  String offiCollectedFrom(String patient) {
    return 'Collected from $patient';
  }

  @override
  String offiRefundedTo(String patient) {
    return 'Refunded to $patient';
  }

  @override
  String get offiCourseNoCourier => 'Ride, no courier called';

  @override
  String get offiLeftForPharmacy => 'Left for the pharmacy';

  @override
  String get offiWhatHonamKeeps => 'What Honam keeps';

  @override
  String offiKeptInHistory(String reason) {
    return 'The order stays in your history with its reason: $reason';
  }

  @override
  String get offiAskCourierTitle => 'Request a courier';

  @override
  String offiOrderOf(String patient, String address) {
    return '$patient’s order · $address';
  }

  @override
  String get offiSearching => 'Searching…';

  @override
  String offiSince(int minutes, int seconds) {
    return 'For $minutes min $seconds';
  }

  @override
  String get offiProposedAttached => 'Offered to your regular couriers';

  @override
  String offiProposedAttachedHint(int minutes) {
    return 'They see it $minutes min before the others';
  }

  @override
  String get offiProposedZone => 'Offered to couriers in the area';

  @override
  String get offiCourierAccepts => 'A courier accepts';

  @override
  String get offiCourierAcceptsHint =>
      'You see their name, and the screen moves to delivery';

  @override
  String get offiCoursePaidToCourier => 'Ride paid to the courier';

  @override
  String get offiBy => 'By';

  @override
  String get offiByYourWallet => 'Your pharmacy, to their Mobile Money account';

  @override
  String offiSealedNote(String patient) {
    return 'The parcel stays sealed, in $patient’s name. The courier sees neither the prescription nor the products.';
  }

  @override
  String get offiNoCourierTitle => 'No courier available';

  @override
  String offiNoCourierBody(int minutes) {
    return 'No courier has accepted the ride for $minutes minutes.';
  }

  @override
  String get offiRetrySearch => 'Refresh the search';

  @override
  String get offiProposePickupTitle => 'Offer pickup at the pharmacy';

  @override
  String offiProposePickupBody(String patient, String amount) {
    return '$patient is notified. If she agrees to come, you refund her the $amount ride.';
  }

  @override
  String get offiProposePickup => 'Offer pickup';

  @override
  String offiPickupMessage(String patient, String amount) {
    return 'Hello $patient, no courier is available right now. You can collect your order at the pharmacy: we will then refund the $amount ride.';
  }

  @override
  String get offiInviteCouriers => 'Invite your regular couriers';

  @override
  String get offiBackToOrders => 'Back to orders';

  @override
  String offiDeliveryTitle(String patient) {
    return '$patient’s delivery';
  }

  @override
  String get offiVerifiedCourier => 'Verified courier';

  @override
  String offiAcceptedAt(String time) {
    return 'Accepted the ride at $time.';
  }

  @override
  String get offiWrite => 'Write';

  @override
  String get offiHandover => 'Parcel handover';

  @override
  String offiCheckSealed(String patient) {
    return 'Bag sealed, in $patient’s name.';
  }

  @override
  String get offiCheckDosage => 'Dosage written on each box';

  @override
  String get offiCheckPhoto => 'The person at the counter matches the photo';

  @override
  String get offiAfterDelivery => 'After delivery';

  @override
  String offiAfterDeliveryBody(String patient, String courier) {
    return '$patient gives her code to $courier, who enters it in Honam: the order closes.';
  }

  @override
  String offiCourseToPay(String courier) {
    return 'Ride to pay to $courier';
  }

  @override
  String offiHandedTo(String courier) {
    return 'Parcel handed to $courier';
  }

  @override
  String get offiFollowDelivery => 'Follow the delivery';

  @override
  String get offiReportDefault => 'Report a courier issue';

  @override
  String offiHandedAt(String courier, String time) {
    return 'Parcel handed to $courier at $time';
  }

  @override
  String get offiTrackingNote =>
      'Position updated every 15 seconds, visible until the code is entered. It is not kept after delivery.';

  @override
  String offiDeliveredTo(String patient) {
    return 'Delivered to $patient';
  }

  @override
  String offiCodeEnteredBy(String courier, String time) {
    return 'Code entered by $courier at $time';
  }

  @override
  String get offiToSettle => 'To settle';

  @override
  String offiPayCourierOn(String courier) {
    return 'Pay $courier to their Mobile Money account:';
  }

  @override
  String get offiNoFeeOnPayment => 'Pokou takes nothing from this payment.';

  @override
  String offiPaidToCourier(String courier) {
    return 'Ride paid to $courier';
  }

  @override
  String offiIPaid(String courier) {
    return 'I paid $courier';
  }

  @override
  String offiWaitingCourierConfirm(String courier) {
    return 'Waiting for $courier to confirm';
  }

  @override
  String get offiOriginal => 'Original prescription';

  @override
  String get offiOriginalBack => 'Received';

  @override
  String offiOriginalCollected(String courier, String time) {
    return 'Collected by $courier at $time, to bring back on their next visit.';
  }

  @override
  String offiOriginalWithCourier(String courier) {
    return 'With $courier, to bring back on their next visit.';
  }

  @override
  String offiOriginalReturnedAt(String date) {
    return 'Returned to the pharmacy on $date.';
  }

  @override
  String get offiOriginalReceived => 'Original received';

  @override
  String get offiClosedTitle => 'Order closed';

  @override
  String offiPatientDeliveredAt(String patient, String time) {
    return '$patient · delivered at $time';
  }

  @override
  String get offiCourseSettled => 'Ride settled';

  @override
  String offiCourseSettledBody(String amount, String courier, String time) {
    return '$amount paid to $courier; $courier confirmed receipt at $time.';
  }

  @override
  String get offiReportDeliveryDefault => 'Report a delivery issue';

  @override
  String get offiCouriersTitle => 'Your couriers';

  @override
  String get offiInviteYourCouriers => 'Invite your regular couriers';

  @override
  String offiInviteYourCouriersBody(int minutes) {
    return 'Your rides are offered to them first, for $minutes min, before other couriers in the area. They remain free to work for other pharmacies. They must be validated Pokou couriers.';
  }

  @override
  String get offiNoAttachedCourier => 'No courier attached yet.';

  @override
  String offiDefaults(int count) {
    return '$count issue(s)';
  }

  @override
  String offiUnpaidCourses(int count) {
    return '$count ride(s) to pay';
  }

  @override
  String offiCoursesCount(int count) {
    return '$count rides';
  }

  @override
  String get offiAttached => 'Attached';

  @override
  String get offiCourierSuspended => 'Suspended';

  @override
  String get offiShareLink => 'Share the link';

  @override
  String get offiAttachByNumber => 'Attach';

  @override
  String get offiAttachHint =>
      'The number of an already validated Pokou courier.';

  @override
  String get offiCourierNumber => 'Courier’s number';

  @override
  String get offiAttach => 'Attach';

  @override
  String get offiCourierAttached => 'Courier attached';

  @override
  String get offiCouriersNote =>
      'Without an available attached courier, the ride goes to couriers in the area, as usual.';

  @override
  String get offiDetachHint => 'Long-press a courier to remove them.';

  @override
  String offiDetachTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get offiDetachBody => 'They will no longer see your rides first.';

  @override
  String get offiDetach => 'Remove';

  @override
  String offiCourierInviteText(String pharmacy) {
    return 'Deliver for $pharmacy with Honam: install Pokou and become a courier';
  }

  @override
  String offiChatSubtitle(String patient) {
    return 'Verified courier · $patient’s ride';
  }

  @override
  String offiChatNotice(String patient) {
    return 'Conversation between the pharmacy and the courier about $patient’s ride. The patient does not see it. Numbers stay hidden.';
  }

  @override
  String get offiQuickReady => 'The parcel is ready';

  @override
  String get offiQuickWhere => 'Where are you?';

  @override
  String get offiQuickThanks => 'Thank you';

  @override
  String offiWriteTo(String courier) {
    return 'Write to $courier…';
  }

  @override
  String get offiSend => 'Send';

  @override
  String get offiDefectTitle => 'Report an issue';

  @override
  String offiCourseOf(String courier, String date) {
    return '$courier’s ride · $date';
  }

  @override
  String get offiWhatHappened => 'What happened?';

  @override
  String get offiDefectNoShow => 'Courier never came';

  @override
  String get offiDefectLate => 'Very late, without notice';

  @override
  String get offiDefectDamaged => 'Parcel opened or damaged';

  @override
  String get offiDefectOriginal => 'Original prescription not returned';

  @override
  String get offiDefectBehaviour => 'Inappropriate behaviour';

  @override
  String get offiDetails => 'Details';

  @override
  String offiDefectNoteOngoing(String courier) {
    return 'The issue counts against $courier and the order goes back to “ready” for another courier. At the 3rd issue, the courier account is suspended.';
  }

  @override
  String offiDefectNoteDelivered(String courier) {
    return 'The issue counts against $courier. At the 3rd issue, the courier account is suspended.';
  }

  @override
  String get offiSendReport => 'Send the report';

  @override
  String get offiDefaultSent => 'Report sent';

  @override
  String get offiHistoryTitle => 'History';

  @override
  String get offiPreviousMonth => 'Previous month';

  @override
  String get offiNextMonth => 'Next month';

  @override
  String get offiStatDelivered => 'Delivered';

  @override
  String get offiStatCollected => 'Collected';

  @override
  String get offiStatCollectedHint => 'medicines and rides';

  @override
  String get offiStatCancelled => 'Cancelled';

  @override
  String get offiFilterAll => 'All';

  @override
  String get offiFilterDelivered => 'Delivered';

  @override
  String get offiFilterCancelled => 'Cancelled';

  @override
  String get offiHistoryEmpty => 'Nothing this month';

  @override
  String get offiHistoryEmptyBody =>
      'Delivered, rejected or cancelled orders show up here.';

  @override
  String offiDeliveredAtShort(String time) {
    return 'delivered at $time';
  }

  @override
  String get offiExportMonth => 'Export the month as CSV';

  @override
  String get offiCsvDate => 'Date';

  @override
  String get offiCsvOrder => 'Order';

  @override
  String get offiCsvPatient => 'Patient';

  @override
  String get offiCsvStatus => 'Status';

  @override
  String get offiCsvMedicines => 'Medicines (FCFA)';

  @override
  String get offiCsvCourse => 'Ride (FCFA)';

  @override
  String get offiCsvTotal => 'Collected (FCFA)';

  @override
  String get offiCsvRefunded => 'Refunded (FCFA)';

  @override
  String get offiCsvCourier => 'Courier';

  @override
  String get offiSubscriptionTitle => 'Subscription';

  @override
  String get offiPlanWetri => 'Wétri HONAM';

  @override
  String get offiPlanEpe => 'ÉPÉ HONAM';

  @override
  String get offiActive => 'Active';

  @override
  String offiPerMonthHt(String amount) {
    return '$amount excl. VAT per month';
  }

  @override
  String offiTtcWithVat(String amount, int vat) {
    return 'That is $amount incl. $vat% VAT';
  }

  @override
  String offiNextPayment(String date) {
    return 'Next payment on $date';
  }

  @override
  String get offiRenewNow => 'Renew now';

  @override
  String get offiChoose => 'Choose this plan';

  @override
  String get offiPaidByCashPay => 'Paid on pokou.app: mobile money or card';

  @override
  String offiFreeMonths(int months) {
    return '$months months free';
  }

  @override
  String offiEpePitch(String price, String instead, String ttc) {
    return '$price excl. VAT per year instead of $instead, that is $ttc incl. VAT';
  }

  @override
  String get offiSwitchToYearly => 'Switch to yearly';

  @override
  String get offiCreditTitle => 'Order credit';

  @override
  String get offiCreditSubtitle => '100 FCFA per paid order';

  @override
  String get offiCreditBalance => 'Credit';

  @override
  String offiOrdersLeft(int count) {
    return 'That is $count paid orders';
  }

  @override
  String get offiCreditLow => 'Credit running low';

  @override
  String offiBuyCredit(String ht, String ttc) {
    return 'Buy $ht excl. VAT · $ttc incl. VAT';
  }

  @override
  String get offiPricesHt =>
      'Prices excl. VAT, local VAT added. Nothing is granted before the payment is confirmed.';

  @override
  String get offiPaymentPending =>
      'Payment in progress: the subscription or credit shows as soon as it is confirmed.';

  @override
  String get offiAccountTitle => 'Account';

  @override
  String get offiOpeningHours => 'Opening hours';

  @override
  String get offiCounterPhone => 'Counter phone';

  @override
  String get offiReceivingWallet => 'Receiving Mobile Money account';

  @override
  String get offiWalletVerified => 'verified';

  @override
  String get offiWalletPending => 'verification pending';

  @override
  String offiAttachedCount(int count) {
    return '$count attached';
  }

  @override
  String get offiOnDuty => 'On-duty pharmacy';

  @override
  String get offiOnDutyHint =>
      'Patients see the “On duty” label in the directory.';

  @override
  String get offiTeamNote =>
      'To change the address, hours, Mobile Money account or add a team member, contact Pokou support.';

  @override
  String get courierTransportMoto => 'motorbike';

  @override
  String get courierTransportBike => 'bicycle';

  @override
  String get courierTransportWalk => 'on foot';

  @override
  String get honamPAddAddress => 'Add the delivery address';

  @override
  String get honamPAmountToSend => 'Amount to send';

  @override
  String honamPArrivesAround(String name, String time) {
    return '$name arrives around $time';
  }

  @override
  String honamPArrivesIn(String name, int minutes) {
    return '$name arrives in $minutes min';
  }

  @override
  String honamPAtKm(String km) {
    return '$km km away';
  }

  @override
  String honamPCallRelayed(String name) {
    return 'Call $name through Pokou, number hidden';
  }

  @override
  String honamPCancelAllBody(String amount) {
    return 'Nothing is delivered. The pharmacy refunds you $amount.';
  }

  @override
  String honamPCheckRecipient(String pharmacy) {
    return 'Check that your operator shows “$pharmacy” before confirming. Operator fees apply.';
  }

  @override
  String get honamPCodeLater =>
      'Your handover code appears when the courier is on the way. Give it only to them, when they hand you the parcel.';

  @override
  String get honamPCopyAmount => 'Copy the amount';

  @override
  String honamPCurrentLine(String pharmacy, String amount) {
    return '$pharmacy · $amount, delivery included';
  }

  @override
  String get honamPCurrentOrder => 'Current order';

  @override
  String honamPDeliverTo(String address) {
    return 'Deliver to $address';
  }

  @override
  String get honamPDeliveryByHonam => 'Delivery, added by Honam';

  @override
  String get honamPDialUssd => 'Dial the USSD code';

  @override
  String get honamPFollowOrder => 'Track my order';

  @override
  String get honamPFollowWithoutMap => 'Track without the map';

  @override
  String get honamPGeneric => 'Generic';

  @override
  String honamPGenericOffered(String names) {
    return 'A generic is offered for: $names. A question? Write to the pharmacy before paying.';
  }

  @override
  String honamPGiveCodeOnly(String name) {
    return 'Give it only to $name, when they hand you the parcel.';
  }

  @override
  String honamPGoingToPharmacy(String name) {
    return '$name is picking up your order at the pharmacy';
  }

  @override
  String get honamPHome => 'Your place';

  @override
  String get honamPInDelivery => 'Order out for delivery';

  @override
  String get honamPInProgress => 'In progress';

  @override
  String honamPKeepRestBody(String amount) {
    return 'The rest of your order is delivered. The pharmacy refunds you $amount.';
  }

  @override
  String honamPLandmark(String landmark) {
    return 'Landmark: $landmark';
  }

  @override
  String get honamPLandmarkHint => 'Blue gate opposite the kiosk';

  @override
  String get honamPLandmarkLabel => 'Landmark for the courier';

  @override
  String get honamPLater => 'Later';

  @override
  String get honamPLightTracking =>
      'Light tracking, almost no data: the map only loads if you ask for it. It is the default with data saver.';

  @override
  String get honamPMessageHint => 'Please deliver before 1 pm';

  @override
  String get honamPMessageToPharmacy => 'Message to the pharmacy';

  @override
  String honamPMissingLead(String pharmacy, String reason) {
    return '$pharmacy no longer has this product: $reason. What do you prefer?';
  }

  @override
  String get honamPMissingNoAnswer =>
      'Without an answer from you within 15 minutes, everything is cancelled and refunded.';

  @override
  String get honamPMore => 'More options';

  @override
  String get honamPMyOrder => 'My order';

  @override
  String honamPNothingPaid(String pharmacy) {
    return '$pharmacy · nothing was paid';
  }

  @override
  String get honamPOnItsWallet => 'On its Mobile Money app';

  @override
  String honamPOrderOf(String pharmacy) {
    return 'Order from $pharmacy';
  }

  @override
  String honamPPaidOrderOf(String pharmacy) {
    return '$pharmacy · paid order';
  }

  @override
  String get honamPPast => 'Past';

  @override
  String get honamPPastQuestion =>
      'A question about a past order? Open it: the conversation with the pharmacy stays there.';

  @override
  String honamPPayAmount(String amount) {
    return 'Pay $amount';
  }

  @override
  String get honamPPayDirectly =>
      'You pay the pharmacy directly from your Mobile Money account. Pokou never touches the money and takes nothing on medicines.';

  @override
  String get honamPPayTitle => 'Pay the pharmacy';

  @override
  String honamPPharmacyHonam(String pharmacy) {
    return '$pharmacy · Honam';
  }

  @override
  String get honamPPhotoAdded => 'Photo added';

  @override
  String get honamPPhotoHelp =>
      'The whole page is visible, including the doctor’s name.';

  @override
  String get honamPPillCancelled => 'Cancelled';

  @override
  String get honamPPillDelivered => 'Delivered';

  @override
  String get honamPPillExpired => 'Expired';

  @override
  String get honamPPillOnTheWay => 'On the way';

  @override
  String get honamPPillPreparing => 'Being prepared';

  @override
  String get honamPPillRefundPending => 'Refund pending';

  @override
  String get honamPPillRefunded => 'Refunded';

  @override
  String get honamPPillRejected => 'Declined';

  @override
  String get honamPPillToPay => 'Quote to pay';

  @override
  String get honamPPillWaitingQuote => 'Awaiting quote';

  @override
  String get honamPPrescriptionSent => 'Prescription sent';

  @override
  String get honamPPrivacyNotice =>
      'Only the chosen pharmacy sees your photo. The courier sees neither the prescription nor the products.';

  @override
  String honamPProducts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products',
      one: '1 product',
    );
    return '$_temp0';
  }

  @override
  String honamPQuoteFrom(String pharmacy) {
    return 'Quote from $pharmacy';
  }

  @override
  String get honamPReason => 'Reason';

  @override
  String honamPReceivedAt(String when) {
    return 'Received $when';
  }

  @override
  String honamPRef(String reference) {
    return 'ref. $reference';
  }

  @override
  String honamPReferenceHelp(String operator) {
    return 'In the $operator confirmation SMS';
  }

  @override
  String honamPRefundDone(String amount) {
    return 'Refund of $amount received.';
  }

  @override
  String honamPRefundToPayer(String wallet) {
    return 'The refund arrives within 2 hours, only to the number that paid: $wallet.';
  }

  @override
  String get honamPRefuseQuote => 'Decline the quote';

  @override
  String get honamPRefusedTitle => 'Prescription declined';

  @override
  String get honamPRetake => 'Retake';

  @override
  String get honamPSamePhoto =>
      'The same photo is sent: you have nothing to redo.';

  @override
  String get honamPSeeQuoteAndPay => 'See the quote and pay';

  @override
  String get honamPSendElsewhere => 'Send to another pharmacy';

  @override
  String honamPSendTo(String pharmacy) {
    return 'Send to $pharmacy';
  }

  @override
  String honamPSentAt(String pharmacy, String when) {
    return '$pharmacy · sent $when';
  }

  @override
  String get honamPShowMap => 'Show the map';

  @override
  String get honamPStepDelivered => 'Delivered';

  @override
  String get honamPStepOnTheWay => 'On the way';

  @override
  String get honamPStepPaid => 'Paid';

  @override
  String get honamPStepPaymentReceived => 'The pharmacy received your payment';

  @override
  String get honamPStepPaymentSignaled => 'Payment reported';

  @override
  String get honamPStepPharmacyChecks => 'The pharmacy checks it received it';

  @override
  String get honamPStepPreparing => 'Preparation, then the courier leaves';

  @override
  String get honamPStepPreparingBody =>
      'You track the delivery and get your code';

  @override
  String get honamPStepQuote => 'Quote';

  @override
  String get honamPStepSent => 'Sent';

  @override
  String honamPToPharmacy(String pharmacy) {
    return 'To $pharmacy';
  }

  @override
  String honamPTodayAt(String time) {
    return 'today, $time';
  }

  @override
  String honamPTomorrowAt(String time) {
    return 'tomorrow, $time';
  }

  @override
  String get honamPTotalToPay => 'Total to pay';

  @override
  String honamPUpdatedSecondsAgo(int seconds) {
    return 'updated $seconds s ago';
  }

  @override
  String honamPValidUntil(String when) {
    return 'valid until $when';
  }

  @override
  String get honamPValidateChoice => 'Confirm my choice';

  @override
  String get honamPVerifiedCourier => 'Verified courier';

  @override
  String honamPWaitingQuoteBody(String pharmacy) {
    return '$pharmacy is reading your prescription and preparing the quote. You get a notification as soon as it arrives.';
  }

  @override
  String get honamPWriteToPharmacy => 'Write to the pharmacy';

  @override
  String honamPYesterdayAt(String time) {
    return 'yesterday, $time';
  }

  @override
  String get courierAccept => 'Accept';

  @override
  String get courierAcceptConditions => 'I accept the courier terms';

  @override
  String get courierAccident => 'Accident or breakdown';

  @override
  String get courierAccidentBody =>
      'The pharmacy is told and the ride is reassigned';

  @override
  String get courierAddZone => 'Add a neighbourhood';

  @override
  String get courierAddressNotFound => 'Address not found';

  @override
  String courierAddressNotFoundBody(String name) {
    return '$name is told and can guide you by message';
  }

  @override
  String courierAfterHandover(String pharmacy, String amount) {
    return 'After the handover: the ride is counted from your trial or pack, and $pharmacy pays you $amount to your Mobile Money account. You confirm receipt in courier mode.';
  }

  @override
  String get courierAfternoon => 'Afternoon';

  @override
  String get courierAlreadyValidated => 'Already approved';

  @override
  String get courierAnswerIn30 => 'Answer within 30 seconds';

  @override
  String get courierApplicationOpen30 =>
      'Your application stays open for 30 days.';

  @override
  String courierAskCode(String name) {
    return 'Ask $name for the code: it shows in their app. Enter it when you hand over the parcel.';
  }

  @override
  String courierAtTheLatest(String when) {
    return 'At the latest $when';
  }

  @override
  String get courierAvailable => 'Available';

  @override
  String get courierAvailableBody => 'Rides reach you, even while you chat';

  @override
  String get courierAwaitingPayment =>
      'Delivered · awaiting the pharmacy’s payment';

  @override
  String get courierBack => 'the back';

  @override
  String get courierBackToPokou => 'Back to Pokou';

  @override
  String get courierBackWhereYouWere =>
      'You were elsewhere in the app: you go back there after answering.';

  @override
  String get courierBecome => 'I’m joining Win Pokou';

  @override
  String courierBefore(String when) {
    return 'before $when';
  }

  @override
  String get courierBirthDate => 'Date of birth';

  @override
  String courierCallAgain(String name) {
    return 'Call $name again, number hidden';
  }

  @override
  String courierCallPatient(String name) {
    return 'Call $name';
  }

  @override
  String get courierCallRelayed => 'Call relayed by Pokou, number hidden';

  @override
  String get courierChooseDate => 'Choose the date';

  @override
  String courierChoosePack(String pack) {
    return 'Choose $pack';
  }

  @override
  String get courierChooseYourPack => 'Choose your pack to keep delivering';

  @override
  String get courierCodeRefused => 'The code is refused';

  @override
  String courierCodeRefusedBody(String name) {
    return 'Check the digits with $name, then try again';
  }

  @override
  String get courierContactSupport => 'Contact support';

  @override
  String get courierContest => 'Dispute';

  @override
  String get courierContestDefault => 'Dispute this fault';

  @override
  String get courierContestHint => 'What happened, in a few words';

  @override
  String get courierContestHow =>
      'If you dispute, support compares the pickup time, your position during the ride and the calls made through Pokou.';

  @override
  String get courierContestSent => 'Dispute sent to support';

  @override
  String get courierContinue => 'Continue';

  @override
  String get courierCopyLink => 'Copy my link';

  @override
  String get courierCouldNotVerify => 'Support could not verify your identity.';

  @override
  String courierCountOf(int count, int total) {
    return '$count of $total';
  }

  @override
  String courierDefaultLead(String pharmacy, String when) {
    return '$pharmacy reported a fault on the ride of $when.';
  }

  @override
  String get courierDefaultTitle => 'Fault reported';

  @override
  String get courierDefaults => 'Faults';

  @override
  String get courierDefaultsInProgress => 'Current faults';

  @override
  String get courierDelivered => 'Parcel handed over: the ride is confirmed.';

  @override
  String get courierDelivery => 'Delivery';

  @override
  String courierDeliveryAt(String address) {
    return 'Delivery: $address';
  }

  @override
  String courierDeliveryTo(String name) {
    return 'Delivery to $name';
  }

  @override
  String get courierDocCni => 'ID card';

  @override
  String get courierDocPassport => 'Passport';

  @override
  String get courierDocVoter => 'Voter card';

  @override
  String get courierDone => 'Done';

  @override
  String courierEarned(String amount) {
    return '$amount earned';
  }

  @override
  String courierEarningsNote(String wallet) {
    return 'Each pharmacy pays you the ride to your Mobile Money account $wallet. A late payment is reported from the ride.';
  }

  @override
  String get courierEarningsTitle => 'My rides and earnings';

  @override
  String get courierEnterCode => 'Enter the code';

  @override
  String get courierEvening => 'Evening';

  @override
  String get courierFirstDeliveryDone => 'First delivery done';

  @override
  String get courierFiveAttempts =>
      '5 attempts at most. Each attempt is recorded.';

  @override
  String get courierFree => 'Free';

  @override
  String get courierFri => 'Fri';

  @override
  String get courierFriendActive => 'Active courier';

  @override
  String get courierFriendApplying => 'Signing up';

  @override
  String get courierFriendDeclined => 'Not accepted';

  @override
  String courierFriendMessage(String code) {
    return 'Hi! I deliver for Honam with Pokou: paid for every ride, near you, whenever you want. Join me with my code $code.';
  }

  @override
  String get courierFriendNotice =>
      'You get free rides when your friend completes their first delivery. The invitation is for people aged 18 and over, in a city where Honam is open.';

  @override
  String courierFromPerMonth(String amount) {
    return '$amount per month';
  }

  @override
  String get courierFront => 'the front';

  @override
  String get courierGains => 'Earnings';

  @override
  String courierGiftNotice(int count) {
    return 'You get $count free rides when your referral completes their first delivery.';
  }

  @override
  String get courierGoOffline => 'Go unavailable';

  @override
  String get courierGoOnline => 'Go available';

  @override
  String get courierGoToMode => 'Switch to courier mode';

  @override
  String get courierHandoverCode => 'Handover code';

  @override
  String get courierHonamOpen => 'Honam open';

  @override
  String get courierHowDoYouDeliver => 'How do you deliver?';

  @override
  String get courierHowMuch => 'How much can I earn?';

  @override
  String courierHt(String amount) {
    return '$amount excl. VAT';
  }

  @override
  String get courierIdDocument => 'Identity document';

  @override
  String get courierIdNameNotice =>
      'The name on your document must match the holder of your Mobile Money account.';

  @override
  String get courierIdPrivacy =>
      'Your document is only used to verify your identity. It is encrypted and deleted 30 days after the decision.';

  @override
  String courierInviteMessage(String code, String link) {
    return 'Deliver for Honam with me: paid for every ride, near you. My code: $code — $link';
  }

  @override
  String courierInviteSubtitle(int count) {
    return '$count free rides after their first delivery';
  }

  @override
  String get courierInviteTitle => 'Invite a courier';

  @override
  String courierInvitedBy(String name) {
    return 'Invited by $name';
  }

  @override
  String courierInviterCodeApplied(String code) {
    return 'Verified courier · code $code applied';
  }

  @override
  String courierInviterGets(String name, int count) {
    return '$name recommended you: they get $count free rides when you complete your first delivery.';
  }

  @override
  String get courierItemBack => 'Back of the document unreadable';

  @override
  String get courierItemFront => 'Front of the document unreadable';

  @override
  String get courierItemSelfie => 'Selfie';

  @override
  String get courierItemWallet => 'Mobile Money account';

  @override
  String get courierItinerary => 'Directions';

  @override
  String courierKmAfterPickup(String km) {
    return '$km km after pickup';
  }

  @override
  String courierKmFromYou(String km) {
    return '$km km from you';
  }

  @override
  String get courierLaunchCaption =>
      '5 free rides and 2 months of membership offered: you only pay for your pack';

  @override
  String get courierLaunchLine => 'If Honam just opened in your city';

  @override
  String get courierLetGo => 'Let this ride go';

  @override
  String courierMembershipAndPack(String pack) {
    return 'Membership and $pack pack';
  }

  @override
  String courierMembershipAndPackOf(String month) {
    return 'Membership and pack for $month';
  }

  @override
  String courierMembershipAndPackTtc(String amount) {
    return 'Membership and pack: $amount incl. VAT per month';
  }

  @override
  String get courierMembershipFirst =>
      'Membership is paid first; the pack is chosen next, on the same screen.';

  @override
  String get courierMembershipLine => 'Win Pokou membership';

  @override
  String courierMinutesOf(int minutes, int total) {
    return '$minutes min of $total';
  }

  @override
  String get courierMon => 'Mon';

  @override
  String get courierMonthEarnings => 'This month’s earnings';

  @override
  String get courierMoreRides => 'Extra rides this month';

  @override
  String get courierMorning => 'Morning';

  @override
  String get courierNeedAge => '18 or older, an identity document';

  @override
  String get courierNeedPhone => 'A smartphone and a Mobile Money account';

  @override
  String get courierNeedVehicle =>
      'Licence A for a motorbike, B for a car; otherwise a bicycle or your feet for nearby rides';

  @override
  String get courierNetForYou => 'Net for you';

  @override
  String get courierNewRide => 'New ride';

  @override
  String get courierNewRideMode => 'New ride · courier mode';

  @override
  String get courierNewRideNearby => 'New ride near you';

  @override
  String courierNoAnswer(String name) {
    return '$name is not answering';
  }

  @override
  String get courierNoAnswerBody =>
      'Pokou calls and warns them. Wait 10 minutes on site.';

  @override
  String courierNoAnswerReturn(String pharmacy) {
    return 'With no answer after 10 min, you take the closed parcel back to $pharmacy. It is not a fault for you.';
  }

  @override
  String get courierNoReferrals => 'Nobody yet: share your link.';

  @override
  String get courierNoon => 'Noon';

  @override
  String get courierNotNow => 'Not now';

  @override
  String courierNotYetBody(String city) {
    return 'No pharmacy in $city has joined Honam yet: there would be no rides for you. We’ll tell you as soon as they arrive.';
  }

  @override
  String courierNotYetIn(String city) {
    return 'Honam is not in $city yet';
  }

  @override
  String get courierNotifyMe => 'Notify me';

  @override
  String courierOfferCityOpen(String city) {
    return '$city · Honam is open';
  }

  @override
  String get courierOfferTitle => 'Join Win Pokou';

  @override
  String get courierOriginalToReturn => 'Original to return';

  @override
  String courierPackDifference(String from, String to) {
    return 'Difference $from → $to';
  }

  @override
  String courierPackExhausted(String pack) {
    return 'Your $pack pack is used up';
  }

  @override
  String courierPackExhaustedBody(String amount, String pack) {
    return 'This ride earns you $amount. Switch to $pack by paying only the difference and accept it.';
  }

  @override
  String get courierPackExhaustedNoNext =>
      'You have the largest pack: wait for next month or let this ride go.';

  @override
  String get courierPackForYou => 'The pack that suits you';

  @override
  String courierPackLeft(String pack, int left, int total) {
    return '$pack: $left rides left of $total';
  }

  @override
  String courierPackLine(String pack) {
    return '$pack pack';
  }

  @override
  String courierPackRides(String pack, int count) {
    return '$pack · $count rides';
  }

  @override
  String get courierPaid => 'Paid';

  @override
  String get courierPaidByPharmacy =>
      'paid by the pharmacy to your Mobile Money account, whenever you want, near you';

  @override
  String get courierPaidByPharmacyShort =>
      'paid by the pharmacy to your Mobile Money account';

  @override
  String get courierPaidOnYourWallet =>
      'Paid by the pharmacy to your Mobile Money account.';

  @override
  String courierPaidRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paid rides',
      one: '1 paid ride',
      zero: 'no paid ride',
    );
    return '$_temp0';
  }

  @override
  String courierPayByCashPay(String amount) {
    return 'Pay $amount';
  }

  @override
  String get courierPending => 'Pending';

  @override
  String courierPeopleWaiting(String city) {
    return 'people are waiting for Honam in $city, couriers and patients';
  }

  @override
  String courierPerRide(String amount) {
    return '$amount per ride';
  }

  @override
  String get courierPharmacyWrote => 'What the pharmacy wrote';

  @override
  String courierPickedUpAt(String when) {
    return 'Parcel picked up $when';
  }

  @override
  String courierPickupAt(String pharmacy) {
    return 'Pickup: $pharmacy';
  }

  @override
  String courierPlusRides(int count) {
    return '+$count rides';
  }

  @override
  String courierPositionShared(String name) {
    return 'Your position is shared with $name and the pharmacy until handover.';
  }

  @override
  String get courierProblem => 'A problem?';

  @override
  String get courierProblemDuringRide => 'A problem during the ride?';

  @override
  String get courierProposeToFriend => 'Suggest to a friend';

  @override
  String courierProposedFirst(String pharmacy) {
    return 'Offered to you first: $pharmacy invited you';
  }

  @override
  String get courierQueenUnlocked => 'Unlocked: no fault last month';

  @override
  String courierQuestionOf(int index, int total) {
    return 'Question $index of $total';
  }

  @override
  String get courierQuiz1 =>
      'The patient wants to pay you the ride in cash. What do you do?';

  @override
  String get courierQuiz1Right => 'I refuse: the pharmacy pays me';

  @override
  String get courierQuiz1Wrong => 'I accept, it’s simpler';

  @override
  String get courierQuiz2 =>
      'The patient asks you to open the parcel. What do you do?';

  @override
  String get courierQuiz2Right =>
      'The parcel stays closed: they open it after handover';

  @override
  String get courierQuiz2Wrong => 'I open it in front of them';

  @override
  String get courierQuiz3 =>
      'The patient can’t find their code. What do you do?';

  @override
  String get courierQuiz3Right =>
      'I hand over nothing without the code: they find it in their app';

  @override
  String get courierQuiz3Wrong => 'I hand over the parcel anyway';

  @override
  String get courierQuizPassed => 'Quiz passed: you know the golden rules.';

  @override
  String get courierQuizRetry =>
      'That’s not the right answer: read the rules again and retry.';

  @override
  String get courierRecommended => 'Recommended';

  @override
  String get courierReminder =>
      'Reminder: the parcel stays closed, you collect nothing from the patient, and the patient gives you the handover code.';

  @override
  String get courierRequestReview => 'Request a review';

  @override
  String get courierResendCode => 'Resend the code';

  @override
  String courierRetake(String item) {
    return 'Retake: $item';
  }

  @override
  String get courierReturnParcel => 'Take the parcel back to the pharmacy';

  @override
  String get courierReviewNotice =>
      'You can ask support for a review. Meanwhile, your chats, Kory and your Honam orders remain available.';

  @override
  String get courierReviewRequested => 'Review requested';

  @override
  String get courierRides => 'Rides';

  @override
  String courierRidesAndDefaults(int rides, int defaults) {
    return '$rides rides delivered · $defaults fault(s)';
  }

  @override
  String courierRidesLeftOf(int left, int total) {
    return '$left rides left of $total';
  }

  @override
  String courierRidesPerMonth(int count) {
    return '$count rides per month';
  }

  @override
  String get courierRule1 => 'The parcel stays closed';

  @override
  String get courierRule1Body =>
      'You see neither the prescription nor the products.';

  @override
  String get courierRule2 => 'You collect nothing from the patient';

  @override
  String get courierRule2Body =>
      'The pharmacy pays you the ride to your Mobile Money account.';

  @override
  String get courierRule3 => 'The code comes from the patient';

  @override
  String get courierRule3Body => 'It shows in their app, at handover.';

  @override
  String get courierRule4 => '3 faults, account suspended';

  @override
  String get courierRule4Body => 'With a possible appeal to support.';

  @override
  String get courierRulesAccepted => 'Golden rules accepted';

  @override
  String get courierSat => 'Sat';

  @override
  String get courierSeeAllPacks => 'See all packs';

  @override
  String get courierSeeDefault => 'See the fault';

  @override
  String get courierSelfieDone => 'Selfie taken';

  @override
  String get courierSendCode => 'Get the code by SMS';

  @override
  String get courierSendInvite => 'Send the invitation';

  @override
  String get courierSentBody =>
      'Support checks your identity within 48 hours. You get a notification as soon as your courier mode is on.';

  @override
  String get courierSentStep1 => 'Sign-up sent';

  @override
  String get courierSentStep2 => 'Identity check';

  @override
  String get courierSentStep3 => 'Courier mode on';

  @override
  String get courierSentStep3Body => 'You go “Available” whenever you want';

  @override
  String get courierShareLink => 'Share my link';

  @override
  String courierShoot(String side) {
    return 'Photograph $side';
  }

  @override
  String courierShotDone(String side) {
    return '$side · taken';
  }

  @override
  String get courierShowOrShare => 'To show, or to share as a link';

  @override
  String get courierSkip => 'Skip';

  @override
  String get courierSlots => 'Time slots';

  @override
  String get courierSmsCode => 'Code received by SMS';

  @override
  String get courierStepBefore => 'Before you start';

  @override
  String get courierStepIdentity => 'Your identity';

  @override
  String courierStepOf(int step, int total) {
    return 'Join Win Pokou · step $step of $total';
  }

  @override
  String get courierStepRules => 'The golden rules';

  @override
  String get courierStepSent => 'Application sent';

  @override
  String get courierStepWallet => 'Where to receive your earnings';

  @override
  String get courierStepZones => 'Your areas and time slots';

  @override
  String get courierSun => 'Sun';

  @override
  String courierSuspendedLead(int count) {
    return 'You received $count confirmed faults. You no longer receive rides.';
  }

  @override
  String get courierSuspendedTitle => 'Courier account suspended';

  @override
  String get courierSuspensionScope =>
      'The suspension only affects courier mode, not your Pokou account.';

  @override
  String courierSwitchTo(String pack, String amount) {
    return 'Switch to $pack · $amount';
  }

  @override
  String get courierTakeSelfie => 'Take a selfie';

  @override
  String get courierThePatient => 'the patient';

  @override
  String get courierThenWinPokou => 'Then, the Win Pokou membership';

  @override
  String get courierThenWinPokouCaption =>
      'Plus a pack of rides, of your choice';

  @override
  String get courierThirdDefault =>
      'At the 3rd confirmed fault, your courier account is suspended.';

  @override
  String get courierThisMonth => 'This month with Pokou';

  @override
  String get courierThu => 'Thu';

  @override
  String get courierToComplete => 'Application to complete';

  @override
  String get courierToPay => 'To pay';

  @override
  String get courierToRedo => 'To redo';

  @override
  String get courierTooYoung => 'Courier mode is not available under 18.';

  @override
  String get courierTransportBikeTitle => 'Bicycle';

  @override
  String get courierTransportMotoTitle => 'Motorbike';

  @override
  String get courierTransportNote =>
      'The rides offered take your means of transport into account. Courier mode is not available under 18.';

  @override
  String get courierTransportWalkTitle => 'On foot';

  @override
  String get courierTrial => 'Trial';

  @override
  String get courierTrialCaption => 'From approval, over one month';

  @override
  String get courierTrialEndTitle => 'Your trial is over';

  @override
  String courierTrialLeft(int left, int total) {
    return 'Trial: $left rides left of $total';
  }

  @override
  String courierTrialLeftAfter(int count) {
    return 'You will have $count trial rides left.';
  }

  @override
  String courierTrialOffered(int count) {
    return '$count free trial rides';
  }

  @override
  String get courierTrialOfferedBody =>
      'No membership or pack, over one month. Your first rides are for orders under 15,000 FCFA.';

  @override
  String courierTrialRides(int count) {
    return '$count free rides';
  }

  @override
  String courierTrialWaiting(int count) {
    return 'Once activated, $count trial rides await you, with no membership or pack.';
  }

  @override
  String courierTtc(String amount) {
    return '$amount incl. VAT';
  }

  @override
  String get courierTue => 'Tue';

  @override
  String get courierUnavailable => 'Unavailable';

  @override
  String get courierUnavailableBody =>
      'You don’t receive rides. Go “Available” when you want to deliver.';

  @override
  String get courierUnderstood => 'Understood';

  @override
  String courierUntil(String when) {
    return 'until $when';
  }

  @override
  String courierUpToKm(String km) {
    return 'up to $km km';
  }

  @override
  String get courierValidateHandover => 'Confirm handover';

  @override
  String get courierWaitingOnSite => 'Waiting on site';

  @override
  String get courierWaitlistHelps =>
      'These sign-ups help Pokou choose the next cities.';

  @override
  String get courierWaitlistJoined => 'You’ll be notified';

  @override
  String get courierWallet => 'Mobile Money account';

  @override
  String courierWalletLabel(String wallet) {
    return 'Mobile Money account $wallet';
  }

  @override
  String get courierWalletNotice =>
      'Pharmacies pay you directly to this Mobile Money account after each delivery. Pokou never touches this money.';

  @override
  String get courierWalletNumber => 'Mobile Money account number';

  @override
  String get courierWalletVerified => 'Number verified by SMS.';

  @override
  String get courierWed => 'Wed';

  @override
  String courierWelcomeBody(String name) {
    return 'Your identity is verified, $name. Your courier mode is on.';
  }

  @override
  String get courierWelcomeTitle => 'Welcome to the couriers';

  @override
  String get courierWhatItCosts => 'What it costs';

  @override
  String get courierWhenAvailable => 'When are you often available?';

  @override
  String courierWriteToPatient(String name) {
    return 'Write to $name';
  }

  @override
  String get courierYouEarn => 'You earn';

  @override
  String get courierYouNeed => 'You need';

  @override
  String get courierYourCode => 'Your code';

  @override
  String courierYourCodeIs(String code) {
    return 'Your code: $code';
  }

  @override
  String get courierYourMessage => 'Your message, editable';

  @override
  String get courierYourReferrals => 'Your referrals';

  @override
  String get courierZones => 'Areas';

  @override
  String get courierZonesAndSlots => 'Areas and time slots';

  @override
  String get courierZonesNotice =>
      'These choices are used to offer you rides. You stay free: only the “Available” button counts.';

  @override
  String get courierZonesTitle => 'Neighbourhoods where you deliver';

  @override
  String get courierRideReleased =>
      'The ride goes back to the pharmacy, which reassigns it. It is not a fault.';

  @override
  String get courierParcelReturned =>
      'Take the closed parcel back to the pharmacy. It is not a fault.';

  @override
  String get courierBecomeHonam => 'Join Win Pokou';

  @override
  String get courierOfferSubtitle => 'Paid for every ride, near you';

  @override
  String get courierLaunchShort => 'Launch · membership offered';

  @override
  String courierTrialRidesLeftShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trial rides left',
      one: '1 trial ride left',
    );
    return '$_temp0';
  }

  @override
  String get courierBannerTitle => 'Earn from 1,000 FCFA per ride';

  @override
  String get courierDiscover => 'Discover';

  @override
  String courierAfterDelivery(String who) {
    return 'Delivered by $who. You too can deliver for Honam whenever you want.';
  }

  @override
  String get courierLearnMore => 'Learn more';

  @override
  String get courierDontPropose => 'Don’t suggest again';

  @override
  String courierByAt(String name, String when) {
    return '$name $when';
  }

  @override
  String get forwardTitle => 'Forward to…';

  @override
  String get forwardLimit => 'Up to 5 chats';

  @override
  String get forwardSearch => 'Search';

  @override
  String get forwardRecent => 'Recent';

  @override
  String get forwardContacts => 'Contacts';

  @override
  String get forwardGroup => 'Group';

  @override
  String get forwardNote =>
      'The message is labelled “Forwarded”. Sent on more than 5 times, it becomes “Forwarded many times”.';

  @override
  String forwardSendTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send to $count chats',
      one: 'Send to 1 chat',
      zero: 'Choose up to 5 chats',
    );
    return '$_temp0';
  }

  @override
  String get forwardMaxReached => '5 chats at most.';

  @override
  String forwardDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Forwarded to $count chats.',
      one: 'Forwarded to 1 chat.',
    );
    return '$_temp0';
  }

  @override
  String forwardPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Could not forward to $count chats.',
      one: 'Could not forward to 1 chat.',
    );
    return '$_temp0';
  }

  @override
  String get forwardedLabel => 'Forwarded';

  @override
  String get forwardedManyLabel => 'Forwarded many times';

  @override
  String get contactAvailable => 'Available';

  @override
  String reportTitle(String name) {
    return 'Report $name';
  }

  @override
  String get reportGroup => 'Report group';

  @override
  String get reportReasonScam => 'Scam or money request';

  @override
  String get reportReasonImpersonation => 'Pretends to be someone else';

  @override
  String get reportReasonSpam => 'Spam or advertising';

  @override
  String get reportReasonShocking => 'Offensive content';

  @override
  String get reportReasonOther => 'Other';

  @override
  String get reportNote =>
      'Your report goes to Pokou support with the reason you chose. Messages are attached only if you tick the box below.';

  @override
  String get reportAttachConsent =>
      'Attach the last 5 messages of this chat to help support check (they are decrypted on your phone and sent to support encrypted)';

  @override
  String get reportAlsoBlock => 'Also block this number';

  @override
  String get reportSend => 'Send report';

  @override
  String get reportSent => 'Report sent. Thank you.';

  @override
  String get reportSentBlocked => 'Report sent, number blocked.';

  @override
  String get reportFailed => 'Report not sent — check your connection.';

  @override
  String get blockedTitle => 'Blocked contacts';

  @override
  String blockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
      zero: 'No one blocked',
    );
    return '$_temp0';
  }

  @override
  String get blockedEmpty => 'You haven\'t blocked anyone.';

  @override
  String get blockedInfo =>
      'A blocked person can\'t call or message you. They no longer see your photo, your “last seen” or your statuses. They aren\'t told.';

  @override
  String get blockedGroupsNote =>
      'Blocking also applies in shared groups: you no longer get their group calls.';

  @override
  String get blockedAdd => 'Block a contact';

  @override
  String get blockedUnblock => 'Unblock';

  @override
  String blockedUnblocked(String name) {
    return '$name is unblocked.';
  }

  @override
  String blockedOn(String date) {
    return 'Blocked on $date';
  }

  @override
  String blockedOnAfterReport(String date) {
    return 'Blocked on $date · after a report';
  }

  @override
  String get unknownSenderTitle => 'This number isn\'t in your contacts';

  @override
  String get unknownSenderBody =>
      'The name shown is chosen by the sender: it isn\'t verified. Pokou will never ask for your secret code or for money.';

  @override
  String get unknownSenderSubtitle => 'Not in your contacts';

  @override
  String get unknownSenderBlock => 'Block';

  @override
  String get unknownSenderReport => 'Report';

  @override
  String get unknownSenderAdd => 'Add';

  @override
  String get secretCodeAlertTitle => 'This message asks for a secret code.';

  @override
  String get secretCodeAlertBody => 'Never give it, not even to an agent.';

  @override
  String convEditWindow(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'For $minutes minutes after sending',
      one: 'For 1 minute after sending',
    );
    return '$_temp0';
  }

  @override
  String get messageInfoTitle => 'Message info';

  @override
  String messageInfoSentAt(String time) {
    return 'Sent $time';
  }

  @override
  String messageInfoDeliveredAt(String time) {
    return 'Delivered $time';
  }

  @override
  String messageInfoReadAt(String time) {
    return 'Read $time';
  }

  @override
  String get messageInfoSentOnly => 'Sent';

  @override
  String attachTo(String name) {
    return 'Attach to $name';
  }

  @override
  String get attachGallery => 'Gallery';

  @override
  String get attachCamera => 'Camera';

  @override
  String get attachPoll => 'Poll';

  @override
  String get attachKory => 'Kory pot';

  @override
  String get attachKoryGroupsOnly =>
      'The pot can only be created inside a group.';

  @override
  String get chatsMenuDirectChat => 'One-to-one chat';

  @override
  String get chatsMenuGroupChat => 'Group';

  @override
  String get chatsPinHint => 'Up to three pinned chats';

  @override
  String get chatsAddFavorite => 'Add to favourites';

  @override
  String get chatsRemoveFavorite => 'Remove from favourites';

  @override
  String get chatsFavoriteHint => 'Find it again in the “Favourites” filter';

  @override
  String get chatsArchiveHint => 'It leaves the list without being deleted';

  @override
  String get archivedScreenTitle => 'Archived';

  @override
  String archivedScreenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chats',
      one: '1 chat',
      zero: 'No chats',
    );
    return '$_temp0';
  }

  @override
  String get archivedScreenNote =>
      'An archived chat stays here when a message arrives. Its content and proof mode don\'t change.';

  @override
  String get archivedScreenHelpTitle => 'Long-press a chat';

  @override
  String get archivedScreenUnarchive => 'Unarchive';

  @override
  String get archivedScreenAddFavorite => 'Add to favourites';

  @override
  String get archivedScreenEmpty => 'No archived chats.';

  @override
  String get callGroupTitle => 'Group call';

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
    return '$name is speaking';
  }

  @override
  String get callPoorNetwork => 'Weak network. The call goes on.';

  @override
  String callPoorNetworkVideoPaused(String name) {
    return 'Weak network. $name\'s video is paused, the call continues as audio.';
  }

  @override
  String get callMinimize => 'Minimise';

  @override
  String get callFlipShort => 'Flip';

  @override
  String get callVideoShort => 'Video';

  @override
  String get callQuit => 'Leave';

  @override
  String get callHangUpShort => 'Hang up';

  @override
  String get callIncomingAudioTitle => 'Incoming voice call';

  @override
  String get callIncomingVideoTitle => 'Incoming video call';

  @override
  String get callIncomingPokouAudio => 'Pokou · voice call';

  @override
  String get callIncomingPokouVideo => 'Pokou · video call';

  @override
  String get callReplyWithMessage => 'Reply with a message';

  @override
  String get callReplyCallBack => 'I\'ll call you back';

  @override
  String get callReplyCantTalk => 'I can\'t talk now';

  @override
  String get callReplyWriteMe => 'Text me';

  @override
  String get callReplyFailed => 'Message not sent — the call was declined.';

  @override
  String get callDecline => 'Decline';

  @override
  String get callAccept => 'Accept';

  @override
  String get callsSearchHint => 'Search a name';

  @override
  String get callsIncoming => 'Incoming';

  @override
  String get callsOutgoing => 'Outgoing';

  @override
  String get callsGroupAudio => 'Group voice';

  @override
  String get callsGroupVideo => 'Group video';

  @override
  String callsPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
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
      'No connection. Your messages will go out as soon as the network is back.';

  @override
  String get groupInfoTitle => 'Group info';

  @override
  String groupInfoSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Group · $count members',
      one: 'Group · 1 member',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAudio => 'Audio';

  @override
  String get groupInfoVideo => 'Video';

  @override
  String get groupInfoAdd => 'Add';

  @override
  String get groupInfoProofOn => 'Proof mode: on';

  @override
  String get groupInfoProofOff => 'Proof mode: off';

  @override
  String get groupInfoProofHint =>
      'Any member holding the badge can turn it on';

  @override
  String get groupInfoProofEnable => 'Turn on';

  @override
  String get groupInfoProofDisable => 'Turn off';

  @override
  String get groupInfoInviteHint => 'Revocable at any time, admins only';

  @override
  String groupInfoMessage(String name) {
    return 'Message $name';
  }

  @override
  String get groupSettingsMembers => 'Members';

  @override
  String get groupSettingsAdmins => 'Admins';

  @override
  String get groupSettingsMe => 'you';

  @override
  String get groupSettingsProof => 'Proof mode';

  @override
  String get groupSettingsProofOn => 'On';

  @override
  String get groupSettingsProofOff => 'Off';

  @override
  String groupKoryOngoing(String title) {
    return 'Pot in progress · $title';
  }

  @override
  String groupKoryProgress(String collected, String goal) {
    return '$collected of $goal FCFA';
  }

  @override
  String groupKoryCollected(String collected) {
    return '$collected FCFA confirmed';
  }

  @override
  String groupKoryCloses(String date) {
    return 'closes $date';
  }

  @override
  String get contactNotifications => 'Notifications';

  @override
  String get contactNotificationsOn => 'On';

  @override
  String get contactNotificationsMuted => 'Muted';

  @override
  String get contactInfoTitle => 'Contact info';

  @override
  String get composerWriteHint => 'Write a message…';

  @override
  String newChatOnPokouCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts on Pokou',
      one: '1 contact on Pokou',
      zero: 'No contacts on Pokou',
    );
    return '$_temp0';
  }

  @override
  String get newChatNewGroupHint => 'Bring your people into one chat';

  @override
  String get newChatInviteRow => 'Invite to Pokou';

  @override
  String get newChatInviteRowHint => 'Share an invite link';

  @override
  String get newChatOnPokouSection => 'Contacts on Pokou';

  @override
  String get mentionPickerTitle => 'Mention';

  @override
  String statusReplyCardTitle(String name) {
    return '$name · Status';
  }

  @override
  String get statusReplyCardMine => 'Your status';

  @override
  String get statusReplyUnavailable =>
      'This status has expired or been deleted.';

  @override
  String statusReplyNotice(String name) {
    return 'Your reply to $name\'s status arrived here, in private. Other contacts don\'t see it.';
  }

  @override
  String get proofEditNote =>
      'Proof mode is on. The original version of your message will stay visible to both of you, with the time of the edit.';

  @override
  String get pollKindSingle => 'Poll · single choice';

  @override
  String get pollKindMultiple => 'Poll · multiple choice';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes',
      one: '1 vote',
      zero: 'No votes',
    );
    return '$_temp0';
  }

  @override
  String get pollSeeVotes => 'See votes';

  @override
  String get pollVoterUnknown => 'A member';

  @override
  String get searchScopeAll => 'All';

  @override
  String get searchScopeChats => 'Chats';

  @override
  String get searchScopeMessages => 'Messages';

  @override
  String get searchScopePhotos => 'Photos';

  @override
  String get searchScopeLinks => 'Links';

  @override
  String get searchChatsSection => 'Chats';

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
    return 'Links · $count';
  }

  @override
  String searchLastMessage(String text) {
    return 'Last message: $text';
  }

  @override
  String get viewerReply => 'Reply';

  @override
  String get viewerForward => 'Forward';

  @override
  String get viewerSave => 'Save';

  @override
  String get viewerReact => 'React';

  @override
  String viewerSubtitle(String place, String when) {
    return '$place · $when';
  }

  @override
  String composerSendTo(String name) {
    return 'Send to $name';
  }

  @override
  String get composerCompressedNote =>
      'Photos are compressed to save your data.';

  @override
  String groupMembersChosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members chosen',
      one: '1 member chosen',
      zero: 'No members chosen',
    );
    return '$_temp0';
  }

  @override
  String groupMembersSection(int count) {
    return 'Members · $count';
  }

  @override
  String get groupNewAdminsOnly => 'Only admins edit the group';

  @override
  String get groupNewAdminsOnlyHint => 'Name, photo and description';

  @override
  String get groupNewInviteHint => 'Revocable at any time';

  @override
  String get groupNewFootnote =>
      'You manage the group and can appoint other admins. Each member is told they were added.';

  @override
  String get groupNewCreate => 'Create group';

  @override
  String get groupNoPokouContacts =>
      'None of your contacts is on Pokou yet. Invite them to create a group.';

  @override
  String get groupCreateSettingsFailed =>
      'Group created. The photo or a setting could not be applied: try again from Group info.';

  @override
  String get newChatNotOnPokou => 'Not on Pokou yet';

  @override
  String reportGroupNamed(String name) {
    return 'Report $name';
  }

  @override
  String get groupLeaveLot1Note =>
      'Leaving the group keeps your messages with the other members. Admins are notified.';

  @override
  String get offiChatPatientSubtitle => 'Patient · order conversation';

  @override
  String offiChatPatientNotice(String patient) {
    return 'Conversation between the pharmacy and $patient. The courier does not see it. Numbers stay hidden.';
  }

  @override
  String offiChatWithPatient(String patient) {
    return 'Write to $patient';
  }

  @override
  String offiPatientWriteToCourier(String courier) {
    return 'Write to $courier';
  }

  @override
  String get assimeFilters => 'Filters';

  @override
  String assimeFiltersCount(int count) {
    return 'Filters · $count';
  }

  @override
  String get assimeFiltersClear => 'Clear';

  @override
  String get assimeFilterCategory => 'Category';

  @override
  String get assimeFilterPrice => 'Price';

  @override
  String get assimeFilterMin => 'Minimum';

  @override
  String get assimeFilterMax => 'Maximum';

  @override
  String get assimeFilterCondition => 'Condition';

  @override
  String get assimeConditionNew => 'New';

  @override
  String get assimeConditionVeryGood => 'Very good condition';

  @override
  String get assimeConditionGood => 'Good condition';

  @override
  String get assimeConditionToRepair => 'Needs repair';

  @override
  String get assimeFilterPublished => 'Posted';

  @override
  String get assimeFilterPublishedAny => 'Any time';

  @override
  String assimeFilterPublishedDays(int days) {
    return 'Less than $days days ago';
  }

  @override
  String get assimeFilterCertified => 'Certified sellers only';

  @override
  String get assimeFilterCertifiedSub => 'Pokou certified or Pro badge';

  @override
  String get assimeFilterApply => 'See listings';

  @override
  String assimeResultsCount(int count) {
    return '$count listings';
  }

  @override
  String get assimeSortRecent => 'Most recent';

  @override
  String get assimeSortPriceAsc => 'Price: low to high';

  @override
  String get assimeSortPriceDesc => 'Price: high to low';

  @override
  String get assimeReportListing => 'Report this listing';

  @override
  String get assimeReportScam => 'Scam or payment asked in advance';

  @override
  String get assimeReportForbidden => 'Prohibited item';

  @override
  String get assimeReportForbiddenSub => 'Medicine, weapon, protected animal…';

  @override
  String get assimeReportCounterfeit => 'Counterfeit';

  @override
  String get assimeReportMisleading => 'Misleading or already sold';

  @override
  String get assimeReportOther => 'Other';

  @override
  String get assimeReportNote =>
      'The seller is not told about your report. A listing reported several times is hidden until it is reviewed.';

  @override
  String get assimeReportSend => 'Send report';

  @override
  String get assimeReportSent =>
      'Thanks, your report has been sent to the Pokou team.';

  @override
  String get assimeShareTitle => 'Share this listing';

  @override
  String get assimeShareChat => 'A chat';

  @override
  String get assimeShareCopy => 'Copy link';

  @override
  String get assimeShareOther => 'Other apps';

  @override
  String get assimeShareCopied => 'Copied';

  @override
  String assimeShareSent(String name) {
    return 'Listing sent to $name';
  }

  @override
  String get assimeShareNote =>
      'Outside Pokou, the link only opens a limited preview: photo, title, price and area. To write to the seller, you need Pokou.';

  @override
  String assimeShareText(String name, String price, String link) {
    return '$name · $price on Assimé, Pokou\'s classifieds: $link';
  }

  @override
  String get assimeShareNoContact => 'No contacts on Pokou yet.';

  @override
  String get assimePreviewTitle => 'Preview';

  @override
  String assimePublishStep(int step) {
    return 'Post a listing · step $step of 3';
  }

  @override
  String get assimePreviewWhat => 'What buyers will see.';

  @override
  String get assimePreviewExpiry =>
      'Online for 30 days, then the listing expires; you can renew it.';

  @override
  String get assimePreviewPledge =>
      'My listing contains no medicine, weapon, counterfeit or protected animal.';

  @override
  String get assimePreviewBoost => 'Promote';

  @override
  String get assimePreviewBoostSub =>
      'From 600 FCFA for 3 days, at the top of results. You choose after posting.';

  @override
  String get assimePublishListing => 'Post the listing';

  @override
  String get assimeSeePreview => 'See preview';

  @override
  String get assimeNegotiable => 'Price negotiable';

  @override
  String get assimeNegotiableSub => 'The price shows “negotiable”';

  @override
  String get assimeNegotiableTag => 'negotiable';

  @override
  String get assimeForbiddenTitle => 'Medicines are not sold on Assimé';

  @override
  String get assimeForbiddenBody =>
      'For a medicine, use Honam: a pharmacy sends you a quote and a courier delivers it.';

  @override
  String get assimeGoHonam => 'Go to Honam';

  @override
  String get assimeAlsoForbidden => 'Also prohibited on Assimé';

  @override
  String get assimeForbiddenWeapons => 'Weapons and ammunition';

  @override
  String get assimeForbiddenCounterfeit => 'Counterfeits';

  @override
  String get assimeForbiddenAnimals => 'Protected animals';

  @override
  String get assimeChangeItem => 'Change item';

  @override
  String assimeReviewsTitle(String name) {
    return 'Reviews of $name';
  }

  @override
  String assimeReviewsCount(int count) {
    return '$count rated sales';
  }

  @override
  String assimeReviewReplyFrom(String name) {
    return 'Reply from $name: ';
  }

  @override
  String get assimeReportReview => 'Report a review';

  @override
  String get assimeReviewReported => 'Review reported to the Pokou team.';

  @override
  String get assimeSeeReviews => 'See reviews';

  @override
  String get assimeNoReviews =>
      'No reviews yet. Only the buyer of a sale confirmed by the seller can rate.';

  @override
  String get assimeReplyAction => 'Reply';

  @override
  String get assimeReplyHint => 'Your reply, visible to everyone';

  @override
  String get assimeContactSeller => 'Contact the seller';

  @override
  String get assimeNoPaymentNotice =>
      'Pokou takes no payment on Assimé. See the item before paying, in a public place.';

  @override
  String assimeSellerListings(int count) {
    return '$count listings';
  }

  @override
  String assimeRateInvite(String seller, String price) {
    return '$seller says you bought this item for $price.';
  }

  @override
  String get assimeMyListings => 'My listings';

  @override
  String assimeMyListingsSub(String name, int count) {
    return '$name · $count listings';
  }

  @override
  String assimeTabOnline(int count) {
    return 'Online · $count';
  }

  @override
  String assimeTabSold(int count) {
    return 'Sold · $count';
  }

  @override
  String assimeTabExpired(int count) {
    return 'Expired · $count';
  }

  @override
  String assimeBadgeSponsored(int days) {
    return 'Sponsored · $days d';
  }

  @override
  String assimeBadgeExpiresIn(int days) {
    return 'Expires in $days days';
  }

  @override
  String get assimeBadgeOnline => 'Online';

  @override
  String get assimeBadgeExpired => 'Expired';

  @override
  String get assimeBadgeSold => 'Sold';

  @override
  String assimeStatsLine(int views, int favorites, int messages) {
    return '$views views · $favorites favourites · $messages messages';
  }

  @override
  String get assimeMarkSold => 'Mark as sold';

  @override
  String get assimeRenew => 'Renew';

  @override
  String get assimeRenewed => 'Listing renewed for 30 days.';

  @override
  String get assimePromote => 'Promote';

  @override
  String get assimeStatsPrivate =>
      'Views and favourites are visible only to you.';

  @override
  String get assimePublishCta => 'Post a listing';

  @override
  String get assimeNoneInTab => 'Nothing here yet.';

  @override
  String get assimeDeleteTitle => 'Delete this listing?';

  @override
  String get assimeDeleteNotSelling => 'I’m no longer selling it';

  @override
  String get assimeDeleteSoldPokou => 'Sold on Pokou';

  @override
  String get assimeDeleteSoldPokouSub => 'Choose the buyer so they can rate';

  @override
  String get assimeDeleteSoldElsewhere => 'Sold elsewhere';

  @override
  String get assimeDeleteNote =>
      'Related chats stay in your Chats. This cannot be undone.';

  @override
  String get assimeDeleteAction => 'Delete listing';

  @override
  String get assimeEditTitle => 'Edit listing';

  @override
  String get assimeSaveChanges => 'Save changes';

  @override
  String get assimeTitleLabel => 'Title';

  @override
  String get assimeAreaLabel => 'City and area';

  @override
  String get assimeSavedSearches => 'Saved searches';

  @override
  String get assimeFavoriteListings => 'Favourite listings';

  @override
  String assimeAlertFound(int count) {
    return '$count listings found';
  }

  @override
  String get assimeAlertPaused => 'Alert off';

  @override
  String get assimeWhyPrivacy =>
      'Pokou never reads your messages or statuses to choose ads. At most one sponsored status every 5 statuses.';

  @override
  String get assimeHideListing => 'Hide this listing';

  @override
  String get assimeHideSeller => 'Stop seeing this seller’s listings';

  @override
  String get assimeHidden => 'Listing hidden.';

  @override
  String get assimeSellerHidden =>
      'You won’t see this seller’s listings any more.';

  @override
  String get assimeProfileTitle => 'Profile';

  @override
  String assimePrivateSince(String date) {
    return 'Private seller · on Pokou since $date';
  }

  @override
  String assimeProSince(String date) {
    return 'Pro seller · on Pokou since $date';
  }

  @override
  String assimeRatedSales(int count) {
    return '$count rated sales';
  }

  @override
  String get assimeMessage => 'Message';

  @override
  String get assimeReport => 'Report';

  @override
  String assimeListingsOf(String name, int count) {
    return '$name’s listings · $count';
  }

  @override
  String get assimeBadgeNote =>
      'The badge shows a name verified by Pokou certified. A private seller has no Pro badge.';

  @override
  String get assimeBoostRunning => 'Promotion running';

  @override
  String get assimeBoostEnded => 'Promotion ended';

  @override
  String assimeBoostSub(String name, int days) {
    return '$name · $days days';
  }

  @override
  String assimeBoostDayOf(int day, int total) {
    return 'Day $day of $total';
  }

  @override
  String assimeBoostEnds(String date) {
    return 'ends $date';
  }

  @override
  String get assimeViewsResults => 'Views in results';

  @override
  String get assimeViewsStatus => 'Views in status';

  @override
  String get assimeOpens => '“See listing”';

  @override
  String get assimeMessagesReceived => 'Messages received';

  @override
  String assimeMessagesBefore(int count) {
    return 'vs $count before';
  }

  @override
  String get assimeViewsPerDay => 'Views per day';

  @override
  String get assimeLegendResults => 'Results';

  @override
  String get assimeLegendStatus => 'Statuses';

  @override
  String get assimeBoostNote =>
      'Only you can see these figures. No automatic renewal: you’ll choose at the end.';

  @override
  String get assimeSeeListing => 'See listing';

  @override
  String get assimeBeforeBuying => 'Before you buy';

  @override
  String get assimeTipPublicPlace =>
      'Meet the seller in a public place, during the day.';

  @override
  String get assimeTipNoAdvance => 'Never pay in advance: see the item first.';

  @override
  String get assimeTipNoCode =>
      'Pokou takes no payment and will never ask for your PIN.';

  @override
  String get assimeNumberHidden => 'Your number is not shown to the seller.';

  @override
  String get assimeQuickPhotos => 'More photos?';

  @override
  String get assimeQuickAvailable => 'Still available?';

  @override
  String get assimeQuickNegotiable => 'Is the price negotiable?';

  @override
  String get assimeSee => 'See';

  @override
  String assimePromoteDays(int days) {
    return '$days days';
  }

  @override
  String get assimePromoteTop =>
      'At the top of its category’s results, in its city';

  @override
  String get assimePromoteStatus =>
      'A spot among the statuses of buyers in its city';

  @override
  String get assimePromoteCheaper =>
      'Cheaper per day · paid badge required for statuses';

  @override
  String get assimePromoteTtc =>
      'Prices include tax. Your listing is labelled “Sponsored”. No automatic renewal.';

  @override
  String get assimePromoteStart => 'Start';

  @override
  String get assimePromoteStartNow => 'Once confirmed';

  @override
  String get assimePromoteEnd => 'End';

  @override
  String get assimePromotePayment => 'Payment';

  @override
  String get assimePromotePaymentMm => 'Mobile Money';

  @override
  String get assimePromoteModeration =>
      'The status spot is checked by moderation before it is shown. A prohibited category can never be promoted.';

  @override
  String assimePromotePay(String amount) {
    return 'Pay $amount FCFA';
  }

  @override
  String get assimeAdAssime => 'Assimé listing';

  @override
  String get assimeWrite => 'Write';

  @override
  String get assimeNextHint => 'Tap on the right to go to the next status.';

  @override
  String get assimeCover => 'Cover';

  @override
  String get assimeAddPhotoShort => 'Add';

  @override
  String assimePhotosHint(int count) {
    return '$count photos of 5. The first is the cover. More photos can be sent in the chat with the buyer.';
  }

  @override
  String get assimeNumberNeverShown =>
      'Your number is never shown: buyers write to you on Pokou.';

  @override
  String get assimeContinue => 'Continue';

  @override
  String get assimeStep1Title => 'Photos and category';

  @override
  String get assimeStep2Title => 'Price, condition and place';

  @override
  String get assimeToday => 'today';

  @override
  String get assimeYesterday => 'yesterday';

  @override
  String get assimeNearYou => 'Near you';

  @override
  String get assimeSoldBadge => 'Sold';

  @override
  String get courierInviteCardLabel => 'Honam courier invitation';

  @override
  String courierInviteCardTitle(String name) {
    return '$name invites you to deliver for Honam';
  }

  @override
  String courierInviteCardTitleMine(String name) {
    return 'You invite $name to deliver for Honam';
  }

  @override
  String courierInviteCardCode(String code) {
    return 'code $code';
  }

  @override
  String get courierInviteSeeOffer => 'See the offer';

  @override
  String courierInviteHello(String name) {
    return 'Hi $name!';
  }

  @override
  String get courierInviteHelloAll => 'Hi!';

  @override
  String courierInviteBody(String amount, String code) {
    return 'I deliver for Honam with Pokou: $amount per ride, close to home, whenever you want. Join me with my code $code.';
  }

  @override
  String courierInviteBodyNoPrice(String code) {
    return 'I deliver for Honam with Pokou: paid for every ride, close to home, whenever you want. Join me with my code $code.';
  }

  @override
  String courierInviteFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations were not sent. Try again.',
      one: 'One invitation was not sent. Try again.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations sent',
      one: 'Invitation sent',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSendTo(String name) {
    return 'Send to $name';
  }

  @override
  String courierInviteSendToCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Send to $count contacts',
      one: 'Send to 1 contact',
    );
    return '$_temp0';
  }

  @override
  String get courierInviteSearch => 'Search for a contact';

  @override
  String get courierInviteOnPokou => 'On Pokou';

  @override
  String get courierInviteBySms => 'Not on Pokou yet · invitation by SMS';

  @override
  String get courierInviteNoContact =>
      'No contact found. With no contact ticked, your message goes through your phone’s share menu.';

  @override
  String get courierInviteCardAdded =>
      'The “Join Win Pokou” card is added to the message.';

  @override
  String courierInviteFriendNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You get $count free rides when your friend completes their first delivery. The invitation only goes to people aged 18 and over, in a city where Honam is open.',
      one:
          'You get 1 free ride when your friend completes their first delivery. The invitation only goes to people aged 18 and over, in a city where Honam is open.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteCodeApplied(String code) {
    return 'Code $code applied';
  }

  @override
  String get courierInviteNeeds =>
      'You need to be 18 or over, with an ID document, a smartphone and a Mobile Money account. A motorbike, a bike, or your feet for nearby rides.';

  @override
  String get courierInviteTrialCaption =>
      'As soon as your registration is approved, with no membership or pack';

  @override
  String get courierInviteSimpleRides => 'Simple first rides';

  @override
  String get courierInviteSimpleRidesCaption =>
      'Orders under 15,000 FCFA, while you find your bearings';

  @override
  String courierInviteRecommended(String name) {
    return '$name recommended you';
  }

  @override
  String courierInviteRecommendedCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'They get $count free rides when you complete your first delivery',
      one: 'They get 1 free ride when you complete your first delivery',
    );
    return '$_temp0';
  }

  @override
  String get officineRegEntryTitle => 'List my pharmacy';

  @override
  String get officineRegEntrySubtitle =>
      'Receive prescriptions from nearby patients';

  @override
  String get officineRegEntryPending => 'Application under review';

  @override
  String get officineRegEntryRejected =>
      'Application not accepted: correct it and send it again';

  @override
  String officineRegStep(int step) {
    return 'Step $step of 3';
  }

  @override
  String get officineRegInfoTitle => 'List your pharmacy';

  @override
  String get officineRegName => 'Pharmacy name';

  @override
  String get officineRegAddress => 'Address';

  @override
  String get officineRegLicense => 'Practice licence no.';

  @override
  String get officineRegLicenseHint => 'As shown on the official order';

  @override
  String get officineRegWallet => 'Receiving Mobile Money account';

  @override
  String get officineRegWalletHint => 'Mobile money number';

  @override
  String get officineRegWalletHelp =>
      'Patients pay you on this number. It must be in the pharmacy’s name.';

  @override
  String get officineRegAuthorization => 'Opening authorisation';

  @override
  String get officineRegAuthorizationHint => 'Photo or PDF';

  @override
  String get officineRegAuthorizationAdded => 'Added';

  @override
  String get officineRegMobilePaymentNote =>
      'Honam is reserved for pharmacies that accept mobile payment.';

  @override
  String get officineRegContinue => 'Continue';

  @override
  String officineRegRejected(String reason) {
    return 'Application not accepted: $reason';
  }

  @override
  String get officineRegPlanTitle => 'Choose your plan';

  @override
  String get officineRegPerMonth => 'per month';

  @override
  String officineRegAmountHt(String amount) {
    return '$amount excl. VAT';
  }

  @override
  String officineRegWetriCaption(String ttc, int vat) {
    return '$ttc incl. VAT per month, $vat% VAT';
  }

  @override
  String officineRegEpeCaption(String instead, String ttc) {
    return 'instead of $instead, that is $ttc incl. VAT per year';
  }

  @override
  String get officineRegBenefitVisible =>
      'Your pharmacy visible to nearby patients';

  @override
  String get officineRegBenefitPrescriptions =>
      'Prescriptions and quotes on your phone';

  @override
  String get officineRegBenefitCouriers => 'Honam couriers in your area';

  @override
  String get officineRegBenefitInvoices => 'Invoices for your accounts';

  @override
  String get officineRegNoPaymentYet =>
      'No payment before your pharmacy is verified. You then pay on pokou.app: mobile money or card.';

  @override
  String get officineRegSend => 'Send for verification';

  @override
  String get officineRegPendingTitle => 'Verification in progress';

  @override
  String officineRegPendingText(int hours) {
    return 'Pokou support checks your authorisation and your Mobile Money account within $hours h. You get a notification as soon as a decision is made.';
  }

  @override
  String get officineRegStepSent => 'Application sent';

  @override
  String officineRegToday(String time) {
    return 'Today, $time';
  }

  @override
  String officineRegOn(String date, String time) {
    return 'On $date at $time';
  }

  @override
  String get officineRegStepReview => 'Verification by support';

  @override
  String officineRegDueBy(String date, String time) {
    return 'By $date at $time at the latest';
  }

  @override
  String officineRegStepPayment(String plan) {
    return '$plan payment, then opening';
  }

  @override
  String officineRegPaymentAmount(String amount) {
    return '$amount incl. VAT';
  }

  @override
  String get officineRegPrepareNote =>
      'In the meantime, get your counter ready: the QR poster and the list of your usual delivery riders.';

  @override
  String get officineRegDone => 'Done';

  @override
  String get officineRegPickPhoto => 'Choose a photo';

  @override
  String get officineRegPickPdf => 'Choose a PDF';

  @override
  String get groupPollSendFailed => 'Poll not sent — try again.';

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
    return '$patient’s order · $address · $distance km';
  }

  @override
  String officineDispatchNoAnswer(String name, int minutes) {
    return '$name didn’t answer within $minutes min';
  }

  @override
  String officineDispatchNoAnswerMany(int count, int minutes) {
    return '$count regular couriers didn’t answer within $minutes min';
  }

  @override
  String officineDispatchAvailableAround(int count, String area) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count available around $area',
      one: '1 available around $area',
      zero: 'None available around $area',
    );
    return '$_temp0';
  }

  @override
  String officineDispatchAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count available in the area',
      one: '1 available in the area',
      zero: 'None available in the area',
    );
    return '$_temp0';
  }

  @override
  String get officineDispatchCancel => 'Cancel the request';

  @override
  String get officineDispatchCancelTitle => 'Cancel the courier request?';

  @override
  String get officineDispatchCancelBody =>
      'The delivery will no longer be offered to couriers. You can restart the search or offer pickup at the pharmacy.';

  @override
  String get officineDispatchKeep => 'Keep searching';

  @override
  String get officineDispatchCancelledTitle => 'Request cancelled';

  @override
  String get officineDispatchCancelledBody =>
      'The delivery is no longer offered to couriers.';

  @override
  String get officineDispatchRelaunch => 'Restart the search';

  @override
  String get officineDispatchRelaunched => 'Search restarted';

  @override
  String officineDispatchWiden(String km) {
    return 'Widen the area to $km km';
  }

  @override
  String officineDispatchWidened(String km) {
    return 'Area widened to $km km';
  }

  @override
  String officineDispatchPickupProposed(String patient) {
    return 'Pickup offered to $patient. The courier search is paused until they answer.';
  }

  @override
  String officineDispatchPickupAccepted(String patient) {
    return '$patient accepted';
  }

  @override
  String get officineDispatchPickupTitle => 'Pickup at the pharmacy';

  @override
  String officineDispatchPickupBody(String patient) {
    return '$patient is coming to collect the order at the counter. Ask for the 6-digit handover code.';
  }

  @override
  String get officineDispatchPickupCode => 'Handover code';

  @override
  String get officineDispatchPickupHandOver => 'Hand over the order';

  @override
  String get officineDispatchPickupDone => 'Order handed over at the counter';

  @override
  String officineDispatchPickupRefund(String amount) {
    return 'Refund the $amount delivery fee to the number that paid, within 2 hours.';
  }

  @override
  String get officineDispatchPickupRefundAction => 'Refund the delivery';

  @override
  String officineDispatchChatNotice(String patient) {
    return 'Chat linked to $patient’s delivery. It closes 24 hours after delivery. Numbers stay hidden.';
  }

  @override
  String get officineDispatchChatClosed =>
      'This chat closed 24 hours after delivery.';

  @override
  String get officineDispatchChatRead => 'Read';

  @override
  String officineDispatchCall(String name) {
    return 'Call $name';
  }

  @override
  String officineDispatchDefectNoteDelivered(String courier) {
    return '$courier is notified and can dispute within 48 hours. At the 3rd confirmed fault, the courier account is suspended.';
  }

  @override
  String officineDispatchDefectNoteOngoing(String courier) {
    return '$courier is notified and can dispute within 48 hours. The order goes back to “ready” for another courier. At the 3rd confirmed fault, the courier account is suspended.';
  }

  @override
  String get officineAccountNextDuty => 'Next on-duty day';

  @override
  String get officineAccountNextDutyNone => 'Not set';

  @override
  String get officineAccountChooseDate => 'Choose the date';

  @override
  String get officineAccountClearDuty => 'Clear the date';

  @override
  String get officineAccountCounterPhones => 'Counter phones';

  @override
  String get officineAccountRing => 'Ring for every prescription';

  @override
  String get officineAccountRingHint => 'On this phone';

  @override
  String get officineAccountClose => 'Close temporarily';

  @override
  String get officineAccountCloseHint => 'Patients no longer see you';

  @override
  String get officineAccountCloseTitle => 'Close the pharmacy temporarily?';

  @override
  String get officineAccountCloseBody =>
      'Your pharmacy disappears from the directory and receives no prescriptions until you reopen it. Ongoing orders continue.';

  @override
  String get officineAccountCloseYes => 'Close';

  @override
  String get officineAccountLogout => 'Sign out of this phone';

  @override
  String get officineAccountLogoutTitle => 'Sign out of this phone?';

  @override
  String get officineAccountLogoutBody =>
      'This phone will no longer have access to the pharmacy space. The head pharmacist can add it again.';

  @override
  String get officineAccountInfoTitle => 'Pharmacy details';

  @override
  String get officineAccountAddress => 'Address';

  @override
  String get officineAccountPhone => 'Pharmacy phone';

  @override
  String get officineAccountNameNote =>
      'The pharmacy name can only be changed with the Pokou team.';

  @override
  String get officineAccountSave => 'Save';

  @override
  String get officineAccountSaved => 'Saved';

  @override
  String get officineAccountHoursHint => 'Mon–Sat, 8am–9pm';

  @override
  String get officineAccountWalletTitle =>
      'Change the receiving Mobile Money account';

  @override
  String get officineAccountWalletBody =>
      'The new number must be in the pharmacy’s name. The Pokou team verifies it; until then, patients pay to the current Mobile Money account.';

  @override
  String officineAccountWalletPending(String phone) {
    return 'New Mobile Money account being verified: $phone';
  }

  @override
  String officineAccountWalletName(String phone) {
    return '$phone · in the pharmacy’s name';
  }

  @override
  String get officineAccountTitulaireOnly =>
      'Only the head pharmacist can make this change.';

  @override
  String get officineAccountPhonesNote =>
      'Each counter phone receives prescriptions and handles orders. Numbers stay hidden.';

  @override
  String get officineAccountAddPhone => 'Add a phone';

  @override
  String get officineAccountAddPhoneHint => 'The number of a Pokou account';

  @override
  String get officineAccountAdd => 'Add';

  @override
  String get officineAccountRemovePhone => 'Remove this phone';

  @override
  String get officineAccountThisPhone => 'This phone';

  @override
  String get officineAccountTitulaire => 'Head pharmacist';

  @override
  String get officineAccountCollaborator => 'Team member';

  @override
  String get messageReadMore => 'Read more';

  @override
  String get callsOngoingSection => 'ONGOING';

  @override
  String callsInCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people in the call',
      one: 'One person in the call',
    );
    return '$_temp0';
  }

  @override
  String get callsYouAreIn => 'You are in this call';

  @override
  String get tagBusiness => 'Business';

  @override
  String get tagSupplier => 'Supplier';

  @override
  String get tagClient => 'Customer';

  @override
  String get tagBoss => 'Boss';

  @override
  String get tagFriend => 'Friend';

  @override
  String get msgPinAction => 'Pin';

  @override
  String get msgPinUnpin => 'Unpin';

  @override
  String get msgPinDurationTitle => 'How long should this message stay pinned?';

  @override
  String get msgPinDurationHint =>
      'Everyone in the chat will see it at the top. You can unpin it at any time.';

  @override
  String get msgPin24h => '24 hours';

  @override
  String get msgPin7d => '7 days';

  @override
  String get msgPin30d => '30 days';

  @override
  String get msgPinReplaceNote =>
      'Three messages are already pinned: the oldest one will be replaced.';

  @override
  String get msgPinDone => 'Message pinned';

  @override
  String get msgPinRemoved => 'Message unpinned';

  @override
  String get msgPinFailed =>
      'Couldn\'t update the pin. Check your connection and try again.';

  @override
  String get msgPinForbidden => 'In this group, only admins can pin messages.';

  @override
  String get msgPinBannerLabel => 'Pinned message';

  @override
  String msgPinCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get msgStarAction => 'Star';

  @override
  String get msgStarRemove => 'Unstar';

  @override
  String get msgStarTitle => 'Starred messages';

  @override
  String get msgStarEmpty =>
      'No starred messages yet. Long-press a message and choose \"Star\" to find it here.';

  @override
  String get msgStarOnlyHere => 'Only visible on this phone.';

  @override
  String get msgStarA11y => 'Starred';

  @override
  String msgStarFrom(String author, String conversation) {
    return '$author · $conversation';
  }

  @override
  String get locOffTitle => 'Turn on location';

  @override
  String get locOffBody =>
      'Your phone’s location is off. Turn it on to fill in your area automatically.';

  @override
  String get locDeniedTitle => 'Allow location';

  @override
  String get locDeniedBody =>
      'Pokou needs your location to find what’s near you. Allow it in your phone settings.';

  @override
  String get locOpenSettings => 'Open settings';

  @override
  String get locNear => 'Near you';

  @override
  String locSaved(String place) {
    return 'Location saved: $place';
  }

  @override
  String get wallpaperTitle => 'Chat wallpaper';

  @override
  String get wallpaperMenu => 'Wallpaper';

  @override
  String wallpaperOnlyFor(String name) {
    return 'Only for “$name”';
  }

  @override
  String get wallpaperAllChatsHint =>
      'Applies to chats that don\'t have their own wallpaper. This choice stays on this phone.';

  @override
  String get wallpaperFamilyUnis => 'Solid';

  @override
  String get wallpaperFamilyMotifs => 'Patterns';

  @override
  String get wallpaperFamilyPaysages => 'Landscapes';

  @override
  String get wallpaperFamilyFetes => 'Celebrations';

  @override
  String get wallpaperIntensity => 'Intensity';

  @override
  String get wallpaperUseDefault => 'Use the default wallpaper';

  @override
  String get wallpaperUseDefaultHint =>
      'The one chosen in Settings for all chats';

  @override
  String get wallpaperDefaultBadge => 'default';

  @override
  String get wallpaperSelected => 'selected';

  @override
  String get wallpaperPreviewReceived => 'Have you seen the new wallpaper?';

  @override
  String get wallpaperPreviewSent => 'Yes, it\'s beautiful!';

  @override
  String get wallpaperFeastsEmpty =>
      'Celebration wallpapers appear here a few days before each celebration.';

  @override
  String get koryTSearch => 'Search';

  @override
  String get koryTSearchHint => 'Search a collection';

  @override
  String get koryTSearchPrompt =>
      'Type the name of a pot, a contribution or a tontine.';

  @override
  String get koryTSearchInArchives => 'In the archives';

  @override
  String get koryTArchives => 'Archives';

  @override
  String get koryTArchivesHint => 'Finished collections you put away';

  @override
  String get koryTArchivesEmptyTitle => 'No archives';

  @override
  String get koryTArchivesEmptyBody =>
      'A finished or expired collection can be put away here from your list. You can still open it, and take it out at any time.';

  @override
  String get koryTArchive => 'Archive';

  @override
  String get koryTUnarchive => 'Unarchive';

  @override
  String get koryTArchivedToast => 'Collection moved to your archives';

  @override
  String get koryTUnarchivedToast => 'Collection back in your list';

  @override
  String get koryTUndo => 'Undo';

  @override
  String get koryTSectionAll => 'My collections';

  @override
  String get koryTSectionCotisations => 'My contributions';

  @override
  String get koryTSectionTontines => 'My tontines';

  @override
  String get koryTSectionOpen => 'My ongoing collections';

  @override
  String get koryTSectionClosed => 'My closed collections';

  @override
  String get koryTDescCagnotte =>
      'Create a quick pot to organise events with your loved ones. It\'s free. Pokou never touches the money. Everyone freely sends their share straight to the collector\'s Mobile Money account.';

  @override
  String get koryTDescCotisation =>
      'Create a fundraiser with a fixed amount, a due date and a frequency. It\'s free. Pokou never touches the money. At each due date everyone sends their share straight to the collector\'s Mobile Money account.';

  @override
  String get koryTDescTontine =>
      'Create a real tontine with fixed amounts, collection rounds and a frequency. Kory Plus fees apply to each participant.';

  @override
  String get koryTPickContacts => 'Choose from my contacts';

  @override
  String get koryTPickGroupMembers => 'Group members';

  @override
  String get koryTPickSearch => 'Search a name or a number';

  @override
  String get koryTPickOnPokou => 'On Pokou';

  @override
  String get koryTPickBySms => 'Not on Pokou yet · SMS invitation';

  @override
  String get koryTPickAlready => 'Already in the collection';

  @override
  String koryTPickConfirm(String count) {
    return 'Add · $count';
  }

  @override
  String get koryTPickNoMatch => 'No contact matches your search.';

  @override
  String get koryTPickEmpty => 'Nobody to add for now.';

  @override
  String get koryTAddGroupMembers => 'Add group members';

  @override
  String get koryTAddGroupMembersHint =>
      'Invited like the others: the tontine starts once everyone has accepted.';

  @override
  String get koryTActSomeone => 'A member';

  @override
  String koryTActCreatedCagnotte(String name, String title) {
    return '$name opened the pot “$title”';
  }

  @override
  String koryTActCreatedCotisation(String name, String title) {
    return '$name opened the contribution “$title”';
  }

  @override
  String koryTActCreatedTontine(String name, String title) {
    return '$name opened the tontine “$title”';
  }

  @override
  String koryTActContribution(String name) {
    return '$name’s contribution confirmed';
  }

  @override
  String koryTActContributionAmount(String name, String amount) {
    return '$name’s contribution confirmed: $amount';
  }

  @override
  String koryTActTotal(String total) {
    return 'Confirmed total: $total';
  }

  @override
  String koryTActStarted(String name) {
    return 'The tontine starts. Round 1: $name receives.';
  }

  @override
  String koryTActRound(String round, String rounds, String name) {
    return 'Round $round of $rounds: $name receives.';
  }

  @override
  String koryTActClosed(String title) {
    return '“$title” is closed';
  }

  @override
  String koryTActDissolved(String title) {
    return 'The tontine “$title” is dissolved';
  }

  @override
  String koryTActReminder(String name, String title) {
    return '$name sent a reminder for “$title”';
  }

  @override
  String get koryTActOpen => 'View in Kory';

  @override
  String get koryTActNoMoney =>
      'From one Mobile Money account to another · Pokou never touches the money';

  @override
  String get msgFixViewOncePhoto => 'Photo';

  @override
  String get msgFixViewOnceVideo => 'Video';

  @override
  String get msgFixViewOnceOpened => 'Opened';

  @override
  String get msgFixViewOnceUnavailable =>
      'This view-once media couldn\'t be opened. Try again with a connection.';

  @override
  String get msgFixViewOnceLabel => 'View once';

  @override
  String get msgFixMediaRetry => 'Tap to retry';

  @override
  String msgFixPollEditableFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You can change it for $count more min',
      one: 'You can change it for 1 more min',
    );
    return '$_temp0';
  }

  @override
  String get msgFixPollFinal => 'Final answer';

  @override
  String get msgFixPollSingleChoice => 'One answer only';

  @override
  String get msgFixPollMultipleChoice => 'Several answers';

  @override
  String get msgFixPollChoiceRule =>
      'Voters can change their mind for 15 minutes.';

  @override
  String get msgFixPollVoteRefused => 'Your vote couldn\'t be saved.';

  @override
  String get hnxEmergencyGendarmerie => 'Gendarmerie';

  @override
  String get hnxEmergencyUnique => 'Single emergency number';

  @override
  String get hnxEmergencyOthers => 'Other emergency services';

  @override
  String hnxEmergencyAlternatives(String numbers) {
    return 'Also: $numbers';
  }

  @override
  String get hnxEmergencyLowReliability =>
      'Low reliability: not all of these numbers are confirmed. Keep local numbers too.';

  @override
  String get hnxEmergencyNone => 'No emergency number known for your country.';

  @override
  String hnxEmergencyCall(String number) {
    return 'Call $number';
  }

  @override
  String get hnxCourierRestart => 'Start over';

  @override
  String get hnxCourierRestartTitle => 'Start your application over?';

  @override
  String get hnxCourierRestartBody =>
      'Everything you entered will be erased, as well as an application already sent if it is still awaiting approval. You will start again from step 1.';

  @override
  String get hnxCourierRestartConfirm => 'Erase everything';

  @override
  String get hnxCourierRestarted =>
      'Application erased: you are back at step 1.';

  @override
  String get hnxTestPaymentDone =>
      'Test mode: simulated payment, nothing charged. It is now active.';

  @override
  String get hnxTestPaymentNote =>
      'Test country: payment is simulated, with no Mobile Money and no charge.';

  @override
  String get hnxPriceUnset => 'Price not yet set for this country';

  @override
  String get homeXSearchContacts => 'Contacts';

  @override
  String get homeXSearchGroups => 'Groups';

  @override
  String get homeXSearchKory => 'Kory pots';

  @override
  String get homeXSearchPharmacies => 'Honam pharmacies';

  @override
  String get homeXSearchAds => 'Assimé listings';

  @override
  String get homeXOnDuty => 'On duty';

  @override
  String get homeXDiscoverTitle => 'Discover Pokou';

  @override
  String get homeXDiscoverSubtitle => 'The introduction video';

  @override
  String get homeXCertUnavailable =>
      'Pokou certified is not yet available in your country.';

  @override
  String get assXInPersonTitle => 'Hand-to-hand sale';

  @override
  String get assXInPersonInfo =>
      'On Assimé, buyer and seller meet: the item is handed over in person. In front of the buyer, the seller taps “Order confirmed and delivered”; the buyer receives a code and gives it to the seller to close the sale.';

  @override
  String get assXDelivered => 'Order confirmed and delivered';

  @override
  String get assXCodeLabel => 'Code given by the buyer';

  @override
  String get assXCloseSale => 'Close the sale';

  @override
  String assXAskCode(String buyer, String minutes) {
    return 'Ask $buyer for the code they just received in Pokou. It is valid for $minutes minutes.';
  }

  @override
  String assXWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wrong code: $count attempts left.',
      one: 'Wrong code: 1 attempt left.',
      zero: 'Wrong code.',
    );
    return '$_temp0';
  }

  @override
  String get assXNewCode => 'Generate a new code';

  @override
  String get assXCancelHandover => 'Cancel the handover';

  @override
  String assXSaleClosed(String buyer) {
    return 'Sale closed. $buyer is invited to rate you.';
  }

  @override
  String get assXOutsideNoCode =>
      'Buyer outside Pokou: the listing is simply marked sold, without a code.';

  @override
  String get assXCodeTitle => 'Your handover code';

  @override
  String assXCodeBody(String seller) {
    return 'Give this code to $seller once you have the item in hand. Not before.';
  }

  @override
  String assXCodeUntil(String time) {
    return 'Valid until $time';
  }

  @override
  String get assXCodeExpired =>
      'This code is no longer valid: ask the seller to generate a new one.';

  @override
  String get assXCodeDone => 'Sale closed. How did the transaction go?';

  @override
  String get assXNoHandover => 'No handover in progress for this item.';

  @override
  String get assXShowCode => 'See my code';

  @override
  String assXCodeReady(String seller) {
    return '$seller confirmed the handover: your code is ready.';
  }

  @override
  String get chatXAttachLocation => 'Location';

  @override
  String get chatXAttachContact => 'Contact';

  @override
  String get chatXChangePhoto => 'Change photo';

  @override
  String get chatXDeleteDiscussion => 'Delete chat';

  @override
  String get chatXDeleteDiscussionAction => 'Delete';

  @override
  String chatXDeleteDiscussionTitle(String name) {
    return 'Delete chat with $name?';
  }

  @override
  String get chatXDeleteDiscussionBody =>
      'The chat and its messages are removed from your phone. The other person keeps theirs.';

  @override
  String get chatXDeleteDiscussionDone => 'Chat deleted';

  @override
  String get chatXDeleteDiscussionOffline =>
      'No connection: the chat was not deleted.';

  @override
  String get chatXDeleteDiscussionFailed => 'Couldn\'t delete the chat.';

  @override
  String get chatXLearnMore => 'Learn more';

  @override
  String get chatXLocationCurrent => 'My current location';

  @override
  String get chatXLocationNearYou => 'Near you';

  @override
  String get chatXLocationEncrypted =>
      'Your location is end-to-end encrypted: only the recipients can see it.';

  @override
  String get chatXLocationSend => 'Send my location';

  @override
  String get chatXLocationFailed =>
      'Couldn\'t get your location right now. Try again.';

  @override
  String get chatXMediaEmpty => 'Nothing shared here yet.';

  @override
  String get chatXMediaTabMedia => 'Media';

  @override
  String get chatXMediaTabDocs => 'Docs';

  @override
  String get chatXMediaTabLinks => 'Links';

  @override
  String get chatXMore => 'More';

  @override
  String get chatXOnPokou => 'On Pokou';

  @override
  String get chatXPhoneHidden => 'Number hidden';

  @override
  String get chatXPrivacyPhone => 'My phone number';

  @override
  String get chatXPrivacyPhoneSub => 'Never shown in groups';

  @override
  String get chatXPrivacyPhoneBody =>
      'Who can see your number on your profile. Group members never see it: they reach you through the group.';

  @override
  String get chatXPrivacyPhoneContacts => 'Visible to my contacts';

  @override
  String get chatXPrivacyPhoneHidden => 'Hidden';

  @override
  String get chatXPrivacyPhoneHiddenSub => 'Except for the contacts you allow';

  @override
  String get chatXPrivacyPhoneAllowed => 'Allowed contacts';

  @override
  String get chatXSeeMedia => 'View media';

  @override
  String get chatXShareAction => 'Share';

  @override
  String get chatXShareContactTitle => 'Share this contact?';

  @override
  String get chatXShareContactBody =>
      'You\'re about to share someone else\'s number. Make sure they agree before you send it. You are responsible for the information you share on Pokou.';

  @override
  String get chatXShareContactPick => 'Share a contact';

  @override
  String get chatXShareContactSearch => 'Search a name or number';

  @override
  String get chatXShareContactEmpty => 'No contacts';

  @override
  String get chatXShareFromPhoneBook => 'Whole phone address book';

  @override
  String get chatXShareFromPhoneBookRefused =>
      'Address book access denied: allow it in the phone settings.';

  @override
  String get pokoumojiTab => 'Pokoumoji';

  @override
  String get pokoumojiTooMany =>
      'Message too long: at most 50 Pokoumoji and 4,000 characters.';

  @override
  String get pokoumojiSearchHint => 'Search Pokoumoji';

  @override
  String pokoumojiNoResults(String query) {
    return 'No Pokoumoji for “$query”';
  }

  @override
  String get pokoumojiRecents => 'Recent';

  @override
  String get pokoumojiRecentsEmpty => 'Your recent Pokoumoji will appear here.';

  @override
  String pokoumojiSkinTone(String tone) {
    return 'Skin tone $tone';
  }

  @override
  String get pokoumojiBubbles => 'Bubbles';

  @override
  String get pokoumojiVariantsHint => 'Long press: other variants';

  @override
  String get statusAudioMute => 'Mute';

  @override
  String get statusAudioUnmute => 'Unmute';

  @override
  String get statusFilters => 'Filters';

  @override
  String get statusFilterNone => 'None';

  @override
  String get statusFilterWarm => 'Warm';

  @override
  String get statusFilterCool => 'Cool';

  @override
  String get statusFilterMono => 'Black & white';

  @override
  String get statusFilterSepia => 'Sepia';

  @override
  String get statusGif => 'GIF';

  @override
  String get statusGifTooLarge =>
      'This GIF is too large for a status (15 MB max).';

  @override
  String get statusMusic => 'Music';

  @override
  String get statusMusicRemove => 'Remove music';

  @override
  String statusMusicStart(String time) {
    return 'Clip starts at $time';
  }

  @override
  String get statusMusicClipNote => 'Up to 30 seconds play during the status.';

  @override
  String get statusMusicTooLarge => 'This audio file is too large (15 MB max).';

  @override
  String get statusMusicUnreadable => 'This audio file cannot be played.';

  @override
  String get statusOverlayTextHint => 'Write over media…';

  @override
  String get statusColorFilter => 'Color';

  @override
  String get statusOriginalColor => 'Original';

  @override
  String get babaSemanticLabel => 'BABA, Pokou\'s AI';

  @override
  String get babaStateAsleep => 'resting';

  @override
  String get babaStateWaking => 'waking up';

  @override
  String get babaStateListening => 'listening';

  @override
  String get babaStateThinking => 'thinking';

  @override
  String get babaStateFallingAsleep => 'falling asleep';

  @override
  String get searchScopeAds => 'Ads';

  @override
  String get searchScopePots => 'Money pools';

  @override
  String get searchScopePharmacies => 'Pharmacies';

  @override
  String get searchScopeChannels => 'Channels';

  @override
  String get koryTestPaymentNotice =>
      'Test payment: no charge, takes effect immediately.';

  @override
  String get koryXTransactionRefRequired => 'Transaction reference (required)';

  @override
  String koryXTransactionRefError(int min, int max) {
    return 'Enter the transaction reference ($min to $max characters): the collector checks it before confirming.';
  }

  @override
  String koryWeroSendVia(String id) {
    return 'Send your contribution via Wero to $id';
  }

  @override
  String get koryWeroHint =>
      'From your banking app. Kory never handles the money.';

  @override
  String get koryWeroCopy => 'Copy Wero ID';

  @override
  String get koryWeroSetupTitle => 'Also receive via Wero';

  @override
  String get koryWeroSetupNone => 'Not set: mobile money only';

  @override
  String get koryWeroIdLabel => 'Wero mobile number or email';

  @override
  String get koryWeroIdHelp =>
      'The one on your Wero account (+33… or email). Participants will see it to send you their contribution.';

  @override
  String get koryWeroRemove => 'Remove';

  @override
  String get koryWeroSave => 'Save';

  @override
  String get koryWeroSaved => 'Receiving method saved';

  @override
  String get koryWeroInvalid =>
      'Invalid Wero ID: a number (+33…) or an email address.';

  @override
  String get paymentConfirmedOnReturn => 'Payment confirmed.';

  @override
  String get assimeThreadsTitle => 'Assimé messages';

  @override
  String get assimeThreadsEmpty =>
      'No chats yet. Contact a seller from a listing: your messages about that listing will appear here.';

  @override
  String get assimeThreadYouSell => 'You’re selling';

  @override
  String get assimeThreadYouBuy => 'You’re buying';

  @override
  String get assimeThreadSoldBadge => 'Sold';

  @override
  String get assimeThreadUnavailable => 'Listing removed';

  @override
  String get assimeThreadCodeUsed => 'Code used: the sale is closed.';

  @override
  String get assimeThreadSaleClosed => 'Sale closed';

  @override
  String assimeThreadSoldSeller(String buyer, String price) {
    return 'Sale closed with $buyer for $price. $buyer is invited to rate you.';
  }

  @override
  String get assimeThreadSoldElsewhere => 'This listing has been sold.';

  @override
  String get assimeThreadPickListing => 'About which listing?';

  @override
  String get assimeThreadNoListing =>
      'This seller has no listing online right now.';

  @override
  String get assimeThreadOpenFailed => 'Couldn’t open the chat right now.';

  @override
  String get attachEvent => 'Event';

  @override
  String get mediaEvent => '📅 Event';

  @override
  String get eventComposerTitle => 'New event';

  @override
  String get eventTitleLabel => 'Title';

  @override
  String get eventTitleHint => 'Awa\'s birthday';

  @override
  String get eventTitleRequired => 'Give the event a title.';

  @override
  String get eventStartsLabel => 'Starts';

  @override
  String get eventEndsLabel => 'Ends';

  @override
  String get eventAddEnd => 'Add an end time';

  @override
  String get eventRemoveEnd => 'Remove end time';

  @override
  String get eventEndBeforeStart => 'The end must be after the start.';

  @override
  String get eventOnline => 'Online';

  @override
  String get eventPlaceLabel => 'Place';

  @override
  String get eventPlaceHint => 'Le Baobab, Lomé';

  @override
  String get eventDescriptionLabel => 'Description (optional)';

  @override
  String get eventSend => 'Send event';

  @override
  String get eventRsvpYes => 'Going';

  @override
  String get eventRsvpMaybe => 'Maybe';

  @override
  String get eventRsvpNo => 'No';

  @override
  String get eventRsvpFailed => 'Reply not sent. Try again.';

  @override
  String get eventAddToCalendar => 'Add to my calendar';

  @override
  String get eventRemindMe => 'Remind me';

  @override
  String get eventReminderOn => 'Reminder set';

  @override
  String get eventReminderSet => 'Reminder set for one hour before.';

  @override
  String get eventReminderCancelled => 'Reminder cancelled.';

  @override
  String get eventReminderFailed => 'Could not set the reminder.';

  @override
  String get eventReminderChannel => 'Event reminders';

  @override
  String eventReminderTitle(String title) {
    return 'Soon: $title';
  }

  @override
  String get eventPast => 'Past event';

  @override
  String get eventCalendarFailed => 'Could not open the calendar.';

  @override
  String get eventNeedsEncryption =>
      'Events are only sent encrypted: this contact needs to update Pokou.';

  @override
  String get channelToolsMenu => 'Channel tools';

  @override
  String get channelStatsTitle => 'Statistics';

  @override
  String get channelStatsFollowers => 'Followers';

  @override
  String get channelStats7d => 'Last 7 days';

  @override
  String get channelStats30d => 'Last 30 days';

  @override
  String channelStatsChange(int gained, int lost) {
    return '+$gained joined · −$lost left';
  }

  @override
  String get channelStatsViews => 'Views';

  @override
  String get channelStatsAverageViews => 'Views per post';

  @override
  String get channelStatsReactions => 'Reactions';

  @override
  String get channelStatsPosts => 'Posts';

  @override
  String get channelStatsTopPosts => 'Most viewed posts';

  @override
  String get channelStatsRecentPosts => 'Views of recent posts';

  @override
  String get channelStatsNoPosts => 'No posts yet.';

  @override
  String get channelStatsAttachment => 'Attachment';

  @override
  String get channelStatsLoadFailed => 'Statistics unavailable.';

  @override
  String get channelFollowersTitle => 'Followers and admins';

  @override
  String get channelFollowersSearch => 'Search followers';

  @override
  String get channelFollowersEmpty => 'Nobody follows the channel yet.';

  @override
  String get channelRoleAdmin => 'Admin';

  @override
  String get channelMakeAdmin => 'Make admin';

  @override
  String get channelRemoveAdmin => 'Remove as admin';

  @override
  String get channelInviteAdmin => 'Invite a contact as admin';

  @override
  String get channelInviteAdminSent => 'Invitation sent.';

  @override
  String get channelActionFailed => 'That didn\'t work. Try again.';

  @override
  String get channelTransfer => 'Transfer ownership';

  @override
  String get channelTransferHint =>
      'Pick an admin. To transfer to someone else, make them admin first.';

  @override
  String get channelTransferNoAdmin =>
      'No admins yet: make a follower admin first.';

  @override
  String channelTransferTitle(String name) {
    return 'Transfer the channel to $name?';
  }

  @override
  String channelTransferBody(String name) {
    return '$name will become the owner. You\'ll stay an admin, but you won\'t be able to manage admins or transfer the channel.';
  }

  @override
  String get channelTransferConfirm => 'Transfer';

  @override
  String get channelTransferDone => 'The channel has been transferred.';

  @override
  String get channelAdminInvitationsTitle => 'Admin invitations';

  @override
  String channelAdminInvitationBody(String channel) {
    return 'You\'re invited to admin “$channel”.';
  }

  @override
  String get channelAdminAccept => 'Accept';

  @override
  String get channelAdminDecline => 'Decline';

  @override
  String get channelTranslate => 'Translate';

  @override
  String get channelShowOriginal => 'Show original';

  @override
  String get channelTranslateFailed => 'Translation unavailable right now.';

  @override
  String get comFilter => 'Communities';

  @override
  String get comNewCommunityHint =>
      'Bring several groups together around one topic';

  @override
  String get comAnnouncements => 'Announcements';

  @override
  String comMembersAndGroups(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members members',
      one: '1 member',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups groups',
      one: '1 group',
      zero: 'no groups',
    );
    return '$_temp0 · Announcements and $_temp1';
  }

  @override
  String comSeeAllGroups(int count) {
    return 'See all $count groups';
  }

  @override
  String get comNoMessageYet => 'No messages yet';

  @override
  String get comYesterday => 'Yesterday';

  @override
  String get comEmptyTitle => 'No communities yet';

  @override
  String get comEmptyBody =>
      'A community brings several groups together around one topic: your school, your neighbourhood, your association.';

  @override
  String get comCreateCta => 'Create a community';

  @override
  String get comEmptyLinkHint =>
      'Got a link? Open it in the chat where it was sent to you.';

  @override
  String get comIntroTitle => 'Bring your groups together in a community';

  @override
  String get comIntroBody =>
      'For a school, a neighbourhood, an association: one place for everyone, and groups by topic.';

  @override
  String get comIntroAnnounceTitle => 'One announcement for everyone';

  @override
  String get comIntroAnnounceBody =>
      'The Announcements group sends your messages to every member at once.';

  @override
  String get comIntroGroupsTitle => 'Groups by topic';

  @override
  String get comIntroGroupsBody =>
      'Classes, outings, carpooling: everyone joins the ones that matter to them.';

  @override
  String get comIntroNumbersTitle => 'Protected numbers';

  @override
  String get comIntroNumbersBody =>
      'A member only sees numbers in their own groups. Elsewhere, they see the profile name.';

  @override
  String get comIntroControlTitle => 'You stay in control';

  @override
  String get comIntroControlBody =>
      'Admins approve new members and proposed groups.';

  @override
  String get comStart => 'Get started';

  @override
  String get comStepName => 'Name';

  @override
  String get comStepGroups => 'Groups';

  @override
  String get comStepCheck => 'Review';

  @override
  String get comStepSubtitleName => 'name and description';

  @override
  String get comStepSubtitleGroups => 'groups';

  @override
  String get comStepSubtitleCheck => 'review';

  @override
  String comStepOf(int step, int total, String label) {
    return 'Step $step of $total · $label';
  }

  @override
  String get comContinue => 'Continue';

  @override
  String comContinueWithGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups',
      one: '1 group',
    );
    return 'Continue with $_temp0';
  }

  @override
  String get comCreateCommunity => 'Create the community';

  @override
  String get comPhotoTitle => 'Community photo';

  @override
  String get comPhotoHint =>
      'Optional. It shows as a square, to tell it apart from a group.';

  @override
  String comNameCounter(int count, int max) {
    return '$count of $max characters';
  }

  @override
  String get comDescriptionLabel => 'Description';

  @override
  String get comPublicInfoNote =>
      'The name, photo and description are visible to anyone who receives the invite link.';

  @override
  String get comNewGroupHint => 'It starts right inside the community';

  @override
  String get comYourGroups => 'Your groups';

  @override
  String get comYourGroupsShort => 'Your groups';

  @override
  String get comOnlyAdminGroups => 'Only groups you administer can be added.';

  @override
  String comMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get comAnnouncementsCreatedNote =>
      'The Announcements group is created automatically: every member of the added groups receives it.';

  @override
  String get comCreatedByYou => 'Community · created by you';

  @override
  String get comCheckGroups => 'Groups';

  @override
  String get comCheckMembers => 'Members';

  @override
  String get comCheckAdmin => 'Admin';

  @override
  String get comCheckWhoAddsGroups => 'Who adds groups';

  @override
  String get comCheckNewMembers => 'New members';

  @override
  String comAnnouncementsPlus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups',
      one: '1 group',
      zero: 'no groups',
    );
    return 'Announcements + $_temp0';
  }

  @override
  String comAnnouncementsPlusShort(int count) {
    return 'Announcements + $count';
  }

  @override
  String comPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get comYou => 'You';

  @override
  String get comTheAdmins => 'The admins';

  @override
  String get comAdminsShort => 'Admins';

  @override
  String get comValidatedByAdmin => 'Approved by an admin';

  @override
  String comMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The $count members are notified',
      one: 'The member is notified',
    );
    return '$_temp0 in their group. They now receive announcements and can leave the community at any time.';
  }

  @override
  String get comReadyTitle => 'Your community is ready';

  @override
  String comReadyBody(String name, int groups, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups groups',
      one: '1 group',
      zero: 'no groups',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: 'The $members members have been notified',
      one: '1 member',
    );
    return '$name: Announcements and $_temp0. $_temp1.';
  }

  @override
  String get comInviteOthers => 'Invite other people';

  @override
  String get comInviteOthersBody =>
      'Share the link: each person sees a preview, then an admin approves their entry.';

  @override
  String get comCopy => 'Copy';

  @override
  String get comShare => 'Share';

  @override
  String get comSave => 'Save';

  @override
  String get comQrCode => 'QR code';

  @override
  String get comLinkCopied => 'Link copied';

  @override
  String get comOpenCommunity => 'Open the community';

  @override
  String get comWriteFirstAnnouncement => 'Write the first announcement';

  @override
  String get comQrSaved => 'QR code saved to your photos';

  @override
  String get comResetLink => 'Reset the link';

  @override
  String get comResetLinkHint => 'The old link and code stop working';

  @override
  String get comResetLinkConfirm => 'Reset';

  @override
  String get comInviteLinkTitle => 'Invite link';

  @override
  String get comNoLink => 'No active link right now.';

  @override
  String get comApproveMembers => 'Approve new members';

  @override
  String get comApproveMembersHint => 'An admin approves each entry';

  @override
  String get comApproveMembersLinkHint =>
      'Recommended for a school or an association';

  @override
  String get comLinkOutsideNote =>
      'Outside Pokou, the link opens a preview page that invites people to install the app.';

  @override
  String get comNoLongerMember => 'You’re no longer part of this community.';

  @override
  String comHeaderSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return 'Community · $_temp0';
  }

  @override
  String get comManageTitle => 'Manage community';

  @override
  String get comInfoTitle => 'Community info';

  @override
  String get comDeactivatedNote =>
      'This community has been deactivated. Its groups carry on without it; Announcements stays readable, read-only.';

  @override
  String get comWelcomeMember =>
      'Welcome! You receive the community’s announcements. Join the groups you’re interested in.';

  @override
  String get comOtherGroups => 'Other groups';

  @override
  String get comGroupsToJoin => 'Groups you can join';

  @override
  String comMembersOnRequest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0 · on request';
  }

  @override
  String get comRequested => 'Requested';

  @override
  String get comAsk => 'Ask';

  @override
  String get comJoin => 'Join';

  @override
  String get comOnRequestNote =>
      '“On request” groups open once a group admin agrees.';

  @override
  String get comInvite => 'Invite';

  @override
  String get comGroup => 'Group';

  @override
  String get comMembers => 'Members';

  @override
  String get comRequests => 'Requests';

  @override
  String get comGroupRequestSent => 'Request sent to the group’s admins.';

  @override
  String get comCommunityGroup => 'Community group';

  @override
  String comMembersCreatedBy(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0 · created by $name';
  }

  @override
  String comContactsInGroup(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other contacts of yours',
      one: '1 other contact of yours',
    );
    return '$names and $_temp0';
  }

  @override
  String comGroupVisibilityNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return 'In this group, your name and number will be visible to its $_temp0.';
  }

  @override
  String get comAskToJoin => 'Ask to join';

  @override
  String get comJoinGroup => 'Join the group';

  @override
  String get comNotNow => 'Not now';

  @override
  String get comPermissions => 'Permissions';

  @override
  String get comWhoAddsGroups => 'Who adds groups';

  @override
  String get comEveryone => 'Everyone';

  @override
  String get comEveryoneShort => 'everyone';

  @override
  String get comMembersProposeHint => 'Members propose, an admin approves';

  @override
  String get comOnlyAdminsAddGroups => 'Only admins add groups';

  @override
  String get comPrivateReplies => 'Private replies to announcements';

  @override
  String get comPrivateRepliesHint => 'Members reply to the author only';

  @override
  String get comNamePhotoDescription => 'Name, photo and description';

  @override
  String get comAdminsOnly => 'Admins only';

  @override
  String get comGroupsTitle => 'Groups';

  @override
  String get comMembersAndAdmins => 'Members and admins';

  @override
  String get comPendingRequests => 'Pending requests';

  @override
  String get comLinkActive => 'Active';

  @override
  String get comLinkInactive => 'Inactive';

  @override
  String get comDeactivate => 'Deactivate the community';

  @override
  String get comGroupsKeepSettings =>
      'Each group keeps its own admins and settings, proof mode included.';

  @override
  String comNameAndMembers(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$name · $_temp0';
  }

  @override
  String get comAddOneOfYourGroups => 'Add one of your groups';

  @override
  String comInCommunity(String groups) {
    return 'In the community · $groups';
  }

  @override
  String get comFixed => 'Fixed';

  @override
  String get comRemove => 'Remove';

  @override
  String get comRemoveGroupNote =>
      'Removing a group doesn’t delete it: it becomes an independent group again.';

  @override
  String comAddGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups',
      one: '1 group',
    );
    return 'Add $_temp0';
  }

  @override
  String comAgoMinutes(int count) {
    return '$count min ago';
  }

  @override
  String comAgoHours(int count) {
    return '$count h ago';
  }

  @override
  String comAgoDays(int count) {
    return '$count d ago';
  }

  @override
  String comProposedBy(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return 'Proposed by $name · $_temp0';
  }

  @override
  String comByCommunityLink(String ago) {
    return 'Via the community link · $ago';
  }

  @override
  String get comRefuse => 'Decline';

  @override
  String get comAccept => 'Accept';

  @override
  String get comNoRequests => 'No pending requests.';

  @override
  String get comNewMembers => 'New members';

  @override
  String get comProposedGroups => 'Proposed groups';

  @override
  String get comRefusedNote =>
      'People whose request is declined aren’t told the details: they see “Request not accepted”.';

  @override
  String get comRequestNotAccepted => 'Request not accepted';

  @override
  String comMemberSince(String date) {
    return 'Member since $date';
  }

  @override
  String comWriteTo(String name) {
    return 'Message $name';
  }

  @override
  String get comSeeProfile => 'View profile';

  @override
  String get comMakeAdmin => 'Make community admin';

  @override
  String get comMakeAdminHint =>
      'They’ll be able to manage groups, members and announcements';

  @override
  String get comDismissAdmin => 'Remove admin role';

  @override
  String get comRemoveFromCommunity => 'Remove from community';

  @override
  String comRemoveFromCommunityHint(String name) {
    return '$name also leaves their groups in the community';
  }

  @override
  String get comMemberMenuNote =>
      'Only admins see this menu. The removed person sees “You’re no longer part of this community”.';

  @override
  String get comCreator => 'Creator';

  @override
  String get comAdmin => 'Admin';

  @override
  String get comAdmins => 'Admins';

  @override
  String get comSearchMember => 'Search for a member';

  @override
  String get comNumbersVisibleNote =>
      'You see numbers because you’re an admin. A member only sees them in their own groups.';

  @override
  String get comDeactivated => 'Community deactivated.';

  @override
  String comDeactivateTitle(String name) {
    return 'Deactivate $name?';
  }

  @override
  String get comDeactivateBody =>
      'The groups don’t disappear: only the community linking them stops.';

  @override
  String get comWhatChanges => 'What changes';

  @override
  String comDeactivateGroupsStay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The $count groups stay',
      one: 'The group stays',
      zero: 'The groups stay',
    );
    return '$_temp0, with their members and messages: they become independent groups again.';
  }

  @override
  String get comDeactivateReadOnly =>
      'Announcements becomes read-only: everyone keeps the history.';

  @override
  String get comDeactivateLinkStops =>
      'The invite link and QR code stop working.';

  @override
  String comDeactivateMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The $count members are notified.',
      one: 'The member is notified.',
    );
    return '$_temp0';
  }

  @override
  String get comDefinitive => 'I understand this is permanent.';

  @override
  String comCreatedByOn(String name, String date) {
    return 'created by $name on $date';
  }

  @override
  String comCreatedBy(String name) {
    return 'created by $name';
  }

  @override
  String get comAnnouncementNotifications => 'Announcement notifications';

  @override
  String get comNumberPrivacy =>
      'Your number is visible to admins and members of your groups. Elsewhere in the community, people see your profile name.';

  @override
  String comLeaveBody(String name, String groups) {
    return 'You’re leaving $name and the groups you’re in: $groups.';
  }

  @override
  String get comLeaveNote =>
      'Only admins are notified. You keep your chat history.';

  @override
  String get comStay => 'Stay';

  @override
  String get comReport => 'Report the community';

  @override
  String get comReportBody =>
      'The Pokou team will review this community. Admins won’t know who reported it.';

  @override
  String get comReportConfirm => 'Report';

  @override
  String get comReported => 'Thanks, the community has been reported.';

  @override
  String get comJoinCommunity => 'Join the community';

  @override
  String get comJoinRequestSent =>
      'Request sent: an admin needs to approve your entry.';

  @override
  String get comOnRequest => 'on request';

  @override
  String get comInviteNumberNote =>
      'Your number is only shown to admins and members of the groups you join.';

  @override
  String get comAnnouncementsAdminsOnly => 'Only admins send announcements.';

  @override
  String get comAnnouncementsLongPress =>
      'Long-press an announcement to react or reply privately to its author.';

  @override
  String get forwardContactNotToGroup =>
      'A contact card can\'t be forwarded to a group: every member would see the number.';

  @override
  String proofLowerTierTitle(String name) {
    return '$name is in control';
  }

  @override
  String proofLowerTierBody(String name) {
    return '$name has a higher Pokou certified plan than yours: in your chat, that plan decides proof mode. Switch to the same plan to be in control.';
  }

  @override
  String proofUpgradeDifference(String plan, String amount) {
    return '$plan: only the difference, $amount incl. tax';
  }

  @override
  String get proofUpgradeAction => 'Upgrade my plan';

  @override
  String get proofUpgradeDecline => 'Leave it to them';

  @override
  String proofLeaveHand(String name) {
    return 'OK: $name stays in control of proof mode.';
  }

  @override
  String get proofProForcedTitle => 'Automatic proof mode';

  @override
  String get proofProForcedBody =>
      'Chat with a Pokou certified Pro: proof mode is on automatically and can\'t be turned off while one of you is Pro.';

  @override
  String get proofProForcedNotice =>
      'Proof mode turned on automatically: chat with a Pokou certified Pro';

  @override
  String get dmDisappearingTitle => 'Disappearing messages';

  @override
  String get dmDisappearingHint =>
      'Your new messages in this chat will disappear after the chosen time.';

  @override
  String dmDisappearingCertifiedWarning(String name) {
    return '$name is Pokou certified: $name will still see these messages after they disappear for you.';
  }

  @override
  String get dmDisappearingFailed => 'Couldn\'t change disappearing messages.';

  @override
  String get presenceOnlineNow => 'online';

  @override
  String presenceLastSeenToday(String time) {
    return 'last seen today at $time';
  }

  @override
  String presenceLastSeenOn(String date) {
    return 'last seen $date';
  }

  @override
  String get groupReceiptsReadBy => 'Read by';

  @override
  String get groupReceiptsDeliveredTo => 'Delivered to';

  @override
  String get groupReceiptsRemaining => 'Not delivered yet';

  @override
  String get groupReceiptsLoadFailed => 'Couldn\'t load the message info.';

  @override
  String get storageSaveToGallery => 'Save to gallery';

  @override
  String get storageSaveToGallerySub => 'Received photos, automatically';

  @override
  String get privacyScreenshots => 'Screenshots';

  @override
  String get privacyScreenshotsSub =>
      'Blocked on your profile photo and your statuses';

  @override
  String get aboutCopyright => '© 2026 P & ASSOCIÉS. All rights reserved.';

  @override
  String get babaConsentTitle => 'Talk to Baba';

  @override
  String get babaConsentBody =>
      'Baba is an artificial intelligence. The messages you write to it are sent to its AI service so it can answer you. It does not read your other chats. Do you agree?';

  @override
  String get babaConsentAccept => 'I agree';

  @override
  String get babaConsentDecline => 'Not now';

  @override
  String get notifLockedPhone => 'Locked phone';

  @override
  String get notifLockedPhoneSub =>
      'Rings and vibrates until you answer or decline';

  @override
  String get dossierCardCourier => 'Your Win Pokou application';

  @override
  String dossierCardPharmacy(String name) {
    return '$name on Honam';
  }

  @override
  String dossierCardPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return 'File to resume · $_temp0';
  }

  @override
  String get dossierTitleCourier => 'Your file to resume';

  @override
  String get dossierTitlePharmacy => 'Your file to resume';

  @override
  String get dossierSubCourier => 'Win Pokou application';

  @override
  String dossierSubPharmacy(String name) {
    return 'Listing of $name';
  }

  @override
  String dossierIntroCourier(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'these $count items',
      one: 'this item',
    );
    return 'Support reviewed your application on $reviewed. Please redo $_temp0 before $due to activate your courier mode.';
  }

  @override
  String dossierIntroPharmacy(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'these $count items',
      one: 'this item',
    );
    return 'Support reviewed your file on $reviewed. Please redo $_temp0 before $due to open your pharmacy on Honam.';
  }

  @override
  String get dossierPieceId => 'ID document';

  @override
  String get dossierPieceSelfie => 'Selfie';

  @override
  String get dossierPieceLicense => 'Driving licence';

  @override
  String get dossierPieceAuthorization => 'Opening authorisation';

  @override
  String get dossierPieceOrder => 'Registration with the Order';

  @override
  String get dossierRefusedF => 'Refused';

  @override
  String get dossierRefusedM => 'Refused';

  @override
  String get dossierRequested => 'Requested';

  @override
  String get dossierReplace => 'Replace';

  @override
  String get dossierAdd => 'Add';

  @override
  String dossierSupportFrom(String date) {
    return 'Honam support · $date';
  }

  @override
  String get dossierAlreadyValidated => 'Already validated';

  @override
  String get dossierStart => 'Start';

  @override
  String dossierOkNameAddress(String name, String address) {
    return '$name · $address';
  }

  @override
  String get dossierOkLicense => 'Practice licence number';

  @override
  String dossierOkWallet(String wallet) {
    return 'Mobile Money account $wallet';
  }

  @override
  String dossierOkPlan(String plan) {
    return '$plan plan';
  }

  @override
  String dossierStepOf(int index, int total) {
    return 'File to resume · $index of $total';
  }

  @override
  String get dossierReplaceTitleCourier => 'Replace your document';

  @override
  String get dossierSelfieTitle => 'Retake your selfie';

  @override
  String get dossierLicenseTitle => 'Your driving licence';

  @override
  String dossierBannerRefusedF(String reason) {
    return 'Document refused: $reason';
  }

  @override
  String dossierBannerRefusedM(String reason) {
    return 'Document refused: $reason';
  }

  @override
  String get dossierReasonIllegible => 'unreadable';

  @override
  String get dossierReasonExpiredF => 'expired';

  @override
  String get dossierReasonExpiredM => 'expired';

  @override
  String get dossierReasonNameMismatch =>
      'name differs from the Mobile Money account holder';

  @override
  String get dossierReasonIncompleteF => 'incomplete';

  @override
  String get dossierReasonIncompleteM => 'incomplete';

  @override
  String get dossierReasonOther => 'other reason';

  @override
  String get dossierSentenceCourierIllegible =>
      'Your document is unreadable. Send a clear photo.';

  @override
  String get dossierSentenceCourierExpired =>
      'Your document has expired. Send a valid one.';

  @override
  String get dossierSentenceCourierNameMismatch =>
      'The name does not match your Mobile Money account holder.';

  @override
  String get dossierSentenceCourierIncomplete =>
      'The document is incomplete: all four corners must be visible.';

  @override
  String get dossierSentenceCourierOther =>
      'Support explains the reason below.';

  @override
  String get dossierSentencePharmacyIllegible =>
      'Unreadable document: send a clear photo or the PDF.';

  @override
  String get dossierSentencePharmacyExpired =>
      'Expired document: send a valid one.';

  @override
  String get dossierSentencePharmacyNameMismatch =>
      'The name does not match the pharmacy’s Mobile Money account holder.';

  @override
  String get dossierSentencePharmacyIncomplete =>
      'Incomplete document: the whole document, stamp and signature included, must be visible.';

  @override
  String get dossierSentencePharmacyOther =>
      'Support explains the reason below.';

  @override
  String get dossierIdTip1 => 'Valid document';

  @override
  String get dossierIdTip2 => 'All four corners visible, no glare';

  @override
  String get dossierIdTip3 =>
      'The same name as your Mobile Money account holder';

  @override
  String get dossierCourierDeleteNote =>
      'The refused document is deleted. The new one is encrypted and deleted 30 days after the decision.';

  @override
  String get dossierTakePhoto => 'Take a photo';

  @override
  String get dossierReadable => 'Readable';

  @override
  String dossierCapturedReadable(String piece) {
    return '$piece · readable';
  }

  @override
  String get dossierSelfieTip1 => 'Your whole face, looking straight';

  @override
  String get dossierSelfieTip2 => 'Good light, no glasses or helmet';

  @override
  String get dossierWhyTitle => 'Why this document?';

  @override
  String get dossierPhotoFront => 'Photograph the front';

  @override
  String get dossierPhotoBack => 'Photograph the back';

  @override
  String get dossierFrontReadable => 'Front · readable';

  @override
  String get dossierBackReadable => 'Back · readable';

  @override
  String get dossierValidUntil => 'Valid until';

  @override
  String get dossierValidUntilHint => 'The date printed on your licence';

  @override
  String get dossierLicenseTip1 => 'Licence in your name and still valid';

  @override
  String get dossierLicenseTip2 => 'Category A visible';

  @override
  String get dossierNoLicense => 'No licence? Deliver by bike or on foot';

  @override
  String get dossierTransportTitle => 'Deliver by bike or on foot?';

  @override
  String get dossierTransportBody =>
      'Choose your means of transport. The licence request is withdrawn and the rides offered adapt.';

  @override
  String get dossierPhotograph => 'Take a photo';

  @override
  String get dossierChoosePdf => 'Choose a PDF';

  @override
  String dossierFileAdded(String name) {
    return '$name · added today';
  }

  @override
  String get dossierAuthTip1 =>
      'The whole document, stamp and signature visible';

  @override
  String get dossierAuthTip2 =>
      'The decree number identical to the one in your file';

  @override
  String get dossierAuthTip3 =>
      'A flat photo without glare, or the PDF received from the ministry';

  @override
  String get dossierPharmacyDeleteNote =>
      'The refused document is deleted. The new one is used only to verify your pharmacy.';

  @override
  String get dossierHolder => 'Pharmacist in charge';

  @override
  String get dossierHolderHint => 'As it appears on the certificate';

  @override
  String get dossierOrderAccepted =>
      'Accepted document: this year’s certificate of registration with the Order, or the professional card.';

  @override
  String get dossierReviewTitle => 'Check and resend';

  @override
  String get dossierReviewIntroCourier =>
      'Check your changes before sending your file back to support.';

  @override
  String get dossierReviewIntroPharmacy =>
      'Check your changes before sending the file back to support.';

  @override
  String dossierToReverify(int count) {
    return 'To recheck · $count';
  }

  @override
  String get dossierNew => 'New';

  @override
  String get dossierToProvide => 'To provide';

  @override
  String get dossierModify => 'Edit';

  @override
  String get dossierValidatedUnchanged => 'Already validated, unchanged';

  @override
  String get dossierCertifyCourier =>
      'I certify these documents are mine and still valid';

  @override
  String get dossierCertifyPharmacy =>
      'I certify these documents are authentic and up to date';

  @override
  String get dossierResendCourier => 'Resend my file';

  @override
  String get dossierResendPharmacy => 'Resend the file';

  @override
  String dossierLineLicense(String year) {
    return 'Category A · valid until $year';
  }

  @override
  String get dossierSentTitle => 'File resent';

  @override
  String dossierSentIntroCourier(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Support rechecks only the $count documents you changed, within $hours h.',
      one: 'Support rechecks only the document you changed, within $hours h.',
    );
    return '$_temp0';
  }

  @override
  String dossierSentIntroPharmacy(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Support rechecks only the $count documents you changed, within $hours h.',
      one: 'Support rechecks only the document you changed, within $hours h.',
    );
    return '$_temp0';
  }

  @override
  String get dossierTlSentCourier => 'Application sent';

  @override
  String get dossierTlSentPharmacy => 'File sent';

  @override
  String get dossierTlResume => 'File to resume';

  @override
  String dossierTlResumeSub(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$date · $_temp0';
  }

  @override
  String dossierTodayAt(String time) {
    return 'Today, $time';
  }

  @override
  String get dossierTlRecheck => 'New verification';

  @override
  String dossierTlRecheckSub(String date) {
    return 'By $date at the latest';
  }

  @override
  String get dossierTlCourierEnd => 'Courier mode on';

  @override
  String get dossierTlCourierEndSub =>
      'You switch to “Available” whenever you like';

  @override
  String get dossierTlPharmacyEnd => 'Plan invoice, then opening';

  @override
  String get dossierTlPharmacyEndSub =>
      'Sent by your sales rep, after validation';

  @override
  String get dossierSentNoteCourier =>
      'You get a notification when a decision is made. If a document is refused again, you will see it here, with the reason.';

  @override
  String get dossierSentNotePharmacy =>
      'You get a notification when a decision is made. If a document is refused again, you will see it here, with the reason.';

  @override
  String koryXLinkReceivedFrom(String name) {
    return 'Link received from $name';
  }

  @override
  String koryXJoinChatNote(String group) {
    return 'By joining, you also enter the “$group” chat.';
  }

  @override
  String koryFinishJournalNoteGroup(String group) {
    return 'Participants are told in the $group chat. The journal keeps the date and your choice.';
  }

  @override
  String koryTActExtended(String title, String date) {
    return '“$title” is extended to $date';
  }

  @override
  String get koryXNoChatMembersNote =>
      'With no linked chat, you add each member yourself, from your contacts or by number. People who are not on Pokou get an invitation SMS.';

  @override
  String get koryXPickContactsTitle => 'Choose from my contacts';

  @override
  String get koryXPickContactsSub =>
      'Tick the people in your phone. Those on Pokou are marked.';

  @override
  String get koryXNotInContacts => 'Not in your contacts? Enter their number';

  @override
  String get koryXPlusActivatedBy => 'Kory Plus, activated by each member';

  @override
  String get koryXPlusOnceOpen => 'Just once, to open the tontine.';

  @override
  String get koryXPlusToActivate => 'To activate to join';

  @override
  String get koryXPlusOncePerMember => 'just once, by each member';

  @override
  String koryXPlusActivatedOf(String count, String total) {
    return '$count of $total members have activated it';
  }

  @override
  String get koryXPlusActivateTest => 'Activate Kory Plus (test)';

  @override
  String get koryXPlusActive => 'Activated';

  @override
  String koryXPlusStartsWhenAll(String total) {
    return 'The tontine starts when all $total have activated Kory Plus. Otherwise the activation stays valid for another tontine.';
  }

  @override
  String koryXPlusRemindMembers(String count) {
    return 'Remind the $count members';
  }

  @override
  String koryCurYourCurrency(String prefix) {
    return 'Your currency · from your number $prefix';
  }

  @override
  String get koryCurChange => 'Change';

  @override
  String get koryCurTitle => 'Your currency';

  @override
  String get koryCurIntro =>
      'Pokou suggests the currency of your number. Change it if you pay from another country: the payment options follow.';

  @override
  String koryCurFromNumber(String prefix) {
    return 'From your number $prefix';
  }

  @override
  String get koryCurOthers => 'Other currencies';

  @override
  String get koryCurEur => 'Euro';

  @override
  String get koryCurEurSub => 'Card, Wero or bank transfer · relay in Europe';

  @override
  String get koryCurXof => 'CFA franc (XOF)';

  @override
  String get koryCurXofSub => 'Togo, Côte d’Ivoire, Benin… · Mobile Money';

  @override
  String get koryCurXaf => 'CFA franc (XAF)';

  @override
  String get koryCurXafSub => 'Cameroon, Gabon, Congo… · Mobile Money';

  @override
  String get koryCurUsd => 'US dollar';

  @override
  String get koryCurGbp => 'Pound sterling';

  @override
  String get koryCurCardOrTransfer => 'Card or transfer service';

  @override
  String get koryCurNote =>
      'The pot counts in CFA francs. Between the euro and the CFA franc the rate is fixed; for other currencies the equivalent is indicative.';

  @override
  String get koryCurValidate => 'Confirm';

  @override
  String koryCurAmountToReceive(String name) {
    return 'Amount $name receives';
  }

  @override
  String koryCurEquivalent(String amount) {
    return '≈ $amount · fixed rate: €1 = 655.957 FCFA · excl. fees';
  }

  @override
  String get koryCurEquivalentOther =>
      'The equivalent in your currency is indicative: it depends on your transfer service or bank.';

  @override
  String get koryAccSimplest => 'Simplest: pay the relay';

  @override
  String get koryAccOneTransfer => 'one transfer';

  @override
  String koryAccRelayEurope(String details) {
    return 'Relay in Europe · $details';
  }

  @override
  String koryAccOrIban(String iban) {
    return 'or bank transfer to their IBAN · $iban';
  }

  @override
  String koryAccRelayExplain(String relay, String collector) {
    return '$relay groups the payments from Europe and sends one single transfer to $collector: fees are paid only once.';
  }

  @override
  String koryAccDirectlyTo(String name) {
    return 'Or directly to $name';
  }

  @override
  String koryAccDirectOnlyTo(String name) {
    return 'Directly to $name';
  }

  @override
  String koryAccDirectIntl(String operator, String amount) {
    return 'With an international transfer service that delivers to $operator. Enter $amount to receive, and the reference.';
  }

  @override
  String get koryAccAcceptsAllZone => 'Accepts all operators in the WAEMU zone';

  @override
  String koryAccNoticeIntl(String name) {
    return 'Pokou does not transfer money. Only the amount received, in FCFA, is counted: $name confirms on receipt. Your service or bank fees are at your expense.';
  }

  @override
  String get koryAccTitle => 'Receiving accounts';

  @override
  String get koryAccOnePerZone => 'one per zone';

  @override
  String get koryAccWestAfrica => 'West Africa · Mobile Money';

  @override
  String get koryAccRelayOptional => 'Relay in Europe · optional';

  @override
  String get koryAccEuropeDirect => 'Europe · collector’s account';

  @override
  String get koryAccVerified => 'verified';

  @override
  String get koryAccAccepted => 'accepted';

  @override
  String get koryAccPending => 'pending';

  @override
  String get koryAccAdd => 'Add an account or a relay';

  @override
  String get koryAccSingleTransfer => 'One grouped transfer to you';

  @override
  String get koryAccAddTitle => 'Receiving account in Europe';

  @override
  String get koryAccMethod => 'Method';

  @override
  String get koryAccIdWero => 'Wero number or e-mail';

  @override
  String get koryAccIdIban => 'IBAN';

  @override
  String get koryAccViaRelay => 'Through a relay';

  @override
  String get koryAccRelayHint =>
      'A relay groups the payments from Europe and sends you one transfer. They must accept.';

  @override
  String get koryAccChooseRelay => 'Choose the relay';

  @override
  String get koryAccSave => 'Add';

  @override
  String get koryAccRemove => 'Remove this account';

  @override
  String get koryAccInvalid =>
      'Invalid account: check the identifier you entered.';

  @override
  String koryAccRelayInvite(String name) {
    return '$name asks you to be the relay in Europe: you group the payments, then send one single transfer to the collector.';
  }

  @override
  String get koryAccAccept => 'Accept';

  @override
  String get koryAccDecline => 'Decline';

  @override
  String get koryAccRelayRole => 'Relay';

  @override
  String get koryAccCopyIban => 'Copy IBAN';

  @override
  String get koryHomeReassure =>
      'Pokou never touches the money: everyone pays from their own Mobile Money.';

  @override
  String get koryHomeCreateSection => 'Create';

  @override
  String get koryTileCagnotteHint => 'Everyone gives what they want';

  @override
  String get koryTileCotisationHint => 'Same amount every due date';

  @override
  String get koryTileTontineHint => 'Everyone receives in turn';

  @override
  String get koryTileNoFees => 'No fees';

  @override
  String get koryTilePlusTag => 'Kory Plus';

  @override
  String get callsNewCall => 'New call';

  @override
  String get callsNewCallAudio => 'Audio';

  @override
  String get callsNewCallHint =>
      'Pick one person, or several for a group call.';

  @override
  String get callsNewCallStart => 'Call';

  @override
  String callsNewCallStartGroup(int count) {
    return 'Call $count people';
  }

  @override
  String get callsUnknownCut => 'Unknown, call muted';

  @override
  String get callsUnknownNote =>
      'Muted calls from unknown numbers stay in the list. You can call them back or block them.';

  @override
  String get callsVideoIncoming => 'Incoming video';

  @override
  String get callsVideoOutgoing => 'Outgoing video';

  @override
  String get composerAddText => 'Add text';

  @override
  String get composerTextHint => 'Write your text';

  @override
  String get composerTextDone => 'Done';

  @override
  String get composerAddPhoto => 'Add a photo';

  @override
  String get composerRemovePhoto => 'Remove this photo';

  @override
  String composerPhotoN(int number) {
    return 'Photo $number';
  }

  @override
  String get composerHd => 'HD';

  @override
  String get composerHdNote =>
      'Photos are compressed to save your data. “HD” sends the original quality.';

  @override
  String get composerHdOnNote =>
      'Original quality: photos will be heavier to send.';

  @override
  String composerSendPhotos(int count) {
    return 'Send $count photos';
  }

  @override
  String get proofCardActive => 'Proof mode on';

  @override
  String proofCardBody(String who, String date) {
    return 'Turned on by $who on $date. In a one-to-one chat, only the person who turned it on can turn it off.';
  }

  @override
  String get proofExportSubtitle => 'Dated, with deleted messages flagged';

  @override
  String get proofChip => 'Proof mode';

  @override
  String get securityCodeTitle => 'Verify security code';

  @override
  String get securityCodeUnavailable =>
      'Can’t compute the code right now. Check your connection.';

  @override
  String securityCodeNoKeys(String name) {
    return '$name has no encryption key yet: there is no code to compare.';
  }

  @override
  String securityCodeBody(String name) {
    return 'Compare this code with the one on $name’s phone, in person or another way. If they match, your chat is end-to-end encrypted with nobody in between.';
  }

  @override
  String get securityCodeCopied => 'Code copied';

  @override
  String get securityCodeCopy => 'Copy code';

  @override
  String get securityCodeEncryption => 'Encryption';

  @override
  String get securityCodeEncryptionSub =>
      'Messages and calls are end-to-end encrypted. Verify the security code.';

  @override
  String get voiceSpeedLabel => 'Playback speed';

  @override
  String get messageDeletedGeneric => 'This message was deleted';

  @override
  String get messageDeletedByYou => 'You deleted this message';

  @override
  String get statusForwardUnavailable => 'This status can\'t be forwarded.';

  @override
  String get statusSearchTooltip => 'Search a status';

  @override
  String get statusSearchNone => 'No status matches your search.';

  @override
  String get actionClear => 'Clear';

  @override
  String comAnnouncementsHeader(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$name · $_temp0';
  }

  @override
  String comAnnouncementReach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'all $count members',
      one: '1 member',
    );
    return 'Your announcement goes to $_temp0';
  }

  @override
  String get comAnnouncementsSystemNote =>
      'Only administrators write here. Members react or reply privately to the author of the announcement.';

  @override
  String get comJoinedGroupNote => 'You joined the group from the community.';

  @override
  String get comReplyPrivately => 'Reply privately';

  @override
  String get comAdminTag => 'admin';

  @override
  String get captureBlockedTitle => 'Screenshot blocked';

  @override
  String get captureBlockedNote =>
      'Statuses are protected to respect their author’s privacy. A screenshot gives a black image.';

  @override
  String get captureBlockedProfile =>
      'Profile photos are protected. A screenshot gives a black image.';

  @override
  String get statusMediaToolsHint =>
      'Pencil: change the colour of the photo or video. Text: write over it. Music: pick a clip.';

  @override
  String annSoldDiscussionExcerpt(String date, String extrait) {
    return 'Chat of $date · “$extrait”';
  }

  @override
  String assimeReviewsSubPro(int count) {
    return 'Pro seller · $count rated sales';
  }

  @override
  String assimeReviewsSubPrivate(int count) {
    return 'Private seller · $count rated sales';
  }

  @override
  String get assimeNegotiableCheck => 'Negotiable price';

  @override
  String get assimeAlertsDaily =>
      'An alert sends you at most one notification a day.';

  @override
  String get honamPPhotoSharp => 'Sharp photo';

  @override
  String get honamPPhotoBlurry => 'Blurry photo';

  @override
  String get honamPPhotoBlurryHelp =>
      'The pharmacy may not be able to read the text. Retake the photo, flat and well lit.';

  @override
  String offiProposedAttachedHintSec(int seconds) {
    return 'They see it $seconds s before the others';
  }

  @override
  String officineDispatchNoAnswerSec(String name, int seconds) {
    return '$name didn’t answer within $seconds s';
  }

  @override
  String officineDispatchNoAnswerManySec(int count, int seconds) {
    return '$count regular couriers didn’t answer within $seconds s';
  }

  @override
  String offiInviteYourCouriersBodySec(int seconds) {
    return 'Your rides are offered to them first, for $seconds s, before other couriers in the area. They remain free to work for other pharmacies. They must be validated Pokou couriers.';
  }

  @override
  String get courierPacksOutside =>
      'Membership and packs are paid outside the app. Here you see your membership, your pack and your remaining rides.';

  @override
  String get courierMembershipOn => 'Active';

  @override
  String get courierMembershipOff => 'Not active yet';

  @override
  String get courierCurrentPackLine => 'Current pack';

  @override
  String get courierNoPack => 'None';

  @override
  String get courierRidesLeftLine => 'Rides left';

  @override
  String get courierPacksTitle => 'Packs';

  @override
  String get courierCurrentPack => 'Current';

  @override
  String courierPackExhaustedOutside(String gain) {
    return 'This ride earns you $gain. Once your pack is renewed outside the app, you can accept new rides.';
  }

  @override
  String get offiInvoiceBySales =>
      'Your subscription and credit are invoiced by your Pokou sales contact: you receive an invoice. Nothing is paid in the app.';

  @override
  String get officineRegPerYear => 'per year';

  @override
  String get offiInvoiceBySalesShort =>
      'Invoice sent by your Pokou sales contact';

  @override
  String get courierLicenceQuestion => 'Do you have a driving licence?';

  @override
  String get courierLicenceA => 'Licence A · motorbike';

  @override
  String get courierLicenceB => 'Licence B · car';

  @override
  String get courierNoLicence => 'I don’t have a licence';

  @override
  String get courierTransportCarTitle => 'Car';

  @override
  String get courierLicenceARequired => 'licence A required';

  @override
  String get courierLicenceBRequired => 'licence B required';

  @override
  String get courierTransportNote2 =>
      'Your licence is checked at the next step, with your ID. The rides offered depend on your means of transport. Courier mode is not available before age 18.';

  @override
  String courierLicenceShot(String licence) {
    return 'Photograph your licence $licence';
  }

  @override
  String courierLicenceShotHint(String licence) {
    return 'Front side, category $licence visible';
  }

  @override
  String get courierNoLicenceTitle => 'No licence';

  @override
  String get courierNoLicenceLead =>
      'To deliver by motorbike or car you need the matching licence: A for a motorbike, B for a car. Here is why there is no exception.';

  @override
  String get courierNoLicenceLawTitle => 'It’s the law';

  @override
  String get courierNoLicenceLawBody =>
      'In Togo as in Côte d’Ivoire, riding a motorbike or driving a car without a licence is forbidden. Your motorbike can be seized.';

  @override
  String get courierNoLicenceInsTitle => 'Your insurance';

  @override
  String get courierNoLicenceInsBody =>
      'Without a licence, the insurer can claim against you after an accident: you could end up paying for the damage yourself.';

  @override
  String get courierNoLicenceWaitTitle => 'Those waiting for you';

  @override
  String get courierNoLicenceWaitBody =>
      'Patients are waiting for their medicines, customers for their parcels. Every ride must arrive safely, for them and for you.';

  @override
  String get courierNoLicenceNow => 'You can deliver right now';

  @override
  String get courierNoLicenceLater =>
      'The day you get your licence, add it to your courier profile: once checked, you also receive motorbike and car rides.';

  @override
  String get courierNoLicenceGo => 'Deliver by bike or on foot';

  @override
  String get courierHaveLicence => 'I have a licence';

  @override
  String courierPackOffered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free rides',
      one: '1 free ride',
    );
    return '$_temp0';
  }

  @override
  String get courierPackExactTen => 'Exactly the price of 10% of the rides';

  @override
  String get courierCarryNote =>
      'If Honam doesn’t offer you enough rides, your remaining credit carries over to the next month and Honam gives you a free month of Win Pokou. If you turn down 3 offered rides, your credit is still carried over but the month’s membership is due.';

  @override
  String courierPackSpentSubtitle(String month) {
    return 'Win Pokou · $month';
  }

  @override
  String courierPackSpentBody(int done, String amount) {
    return '$done rides delivered out of $done this month, $amount earned. You receive new rides as soon as a pack is active.';
  }

  @override
  String courierPackSpentNote(String month) {
    return 'Your Win Pokou membership for $month is active. A ride in progress is never cut off.';
  }

  @override
  String get courierPackSpentCardSub =>
      'You receive new rides as soon as a pack is active';

  @override
  String get honamMyPosition => 'My location';

  @override
  String get honamAnotherAddress => 'Another address';

  @override
  String get honamSortedFromPosition => 'Sorted by distance from your location';

  @override
  String get honamNearAddress => 'Pharmacies near this address';

  @override
  String get honamSearchAction => 'Search';

  @override
  String get honamRelativeHint =>
      'For a relative in another city or another country.';

  @override
  String get honamPlaceTitle => 'Your relative’s address or neighbourhood';

  @override
  String get honamPlaceHint => 'Neighbourhood, city or country';

  @override
  String get honamPlaceNone => 'No place found';

  @override
  String get honamChange => 'Change';

  @override
  String get honamSearchTitle => 'Find a pharmacy';

  @override
  String get honamSearchSub => 'Manual search, if a product is missing';

  @override
  String get honamSearchHint => 'A pharmacy or a neighbourhood';

  @override
  String get honamFilterNearest => 'Nearest';

  @override
  String get honamFilterOnDuty => 'On duty';

  @override
  String honamSearchAround(String place) {
    return 'Around $place, nearest first';
  }

  @override
  String get honamSearchStockNote =>
      'Honam doesn’t know the stock: the pharmacy confirms availability in its quote. The same prescription photo is sent.';

  @override
  String get honamSearchNone => 'No pharmacy found';

  @override
  String get honamPMissingElse => 'Look for the product elsewhere';

  @override
  String honamPMissingElseBody(String amount) {
    return 'You receive the rest and the pharmacy refunds you $amount. Honam opens the search for nearby pharmacies that have it.';
  }

  @override
  String get hnxEmergencyScreenTitle => 'Emergencies';

  @override
  String get hnxEmergencyScreenSub => 'Emergency numbers of the country';

  @override
  String get hnxEmergencyFootnote =>
      'The numbers shown depend on the country where you are. In Côte d’Ivoire for example: police 170, fire brigade 180, ambulance 185.';

  @override
  String get honamAbroadLink => 'Paying from abroad?';

  @override
  String get honamAbroadLinkSub => 'With a transfer service to Mobile Money';

  @override
  String get honamAbroadTitle => 'Pay from abroad';

  @override
  String honamAbroadCurrency(String dial) {
    return 'Your currency · from your number $dial';
  }

  @override
  String get honamAbroadAmount => 'Amount the pharmacy must receive';

  @override
  String honamAbroadRate(String amount) {
    return '≈ $amount · fixed rate: €1 = 655.957 FCFA · excluding fees';
  }

  @override
  String get honamAbroadStep1 => 'Open your transfer app';

  @override
  String get honamAbroadStep1Sub =>
      'A service that delivers to Mobile Money in Togo, or your Mobile Money app';

  @override
  String get honamAbroadStep2 => 'Send to the pharmacy';

  @override
  String honamAbroadStep2Sub(String wallet, String amount) {
    return '$wallet, $amount to be received';
  }

  @override
  String get honamAbroadStep3 => 'Enter the reference';

  @override
  String honamAbroadStep3Sub(String reference) {
    return '$reference, then come back here';
  }

  @override
  String get honamAbroadStep3Empty =>
      'The one in the confirmation SMS, then come back here';

  @override
  String get honamAbroadNote =>
      'Pokou does not transfer the money. The pharmacy confirms once it has received the amount in FCFA, then prepares the order. Your service’s fees are at your expense.';

  @override
  String get honamAbroadSent => 'I’ve sent the payment';

  @override
  String get courierPackSpentTitle => 'Pack used up';

  @override
  String get assimeMessagesSubtitle => 'Your chats about listings';

  @override
  String assimeMessagesBuying(int count) {
    return 'Buying · $count';
  }

  @override
  String assimeMessagesSelling(int count) {
    return 'Selling · $count';
  }

  @override
  String get assimeMessagesNote =>
      'Messages about a listing stay here, in Assimé: they don’t mix with your Pokou chats. Your number is never shown.';

  @override
  String get assimeMessagesSearchHint => 'Item or person';

  @override
  String get assimeMessagesNoMatch => 'No chat matches your search.';

  @override
  String assimeCodeIntro(String seller) {
    return '$seller confirmed the handover of the item. Here is your validation code:';
  }

  @override
  String assimeCodeGive(String seller) {
    return 'Give it to the seller only once you have the item in hand. They close the sale, then you can rate $seller.';
  }

  @override
  String assimeRateInviteCode(String price, String seller) {
    return 'Sale closed with your code: you bought this item for $price. Rate $seller.';
  }

  @override
  String get assimeHandoverPick =>
      'Are you with the buyer? Choose them: they receive a validation code to give you to close the sale.';

  @override
  String assimeCloseWith(String product, String buyer) {
    return '$product · with $buyer';
  }

  @override
  String assimeCloseDelivered(String time) {
    return 'Order confirmed and delivered · $time';
  }

  @override
  String assimeCloseSent(String buyer) {
    return '$buyer has just received a validation code in your Assimé chat.';
  }

  @override
  String assimeCloseAsk(int digits, String buyer) {
    return 'Ask them for the $digits-digit code and enter it: the sale closes and $buyer is invited to rate you.';
  }

  @override
  String assimeCloseFinalPrice(String price) {
    return 'Final price: $price, visible only to you and the buyer.';
  }

  @override
  String get assimeCloseSafety =>
      'Hand over the item in person, in a public place. Pokou never collects any payment and will never ask for your Mobile Money PIN.';

  @override
  String assimeCloseNoCode(String buyer) {
    return '$buyer didn’t get a code?';
  }

  @override
  String onbStepOf(String step, String total) {
    return 'Step $step of $total';
  }

  @override
  String get ageBirthTitle => 'Your date of birth';

  @override
  String get ageBirthLabel => 'Your date of birth';

  @override
  String get ageBirthHint => 'dd / mm / yyyy';

  @override
  String get ageBirthWhy =>
      'Pokou asks for your date of birth to adapt the app to your age.';

  @override
  String get ageBirthPrivacy =>
      'Nobody will see your date of birth. You can correct it only once.';

  @override
  String get ageBirthInvalid => 'This date of birth is not valid.';

  @override
  String get ageBirthRequired => 'Enter your date of birth to continue.';

  @override
  String get ageBirthLocked =>
      'The date of birth can be corrected only once. Write to support: they will fix it after checking your ID.';

  @override
  String parTeenNoticeTitle(int age) {
    return 'You are $age';
  }

  @override
  String get parTeenNoticeBody =>
      'Until you are 18, a parent goes along with you on Pokou. They set who can write to you and what you share. They never read your messages.';

  @override
  String get parContinueWithParent => 'Continue with a parent';

  @override
  String ageReservedTitle(String module) {
    return '$module opens at 18';
  }

  @override
  String get ageReservedKoryIntro =>
      'Pots, contributions and tontines move money around: they are for people aged 18 and over, like Assimé, Honam and Pokou certified.';

  @override
  String ageReservedOtherIntro(String module) {
    return '$module is for people aged 18 and over.';
  }

  @override
  String get ageReservedCanTeen =>
      'You can already chat, call, share your statuses and watch Griot.';

  @override
  String get ageReservedCanChild =>
      'You can already chat and call the people your parent has chosen.';

  @override
  String get ageReservedBack => 'Back to chats';

  @override
  String get ageReservedNote =>
      'Your date of birth is never shown. A mistake? Write to support: they will fix it after checking your ID.';

  @override
  String get griotTitle => 'Griot';

  @override
  String get griotSubtitle => 'Our stories on video';

  @override
  String get griotHeroKicker => 'The Pokou series';

  @override
  String get griotHeroTitle => 'Our stories, our codes, told on video';

  @override
  String get griotHeroBody => 'For all ages.';

  @override
  String get griotAll => 'All';

  @override
  String griotEpisodeOf(String series, int number) {
    return '$series · episode $number';
  }

  @override
  String griotMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get griotEmpty => 'No episodes yet.';

  @override
  String get griotLoadFailed =>
      'Griot could not be loaded. Try again in a moment.';

  @override
  String get griotHomeTitle => 'Griot · The Pokou series';

  @override
  String griotNewEpisode(String series) {
    return 'New episode · $series';
  }

  @override
  String get griotPlayError => 'This video cannot be played.';

  @override
  String get griotWatchYoutube => 'Watch on YouTube';

  @override
  String get parPairingTitle => 'With your parent';

  @override
  String get parPairingStep => 'Sign-up · step 4 of 4';

  @override
  String get parPairingIntro =>
      'Show this code to your parent. They scan it with their own phone.';

  @override
  String get parPairingValid => 'Valid for 10 minutes';

  @override
  String get parPairingExpired => 'This code has expired';

  @override
  String get parPairingStep1 => 'Your parent opens Pokou';

  @override
  String get parPairingStep1Sub =>
      'More, then Parental control, then Accompany a child';

  @override
  String get parPairingStep2 => 'They scan this code';

  @override
  String get parPairingStep2Sub =>
      'They confirm they are your parent and an adult';

  @override
  String get parPairingStep3 => 'They choose a PIN code';

  @override
  String get parPairingStep3Sub => 'This code protects your settings';

  @override
  String get parPairingScanned => 'My parent has scanned';

  @override
  String get parPairingNotYet =>
      'Your parent has not confirmed yet. Ask them to scan this code.';

  @override
  String get parPairingNewCode => 'Show a new code';

  @override
  String get parPairingInvite =>
      'My parent doesn’t have Pokou: invite them by SMS';

  @override
  String get parInviteSms =>
      'I’m signing up for Pokou and I need you to set up my parental control. Download Pokou: https://pokou.app';

  @override
  String get parMoreRow => 'Parental control';

  @override
  String get parMoreRowSub => 'Accompany a child';

  @override
  String get parHubTitle => 'Parental control';

  @override
  String parHubSubtitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count children accompanied',
      one: '1 child accompanied',
    );
    return '$name · $_temp0';
  }

  @override
  String get parHubSubtitleNone => 'No child accompanied';

  @override
  String get parHubEmpty =>
      'Accompany a child under 18: you set who can write to them and what they see, and you receive alerts. You never read their messages.';

  @override
  String get parHubAdd => 'Accompany a child';

  @override
  String get parHubPrivacy =>
      'You see what changes on their account, never their messages or calls: they stay end-to-end encrypted.';

  @override
  String parChildTitle(String name, int age) {
    return '$name · $age years old';
  }

  @override
  String parChildSince(String date) {
    return 'Control active since $date · until they turn 18';
  }

  @override
  String parRequestTitle(String name) {
    return '$name is asking for your approval';
  }

  @override
  String parRequestBody(String other) {
    return 'Receive messages from $other, who is not in their contacts.';
  }

  @override
  String get parRequestRefuse => 'Decline';

  @override
  String get parRequestAccept => 'Accept with my PIN';

  @override
  String get parAlerts => 'Alerts';

  @override
  String get parAlertsNone => 'Nothing to report for now.';

  @override
  String parAlertContact(String name, String detail) {
    return '$name added $detail';
  }

  @override
  String parAlertGroup(String name, String detail) {
    return '$name joined “$detail”';
  }

  @override
  String parAlertName(String name, String detail) {
    return '$name changed their name: $detail';
  }

  @override
  String parAlertPhoto(String name) {
    return '$name changed their photo';
  }

  @override
  String get parAlertKindContact => 'new contact';

  @override
  String get parAlertKindGroup => 'new group';

  @override
  String get parAlertKindProfile => 'profile';

  @override
  String get parScanTitle => 'Accompany a child';

  @override
  String get parScanSubtitle => 'Parental control';

  @override
  String get parScanIntro => 'Scan the code shown on your child’s phone.';

  @override
  String get parScanManual => 'Can’t read the code?';

  @override
  String get parScanManualHint => 'Type the code';

  @override
  String get parScanNoCamera =>
      'The camera is not available. Type the code shown on your child’s phone.';

  @override
  String parConfirmTitle(String name) {
    return 'Accompany $name';
  }

  @override
  String parConfirmAsks(int age) {
    return '$age years old · asks you to accompany them';
  }

  @override
  String get parConfirmParent => 'I am their parent or legal representative';

  @override
  String get parConfirmAdult => 'I am over 18';

  @override
  String get parConfirmChecks =>
      'Confirm that you are their parent (or legal representative) and an adult.';

  @override
  String get parConfirmPinTitle => 'Your parental PIN code';

  @override
  String get parPinLabel => 'PIN code (6 digits)';

  @override
  String get parPinAgain => 'Confirm your PIN code';

  @override
  String parConfirmPinHelp(String name) {
    return 'It protects $name’s settings. Loosening a setting will need this code; $name can always tighten one alone.';
  }

  @override
  String get parPinSix => 'The PIN code has 6 digits.';

  @override
  String get parPinMismatch => 'The two PIN codes do not match.';

  @override
  String get parPinWrong => 'Wrong parental PIN code.';

  @override
  String get parPinLocked => 'Too many attempts. Try again in a few minutes.';

  @override
  String get parParentMustBeAdult => 'A parent must be 18 or older.';

  @override
  String parSettingsTitle(String name) {
    return '$name’s settings';
  }

  @override
  String get parSettingsProtected => 'Protected by your PIN code';

  @override
  String get parWho => 'Who can write and call';

  @override
  String get parWhoContacts => 'Their contacts';

  @override
  String get parWhoContactsSub => 'Others wait for your approval';

  @override
  String get parWhoApproved => 'Only the contacts I approve';

  @override
  String get parPrivacy => 'Privacy';

  @override
  String get parGroups => 'Groups';

  @override
  String get parGroupsSub => 'Only their contacts can add them';

  @override
  String get parProfile => 'Photo, statuses and “last seen”';

  @override
  String get parProfileSub => 'Visible to their contacts';

  @override
  String get parServices => 'Services';

  @override
  String get parStatuses => 'Statuses';

  @override
  String get parGriot => 'Griot, our stories on video';

  @override
  String get parBaba => 'Baba, content adapted for young people';

  @override
  String get parClosedNote =>
      'Kory, Assimé, Honam and Pokou certified stay closed until they turn 18.';

  @override
  String get parChildRule =>
      'Under 13, the account is managed by the parent: messages and calls only, with the contacts you approve. Kory, Assimé, Honam and Pokou certified stay closed until they turn 18.';

  @override
  String get parActivate => 'Turn on parental control';

  @override
  String get parUnlinkTitle => 'Stop accompanying';

  @override
  String get parUnlinkBody =>
      'Your child’s account will stay closed until a parent takes control again (or until they turn 18).';

  @override
  String get parUnlinkConfirm => 'Stop';

  @override
  String parPlusBanner(String parent) {
    return 'Parental control · with $parent';
  }

  @override
  String get parPlusBannerSub => 'Your messages stay private';

  @override
  String get parPlusBannerNone => 'Parental control';

  @override
  String get parPlusBannerNoneSub =>
      'A parent must accompany you: show your code';

  @override
  String get parServicesOpenAt18 =>
      'Kory, Honam, Assimé and the other services open when you turn 18.';

  @override
  String get parNoParentTitle => 'A parent must accompany you';

  @override
  String get parNoParentBody =>
      'Show your code: your messages and calls open once they have scanned it.';

  @override
  String parManagedBy(String parent) {
    return 'Account managed by $parent';
  }

  @override
  String get parManagedBody =>
      'Only the contacts chosen by your parent can write to you and call you.';

  @override
  String get parManagedFooter =>
      'No statuses or other services before 13. Griot is on your home screen if your parent allows it. Someone new wants to write to you? The request goes to your parent: they accept or decline.';

  @override
  String get parPendingTitle => 'Message waiting';

  @override
  String parPendingTile(String other) {
    return '$other tried to write to you';
  }

  @override
  String get parPendingBody =>
      'This person tried to write to you. You and your parent chose who can do that: they will be able to write to you if your parent accepts.';

  @override
  String get parRequestScreenTitle => 'Message request';

  @override
  String get parRequestUnknown => 'Unknown number';

  @override
  String get parRequestNotContact => 'not in your contacts';

  @override
  String get parAskParent => 'Ask my parent';

  @override
  String get parAskParentSent => 'The request has gone to your parent.';

  @override
  String get parBlockReport => 'Block and report';

  @override
  String get parRequestAdvice =>
      'If someone makes you uncomfortable, block them and talk to your parent or a trusted adult.';

  @override
  String get parMineTitle => 'My parental control';

  @override
  String get parMineIntro =>
      'Your parent sets up your account. They see what changes (new contact, group, name, photo), never your messages.';

  @override
  String get parMineLoosen =>
      'You can close a setting on your own. To reopen one, your parent must do it with their PIN code.';

  @override
  String get proofKeptLead => 'Deleted message, still visible:';

  @override
  String proofDeletedByAuthorAt(String time) {
    return 'Deleted by its author at $time';
  }

  @override
  String proofReadySubtitlePages(String name, String pages, String size) {
    return '$name · $pages pages · $size KB';
  }

  @override
  String get proRecentStatus => 'Recent status';

  @override
  String welcomeBackBadgeActive(String badge) {
    return '$badge badge active';
  }

  @override
  String get badgeCertifiedLabel => 'Pokou certified';

  @override
  String get certPitchIdentity =>
      'Your verified identity, and a record of what people write to you.';

  @override
  String get certAdvIdentityTitle => 'A verified identity';

  @override
  String get certAdvIdentityBody =>
      'Pokou checks your ID document. You then show your verified name, or your nickname with the badge.';

  @override
  String get certOfferFooter =>
      'The trial starts with the check of your ID document. The badge appears once your subscription is active.';

  @override
  String get certOfferFooterIos =>
      'After your ID check, you confirm the trial with the App Store. Cancel in iPhone settings at least 24 h before the period ends.';

  @override
  String get certAfterTrial => 'After the one-month trial';

  @override
  String certPricePerMonth(String price) {
    return '$price per month';
  }

  @override
  String certPricePerYear(String price) {
    return '$price per year';
  }

  @override
  String certSubscribeIos(String price) {
    return 'Subscribe · $price';
  }

  @override
  String get certRestorePurchases => 'Restore my purchases';

  @override
  String get certPurchaseFailed => 'The purchase did not go through.';

  @override
  String get certPurchasePending => 'Purchase waiting for approval.';

  @override
  String get certStoreUnavailable =>
      'The App Store is not available right now.';

  @override
  String get certIdTitle => 'Verify your identity';

  @override
  String get certIdSubtitle => 'Pokou certified · before the trial';

  @override
  String get certIdIntro =>
      'Choose your document and photograph it. No selfie: the document is enough.';

  @override
  String get certIdCni => 'ID card';

  @override
  String get certIdPassport => 'Passport';

  @override
  String get certIdVoter => 'Voter card';

  @override
  String get certIdFrontAdd => 'Photograph the front';

  @override
  String get certIdFrontDone => 'Front · readable';

  @override
  String get certIdBackAdd => 'Photograph the back';

  @override
  String get certIdBackDone => 'Back · readable';

  @override
  String get certIdNameLabel => 'Name read on your document';

  @override
  String get certIdNameHint =>
      'A reading error? Retake the photo of the front.';

  @override
  String get certIdConsent =>
      'I agree that Pokou checks my document to certify my identity.';

  @override
  String get certIdPrivacy =>
      'Your document is only used for this check. It is encrypted and deleted 30 days after the decision; Pokou only keeps your verified name and the date.';

  @override
  String get certIdSend => 'Send my document';

  @override
  String get certIdPendingTitle => 'Check in progress';

  @override
  String certIdPendingBody(String hours) {
    return 'Support checks your document within $hours h. You get a notification as soon as it is decided, and your one-month trial then begins.';
  }

  @override
  String get certIdRejectedTitle => 'Document to resend';

  @override
  String certIdRejectedBody(String note) {
    return 'Your document could not be verified: “$note”.';
  }

  @override
  String get certIdResend => 'Send another document';

  @override
  String get certIdChoose => 'Take a photo';

  @override
  String get certIdFromGallery => 'Choose from gallery';

  @override
  String get certDisplayTitle => 'Verified name or nickname';

  @override
  String get certDisplaySubtitle => 'Pokou certified · what others see';

  @override
  String certIdVerifiedLine(String name) {
    return 'Identity verified: $name';
  }

  @override
  String get certDisplayWho => 'What your contacts and groups see';

  @override
  String get certDisplayName => 'My verified name';

  @override
  String get certDisplayNameSub => 'Your name, as it appears on your document';

  @override
  String get certDisplayPseudo => 'My nickname';

  @override
  String certDisplayPseudoSub(String name) {
    return '$name · editable in your profile';
  }

  @override
  String get certDisplayNote =>
      'With your nickname, everyone knows your identity is verified without seeing your name. The dated proof-mode export always carries your verified name. With Pro, the business name and “Managed by” stay displayed.';

  @override
  String get certDisplayShownLabel => 'Shown';

  @override
  String get certDisplayShownName => 'Verified name';

  @override
  String get certDisplayShownPseudo => 'Verified identity';

  @override
  String get certDisplayRow => 'Verified name or nickname';

  @override
  String get certDisplayRowSub => 'Choose what others see';

  @override
  String get certBadgeActiveBodyId =>
      'Your contacts see your verified-identity badge.';

  @override
  String get certIdentityVerifiedSub => 'Identity verified · ID card';

  @override
  String get certActiveUntilLabel => 'Active until';

  @override
  String get certPauseRow => 'Pause my certification';

  @override
  String certPauseRowSub(String date) {
    return 'Can be resumed until $date';
  }

  @override
  String get certPauseAppbar => 'Pause';

  @override
  String get certPauseHeading => 'Pause your certification?';

  @override
  String get certPauseSub =>
      'You can resume it whenever you like, until your subscription ends.';

  @override
  String get certPauseDuring => 'During the pause, hidden';

  @override
  String get certPauseHideBadge => 'Your verified-identity badge';

  @override
  String get certPauseHideProof =>
      'Proof mode for new messages and the dated export';

  @override
  String certPauseWarn(String date) {
    return 'The pause does not extend your subscription: it ends on $date, paused or not.';
  }

  @override
  String get certPauseAction => 'Pause';

  @override
  String get certHeldAppbarSub => 'Paused';

  @override
  String get certHeldTitle => 'Your certification is paused';

  @override
  String certHeldSince(String date) {
    return 'Since $date. Your contacts no longer see your badge.';
  }

  @override
  String get certHeldUntil => 'Subscription until';

  @override
  String get certHeldReactivable => 'Can still be resumed for';

  @override
  String certHeldDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
      zero: 'less than a day',
    );
    return '$_temp0';
  }

  @override
  String get certHeldPausedLabel => 'Paused';

  @override
  String certHeldNote(String date) {
    return 'After $date, the pause ends with your subscription. Pokou certified Pro pauses the same way: Pro badge and Pro profile hidden.';
  }

  @override
  String get certHeldResume => 'Resume my certification';

  @override
  String get certStoppedTitle => 'Badge stopped';

  @override
  String certStoppedBody(String due, String since, String days) {
    return 'Your subscription was not renewed on $due. Your badge has been hidden since $since, after $days days of grace.';
  }

  @override
  String get certStoppedStopped => 'What is stopped';

  @override
  String get certStoppedBadge => 'The verified-identity badge';

  @override
  String get certStoppedNote =>
      'Your badge shows again as soon as your subscription is renewed.';

  @override
  String get certUnderstood => 'Got it';

  @override
  String get certWithBadge => 'With your badge';

  @override
  String get certWithoutBadge => 'Without the badge';

  @override
  String get certWithBadgeShown =>
      'Your badge shows, with your name verified by your ID document';

  @override
  String get certNoPurchaseHere =>
      'Your subscription is managed outside the app.';

  @override
  String get proStepActivateTitle =>
      'Your subscription is activated and your badge shows';

  @override
  String get proStepActivateBody => 'Nothing to pay before the validation';

  @override
  String get proStepActivateBadge => 'Activation and Pro badge';

  @override
  String get proNameShownAfterActivation =>
      'Your business name shows as soon as it is activated';

  @override
  String get proReplacesCertifiedNoDouble =>
      'Your Pokou certified badge ends: the Pro badge replaces it, with no double subscription.';

  @override
  String get proPendingKeepShort =>
      'Meanwhile you keep your Pokou certified badge, your chats and proof mode.';

  @override
  String get proofEphemeralStops => 'Disappearing messages stop in this chat.';

  @override
  String get proofEphemeralStopsGroup =>
      'Disappearing messages stop in this group.';

  @override
  String get certIdCniLong => 'ID card';

  @override
  String certIdVerifiedOn(String document, String date) {
    return '$document · on $date';
  }

  @override
  String get hnxEmergencyMore => 'Other numbers for the country';

  @override
  String get hnxEmergencyWarning =>
      'Pokou is not an emergency service: call the emergency services directly. The call goes from your phone, not through Pokou.';

  @override
  String get hnxEmergencyByPhone => 'Based on your number';

  @override
  String hnxEmergencyByPosition(String place) {
    return 'Detected from your location · $place';
  }

  @override
  String get hnxEmergencyChosen => 'Chosen by you';

  @override
  String get hnxEmergencyPickCountry => 'Choose the country';

  @override
  String get honamCurrencyEur => 'Euro';

  @override
  String get honamCurrencyXof => 'CFA franc';

  @override
  String get honamPlaceSearching => 'Looking up the place…';

  @override
  String courierEarnRange(String min, String max) {
    return '$min to $max';
  }

  @override
  String get courierEarnCaption =>
      'per ride depending on distance, paid to your Mobile Money account, whenever you want, near you';

  @override
  String get courierOffered => 'Offered';

  @override
  String offiPricePerMonth(String amount) {
    return '$amount per month';
  }

  @override
  String offiPriceLaunchPerMonth(String amount) {
    return '$amount per month · launch offer';
  }

  @override
  String offiPriceWetriThen(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'For $months months',
      one: 'For 1 month',
    );
    return '$_temp0, then $amount per month';
  }

  @override
  String offiPriceWetriThenFrom(int months, String amount, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'For $months months',
      one: 'For 1 month',
    );
    return '$_temp0, then $amount per month from $date';
  }

  @override
  String offiPriceWetriThenShort(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'for $months months',
      one: 'for 1 month',
    );
    return '$_temp0, then $amount per month';
  }

  @override
  String offiPricePerYear(String amount) {
    return '$amount per year';
  }

  @override
  String offiPriceEpeThen(String amount, String after) {
    return '$amount for the first 12 months, then $after per year on renewal';
  }

  @override
  String offiPriceFirstYear(String amount) {
    return '$amount the first year';
  }

  @override
  String offiPriceEpeThenShort(String after) {
    return 'for the first 12 months, then $after per year on renewal';
  }

  @override
  String get offiPriceLaunchNote =>
      'Launch offer reserved for pharmacies legally authorised to operate, for a first subscription within 90 days of Honam’s official launch. No payment in the app: after the verification, your sales representative sends you the invoice.';

  @override
  String get deskNavCommunities => 'Communities';

  @override
  String get deskNavMedia => 'Media';

  @override
  String get deskNavStarred => 'Starred';

  @override
  String get deskYourCommunities => 'Your communities';

  @override
  String get deskYouMenu => 'Account options';

  @override
  String get deskMenuTheme => 'Theme';

  @override
  String get deskThemeSystem => 'Match computer';

  @override
  String get deskThemeLight => 'Light';

  @override
  String get deskThemeDark => 'Dark';

  @override
  String get deskMenuShortcuts => 'Keyboard shortcuts';

  @override
  String get deskMenuLogout => 'Log out of this computer';

  @override
  String get deskCollapseSidebar => 'Collapse sidebar';

  @override
  String get deskExpandSidebar => 'Expand sidebar';

  @override
  String get deskNewChat => 'New chat';

  @override
  String get deskChatsMenu => 'More options';

  @override
  String get deskSearchHint => 'Ask Baba or search';

  @override
  String deskAskBaba(Object query) {
    return 'Ask Baba: “$query”';
  }

  @override
  String get deskFilterAll => 'All';

  @override
  String get deskFilterUnread => 'Unread';

  @override
  String get deskFilterFavorites => 'Favourites';

  @override
  String get deskFilterGroups => 'Groups';

  @override
  String deskNoResults(Object query) {
    return 'No chats match “$query”.';
  }

  @override
  String get deskChatsEmpty => 'No chats yet.';

  @override
  String get deskChatsError => 'Couldn\'t load chats.';

  @override
  String get deskMissedVoiceCall => 'Missed voice call';

  @override
  String get deskPinned => 'Pinned';

  @override
  String get deskMuted => 'Muted';

  @override
  String get deskChatOptions => 'Chat options';

  @override
  String get deskActionOpen => 'Open';

  @override
  String get deskActionPin => 'Pin';

  @override
  String get deskActionUnpin => 'Unpin';

  @override
  String get deskActionMarkRead => 'Mark as read';

  @override
  String get deskActionMarkUnread => 'Mark as unread';

  @override
  String get deskActionMute => 'Mute';

  @override
  String get deskActionUnmute => 'Unmute';

  @override
  String get deskActionFavorite => 'Add to favourites';

  @override
  String get deskActionUnfavorite => 'Remove from favourites';

  @override
  String get deskActionArchive => 'Archive';

  @override
  String get deskEmptyTitle => 'Pokou for computer';

  @override
  String get deskEmptyBody =>
      'Send and receive messages without picking up your phone. Choose a chat on the left to begin.';

  @override
  String get deskEncrypted => 'Your personal messages are end-to-end encrypted';

  @override
  String get deskVoiceCall => 'Voice call';

  @override
  String get deskVideoCall => 'Video call';

  @override
  String get deskSearchInChat => 'Search in chat';

  @override
  String get deskChatMenu => 'Chat menu';

  @override
  String get deskCloseChat => 'Close chat';

  @override
  String get deskComposerHint => 'Type a message';

  @override
  String get deskAttach => 'Attach';

  @override
  String get deskEmoji => 'Emoji';

  @override
  String get deskVoiceNote => 'Voice message';

  @override
  String get deskSend => 'Send';

  @override
  String get deskAttachPhoto => 'Photos & videos';

  @override
  String get deskAttachDocument => 'Document';

  @override
  String get deskAttachContact => 'Contact';

  @override
  String get deskAttachPoll => 'Poll';

  @override
  String get deskMsgReply => 'Reply';

  @override
  String get deskMsgCopy => 'Copy';

  @override
  String get deskMsgReact => 'React';

  @override
  String get deskMsgForward => 'Forward';

  @override
  String get deskMsgStar => 'Star';

  @override
  String get deskMsgMenu => 'Message options';

  @override
  String get deskCopied => 'Copied';

  @override
  String deskReplyingTo(Object name) {
    return 'Replying to $name';
  }

  @override
  String get deskYouLabel => 'You';

  @override
  String get deskDemoBadge => 'DEMO';

  @override
  String get deskDemoBanner => 'Demo mode — sample data, nothing is sent.';

  @override
  String get deskNotInDemo => 'Not available in demo mode.';

  @override
  String get deskComingSoon => 'Coming soon to computer.';

  @override
  String get deskSelectItem => 'Choose an item from the list.';

  @override
  String get deskMyStatus => 'My status';

  @override
  String get deskStatusAdd => 'Click to add a status';

  @override
  String get deskStatusRecent => 'Recent';

  @override
  String get deskStatusViewed => 'Viewed';

  @override
  String get deskStatusOpen => 'Choose a status to view it here.';

  @override
  String get deskCallsRecent => 'Recent';

  @override
  String get deskCallIncoming => 'Incoming';

  @override
  String get deskCallOutgoing => 'Outgoing';

  @override
  String get deskCallMissed => 'Missed';

  @override
  String get deskCallsHint =>
      'Calls from your computer use its microphone and camera.';

  @override
  String get deskMediaPhotos => 'Photos & videos';

  @override
  String get deskMediaDocs => 'Documents';

  @override
  String get deskMediaLinks => 'Links';

  @override
  String deskCommunityGroups(int count) {
    return 'Groups: $count';
  }

  @override
  String get deskBabaIntro =>
      'Ask Baba a question: summarise a chat, translate, draft a message…';

  @override
  String get deskBabaHint => 'Ask Baba';

  @override
  String deskBabaDemoAnswer(Object query) {
    return 'Demo answer: for real, Baba would answer “$query” here.';
  }

  @override
  String get deskNewChatSearch => 'Search contacts';

  @override
  String get deskShortcutSend => 'Send message';

  @override
  String get deskShortcutNewline => 'New line';

  @override
  String get deskShortcutSearch => 'Search';

  @override
  String get deskShortcutNewChat => 'New chat';

  @override
  String get deskShortcutClose => 'Close';

  @override
  String get deskKeyEnter => 'Enter';

  @override
  String get deskKeyShift => 'Shift';

  @override
  String get deskKeyEscape => 'Esc';

  @override
  String get deskLinkTitle => 'Use Pokou on your computer';

  @override
  String get deskLinkStep1 => 'Open Pokou on your phone';

  @override
  String get deskLinkStep2 => 'Go to Settings > Linked devices';

  @override
  String get deskLinkStep3 => 'Tap “Link a device”';

  @override
  String get deskLinkStep4 => 'Scan this code with your phone';

  @override
  String get deskLinkStayConnected => 'Stay logged in';

  @override
  String get deskLinkStayConnectedHint =>
      'This computer stays linked after you close the app.';

  @override
  String get deskLinkHelp => 'Need help logging in?';

  @override
  String get deskLinkHelpBody =>
      'The code changes regularly. Your phone must be connected to the internet. You can log this computer out at any time from your phone, in Settings > Linked devices.';

  @override
  String deskLinkRefreshIn(int seconds) {
    return 'New code in $seconds s';
  }

  @override
  String get deskLinkScanned => 'Code scanned';

  @override
  String get deskLinkAwaiting => 'Confirm on your phone to link this computer.';

  @override
  String get deskLinkLinked => 'Linked';

  @override
  String get deskLinkExpired => 'The code has expired.';

  @override
  String get deskLinkReload => 'Click to reload the code';

  @override
  String get deskLinkUnavailableTitle => 'Coming soon';

  @override
  String get deskLinkUnavailableBody =>
      'Linking a computer to your account isn\'t open yet. To protect your encrypted messages, Pokou doesn\'t log you in here by SMS: your phone would no longer be able to read them.';

  @override
  String get deskLinkRejected => 'The link was declined on the phone.';

  @override
  String get deskLinkNetwork =>
      'Couldn\'t connect. Check your internet connection.';

  @override
  String get deskLinkFailed => 'Linking failed.';

  @override
  String get deskLinkSimulateScan => 'Simulate a scan (development)';

  @override
  String get deskLinkOpenDemo => 'Open the demo';

  @override
  String get deskLinkQrLabel => 'QR code to link this computer';

  @override
  String get linkedDevicesConnect => 'Link a device';

  @override
  String get linkedDevicesIntro =>
      'Use Pokou on your computer: open Pokou on the computer, then scan the code it shows.';

  @override
  String get linkedDevicesComputers => 'Linked computers';

  @override
  String get linkedDevicesNone => 'No linked computers.';

  @override
  String get linkedDevicesNotReadyTitle => 'Not available yet';

  @override
  String get linkedDevicesNotReadyBody =>
      'Linking a computer is coming soon. Until then, your messages stay encrypted and readable on this phone.';

  @override
  String get linkedDevicesPushRow => 'Devices that receive notifications';

  @override
  String linkedDevicesLastActive(Object date) {
    return 'Active $date';
  }

  @override
  String get linkedDevicesUnlink => 'Log out';

  @override
  String get linkedDevicesUnlinkTitle => 'Log out this device?';

  @override
  String linkedDevicesUnlinkBody(Object device) {
    return 'Pokou will close on “$device”. You can link it again by scanning a new code.';
  }

  @override
  String get linkedDevicesUnlinkFailed => 'Couldn\'t log out this device.';

  @override
  String get linkedDevicesScanTitle => 'Scan the code';

  @override
  String get linkedDevicesScanIntro =>
      'Point your phone at the code on your computer screen.';

  @override
  String get linkedDevicesScanNoCamera =>
      'Camera unavailable. Allow camera access in your phone settings.';

  @override
  String get linkedDevicesNotAPokouCode => 'This isn\'t a Pokou link code.';

  @override
  String get linkedDevicesConfirmTitle => 'Link this device?';

  @override
  String linkedDevicesConfirmBody(Object device) {
    return '“$device” will be able to read and send messages as you. Only scan a code shown on YOUR computer.';
  }

  @override
  String get linkedDevicesConfirm => 'Link';

  @override
  String get linkedDevicesLinked => 'Device linked.';

  @override
  String get linkedDevicesExpired =>
      'This code has expired. Reload it on the computer.';

  @override
  String get linkedDevicesFailed => 'Linking failed. Try again.';

  @override
  String get linkedDevicesDevNote =>
      'Fake linking service (development): nothing is sent to the server.';

  @override
  String get deskLinkProvisioning => 'Linking this computer…';

  @override
  String deskLinkSyncing(int count) {
    return 'Getting your messages: $count';
  }

  @override
  String get deskLinkPhoneTooOld =>
      'Update Pokou on your phone to link this computer.';

  @override
  String get deskLinkTooManyDevices =>
      'Too many linked devices. Log one out from your phone.';

  @override
  String get deskLinkUnlinkedRevoked =>
      'This computer was logged out from your phone.';

  @override
  String get deskLinkUnlinkedInactive =>
      'This computer was logged out after a long period of inactivity.';

  @override
  String get linkedDevicesNotPrimary =>
      'Only your main phone can link a device.';

  @override
  String get linkedDevicesTooMany =>
      'Too many linked devices. Log one out first.';

  @override
  String get linkedDevicesMain => 'Main phone';

  @override
  String get foldEmptyTitle => 'Choose a chat';

  @override
  String get foldEmptyBody => 'It will open here, next to the list.';

  @override
  String get griotRewind => 'Back 10 seconds';

  @override
  String get griotForward => 'Forward 10 seconds';

  @override
  String get griotPlay => 'Play';

  @override
  String get griotPause => 'Pause';

  @override
  String get watchTitle => 'Watch';

  @override
  String get watchConnected => 'Pokou is installed on your watch';

  @override
  String get watchNotInstalled => 'Install Pokou on your watch to use it';

  @override
  String get watchSectionContent => 'Content';

  @override
  String get watchShowContent => 'Show message content on the watch';

  @override
  String get watchShowContentNote =>
      'When off, the watch only shows names, times and unread counts. You can still reply.';

  @override
  String get watchSectionReplies => 'Quick replies';

  @override
  String get watchRepliesNote =>
      'Offered on the watch and under “Reply” in notifications.';

  @override
  String get watchReplyAdd => 'Add a reply';

  @override
  String get watchReplyEdit => 'Edit reply';

  @override
  String get watchReplyHint => 'Your reply';

  @override
  String get watchRepliesReset => 'Restore Pokou\'s replies';

  @override
  String get watchSectionData => 'Data on the watch';

  @override
  String get watchPurge => 'Erase watch data';

  @override
  String get watchPurgeConfirm =>
      'The chats shown on the watch will be erased. They come back at the next sync.';

  @override
  String get watchPurgeDone => 'Watch data erased';

  @override
  String get watchPrivacyNote =>
      'The watch has no keys: your phone sends it messages already decrypted, over the watch\'s secure link. It only works with your phone nearby. Messages stay on the watch, protected by its lock, until you erase them.';

  @override
  String get watchReplyOnMyWay => 'On my way';

  @override
  String get watchReplyYes => 'Yes';

  @override
  String get watchReplyNo => 'No';

  @override
  String get watchReplyLater => 'I\'ll reply later';

  @override
  String get watchReplyThanks => 'Thanks!';

  @override
  String get watchReplyCallMe => 'Call me';

  @override
  String get watchMessageLocked => '🔒 Open this message on your phone';

  @override
  String get watchViewOnce => '👁 View once';

  @override
  String watchRepliesMax(int count) {
    return '$count replies at most';
  }

  @override
  String get shareInTitle => 'Send to…';

  @override
  String get shareInMyStatus => 'My status';

  @override
  String get shareInMyStatusSubtitle => 'Post as a status for 24 h';

  @override
  String get shareInGroups => 'Groups';

  @override
  String get shareInGroupsBlockedByParent =>
      'Groups are turned off by your parent.';

  @override
  String get shareInContactNotToGroup =>
      'A contact card can\'t go to a group: every member would see the number.';

  @override
  String get shareInChooseHint => 'Choose up to 5 chats';

  @override
  String shareInSendTo(String names) {
    return 'Send to $names';
  }

  @override
  String shareInSentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sent to $count chats.',
      one: 'Sent to 1 chat.',
    );
    return '$_temp0';
  }

  @override
  String shareInPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Could not send to $count chats.',
      one: 'Could not send to 1 chat.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooLarge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files are over 25 MB and won\'t be sent.',
      one: '1 file is over 25 MB and won\'t be sent.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '30 files at most: $count files were left out.',
      one: '30 files at most: 1 file was left out.',
    );
    return '$_temp0';
  }

  @override
  String get shareInTextTruncated =>
      'The text was over 4,000 characters and has been shortened.';

  @override
  String get shareInNothingToSend =>
      'Nothing to send: every file is over 25 MB.';

  @override
  String get shareInCaptionHint => 'Add a caption…';

  @override
  String get shareInMessageHint => 'Write your message…';

  @override
  String get shareInEncryptionBlocked =>
      'End-to-end encryption couldn\'t be guaranteed for one chat, so nothing was sent there.';

  @override
  String shareInFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String shareInContactCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contact cards',
      one: '1 contact card',
    );
    return '$_temp0';
  }

  @override
  String get shareInNoContactInCard =>
      'This card has no phone number: nothing to send.';

  @override
  String get shareInNoResults => 'No chat matches.';

  @override
  String get griotSearchHint => 'Title, series, language…';

  @override
  String get griotResumeKicker => 'Continue watching';

  @override
  String griotRemainingMinSec(int minutes, int seconds) {
    return '$minutes min $seconds s left';
  }

  @override
  String griotRemainingMin(int minutes) {
    return '$minutes min left';
  }

  @override
  String get griotUpNext => 'Up next';

  @override
  String get griotNewest => 'New';

  @override
  String get griotMyList => 'My list';

  @override
  String get griotSend => 'Send';

  @override
  String get griotShare => 'Share';

  @override
  String get griotNextEpisode => 'Next episode';

  @override
  String griotNextIn(int seconds) {
    return 'In $seconds s';
  }

  @override
  String get griotCancel => 'Cancel';

  @override
  String get griotSameSeries => 'In the same series';

  @override
  String get griotSeeSeries => 'See the series';

  @override
  String get griotSeen => 'Watched';

  @override
  String griotEpisodeInProgress(String series, int number) {
    return '$series · episode $number · in progress';
  }

  @override
  String griotEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String griotSeriesLabel(String episodes) {
    return 'Series · $episodes';
  }

  @override
  String griotResumeEpisode(int number) {
    return 'Continue episode $number';
  }

  @override
  String griotStartEpisode(int number) {
    return 'Watch episode $number';
  }

  @override
  String get griotSeriesNote =>
      'In episode order, playback moves on to the next one. “Watched” and where you stopped follow your account.';

  @override
  String get griotSortFilterTitle => 'Sort and filter';

  @override
  String get griotClear => 'Clear';

  @override
  String get griotSortBy => 'Sort by';

  @override
  String get griotSortOrder => 'Episode order';

  @override
  String get griotSortRecent => 'Newest';

  @override
  String get griotSortPopular => 'Most watched';

  @override
  String get griotSortShortest => 'Shortest';

  @override
  String get griotLanguage => 'Language';

  @override
  String get griotAllLanguagesShort => 'All';

  @override
  String get griotAllLanguages => 'All languages';

  @override
  String get griotDuration => 'Length';

  @override
  String get griotDurationShort => 'Under 3 min';

  @override
  String get griotDurationMedium => '3 to 10 min';

  @override
  String get griotDurationLong => 'Over 10 min';

  @override
  String griotShowEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'See $count episodes',
      one: 'See 1 episode',
      zero: 'No episodes',
    );
    return '$_temp0';
  }

  @override
  String get griotFilter => 'Filter';

  @override
  String griotSearchSeries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series',
      one: '1 series',
      zero: 'No series',
    );
    return '$_temp0';
  }

  @override
  String griotSearchSummary(String series, String episodes) {
    return '$series and $episodes';
  }

  @override
  String get griotSearchNote =>
      'Search covers the titles, series, languages and keywords of each episode.';

  @override
  String get griotSearchEmpty => 'No results.';

  @override
  String get griotSearchClear => 'Clear search';

  @override
  String get griotAddedToList => 'Added to My list';

  @override
  String get griotRemovedFromList => 'Removed from My list';

  @override
  String griotShareText(String title, String series) {
    return '“$title” · $series, on Griot, the Pokou series';
  }

  @override
  String get griotActionFailed => 'Can\'t do that right now. Try again.';

  @override
  String griotEpisodeNumber(int number) {
    return 'Episode $number';
  }

  @override
  String get griotOpenMyList => 'Open My list';

  @override
  String get griotMyListEmpty =>
      'Your list is empty. Tap “My list” while watching an episode to add it.';

  @override
  String get medecinServiceName => 'Honam Doctor';

  @override
  String get medecinHonamDoctors => 'Honam · doctors';

  @override
  String get medecinHomeTitle => 'Honam · Doctors';

  @override
  String get medecinBookTitle => 'Book an appointment';

  @override
  String get medecinPrescription => 'Prescription';

  @override
  String medecinHomeNext(String day, String time) {
    return 'Appointment $day · $time';
  }

  @override
  String get medecinSearchHint => 'Doctor, specialty or area';

  @override
  String get medecinAroundMe => 'Near me';

  @override
  String get medecinTapSlot => 'Tap a time slot to book it.';

  @override
  String get medecinNoDoctor => 'No doctor found here yet.';

  @override
  String get medecinNoSlotSoon => 'No free slot in the next 14 days.';

  @override
  String get medecinNoSlotThatDay => 'No free slot that day.';

  @override
  String medecinSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free',
      one: '1 free',
      zero: 'no free slot',
    );
    return '$_temp0';
  }

  @override
  String medecinDistanceKm(String km) {
    return '$km km';
  }

  @override
  String get medecinLoadFailed => 'Couldn\'t load. Check your connection.';

  @override
  String get medecinActionFailed => 'That didn\'t work. Try again.';

  @override
  String get medecinSlotTaken =>
      'This slot is no longer free. Pick another one.';

  @override
  String get medecinTooLate =>
      'Less than 2 hours before the appointment, call the practice.';

  @override
  String medecinConsultationPaid(String price) {
    return 'Consultation: $price, paid at the practice';
  }

  @override
  String get medecinOnlineClosed =>
      'This practice isn\'t taking online bookings right now. Call it directly.';

  @override
  String get medecinMoveChoose => 'Pick another time slot';

  @override
  String get medecinMoveTitle => 'Move the appointment?';

  @override
  String medecinMoveBody(String when) {
    return 'New appointment: $when. The doctor will be notified.';
  }

  @override
  String get medecinMoved => 'Appointment moved. The doctor has been notified.';

  @override
  String get medecinConfirmTitle => 'Confirm';

  @override
  String get medecinConfirmButton => 'Confirm the appointment';

  @override
  String get medecinForWhom => 'For whom?';

  @override
  String get medecinForMe => 'Me';

  @override
  String get medecinForRelative => 'A relative';

  @override
  String get medecinRelativeName => 'Your relative\'s name';

  @override
  String get medecinRelativeNameNeeded => 'Enter your relative\'s name.';

  @override
  String get medecinCabinetSees =>
      'The practice only sees your name and number. Reminder the day before and 2 hours before. No payment in Pokou: the consultation is paid at the practice.';

  @override
  String get medecinConsentTitle => 'Your consent before booking';

  @override
  String get medecinConsentBody =>
      'A doctor\'s appointment may reveal information about your health. Pokou only shares with the practice what the appointment needs: your name (or your relative\'s), your number, the day and time. No reason for the visit, no medical record. Appointments are deleted after the period set in the privacy policy. You can withdraw your consent at any time; appointments already booked remain.';

  @override
  String get medecinConsentAccept => 'I agree and book';

  @override
  String get medecinAppointmentTitle => 'Appointment';

  @override
  String get medecinBooked => 'It\'s booked';

  @override
  String get medecinReminders => 'Reminders';

  @override
  String get medecinRemindersWhen => 'The day before and 2 hours before';

  @override
  String get medecinDirections => 'Directions';

  @override
  String get medecinChangeRule =>
      'You can move or cancel up to 2 hours before, from \"My appointments\".';

  @override
  String get medecinAddToCalendar => 'Add to my calendar';

  @override
  String get medecinSeeMyAppointments => 'See my appointments';

  @override
  String medecinCalendarTitle(String doctor) {
    return 'Appointment · $doctor';
  }

  @override
  String get medecinMyAppointments => 'My appointments';

  @override
  String get medecinUpcoming => 'Upcoming';

  @override
  String get medecinPast => 'Past';

  @override
  String get medecinNoUpcoming => 'No upcoming appointment.';

  @override
  String get medecinStatusBooked => 'Booked';

  @override
  String get medecinStatusCancelledByYou => 'Cancelled by you';

  @override
  String get medecinStatusCancelledByPatient => 'Cancelled by the patient';

  @override
  String get medecinStatusCancelledByCabinet => 'Cancelled by the practice';

  @override
  String get medecinStatusNoShow => 'No-show';

  @override
  String medecinForName(String name) {
    return 'for $name';
  }

  @override
  String get medecinMove => 'Move';

  @override
  String get medecinCancelAction => 'Cancel';

  @override
  String get medecinKeep => 'Keep';

  @override
  String get medecinCancelTitle => 'Cancel the appointment?';

  @override
  String get medecinCancelBody =>
      'The slot becomes free again and the doctor is notified.';

  @override
  String get medecinCancelled => 'Appointment cancelled.';

  @override
  String get medecinBookAgain => 'Book again';

  @override
  String medecinInProgressTitle(String doctor) {
    return 'Doctor · $doctor';
  }

  @override
  String get medecinTilePharmacy => 'Pharmacy';

  @override
  String get medecinTilePharmacySub => 'Send a prescription';

  @override
  String get medecinTileDoctor => 'Doctor';

  @override
  String get medecinTileDoctorSub => 'Book an appointment';

  @override
  String get medecinTileDelivery => 'Delivery';

  @override
  String get medecinTileDeliverySub => 'Have a parcel delivered';

  @override
  String get medecinAgendaToday => 'My schedule · today';

  @override
  String get medecinOpen => 'Open';

  @override
  String get medecinNoNextToday => 'No more appointments today';

  @override
  String medecinNextAt(String time, String name) {
    return 'Next: $time · $name';
  }

  @override
  String get medecinPatient => 'Patient';

  @override
  String get medecinLoading => 'Loading…';

  @override
  String medecinAppointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appointments',
      one: '1 appointment',
      zero: 'no appointments',
    );
    return '$_temp0';
  }

  @override
  String medecinFreeSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free slots',
      one: '1 free slot',
      zero: 'no free slots',
    );
    return '$_temp0';
  }

  @override
  String medecinNewOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new on Pokou',
      one: '1 new on Pokou',
    );
    return '$_temp0';
  }

  @override
  String get medecinSpaceTitle => 'Doctor space';

  @override
  String get medecinSpaceSub => 'Pokou certified Pro · Health · your schedule';

  @override
  String get medecinMyAgenda => 'My schedule';

  @override
  String medecinSubOffered(String date) {
    return 'Your schedule is free until $date.';
  }

  @override
  String medecinSubActive(String date) {
    return 'Subscription active until $date.';
  }

  @override
  String get medecinSubLate =>
      'Your subscription is overdue: your Pokou sales rep will send you the payment link.';

  @override
  String get medecinOpenAgendaTitle => 'Open my schedule';

  @override
  String medecinWithCommercial(String name) {
    return 'With $name, your Pokou sales rep';
  }

  @override
  String get medecinOpenAgendaIntro =>
      'Your Pokou sales rep opens your schedule with you, at your practice. The doctor space only appears on verified accounts.';

  @override
  String get medecinOrdreNumber => 'Medical council registration number';

  @override
  String medecinOrdreSeen(String name) {
    return 'Council card seen by $name · Pokou certified Pro · Health';
  }

  @override
  String get medecinSpecialtyLabel => 'Specialty';

  @override
  String get medecinCabinetAddress => 'Practice address';

  @override
  String get medecinConsultationPrice => 'Consultation price';

  @override
  String get medecinPriceHelp => 'Shown to patients, paid at the practice.';

  @override
  String get medecinHoursTitle => 'My hours';

  @override
  String get medecinDaysAndHours => 'Days and hours';

  @override
  String get medecinClosed => 'Closed';

  @override
  String get medecinAddRange => 'Add a time range';

  @override
  String get medecinOnlineBooking => 'Online booking';

  @override
  String get medecinSlotDuration => 'Consultation length';

  @override
  String medecinMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get medecinBookUntil => 'Book until';

  @override
  String get medecinCutoffNone => 'Right up to the time';

  @override
  String medecinCutoffHours(int hours) {
    return '$hours h before';
  }

  @override
  String medecinCutoffMinutes(int minutes) {
    return '$minutes min before';
  }

  @override
  String get medecinHoursSaved => 'Hours saved.';

  @override
  String get medecinHoursInvalid =>
      'Check your hours: some ranges overlap or are empty.';

  @override
  String get medecinMonday => 'Monday';

  @override
  String get medecinTuesday => 'Tuesday';

  @override
  String get medecinWednesday => 'Wednesday';

  @override
  String get medecinThursday => 'Thursday';

  @override
  String get medecinFriday => 'Friday';

  @override
  String get medecinSaturday => 'Saturday';

  @override
  String get medecinSunday => 'Sunday';

  @override
  String get medecinAddAbsence => 'Add an absence';

  @override
  String get medecinAbsenceHelp =>
      'Leave, training: slots close and patients already booked are notified.';

  @override
  String get medecinAbsenceLabel => 'Reason for absence (only you see it)';

  @override
  String medecinAbsenceCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Absence saved: $count patients notified.',
      one: 'Absence saved: 1 patient notified.',
    );
    return '$_temp0';
  }

  @override
  String get medecinBlockMoment => 'Block a time';

  @override
  String get medecinBlockHelp =>
      'Home visit, meeting: this time can no longer be booked online.';

  @override
  String get medecinBlockLabel => 'What you want to see in your schedule';

  @override
  String get medecinBlockSaved => 'Time blocked.';

  @override
  String get medecinBlockConflict =>
      'An appointment is booked at that time: move or cancel it first.';

  @override
  String get medecinFrom => 'From';

  @override
  String get medecinTo => 'To';

  @override
  String get medecinUnblockTitle => 'Free up this time?';

  @override
  String get medecinUnblock => 'Free up';

  @override
  String get medecinAddAppointment => 'Add an appointment';

  @override
  String get medecinAppointmentAdded => 'Appointment added.';

  @override
  String get medecinPatientName => 'Patient\'s name';

  @override
  String get medecinPatientPhoneOptional => 'Number (optional)';

  @override
  String get medecinPickDate => 'Pick a day';

  @override
  String get medecinPreviousWeek => 'Previous week';

  @override
  String get medecinNextWeek => 'Next week';

  @override
  String get medecinClosedDay => 'Practice closed that day.';

  @override
  String get medecinFree => 'Free';

  @override
  String get medecinBookableOnline => 'Bookable online';

  @override
  String get medecinNotBookable => 'No longer bookable online';

  @override
  String get medecinBlocked => 'Blocked';

  @override
  String get medecinBlockedSub => 'Blocked time';

  @override
  String get medecinTakenByPhone => 'Booked by phone';

  @override
  String get medecinBookedOnPokou => 'Booked on Pokou';

  @override
  String get medecinBookedOnPokouNew => 'Booked on Pokou · new';

  @override
  String get medecinBookedFirstVisit => 'Booked on Pokou · first visit';

  @override
  String get medecinWrite => 'Write';

  @override
  String get medecinWriteSub => 'In a Pokou chat';

  @override
  String get medecinCall => 'Call';

  @override
  String get medecinCallSub => 'Through Pokou, without seeing their number';

  @override
  String medecinMoveSub(String name) {
    return '$name is notified of the new time';
  }

  @override
  String medecinCancelSub(String name) {
    return '$name is notified right away';
  }

  @override
  String get medecinDoctorCancelBody =>
      'The patient is notified right away and can book another slot.';

  @override
  String get medecinAbsent => 'No-show';

  @override
  String get medecinAbsentSub => 'To mark after the appointment time';

  @override
  String get medecinEachChangeSent =>
      'Every change is sent to the patient by Pokou. No medical data in Pokou.';

  @override
  String get medecinPatientWarned => 'Done: the patient has been notified.';

  @override
  String medecinWeekOf(String date) {
    return 'Week of $date';
  }

  @override
  String get medecinPickAppointment => 'Tap an appointment to see it here.';

  @override
  String get medecinMenuAgenda => 'Schedule';

  @override
  String get medecinMenuAppointments => 'Appointments';

  @override
  String get medecinMenuAccount => 'Account';

  @override
  String get medecinOnlineOpen => 'Online booking open';

  @override
  String get medecinOnlineClosedShort => 'Online booking closed';

  @override
  String medecinUntilCutoff(int hours) {
    return 'Up to $hours h before the slot';
  }

  @override
  String get medecinLegendPokou => 'Pokou';

  @override
  String get medecinLegendPhone => 'Phone';

  @override
  String get medecinSpecGeneralist => 'General practitioner';

  @override
  String get medecinSpecPediatrician => 'Pediatrician';

  @override
  String get medecinSpecGynecologist => 'Gynecologist';

  @override
  String get medecinSpecDentist => 'Dentist';

  @override
  String get medecinSpecOphthalmologist => 'Ophthalmologist';

  @override
  String get medecinSpecCardiologist => 'Cardiologist';

  @override
  String get medecinSpecDermatologist => 'Dermatologist';

  @override
  String get medecinSpecEnt => 'ENT';

  @override
  String get medecinSpecOther => 'Other specialty';

  @override
  String get tindaAcceptParcel => 'I accept this parcel';

  @override
  String get tindaAccepted =>
      'Parcel accepted: the sender pays the exact weight.';

  @override
  String get tindaActionFailed => 'That didn\'t work. Try again.';

  @override
  String get tindaAddTicket => 'Add my plane ticket';

  @override
  String get tindaAirlineAllows => 'My airline allows this luggage';

  @override
  String get tindaAlertCreated =>
      'Alert created: you\'ll be told as soon as a traveller posts this route.';

  @override
  String get tindaAlertPrompt => 'No flight on your date? Create an alert';

  @override
  String get tindaAlertPromptSub =>
      'You\'re told as soon as a traveller posts this route';

  @override
  String get tindaAll => 'All';

  @override
  String tindaAllCount(int n) {
    return 'All · $n';
  }

  @override
  String get tindaAlreadyCertified => 'You\'re already Pokou certified';

  @override
  String get tindaArrivalHandover => 'Hand-over on arrival';

  @override
  String get tindaArrivalHandoverHint => 'Lomé, Bè · 20 Dec.';

  @override
  String get tindaArriveBefore => 'Arrive before';

  @override
  String tindaArriveBeforeShort(String a) {
    return 'Arrives before $a';
  }

  @override
  String get tindaAtHandover => 'At hand-over';

  @override
  String tindaAvailableKg(String a) {
    return 'Out of $a available.';
  }

  @override
  String get tindaBackToOffer => 'Back to my offer';

  @override
  String get tindaBadgeActive =>
      'Your Traveller badge is active for the month of your trip.';

  @override
  String get tindaBadgeActiveFlight =>
      'Pokou certifié Traveller · active · flight verified';

  @override
  String get tindaBadgeAwaitingPayment =>
      'Your ticket is verified. Your badge turns on once the travel month is settled.';

  @override
  String get tindaBadgeInactive => 'Pokou certifié Traveller · not active';

  @override
  String get tindaBadgeInactiveSub => 'It turns on for the month of your trip';

  @override
  String get tindaBadgeName => 'Pokou certifié Traveller';

  @override
  String get tindaBadgeSubtitle => 'Tinda · selling kilos';

  @override
  String get tindaBadgeTitle => 'Traveller badge';

  @override
  String get tindaBeforePublish => 'Before posting';

  @override
  String get tindaBoat => 'Boat';

  @override
  String get tindaBoatDelay => '45 to 60 days';

  @override
  String get tindaBoatPerM3 => 'Boat · price per m³';

  @override
  String get tindaBook => 'Book';

  @override
  String tindaBookAbout(String a) {
    return 'Book · about $a';
  }

  @override
  String tindaBookKilosCta(String a, String b) {
    return 'Book $a · $b';
  }

  @override
  String get tindaBookKilosSubtitle =>
      'With a traveller whose flight is verified';

  @override
  String get tindaBookKilosTitle => 'Book kilos';

  @override
  String get tindaBookTitle => 'Book';

  @override
  String get tindaBooked => 'It\'s booked';

  @override
  String tindaBookedAt(String a) {
    return 'Booked with $a';
  }

  @override
  String tindaBookedBanner(String a, String b) {
    return 'Booked · $a with $b';
  }

  @override
  String tindaBookedWith(String a) {
    return 'Booked with $a';
  }

  @override
  String get tindaC1 => 'You\'re responsible for what you carry';

  @override
  String get tindaC1Sub =>
      'To your airline and customs, on departure and arrival';

  @override
  String get tindaC2 => 'You open and check every parcel';

  @override
  String get tindaC2Sub => 'Refuse any closed, sealed or doubtful parcel';

  @override
  String get tindaC3 => 'No forbidden items';

  @override
  String get tindaC3Sub =>
      'Cash, weapons, drugs, flammable goods, counterfeits';

  @override
  String get tindaC4 => 'Your kilos stay within your allowance';

  @override
  String get tindaC4Sub => 'Excess baggage is at your expense';

  @override
  String get tindaC5 => 'You declare goods at customs';

  @override
  String get tindaC5Sub => 'Parcels meant for sale are declared on arrival';

  @override
  String get tindaC6 => 'You give each parcel to the right recipient';

  @override
  String get tindaC6Sub => 'Against their code, never to anyone else';

  @override
  String get tindaC7 => 'If you don\'t travel, you warn at once';

  @override
  String get tindaC7Sub =>
      'Your customers are refunded, you pay the Pokou fees';

  @override
  String get tindaCancelTrip => 'My trip is off';

  @override
  String get tindaCancelTripBody =>
      'Every customer is fully refunded. You pay the refunds\' payment fees before your next trip; if it happens again, your badge is suspended.';

  @override
  String get tindaCard => 'Bank card';

  @override
  String get tindaCardSub => 'Visa, Mastercard';

  @override
  String get tindaCarriers => 'Carriers';

  @override
  String get tindaCatClothing => 'Clothing';

  @override
  String get tindaCatCosmetics => 'Cosmetics';

  @override
  String get tindaCatElectronics => 'Electronics';

  @override
  String get tindaCatFood => 'Food';

  @override
  String get tindaCatOther => 'Other';

  @override
  String get tindaCatShoes => 'Shoes';

  @override
  String get tindaCertifiedActive => 'Your Pokou certifié badge is active';

  @override
  String get tindaCertifiedActiveCanBook =>
      'Your Pokou certifié badge is active: you can book';

  @override
  String get tindaCertifiedContinues =>
      'Your Pokou certifié badge carries on as before (verified name, proof mode).';

  @override
  String get tindaCertifiedIdentityOk =>
      'Pokou certifié · active · identity verified';

  @override
  String get tindaCertifiedInactive => 'Pokou certifié · not active';

  @override
  String get tindaCertifiedInactiveSub =>
      'Your account doesn\'t have the badge yet';

  @override
  String get tindaChecksRequired => 'Tick both boxes before continuing.';

  @override
  String get tindaChipPaid => 'Paid';

  @override
  String get tindaChipToDeposit => 'To drop off';

  @override
  String get tindaChipToPay => 'To pay';

  @override
  String get tindaClearFilters => 'Clear filters';

  @override
  String get tindaCodeScanned => 'Code scanned';

  @override
  String get tindaCodeValidated => 'Hand-over code validated';

  @override
  String get tindaCommission12 => 'Pokou commission 12% excl. VAT';

  @override
  String get tindaCommissionVat => 'VAT on the commission';

  @override
  String get tindaCommitmentsAccept =>
      'I\'ve read these commitments and will keep them. A breach can suspend my Traveller badge.';

  @override
  String get tindaCommitmentsIntro =>
      'These parcels travel under your name. Read your commitments before posting.';

  @override
  String get tindaCommitmentsSubtitle => 'Your traveller commitments';

  @override
  String get tindaContentAndValue => 'Contents and value';

  @override
  String get tindaContentHint => 'Clothes, shoes';

  @override
  String get tindaContentPhoto =>
      'Photo of the contents, parcel open (proof mode)';

  @override
  String get tindaContentPhotoOk => 'Photo taken, kept in proof mode';

  @override
  String get tindaContest => 'Dispute the weighing';

  @override
  String get tindaContestHint => 'What\'s wrong';

  @override
  String get tindaContestSent =>
      'Dispute sent: support decides using the dated photo.';

  @override
  String get tindaContinue => 'Continue';

  @override
  String get tindaCustomsProvision => 'Customs deposit';

  @override
  String tindaCustomsProvisionBuyer(String a) {
    return '$a turned it on for this offer. Estimated by category, it\'s paid to them on the customs receipt; the difference is refunded or requested.';
  }

  @override
  String tindaCustomsProvisionTraveler(String a) {
    return 'Turned on in your offer: paid by $a, passed to you on the receipt.';
  }

  @override
  String get tindaCustomsReceipt => 'Customs receipt';

  @override
  String get tindaCustomsSwitchSub =>
      'For goods for sale, the sender pays it; it\'s passed to you on the receipt.';

  @override
  String tindaDeclared(String a, String b) {
    return '$a · declared $b';
  }

  @override
  String tindaDeliveryAt(String a) {
    return 'Delivery in $a';
  }

  @override
  String tindaDepositBefore(String a, String b) {
    return 'Drop off before $a · $b';
  }

  @override
  String tindaDepositInfo(String a) {
    return 'At drop-off, $a weighs and photographs your parcel. You then get the exact amount to pay in Pokou.';
  }

  @override
  String tindaDepositLine(String a, String b) {
    return 'Drop-offs until $a · arrives around $b';
  }

  @override
  String tindaDropBefore(String a) {
    return 'Drop off your parcel before $a.';
  }

  @override
  String get tindaEnterRecipientCode => 'Recipient\'s code';

  @override
  String tindaEscrowCarrier(String a) {
    return 'The payment provider holds the money and pays $a on departure. If the parcel doesn\'t leave, you\'re refunded.';
  }

  @override
  String tindaEscrowTraveler(String a) {
    return 'The payment provider holds the money until the code is given in $a, then pays the traveller.';
  }

  @override
  String get tindaEstimatedWeight => 'Estimated weight';

  @override
  String get tindaFillForm => 'Fill in the required fields.';

  @override
  String get tindaFiltersSubtitle => 'Date, weight, carrier';

  @override
  String get tindaFiltersTitle => 'Find a transport';

  @override
  String get tindaFinalPriceHint =>
      'The final price depends on the weighing at drop-off.';

  @override
  String get tindaFlightDate => 'Flight date';

  @override
  String tindaFlightLine(String a, String b) {
    return 'Flight on $a · $b available';
  }

  @override
  String get tindaFlightNumber => 'Flight number';

  @override
  String get tindaFrom => 'From';

  @override
  String get tindaGoodsCategory => 'Category of goods';

  @override
  String get tindaGoodsDeclare => 'Goods for sale: I declare them on arrival';

  @override
  String get tindaGoodsForSale =>
      'Goods for sale: they will be declared at customs';

  @override
  String get tindaHandOver => 'Hand over';

  @override
  String tindaHandedTo(String a) {
    return 'Parcel handed to $a';
  }

  @override
  String tindaHandoverAt(String a) {
    return 'Hand-over at $a';
  }

  @override
  String get tindaHandoverPlace => 'Parcel hand-over';

  @override
  String get tindaHandoverPlaceHint => 'Massy (91)';

  @override
  String get tindaHandoverUntil => 'Until…';

  @override
  String tindaHandoverUntilDate(String a) {
    return 'Until $a';
  }

  @override
  String tindaHeldUntilHandover(String a, String b) {
    return '$a · held by the payment provider until hand-over · paid by $b';
  }

  @override
  String get tindaHonamDelivery => 'Honam home delivery';

  @override
  String get tindaHonamDeliverySub => 'Paid on arrival, by distance';

  @override
  String get tindaHowItWorks => 'How it works';

  @override
  String get tindaK1Body =>
      'To give a parcel to a traveller, your identity must be verified.';

  @override
  String get tindaK1R1 => 'The traveller knows who you are';

  @override
  String get tindaK1R1Sub => 'Name verified by Pokou, like theirs';

  @override
  String get tindaK1R2 => 'Your parcel is checked in front of you';

  @override
  String get tindaK1R2Sub => 'Opened, weighed and photographed at hand-over';

  @override
  String get tindaK1R3 => 'Your money is protected';

  @override
  String get tindaK1R3Sub =>
      'Paid to the traveller only at hand-over on arrival';

  @override
  String get tindaK1Title => 'For certified accounts only';

  @override
  String tindaK2bStep1(String a) {
    return '$a scans your code';
  }

  @override
  String get tindaK2bStep1Sub => 'Your booking opens on their phone';

  @override
  String get tindaK2bStep2 => 'They open and weigh your parcel in front of you';

  @override
  String get tindaK2bStep2Sub => 'Photo of the contents, kept in proof mode';

  @override
  String get tindaK2bStep3 => 'You pay the exact weight in Pokou';

  @override
  String tindaK2bStep3Sub(String a) {
    return 'The payment provider holds the money until $a';
  }

  @override
  String tindaK2bStep4(String a, String b) {
    return '$a gives their code to $b';
  }

  @override
  String tindaK2bStep4Sub(String a) {
    return '$a is paid at that moment';
  }

  @override
  String get tindaK3Body =>
      'To carry parcels for payment, you need the Pokou certifié Traveller badge.';

  @override
  String get tindaK3R1 => 'Your customers know who you are';

  @override
  String get tindaK3R1Sub => 'Name and flight verified on your offer';

  @override
  String get tindaK3R2 => 'You see every parcel';

  @override
  String get tindaK3R2Sub =>
      'Opened and weighed in front of you before accepting';

  @override
  String get tindaK3R3 => 'You\'re paid at hand-over';

  @override
  String get tindaK3R3Sub => 'Minus 12% commission excl. VAT and payment fees';

  @override
  String get tindaK3Title => 'Sell your kilos';

  @override
  String get tindaK3bBody =>
      'To sell your kilos, in the month of your trip. No commitment, no company papers.';

  @override
  String get tindaK3bR1 => 'Name and flight verified';

  @override
  String get tindaK3bR1Sub => 'Shown on your kilos offer';

  @override
  String get tindaK3bR2 => 'Your kilos on Tinda';

  @override
  String get tindaK3bR2Sub => 'Visible to certified buyers';

  @override
  String get tindaK3bR3 => 'Protected payment';

  @override
  String get tindaK3bR3Sub => 'Paid at hand-over, with the code';

  @override
  String get tindaK3cBody =>
      'It\'s added to your Pokou certifié for your travel month, then stops on its own.';

  @override
  String get tindaK3cTitle => 'Add the Traveller badge';

  @override
  String get tindaK4Info =>
      'You\'re paid when the recipient gives you their code, minus 12% commission excl. VAT (€2.10 minimum per parcel), its VAT and payment fees. If you don\'t travel, your customers are refunded and you pay the Pokou fees before your next trip.';

  @override
  String get tindaK7AdTitle => 'Ad title';

  @override
  String get tindaK7Body =>
      'Assimé doesn\'t accept ads for kilos or luggage space. On Tinda, every parcel is opened and weighed in front of you, and you\'re paid at hand-over.';

  @override
  String get tindaK7Cta => 'Sell my kilos on Tinda';

  @override
  String get tindaK7Edit => 'Edit my ad';

  @override
  String get tindaK7NewAd => 'New ad';

  @override
  String get tindaK7Subtitle => 'Assimé · classifieds';

  @override
  String get tindaK7Title => 'Kilos are sold on Tinda';

  @override
  String get tindaKgHint => 'kg';

  @override
  String get tindaKilosBetweenTravelers => 'Kilos sold between travellers';

  @override
  String get tindaKilosSold => 'Tinda · your kilos sold';

  @override
  String tindaKilosSummary(String a, String b, String c) {
    return '$a booked of $b · $c per kg';
  }

  @override
  String get tindaKilosToBook => 'Kilos to book';

  @override
  String get tindaKilosToSell => 'Kilos to sell';

  @override
  String get tindaLater => 'Later';

  @override
  String get tindaLoadFailed => 'Couldn\'t load. Check your connection.';

  @override
  String get tindaMobileMoney => 'Mobile Money account';

  @override
  String get tindaMobileMoneySub => 'T-Money, Flooz, Orange Money, Wave…';

  @override
  String get tindaMyKilos => 'My kilos';

  @override
  String get tindaMyParcels => 'My parcels';

  @override
  String get tindaNoForbidden => 'No forbidden items';

  @override
  String get tindaNoOffers => 'No offers on this route yet.';

  @override
  String get tindaNoParcels => 'No parcels yet.';

  @override
  String get tindaNotCarrier => 'Pokou connects people: it isn\'t a carrier.';

  @override
  String get tindaOnArrival => 'On arrival';

  @override
  String get tindaOpenEach =>
      'I open and check every parcel before accepting it';

  @override
  String tindaPaidBy(String a) {
    return 'Paid by $a';
  }

  @override
  String get tindaPaidToYou => 'Paid to you';

  @override
  String tindaParcelFor(String a) {
    return 'Parcel for $a';
  }

  @override
  String tindaParcelForName(String a) {
    return 'Parcel for $a';
  }

  @override
  String tindaParcelOf(String a) {
    return 'Parcel from $a';
  }

  @override
  String get tindaParcelWeight => 'Your parcel\'s weight';

  @override
  String get tindaPassengerName => 'Name on the ticket';

  @override
  String get tindaPassengerNameHint => 'As on your ID';

  @override
  String tindaPayCta(String a) {
    return 'Pay $a';
  }

  @override
  String get tindaPayFailed => 'Payment couldn\'t open. Try again.';

  @override
  String get tindaPayTitle => 'Pay for transport';

  @override
  String get tindaPayWith => 'Pay with';

  @override
  String tindaPayWithAppStore(String a) {
    return 'Pay with the App Store · $a';
  }

  @override
  String get tindaPaymentFees => 'Payment fees';

  @override
  String tindaPayoutInfo(String a) {
    return 'Payment fees depend on the method $a chose. The payment provider pays you the amount.';
  }

  @override
  String get tindaPerKg => 'per kg';

  @override
  String get tindaPerM3 => 'per m³';

  @override
  String tindaPhotoTaken(String a) {
    return 'Photo taken on $a';
  }

  @override
  String tindaPickupAgency(String a) {
    return 'Pick-up at the $a agency';
  }

  @override
  String get tindaPickupShort => 'Agency pick-up';

  @override
  String get tindaPlane => 'Plane';

  @override
  String get tindaPlaneDelay => '7 to 12 days';

  @override
  String get tindaPlanePerKg => 'Plane · price per kg';

  @override
  String get tindaPledgeNoForbidden => 'My parcel contains no forbidden items';

  @override
  String tindaPledgeOpen(String a) {
    return 'The parcel stays open until hand-over to $a';
  }

  @override
  String get tindaPlusSub => 'Parcels home';

  @override
  String get tindaPrice => 'Price';

  @override
  String tindaPricePerKgHint(String a) {
    return '$a per kg';
  }

  @override
  String tindaPricePerM3Hint(String a) {
    return '$a per m³';
  }

  @override
  String get tindaProAddLine => 'Add';

  @override
  String get tindaProAmountSent => 'Amount sent to the customer.';

  @override
  String get tindaProArrivalAbout => 'Arrives around';

  @override
  String get tindaProArrivalAgency => 'Arrival agency';

  @override
  String get tindaProCapacity => 'Capacity';

  @override
  String tindaProCardSub(String a) {
    return 'Pokou certifié Pro · Transport · $a';
  }

  @override
  String get tindaProClientMessage => 'Message to customers (optional)';

  @override
  String get tindaProClientMessageHint =>
      'Flight left at 11:40 pm, arriving on the 29th.';

  @override
  String get tindaProCommission => 'Pokou commission · 8% per paid parcel';

  @override
  String get tindaProCommissionSub =>
      'Excl. payment fees · taken when the parcel leaves';

  @override
  String get tindaProDeparture => 'Departure';

  @override
  String tindaProDepartureOf(String a) {
    return 'Departure on $a';
  }

  @override
  String get tindaProDepositEnd => 'Drop-offs close';

  @override
  String get tindaProDepositPoint => 'Drop-off point';

  @override
  String tindaProDepositedOf(int n, int m) {
    return '$n parcels · $m dropped off';
  }

  @override
  String get tindaProLine => 'Route';

  @override
  String get tindaProLines => 'Routes served';

  @override
  String get tindaProNewDeparture => 'New departure';

  @override
  String get tindaProNoBooking => 'No bookings.';

  @override
  String get tindaProNoDeparture => 'No departures posted.';

  @override
  String get tindaProNoMoreCalls =>
      'No more calls to ask where the parcel is: everyone sees the stage in Pokou.';

  @override
  String tindaProNotified(int n) {
    return '$n customers notified.';
  }

  @override
  String get tindaProOpenIntro =>
      'Tinda Pro opens only with a Pokou sales rep, for registered transport companies. The space only appears on your account.';

  @override
  String get tindaProOpenTitle => 'Open Tinda Pro';

  @override
  String get tindaProOpenedVerified => 'Parcel opened and contents checked';

  @override
  String tindaProPaidInPokou(String a) {
    return 'Paid by $a in Pokou';
  }

  @override
  String tindaProParcelCode(String a) {
    return 'Parcel $a';
  }

  @override
  String get tindaProParcelPhoto => 'Parcel photo (sent to the customer)';

  @override
  String get tindaProParcelPhotoOk => 'Parcel photo · sent to the customer';

  @override
  String tindaProParcelsCount(int n) {
    return '$n parcels';
  }

  @override
  String get tindaProPickParcel => 'Scan or pick a parcel to weigh.';

  @override
  String get tindaProPublish => 'Post the departure';

  @override
  String tindaProReservedOf(String a, String b) {
    return '$a booked of $b';
  }

  @override
  String get tindaProScan => 'Scan a parcel';

  @override
  String tindaProScannedAt(String a) {
    return 'Scanned at the $a drop-off';
  }

  @override
  String tindaProSendAmount(String a) {
    return 'Send the amount to $a';
  }

  @override
  String get tindaProSpace => 'Tinda Pro space';

  @override
  String tindaProStageArrived(String a) {
    return 'Arrived in $a';
  }

  @override
  String tindaProStageDeparted(String a) {
    return 'Left $a';
  }

  @override
  String tindaProStageDepartedSub(String a) {
    return 'Parcel payments are released to $a';
  }

  @override
  String get tindaProStageIntro =>
      'Pick the stage the departure has reached. All customers and recipients are told at once.';

  @override
  String get tindaProStageReady => 'Ready for pick-up at the agency';

  @override
  String get tindaProStageReadySub => 'Recipients get their code';

  @override
  String get tindaProUpdateDeparture => 'Update the departure';

  @override
  String get tindaProUpdateStatus => 'Update status';

  @override
  String get tindaProValidateOpening => 'Confirm opening';

  @override
  String get tindaProVolume => 'Volume';

  @override
  String get tindaProVolumeHint =>
      'Price per m³ of the volume measured at drop-off.';

  @override
  String get tindaProVolumetric => 'Volumetric weight (kg, optional)';

  @override
  String tindaProWarnClients(int n) {
    return 'Notify the $n customers';
  }

  @override
  String get tindaProWeighingNow => 'Weighing now';

  @override
  String get tindaProWeightHint =>
      'Actual or volumetric weight, whichever is higher.';

  @override
  String get tindaProWithRep => 'With your Pokou sales rep';

  @override
  String tindaProWithRepName(String a) {
    return 'With $a, your Pokou sales rep';
  }

  @override
  String get tindaPublishKilos => 'Post my kilos';

  @override
  String get tindaPublished => 'Your kilos are online.';

  @override
  String tindaRate(String a) {
    return 'Rate $a';
  }

  @override
  String tindaReceiptAmount(String a) {
    return 'Receipt amount ($a)';
  }

  @override
  String get tindaReceiptSent =>
      'Receipt sent: the deposit is passed to you after checking.';

  @override
  String get tindaReceived => 'For you';

  @override
  String get tindaRecipient => 'Recipient';

  @override
  String tindaRecipientAt(String a) {
    return 'Recipient in $a';
  }

  @override
  String tindaRecipientCode(String a) {
    return 'Hand-over code: $a';
  }

  @override
  String get tindaRecipientCodeHint =>
      'Give it only once the parcel is in your hands.';

  @override
  String tindaRecipientCodeSender(String a) {
    return 'Pass it on to $a: they give it at hand-over, and only then.';
  }

  @override
  String get tindaRecipientFollows =>
      'The recipient follows the parcel in Pokou if they have an account.';

  @override
  String get tindaRecipientName => 'Recipient\'s name';

  @override
  String get tindaRecipientPhone => 'Their number (optional)';

  @override
  String get tindaRefuseParcel => 'Refuse the parcel';

  @override
  String get tindaRefusedAtDeposit => 'Refused at drop-off';

  @override
  String get tindaRefusedAtHandover => 'Refused at hand-over';

  @override
  String tindaReservedKg(String a) {
    return 'Booked: $a';
  }

  @override
  String tindaReviews(int n) {
    return '$n reviews';
  }

  @override
  String get tindaScanManual => 'Or type the code';

  @override
  String get tindaScanNoCamera => 'Camera unavailable: type the code.';

  @override
  String get tindaScanParcel => 'Scan a parcel';

  @override
  String get tindaScanSubtitle => 'The customer\'s TND or TNK code';

  @override
  String get tindaScanTitle => 'Scan the code';

  @override
  String get tindaSeeBadge => 'See the Traveller badge';

  @override
  String get tindaSeeCertified => 'See Pokou certifié';

  @override
  String get tindaSeeMyParcels => 'See my parcels';

  @override
  String get tindaSeeOffers => 'See offers';

  @override
  String get tindaSeePayout => 'View';

  @override
  String get tindaSeeTravelers => 'See travellers';

  @override
  String get tindaSeenAll => 'I\'ve seen all the contents';

  @override
  String get tindaSellMyKilos => 'Sell my kilos';

  @override
  String get tindaSellPrompt => 'Travelling? Sell your kilos';

  @override
  String get tindaSellPromptSub => 'With the Pokou certifié Traveller badge';

  @override
  String get tindaSend => 'Send';

  @override
  String get tindaSendTicket => 'Send my ticket';

  @override
  String get tindaSent => 'Sent';

  @override
  String get tindaShowCodeDeposit => 'Show this code at drop-off';

  @override
  String tindaShowCodeTraveler(String a) {
    return 'Show this code to $a at hand-over';
  }

  @override
  String get tindaSortBy => 'Sort by';

  @override
  String get tindaSortDate => 'Flight date';

  @override
  String get tindaSortPrice => 'Price per kilo';

  @override
  String get tindaSortRating => 'Rating';

  @override
  String get tindaStArrived => 'Arrived';

  @override
  String get tindaStCancelled => 'Cancelled';

  @override
  String get tindaStCleared => 'Cleared customs';

  @override
  String get tindaStContested => 'Weighing disputed';

  @override
  String get tindaStDelivered => 'Handed over with the code';

  @override
  String get tindaStDeparted => 'Left';

  @override
  String get tindaStPaid => 'Paid';

  @override
  String get tindaStReady => 'Ready for pick-up';

  @override
  String get tindaStRefunded => 'Refunded';

  @override
  String get tindaStRefused => 'Refused';

  @override
  String get tindaStReserved => 'Booked';

  @override
  String get tindaStWeighed => 'Dropped off and weighed';

  @override
  String get tindaStartVerification => 'Start verification';

  @override
  String get tindaStepActive => 'Your badge turns on';

  @override
  String get tindaStepActiveSub =>
      'For the travel month · nothing to pay before approval';

  @override
  String get tindaStepActiveSubCertified =>
      'For the travel month, on top of Pokou certifié';

  @override
  String get tindaStepId => 'Your ID';

  @override
  String get tindaStepIdDone => 'Already verified: nothing to redo';

  @override
  String get tindaStepIdSub => 'Verified by Pokou, no selfie';

  @override
  String get tindaStepTicket => 'Your plane ticket';

  @override
  String get tindaStepTicketSub => 'Name and flight date verified';

  @override
  String get tindaSubtitle => 'Send a parcel home';

  @override
  String get tindaSuspended =>
      'Your Traveller badge is suspended. Contact support.';

  @override
  String get tindaSwap => 'Swap';

  @override
  String get tindaTagTraveler => 'Traveller';

  @override
  String get tindaTagVerified => 'Verified';

  @override
  String get tindaThanks => 'Thanks!';

  @override
  String get tindaTicketHint =>
      'The name on the ticket must match your ID. The badge is valid for the flight month.';

  @override
  String get tindaTicketPending =>
      'Your ticket is being checked. You\'ll be told once it\'s done.';

  @override
  String get tindaTicketPhoto => 'Photo or screenshot of your ticket';

  @override
  String get tindaTicketPhotoOk => 'Ticket added';

  @override
  String tindaTicketRejected(String a) {
    return 'Your ticket couldn\'t be verified: $a';
  }

  @override
  String get tindaTicketSent =>
      'Ticket sent: you\'ll be told once it\'s verified.';

  @override
  String get tindaTo => 'To';

  @override
  String tindaToDepositCount(int n) {
    return 'To drop off · $n';
  }

  @override
  String get tindaToPay => 'To pay';

  @override
  String tindaToPayCount(int n) {
    return 'To pay · $n';
  }

  @override
  String tindaTrackInfo(String a) {
    return '$a follows the parcel too and gets the hand-over code. Every stage is notified to you in Pokou.';
  }

  @override
  String get tindaTravelerSubtitle => 'Tinda · traveller';

  @override
  String get tindaTravelers => 'Travellers';

  @override
  String tindaTravelersTitle(String a, String b) {
    return 'Travellers · $a → $b';
  }

  @override
  String tindaTrips(int n) {
    return '$n trips';
  }

  @override
  String get tindaUnknownCode => 'Unknown code for your departures.';

  @override
  String get tindaUploadFailed => 'The photo couldn\'t be sent. Try again.';

  @override
  String get tindaValidate => 'Confirm';

  @override
  String get tindaValueCap => '€500 at most per parcel given to a traveller.';

  @override
  String get tindaValueCapError => 'Over €500: use a Tinda Pro carrier.';

  @override
  String tindaValueHint(String a) {
    return 'Declared value ($a)';
  }

  @override
  String get tindaWarned =>
      'Warning: a trip was cancelled. If it happens again, your Traveller badge is suspended.';

  @override
  String get tindaWeighedAtDeposit => 'Weighed at drop-off';

  @override
  String get tindaWeighedAtHandover =>
      'An estimate is enough; the parcel is weighed at hand-over.';

  @override
  String get tindaWeighedAtHandoverShort => 'Weighed at hand-over';

  @override
  String get tindaWeight => 'Weight';

  @override
  String get tindaWhatsLeft => 'What\'s left to do';

  @override
  String get tindaWhoCarries => 'Who carries?';

  @override
  String get tindaWithCode => 'With the hand-over code';

  @override
  String get tindaWrite => 'Message';

  @override
  String tindaWriteTo(String a) {
    return 'Message $a';
  }

  @override
  String get tindaWrongCode => 'Wrong code.';

  @override
  String get tindaYourFlight => 'Your flight';

  @override
  String livraisonAbsentInfo(String name) {
    return 'Not there? $name waits 10 minutes and calls you twice, then takes the item back. The round trip is at your expense.';
  }

  @override
  String livraisonAbsentRuleAssime(String shop, String buyer) {
    return 'After 10 minutes and two calls, you can leave. You\'re paid for both legs, the item goes back to $shop and $buyer is refunded the rest.';
  }

  @override
  String get livraisonAbsentRuleColis =>
      'After 10 minutes and two calls, you can leave and take the parcel back: you\'re paid for the ride.';

  @override
  String get livraisonAccept => 'Accept';

  @override
  String get livraisonAck =>
      'My parcel contains nothing forbidden, and I\'ll pack it before the courier arrives.';

  @override
  String livraisonAfterPickup(String km) {
    return '$km km after pickup';
  }

  @override
  String get livraisonAgreedOnce =>
      'Only once per conversation: the buyer then chooses to meet up or have it delivered.';

  @override
  String livraisonAgreedPrice(String price) {
    return 'Agreed price: $price';
  }

  @override
  String get livraisonAgreedSellerBoth =>
      'The buyer can meet you or have it delivered.';

  @override
  String get livraisonAgreedSellerHand =>
      'Hand-over in person: turn on Honam Delivery in your listing to offer delivery.';

  @override
  String get livraisonAllGood => 'Everything is right';

  @override
  String get livraisonAllRidesCount => 'All rides combined';

  @override
  String livraisonAlreadyPaid(String payer, String recipient) {
    return 'Already paid by $payer: the amount is held and paid to you when $recipient gives you their code.';
  }

  @override
  String get livraisonAnswerIn30 => 'Answer within 30 seconds';

  @override
  String get livraisonArrivedTitle => 'Your item has arrived';

  @override
  String livraisonArrivesIn(String name, int minutes) {
    return '$name arrives in about $minutes min';
  }

  @override
  String livraisonAskCode(String name) {
    return 'Delivery code given by $name';
  }

  @override
  String get livraisonAskPickupCode => 'Pickup code given by the seller';

  @override
  String get livraisonAssimeOrderTitle => 'Have the item delivered';

  @override
  String get livraisonAssimeRefuseInfo =>
      'Item different from the listing? Refuse it in front of the courier: you\'re refunded and the shop pays for the ride.';

  @override
  String livraisonAssimeSecure(String shop) {
    return 'Secure payment: the money stays held by our licensed payment provider. $shop and the courier are paid when you give your code, after checking the item.';
  }

  @override
  String get livraisonAtHome => 'your place';

  @override
  String livraisonAtPickup(String name, String address) {
    return 'You\'re at $name\'s, at $address. Check before leaving: once picked up, the parcel is your responsibility.';
  }

  @override
  String get livraisonBeforeLeaving => 'Before leaving';

  @override
  String get livraisonCall => 'Call';

  @override
  String get livraisonCallDone => 'no answer';

  @override
  String livraisonCallN(int n) {
    return 'Call $n';
  }

  @override
  String livraisonCallName(String name) {
    return 'Call $name';
  }

  @override
  String get livraisonCallToDo => 'to make';

  @override
  String get livraisonCancel => 'Cancel the delivery';

  @override
  String get livraisonCancelRequest => 'Cancel the request';

  @override
  String livraisonCardAssime(String title) {
    return 'Delivery · Assimé purchase, $title';
  }

  @override
  String livraisonCardFor(String name) {
    return 'Delivery · parcel for $name';
  }

  @override
  String livraisonCardFrom(String name) {
    return 'Delivery · parcel from $name';
  }

  @override
  String get livraisonCheckCourier =>
      'I check the courier\'s name and photo in Pokou.';

  @override
  String get livraisonChipAssime => 'Honam Delivery · Assimé purchase';

  @override
  String livraisonChipColis(String size) {
    return 'Honam Delivery · $size parcel';
  }

  @override
  String get livraisonChoose => 'Confirm';

  @override
  String get livraisonChosen => 'Chosen';

  @override
  String get livraisonCodeOnlyInHand =>
      'Only ask for the code once the parcel is handed over.';

  @override
  String get livraisonConfirmPosition => 'Confirm my location';

  @override
  String get livraisonConfirmPositionBody =>
      'Confirm where you are so the courier can find you. Only they will see your location, until handover.';

  @override
  String get livraisonContentHint => 'Clothes, books…';

  @override
  String get livraisonContinue => 'Continue';

  @override
  String livraisonCourierAtDoor(String name) {
    return '$name is at your door';
  }

  @override
  String get livraisonCourierMayCheck =>
      'The courier may ask to see the contents.';

  @override
  String get livraisonCourierMyRides => 'My current parcels and purchases';

  @override
  String livraisonCourierPaidOnCode(String amount) {
    return 'Ride finished: $amount is due to you, paid by the payment provider.';
  }

  @override
  String livraisonCourierTypesSummary(int colis, int assime, String total) {
    return 'Prescriptions, parcels, purchases · this month: $colis parcels, $assime purchases, $total';
  }

  @override
  String get livraisonCourierTypesTitle => 'Rides you accept';

  @override
  String get livraisonCourierVerified => 'verified courier';

  @override
  String livraisonCourseHeld(String amount, String name) {
    return 'Ride already paid: $amount held for you, paid when $name gives you their code.';
  }

  @override
  String get livraisonCourseLabel => 'Delivery fee';

  @override
  String livraisonCourseTier(int from, int to) {
    return 'Delivery · $from to $to km band';
  }

  @override
  String get livraisonCreditRule => '1 credit per ride, 2 beyond 10 km.';

  @override
  String livraisonCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credits',
      one: '1 credit',
    );
    return '$_temp0';
  }

  @override
  String get livraisonDeclareAbsent => 'Declare absence';

  @override
  String livraisonDeclareAbsentIn(String time) {
    return 'Declare absence · in $time';
  }

  @override
  String get livraisonDeliverIt => 'Have it delivered';

  @override
  String get livraisonDeliveredTitle => 'Parcel delivered';

  @override
  String livraisonDeliveredTo(String name) {
    return 'Parcel delivered to $name';
  }

  @override
  String livraisonDeliveryTo(String name) {
    return 'Delivery to $name';
  }

  @override
  String livraisonDropoffLine(String name) {
    return 'Delivery: $name';
  }

  @override
  String livraisonEarningsByType(int pharmacy, int colis, int assime) {
    return '$pharmacy prescriptions · $colis parcels · $assime purchases';
  }

  @override
  String get livraisonEndCancelled =>
      'Delivery cancelled. If you had paid, you\'re refunded.';

  @override
  String get livraisonEndRefusedDelivery =>
      'The item was refused: it goes back to the shop and the buyer is refunded.';

  @override
  String get livraisonEndRefusedPickup =>
      'The courier refused the parcel at pickup. The held money is refunded to you.';

  @override
  String get livraisonEndReturned =>
      'The recipient was not there: the item returns to the pickup point and the rest is refunded.';

  @override
  String livraisonEtaMinutes(int minutes) {
    return 'arriving in $minutes min';
  }

  @override
  String get livraisonForYouTitle => 'A parcel for you';

  @override
  String get livraisonForbiddenIntro =>
      'The courier may ask to see the contents and refuse a parcel. A refusal for forbidden contents counts as a report.';

  @override
  String get livraisonForbiddenTitle => 'What we don\'t deliver';

  @override
  String livraisonFromYou(String km) {
    return '$km km from you';
  }

  @override
  String get livraisonGiveCodeNow => 'Now give your code to the courier.';

  @override
  String get livraisonGiveCodeOnlyInHand =>
      'Give this code only when the parcel is in your hands.';

  @override
  String get livraisonGivesCodeInHand =>
      'They give it to the courier, parcel in hand';

  @override
  String get livraisonHandOnly => 'In person only';

  @override
  String get livraisonHandOnlySub => 'Meet in a public place';

  @override
  String get livraisonHandOrDelivery => 'In person or via Honam Delivery';

  @override
  String get livraisonHandOrDeliverySub =>
      'The buyer can have it delivered, at their cost';

  @override
  String get livraisonHowWasIt => 'How was the ride?';

  @override
  String get livraisonIncidentBehaviour => 'Courier\'s behaviour';

  @override
  String get livraisonIncidentDamaged => 'Damaged parcel';

  @override
  String get livraisonIncidentLate => 'Long delay';

  @override
  String get livraisonIncidentNotDelivered => 'Parcel not delivered';

  @override
  String get livraisonIncidentOther => 'Other';

  @override
  String get livraisonIncidentSent => 'Thanks: Pokou support is on it.';

  @override
  String livraisonItemLine(String shop) {
    return 'Item, $shop';
  }

  @override
  String get livraisonItemReady => 'Item ready';

  @override
  String get livraisonKindAssime => 'Assimé purchase';

  @override
  String livraisonKindColis(String size) {
    return '$size parcel';
  }

  @override
  String livraisonKm(String km) {
    return '$km km';
  }

  @override
  String get livraisonLandmarkHint => 'Landmark: blue gate opposite the kiosk';

  @override
  String get livraisonLargeLine => 'Large parcel';

  @override
  String get livraisonLocating => 'Finding your location…';

  @override
  String get livraisonMedicineTitle => 'No medicines';

  @override
  String get livraisonMedicineWarning =>
      'Medicines: use Honam Pharmacy. Honam Delivery does not carry medicines.';

  @override
  String get livraisonMeet => 'Meet up';

  @override
  String get livraisonMeetInfo =>
      'In person, nothing changes: you meet up, no commission.';

  @override
  String get livraisonMonthEarnings => 'This month\'s earnings';

  @override
  String get livraisonMyPosition => 'My location';

  @override
  String get livraisonName => 'Honam Delivery';

  @override
  String get livraisonNewAssimeRide => 'New ride · Assimé purchase';

  @override
  String get livraisonNewColisRide => 'New ride · parcel';

  @override
  String get livraisonNewRide => 'New ride';

  @override
  String get livraisonNoAnimals => 'Live animals';

  @override
  String livraisonNoAnswerTitle(String name) {
    return '$name isn\'t answering';
  }

  @override
  String get livraisonNoCourier =>
      'Nobody accepted within 10 minutes. Try again, or cancel free of charge: you\'ll be refunded.';

  @override
  String get livraisonNoFood => 'Meals and fresh food';

  @override
  String get livraisonNoFoodSub => 'Not in this first release';

  @override
  String get livraisonNoGas => 'Gas and flammable products';

  @override
  String get livraisonNoGasSub => 'Gas bottles, fuel';

  @override
  String get livraisonNoIllegal => 'Anything prohibited by law';

  @override
  String get livraisonNoIllegalSub =>
      'Stolen goods, counterfeits, adult content';

  @override
  String get livraisonNoMedicines => 'Medicines';

  @override
  String get livraisonNoMedicinesSub =>
      'Only through Honam Pharmacy, with a prescription';

  @override
  String get livraisonNoPosition =>
      'Location unavailable: allow location access';

  @override
  String get livraisonNoValuables => 'Cash, jewellery, official documents';

  @override
  String get livraisonNoValuablesSub => 'Pokou doesn\'t insure parcel contents';

  @override
  String get livraisonNoWeapons => 'Weapons, drugs, dangerous goods';

  @override
  String get livraisonNoWeaponsSub => 'Gas, fuel, flammable products';

  @override
  String get livraisonNothingForbidden =>
      'Nothing forbidden. If in doubt, ask to see the contents.';

  @override
  String livraisonOfferTier(int from, int to, int credits) {
    String _temp0 = intl.Intl.pluralLogic(
      credits,
      locale: localeName,
      other: '$credits credits',
      one: '1 credit',
    );
    return '$from to $to km band · $_temp0 from your pack';
  }

  @override
  String get livraisonOpenAndCheck =>
      'Open the parcel in front of them and check the item.';

  @override
  String get livraisonOpenMaps => 'Open in maps';

  @override
  String get livraisonOtherAddress => 'Choose another address';

  @override
  String get livraisonOtherAddressHelp =>
      'The courier comes to your current location; give the address here.';

  @override
  String livraisonPackLine(String pack, int left, int total) {
    return '$pack pack: $left of $total credits';
  }

  @override
  String livraisonPackedWithName(String name) {
    return 'I\'ve packed it, with $name\'s name on it.';
  }

  @override
  String get livraisonPaidChip => 'Delivery paid · view';

  @override
  String get livraisonPaidHeld => 'Paid: the money is held until the code';

  @override
  String get livraisonPaidTitle => 'Delivery paid';

  @override
  String livraisonPaidTo(String name) {
    return 'Paid to $name when the code was given';
  }

  @override
  String get livraisonPaidToCourierOnCode =>
      'Paid to the courier when the code is given';

  @override
  String livraisonParcelFor(String name) {
    return 'Parcel for $name';
  }

  @override
  String get livraisonParcelTitle => 'Your parcel';

  @override
  String get livraisonPass => 'Skip';

  @override
  String livraisonPayAmount(String amount) {
    return 'Pay $amount';
  }

  @override
  String get livraisonPayCard => 'Bank card';

  @override
  String get livraisonPayMobileMoney => 'Mobile Money account';

  @override
  String get livraisonPayMobileMoneySub => 'Flooz, T-Money, Moov Africa…';

  @override
  String get livraisonPayerMe => 'Me, now';

  @override
  String livraisonPayerRecipient(String name) {
    return '$name, before the courier leaves';
  }

  @override
  String get livraisonPayerRecipientSub => 'They receive a payment request';

  @override
  String get livraisonPickedUp => 'Parcel picked up';

  @override
  String livraisonPickupAt(String name) {
    return 'Pickup at $name\'s';
  }

  @override
  String get livraisonPickupCode => 'Pickup code, to give to the courier';

  @override
  String get livraisonPickupCodeSub =>
      'They enter it when taking the item: you have proof they received it.';

  @override
  String get livraisonPickupLandmark => 'Pickup landmark';

  @override
  String get livraisonPickupLandmarkSub => 'Visible to the courier only';

  @override
  String livraisonPickupLine(String name) {
    return 'Pickup: $name';
  }

  @override
  String get livraisonPokouContact => 'Another Pokou contact';

  @override
  String get livraisonPositionConfirmed =>
      'You confirmed the delivery address. Only the courier sees your location, until handover.';

  @override
  String get livraisonPositionRecorded =>
      'You\'re at their door; your location is recorded.';

  @override
  String get livraisonProblem => 'A problem with this parcel?';

  @override
  String livraisonRatingNote(String name) {
    return 'The rating stays anonymous for $name. Three delivery failures suspend a courier, as for Honam Pharmacy.';
  }

  @override
  String livraisonReceives(String name) {
    return '$name receives';
  }

  @override
  String get livraisonRecipientConfirms => 'They confirm their location';

  @override
  String livraisonRecipientHasCode(String name) {
    return '$name has the delivery code';
  }

  @override
  String livraisonRecipientInfo(String name) {
    return '$name gets a message: they confirm where they are and keep the delivery code. Without Pokou, they get a text message.';
  }

  @override
  String get livraisonRecipientName => 'Recipient\'s name';

  @override
  String livraisonRecipientNoAnswer(String name) {
    return '$name isn\'t answering';
  }

  @override
  String get livraisonRecipientPhone => 'Recipient\'s number';

  @override
  String get livraisonRefuseForbidden => 'Forbidden contents';

  @override
  String get livraisonRefuseItem => 'Refuse the item';

  @override
  String get livraisonRefuseItemBody =>
      'The item goes back to the shop with the courier. You\'re refunded and the shop pays for the ride.';

  @override
  String get livraisonRefuseNotShown => 'Refused to show the contents';

  @override
  String get livraisonRefusePackaging => 'Badly packed';

  @override
  String get livraisonRefuseParcel => 'Refuse the parcel';

  @override
  String get livraisonRefuseParcelBody =>
      'Too big, badly packed, forbidden contents or refusal to show them. The refusal doesn\'t count as a failure for you.';

  @override
  String get livraisonRefuseTooBig => 'Too big for the bike';

  @override
  String get livraisonRefuseWithReason => 'Refuse with a reason';

  @override
  String get livraisonRelayedCallNote =>
      'Call relayed by Pokou: your number stays hidden. Your location is no longer shared since pickup.';

  @override
  String get livraisonRemiseHandNote =>
      'In person, nothing changes: no commission, and the buyer pays on seeing the item.';

  @override
  String get livraisonRemiseSaved => 'Hand-over saved';

  @override
  String get livraisonRemiseSecure =>
      'With Honam Delivery, the buyer pays when ordering. The money stays held by our licensed payment provider and is paid to you as soon as they give their code, minus 10% Pokou commission and payment fees.';

  @override
  String get livraisonRemiseSub => 'In person, or also via Honam Delivery';

  @override
  String get livraisonRemiseTitle => 'Item hand-over';

  @override
  String get livraisonReportProblem => 'Report a problem';

  @override
  String get livraisonRetry => 'Try again';

  @override
  String livraisonReturnBody(String name) {
    return 'Take the item back to $name. You\'re paid for both legs.';
  }

  @override
  String get livraisonReturnTitle => 'Returning the item';

  @override
  String get livraisonReturnedButton => 'Item returned';

  @override
  String get livraisonRidesYouAccept => 'Rides you accept';

  @override
  String get livraisonSave => 'Save';

  @override
  String get livraisonSearchingBody =>
      'The ride is offered to the nearest courier first, who has 30 seconds to answer.';

  @override
  String get livraisonSearchingHead => 'Looking for a courier';

  @override
  String get livraisonSearchingTitle => 'Searching';

  @override
  String livraisonSecureNotice(String name) {
    return 'Secure payment: the money stays held by our licensed payment provider. The courier is paid when $name gives their code; otherwise you\'re refunded.';
  }

  @override
  String get livraisonSecurePayment => 'Secure payment';

  @override
  String get livraisonSeeDelivery => 'See the delivery';

  @override
  String livraisonSellerHeld(
    String buyer,
    String held,
    String receives,
    String commission,
    String fees,
  ) {
    return '$buyer has paid. $held is held for you: you receive $receives as soon as she gives her code (the price minus 10% commission, $commission, and $fees payment fees).';
  }

  @override
  String get livraisonSendRating => 'Send rating';

  @override
  String get livraisonSendTitle => 'Send a parcel';

  @override
  String livraisonSendsYou(String name, String size) {
    return '$name is sending you a $size parcel';
  }

  @override
  String get livraisonServiceFee => 'Service fee';

  @override
  String get livraisonSetAgreedPrice => 'Set the agreed price';

  @override
  String get livraisonSizeLarge => 'large';

  @override
  String get livraisonSizeLargeSub => 'Box that fits on the motorbike';

  @override
  String get livraisonSizeLargeTitle => 'Large';

  @override
  String livraisonSizeMatches(String size) {
    return 'The size matches: $size parcel, it fits on the bike.';
  }

  @override
  String get livraisonSizeMedium => 'medium';

  @override
  String get livraisonSizeMediumSub => 'Bag or shoebox';

  @override
  String get livraisonSizeMediumTitle => 'Medium';

  @override
  String get livraisonSizeSmall => 'small';

  @override
  String get livraisonSizeSmallSub => 'Fits in one hand: envelope, phone, keys';

  @override
  String get livraisonSizeSmallTitle => 'Small';

  @override
  String get livraisonStAssigned => 'Courier on the way';

  @override
  String get livraisonStAwaitingPayment => 'To pay';

  @override
  String get livraisonStAwaitingRecipient => 'Recipient\'s location';

  @override
  String get livraisonStCancelled => 'Cancelled';

  @override
  String get livraisonStDelivered => 'Delivered';

  @override
  String get livraisonStPickedUp => 'On the way';

  @override
  String get livraisonStRefusedDelivery => 'Item refused';

  @override
  String get livraisonStRefusedPickup => 'Refused at pickup';

  @override
  String get livraisonStReturned => 'Returned to pickup';

  @override
  String get livraisonStReturning => 'Returning';

  @override
  String get livraisonStSearching => 'Finding a courier';

  @override
  String livraisonStepOf(int step, int total) {
    return 'Honam Delivery · step $step of $total';
  }

  @override
  String get livraisonStepParcel => 'Parcel';

  @override
  String get livraisonStepPayment => 'Payment';

  @override
  String get livraisonStepRoute => 'Route';

  @override
  String get livraisonSummaryTitle => 'Summary';

  @override
  String get livraisonTenMinutes =>
      'If nobody accepts within 10 min, you can try again or cancel, free of charge.';

  @override
  String get livraisonTileDelivery => 'Delivery';

  @override
  String get livraisonTileDeliverySub => 'Send a parcel';

  @override
  String get livraisonTilePharmacy => 'Pharmacy';

  @override
  String get livraisonTilePharmacySub => 'Send a prescription';

  @override
  String get livraisonTotal => 'Total';

  @override
  String get livraisonTrackDelivered => 'Delivered';

  @override
  String get livraisonTrackOnTheWay => 'On the way';

  @override
  String get livraisonTrackPaid => 'Paid';

  @override
  String get livraisonTrackPicked => 'Picked up';

  @override
  String get livraisonTypeAssime => 'Honam Delivery · Assimé purchases';

  @override
  String get livraisonTypeAssimeSub =>
      'Paid in advance, paid out when the code is given';

  @override
  String get livraisonTypeColis => 'Honam Delivery · parcels';

  @override
  String get livraisonTypeColisSub => 'Between two people, in your city';

  @override
  String get livraisonTypeNumber => 'Enter a number';

  @override
  String get livraisonTypePharmacy => 'Honam Pharmacy';

  @override
  String get livraisonTypePharmacySub => 'Prescriptions, always offered first';

  @override
  String get livraisonUnderstood => 'Got it';

  @override
  String get livraisonValidateCode => 'Validate code';

  @override
  String get livraisonValuablesNote =>
      'For a valuable item, hand it over yourself: Pokou arranges transport but doesn\'t insure the contents.';

  @override
  String livraisonWaitingPositionPokou(String name) {
    return '$name got a message: the price is set as soon as they confirm where they are.';
  }

  @override
  String livraisonWaitingPositionSms(String name) {
    return '$name got a text with a link: the price is set as soon as they confirm where they are.';
  }

  @override
  String get livraisonWhatInside => 'What\'s inside';

  @override
  String get livraisonWherePickup => 'Where should the parcel be collected?';

  @override
  String get livraisonWhichSize => 'What size?';

  @override
  String get livraisonWhoPays => 'Who pays?';

  @override
  String get livraisonWhoReceives => 'Who should receive it?';

  @override
  String get livraisonYourCodeIfOk =>
      'Your code, to give if everything is right';

  @override
  String get djembeTitle => 'Djembé';

  @override
  String get djembeSubtitle => 'Shows, concerts, festivals';

  @override
  String get djembeFromPosition => 'Based on your location';

  @override
  String get djembeChange => 'Change';

  @override
  String get djembeAllCities => 'All cities';

  @override
  String get djembeSearchHint => 'An artist, a venue, a show';

  @override
  String get djembeThisWeek => 'This week';

  @override
  String get djembeCatConcert => 'Concerts';

  @override
  String get djembeCatHumour => 'Comedy';

  @override
  String get djembeCatTheatre => 'Theatre';

  @override
  String get djembeCatFestival => 'Festivals';

  @override
  String get djembeCatOther => 'Other';

  @override
  String djembeFrom(String amount) {
    return 'From $amount';
  }

  @override
  String get djembeFreeBooking => 'Free, booking required';

  @override
  String get djembeOrganizersCertified =>
      'Every organiser is a Pokou certified Pro account.';

  @override
  String get djembeEmpty => 'No shows yet';

  @override
  String get djembeEmptyBody => 'Shows in your city will appear here.';

  @override
  String get djembeMyTickets => 'My tickets';

  @override
  String get djembeYourTickets => 'Your tickets';

  @override
  String get djembeCertifiedPro => 'Pokou certified Pro';

  @override
  String get djembeTicketCount => 'Number of tickets';

  @override
  String get djembePriceIsPaid =>
      'The price shown is the price paid, with no extra fees.';

  @override
  String djembeBuyCta(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tickets',
      one: '1 ticket',
    );
    return '$_temp0 · $amount';
  }

  @override
  String get djembeSoldOut => 'Sold out';

  @override
  String get djembeSalesClosed => 'Ticket sales closed';

  @override
  String djembePostponed(String date) {
    return 'Postponed to $date';
  }

  @override
  String get djembeCancelled => 'Show cancelled';

  @override
  String djembeRemaining(int count) {
    return '$count seats';
  }

  @override
  String get djembePayTitle => 'Pay for your tickets';

  @override
  String get djembeToPay => 'To pay';

  @override
  String get djembeForWhom => 'Who for?';

  @override
  String get djembeForMe => 'For me';

  @override
  String get djembeForMeHint => 'The tickets arrive in My tickets';

  @override
  String get djembeGift => 'Give to someone close';

  @override
  String get djembeGiftHint => 'They get the tickets in Pokou, in their name';

  @override
  String get djembeChooseContact => 'Choose the person';

  @override
  String get djembePayWith => 'Pay with';

  @override
  String get djembeMobileMoney => 'Mobile Money account';

  @override
  String get djembeMobileMoneyHint => 'The account linked to your profile';

  @override
  String get djembeCard => 'Bank card';

  @override
  String get djembeCardHint => 'Also from abroad';

  @override
  String get djembeEscrowNote =>
      'The payment provider holds the money until the show. If it is cancelled, you are refunded in full.';

  @override
  String djembePayCta(String amount) {
    return 'Pay $amount';
  }

  @override
  String get djembeBookCta => 'Book';

  @override
  String get djembeBooked => 'Tickets booked: they are in My tickets.';

  @override
  String get djembePaymentPending =>
      'Payment in progress. Your tickets arrive once it is confirmed.';

  @override
  String djembeTicketOf(int seq, int count, String category) {
    return 'Ticket $seq of $count · $category';
  }

  @override
  String get djembeCodeChanges => 'The code changes every 30 seconds';

  @override
  String djembeDoors(String date, String time) {
    return '$date · doors at $time';
  }

  @override
  String get djembeScreenshotNote =>
      'A screenshot won\'t work at the door: the code is only valid in Pokou.';

  @override
  String get djembeGiveTicket => 'Give this ticket to a contact';

  @override
  String get djembeGiveHint =>
      'They get it in their name, free; reselling outside Pokou is forbidden';

  @override
  String get djembeGiven => 'Ticket given.';

  @override
  String get djembeReceivedFrom => 'Received as a gift';

  @override
  String get djembeTicketUsed => 'Ticket used';

  @override
  String get djembeTicketCancelled => 'Ticket cancelled: you are refunded';

  @override
  String get djembeNoTickets => 'No tickets';

  @override
  String get djembeNoTicketsBody =>
      'Your tickets will appear here, even offline.';

  @override
  String get djembeRequestRefund => 'Request a refund';

  @override
  String get djembeRefundRequested => 'Refund requested.';

  @override
  String get djembeOrganizerSpace => 'Organiser space · Djembé';

  @override
  String get djembeOrganizerOpened =>
      'Pokou certified Pro · space opened by your sales rep';

  @override
  String djembeSold(int count) {
    return '$count tickets sold';
  }

  @override
  String djembeOutOf(int count) {
    return 'of $count';
  }

  @override
  String get djembeSales => 'Sales';

  @override
  String get djembeCommission => 'Pokou commission 8%';

  @override
  String get djembePaymentFees => 'Payment fees';

  @override
  String get djembePaidAfter => 'Paid after the show';

  @override
  String get djembePayoutNote =>
      'The payment provider pays you 48 h after the show. If you cancel it, every buyer is refunded in full, and you still owe the 8% and the refund fees.';

  @override
  String djembeFirstYear(String date) {
    return 'Until $date: commission only. Then Pokou certified Pro in the months your ticket office is open.';
  }

  @override
  String djembeOwed(String amount) {
    return 'You owe $amount after a cancellation: no new ticket office until it is paid.';
  }

  @override
  String get djembeCreateShow => 'Create a show';

  @override
  String get djembeShare => 'Share';

  @override
  String get djembeControlEntries => 'Check entries';

  @override
  String get djembeCancelShow => 'Cancel the show';

  @override
  String get djembeCancelReason => 'Why are you cancelling?';

  @override
  String get djembeConfirm => 'Confirm';

  @override
  String get djembeNoShowsYet => 'No shows: create the first one.';

  @override
  String get djembeFieldTitle => 'Show title';

  @override
  String get djembeFieldArtist => 'Artist';

  @override
  String get djembeFieldVenue => 'Venue';

  @override
  String get djembeFieldCity => 'City';

  @override
  String get djembeFieldDate => 'Date and time';

  @override
  String get djembeFieldType => 'Type';

  @override
  String get djembeFieldCategory => 'Category (Standard, VIP…)';

  @override
  String get djembeFieldPrice => 'Price in FCFA (0 = free)';

  @override
  String get djembeFieldCapacity => 'Seats';

  @override
  String get djembeAddCategory => 'Add a category';

  @override
  String get djembeOpenBoxOffice => 'Open the ticket office';

  @override
  String get djembeFillAll =>
      'Fill in the title, venue, city, date and at least one category.';

  @override
  String get djembeFreeCommission => 'Free with booking: no commission.';

  @override
  String get djembeControlTitle => 'Entry check';

  @override
  String get djembeGateDefault => 'Gate 1';

  @override
  String get djembeAimCode => 'Aim at the ticket code';

  @override
  String get djembeValid => 'Valid ticket';

  @override
  String get djembeAlreadyUsed => 'Ticket already used';

  @override
  String djembeAlreadyUsedAt(String time, String gate) {
    return 'Refused, entered at $time through $gate';
  }

  @override
  String get djembeInvalid => 'Code refused';

  @override
  String get djembeInvalidHint =>
      'Screenshot, another show, or a ticket given away meanwhile.';

  @override
  String get djembeEntries => 'Entries';

  @override
  String djembeEntriesCount(int entered, int total) {
    return '$entered of $total';
  }

  @override
  String get djembeOfflineNote =>
      'Also works offline: the ticket list loads before the doors open.';

  @override
  String get djembeLoadList => 'Load the ticket list';

  @override
  String get djembeListNotYet =>
      'The list can be loaded from 24 h before the show.';

  @override
  String djembePendingSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries to send',
      one: '1 entry to send',
    );
    return '$_temp0';
  }

  @override
  String get djembeSyncNow => 'Send';

  @override
  String djembeEntryValidated(String time) {
    return '$time · entry validated';
  }

  @override
  String djembeEntryRefused(String time) {
    return '$time · refused';
  }

  @override
  String get djembeTypeCode => 'Type the code';

  @override
  String get djembeOrganizerEntry => 'Organiser space';

  @override
  String get djembeOrganizerEntryHint => 'Sales, payout and entry check';

  @override
  String get djembeNoContacts => 'No Pokou contacts in your address book.';

  @override
  String get groceryTitle => 'Grocery';

  @override
  String get grocerySubtitle => 'Your groceries, delivered by Win Pokou';

  @override
  String get groceryStep1 => 'Send your list to the store';

  @override
  String get groceryStep1b => 'Written, as a photo or a voice message';

  @override
  String get groceryStep2 => 'It replies with the amount';

  @override
  String get groceryStep2b => 'And what is missing, or an equivalent';

  @override
  String get groceryStep3 => 'You pay in Pokou';

  @override
  String get groceryStep3b => 'Mobile Money account or card';

  @override
  String get groceryStep4 => 'A Win Pokou courier delivers';

  @override
  String get groceryStep4b => 'To you, or to someone close';

  @override
  String get groceryStores => 'Partner stores';

  @override
  String groceryStoresIn(String city) {
    return 'Partner stores in $city';
  }

  @override
  String groceryRespondsIn(String area, int minutes) {
    return '$area · replies in $minutes min';
  }

  @override
  String get groceryMyList => 'My list';

  @override
  String get groceryNoCatalog =>
      'No catalogue: the store tells you what it has and at what price. Pokou doesn\'t touch your groceries, it handles the delivery.';

  @override
  String get groceryNoStores => 'No partner store here yet';

  @override
  String get groceryMyOrders => 'My groceries';

  @override
  String get groceryNoOrders => 'No orders';

  @override
  String get groceryYourList => 'Your list';

  @override
  String groceryFor(String name) {
    return 'For $name';
  }

  @override
  String get groceryListHint => 'Fragrant rice 5 kg\nVegetable oil 1 L × 2…';

  @override
  String get groceryPhoto => 'Photo of my list';

  @override
  String get groceryVoice => 'Voice message';

  @override
  String get groceryVoiceStop => 'Stop recording';

  @override
  String get groceryAttached => 'attached';

  @override
  String get groceryDeliverTo => 'Deliver to';

  @override
  String get groceryMyPosition => 'My location';

  @override
  String get groceryOtherAddress => 'Another address';

  @override
  String get groceryRelative => 'Someone close';

  @override
  String get groceryRecipientName => 'Their name';

  @override
  String get groceryRecipientPhone => 'Their number';

  @override
  String get groceryAddress => 'Address or landmark';

  @override
  String get grocerySlot => 'Time slot';

  @override
  String get grocerySlotHint => 'Today, 5 to 6 pm';

  @override
  String get groceryEquivalent => 'Accept an equivalent';

  @override
  String get groceryEquivalentHint =>
      'If a product is missing, the store suggests another';

  @override
  String grocerySendTo(String store) {
    return 'Send to $store';
  }

  @override
  String get grocerySent => 'List sent: the store will reply here.';

  @override
  String get groceryWaitingAnswer => 'The store is preparing its reply';

  @override
  String groceryAnswerFrom(String store) {
    return 'Reply from $store';
  }

  @override
  String groceryAnswerValid(String time) {
    return 'Received at $time · valid 1 h';
  }

  @override
  String get groceryStepSent => 'Sent';

  @override
  String get groceryStepAnswer => 'Reply';

  @override
  String get groceryStepPaid => 'Paid';

  @override
  String get groceryStepReady => 'Ready';

  @override
  String get groceryStepOnWay => 'On the way';

  @override
  String get groceryStepDelivered => 'Delivered';

  @override
  String get groceryEquivalentTag => 'Equivalent';

  @override
  String get groceryMissingTag => 'Out of stock';

  @override
  String get groceryItemOk => 'Available';

  @override
  String groceryGroceries(String kg) {
    return 'Groceries · $kg kg';
  }

  @override
  String groceryGroceriesStore(String store) {
    return 'Groceries · $store';
  }

  @override
  String get groceryCourse => 'Win Pokou delivery';

  @override
  String get groceryCourseHeavy => 'Delivery, basket over 10 kg';

  @override
  String get groceryHeavy => 'Basket over 10 kg';

  @override
  String get groceryVeryHeavy => 'Basket over 25 kg (car)';

  @override
  String get groceryServiceFee => 'Service fee';

  @override
  String get groceryTotal => 'Total to pay';

  @override
  String get groceryEscrowNote =>
      'You pay in Pokou; the payment provider holds the money until delivery.';

  @override
  String get groceryRefuse => 'Decline';

  @override
  String get groceryExpired => 'The reply has expired: send your list again.';

  @override
  String get groceryPayTitle => 'Pay for your groceries';

  @override
  String get groceryPaymentPending =>
      'Payment in progress. The store prepares once it is confirmed.';

  @override
  String groceryDeliveredTo(String name, String address) {
    return 'Delivered to $name · $address';
  }

  @override
  String get groceryCodeHolder => 'the recipient gets the code';

  @override
  String get groceryPayEscrow =>
      'The payment provider holds the money. When the recipient gives their code, it pays the courier and the store. If the delivery doesn\'t happen, you are refunded.';

  @override
  String groceryTrackTitle(String store) {
    return 'Groceries from $store';
  }

  @override
  String groceryCourierOnWay(String name) {
    return '$name is handling your groceries';
  }

  @override
  String get groceryDeliveryCode => 'Delivery code';

  @override
  String get groceryCodeNote =>
      'The recipient gives it to the courier once the groceries are in hand.';

  @override
  String groceryPaidNote(String amount) {
    return 'You paid $amount in Pokou. The provider holds the money: it pays the store and the courier when the recipient gives their code.';
  }

  @override
  String get groceryFailed => 'Delivery failed: you are refunded in full.';

  @override
  String get groceryCancelledStore => 'Order cancelled.';

  @override
  String get groceryStoreSpace => 'Lists and deliveries · store space';

  @override
  String get groceryStoreOpened =>
      'Pokou partner · space opened by your sales rep';

  @override
  String get groceryStoreEntry => 'Store space';

  @override
  String get groceryStoreEntryHint => 'Customer lists, deliveries and payouts';

  @override
  String get groceryNewLists => 'New lists';

  @override
  String get groceryNothingNew => 'Nothing for now.';

  @override
  String get groceryTagNew => 'New';

  @override
  String get groceryToDeliver => 'To deliver';

  @override
  String get groceryCourierComing => 'Courier on the way';

  @override
  String get groceryMarkReady => 'Ready';

  @override
  String groceryDeliveredAt(String time) {
    return 'Delivered at $time · code given';
  }

  @override
  String get groceryPayouts => 'Payouts';

  @override
  String get groceryTonightPayout => 'Tonight\'s payout';

  @override
  String groceryOrdersDelivered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orders delivered',
      one: '1 order delivered',
    );
    return '$_temp0';
  }

  @override
  String get groceryNothingToPay =>
      'You have nothing to pay: the provider pays the courier, and your sales arrive in one payout per day.';

  @override
  String get groceryAnswerWithAmount => 'Reply with the amount';

  @override
  String get groceryItemName => 'Product';

  @override
  String get groceryItemDetail => 'Quantity';

  @override
  String get groceryItemPrice => 'Price';

  @override
  String get groceryAddItem => 'Add a product';

  @override
  String get groceryWeight => 'Basket weight (kg)';

  @override
  String get groceryNote => 'A note for the customer';

  @override
  String get grocerySendAnswer => 'Send the reply';

  @override
  String get groceryAnswerIncomplete =>
      'Enter at least one price and the basket weight.';

  @override
  String get groceryAnswerNote =>
      'Pokou adds the delivery, the heavy-basket surcharge and a 200 FCFA service fee. Your reply is valid for 1 h.';

  @override
  String get groceryPaidTonight => 'Paid tonight at 8 pm';

  @override
  String groceryOnAccount(String account) {
    return 'To your account $account';
  }

  @override
  String grocerySalesDelivered(int count) {
    return 'Delivered sales · $count orders';
  }

  @override
  String groceryPokouFee(int count) {
    return 'Pokou fee · $count × 200 FCFA';
  }

  @override
  String get groceryPaid => 'Paid out';

  @override
  String get groceryDayOrders => 'Today\'s orders';

  @override
  String get groceryPayoutNote =>
      'Every evening, the payment provider pays you for the orders delivered that day. Couriers are paid separately. The Pokou fee and the charges are already deducted: no invoice to pay.';

  @override
  String get groceryRidesTitle => 'Grocery deliveries';

  @override
  String get groceryNoRides => 'No Grocery delivery for now';

  @override
  String get groceryMyRides => 'My Grocery deliveries';

  @override
  String groceryCourierCard(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Grocery deliveries',
      one: '1 Grocery delivery',
      zero: 'Grocery deliveries',
    );
    return '$_temp0';
  }

  @override
  String get groceryNewRide => 'New delivery · reply within 30 seconds';

  @override
  String groceryRideCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credits',
      one: '1 credit',
    );
    return '$_temp0';
  }

  @override
  String groceryRideTag(String kg) {
    return 'Grocery · $kg kg of groceries';
  }

  @override
  String groceryPickupAt(String store) {
    return 'Pickup: $store';
  }

  @override
  String groceryDeliverAt(String name, String address) {
    return 'Delivery: $name, $address';
  }

  @override
  String get groceryHeavyNote =>
      'Over 10 kg: motorbike with a box or a car, with a surcharge; over 25 kg: car only. The provider pays you as soon as the recipient gives their code.';

  @override
  String get groceryPass => 'Skip';

  @override
  String get groceryAccept => 'Accept';

  @override
  String get groceryPickedUp => 'I have the groceries';

  @override
  String get groceryEnterCode => 'Recipient\'s code';

  @override
  String get groceryDeliver => 'Confirm handover';

  @override
  String get groceryFail => 'Delivery impossible';

  @override
  String get pharmaTabletBrand => 'Honam Pharmacy';

  @override
  String get pharmaTabletCouriers => 'Couriers';

  @override
  String get pharmaTabletOpenTitle => 'Pharmacy open';

  @override
  String get pharmaTabletOpenBody => 'Nearby patients can see you';

  @override
  String get pharmaTabletHiddenTitle => 'Pharmacy not visible';

  @override
  String get pharmaTabletSelect => 'Choose an order';

  @override
  String get pharmaTabletSelectBody =>
      'Its details appear here, next to the list.';

  @override
  String tindaRateStar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get mapsItinerary => 'Directions';

  @override
  String get mapsCall => 'Call';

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
  String get mapsAsTheCrowFlies => 'as the crow flies';

  @override
  String get mapsNextPickup => 'next stop: pickup';

  @override
  String get mapsNextDropoff => 'next stop: drop-off';

  @override
  String get mapsCourier => 'Courier';

  @override
  String get mapsPickup => 'Pickup point';

  @override
  String get mapsDropoff => 'Drop-off point';

  @override
  String get mapsDirectionsFailed => 'Couldn\'t open Google Maps';

  @override
  String get mapsPlaceSearchTitle => 'Search for an address';

  @override
  String get mapsPlaceSearchHint => 'Neighbourhood, street, landmark…';

  @override
  String get mapsPlaceNone =>
      'No place found. Try a neighbourhood or a landmark.';

  @override
  String get mapsPlaceFailed =>
      'This place can\'t be found right now. Try again.';

  @override
  String get mapsSearchAddress => 'Search the address';

  @override
  String get mapsCourierComesToAddress =>
      'The courier will come to this address.';
}
