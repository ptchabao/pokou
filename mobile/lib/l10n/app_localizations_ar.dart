// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class LAr extends L {
  LAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'Pokou';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionConfirm => 'تأكيد';

  @override
  String get actionSave => 'حفظ';

  @override
  String get actionDelete => 'حذف';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get actionContinue => 'متابعة';

  @override
  String get actionClose => 'إغلاق';

  @override
  String get actionShare => 'مشاركة';

  @override
  String get actionSearch => 'بحث';

  @override
  String get actionAdd => 'إضافة';

  @override
  String get actionRemove => 'إزالة';

  @override
  String get actionSend => 'إرسال';

  @override
  String get actionJoin => 'انضمام';

  @override
  String get actionCreate => 'إنشاء';

  @override
  String get navChats => 'المحادثات';

  @override
  String get navStatus => 'الحالات';

  @override
  String get navCalls => 'المكالمات';

  @override
  String get navMarket => 'السوق';

  @override
  String get chatsEmptyTitle => 'لا توجد محادثات';

  @override
  String get chatsEmptyBody => 'ستظهر محادثاتك هنا.';

  @override
  String get chatsSearchHint => 'بحث';

  @override
  String get chatsTyping => 'يكتب…';

  @override
  String chatsTypingNamed(String name) {
    return '$name يكتب…';
  }

  @override
  String get chatsUnknownContact => 'ليس في جهات اتصالك';

  @override
  String get chatsNoMessageYet => 'لا توجد رسائل بعد';

  @override
  String chatsYouPrefix(String message) {
    return 'أنت: $message';
  }

  @override
  String chatsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعة',
      many: '$count مجموعة',
      few: '$count مجموعات',
      two: 'مجموعتان',
      one: 'مجموعة واحدة',
      zero: 'لا توجد مجموعات',
    );
    return '$_temp0';
  }

  @override
  String get newChatTitle => 'محادثة جديدة';

  @override
  String get newChatSearchHint => 'ابحث عن جهة اتصال';

  @override
  String get newChatNewGroup => 'مجموعة جديدة';

  @override
  String get newChatNewCommunity => 'مجتمع جديد';

  @override
  String get newChatJoinByLink => 'الانضمام عبر رابط';

  @override
  String get newChatOnPokou => 'على Pokou Messenger';

  @override
  String get newChatInvite => 'دعوة إلى Pokou Messenger';

  @override
  String get newChatNoMatch => 'لا توجد جهة اتصال مطابقة.';

  @override
  String get newChatNoRegisteredContact =>
      'لا أحد من جهات اتصالك يستخدم Pokou بعد.';

  @override
  String conversationSayHello(String name) {
    return 'ألقِ التحية على $name.';
  }

  @override
  String get conversationMessageHint => 'رسالة';

  @override
  String get conversationEdit => 'تعديل';

  @override
  String get conversationForward => 'إعادة توجيه';

  @override
  String get conversationReply => 'رد';

  @override
  String get conversationEditWindowOver => 'لم يعد بالإمكان تعديل هذه الرسالة.';

  @override
  String get mediaPhoto => 'صورة';

  @override
  String get mediaVideo => 'فيديو';

  @override
  String get mediaVoice => 'رسالة صوتية';

  @override
  String get mediaDocument => 'مستند';

  @override
  String get mediaLocation => 'الموقع';

  @override
  String get offlineTitle => 'غير متصل';

  @override
  String get offlineBody =>
      'سترى ما هو محفوظ على هذا الجهاز. الباقي سيصل عند عودة الشبكة.';

  @override
  String get offlineNothingCached => 'لا يوجد شيء محفوظ على هذا الجهاز بعد.';

  @override
  String get offlineSending => 'في انتظار الإرسال';

  @override
  String get errorNetwork => 'تعذّر الاتصال. تحقّق من الشبكة.';

  @override
  String get twoStepTitle => 'التحقق بخطوتين';

  @override
  String get twoStepBody => 'هذا الحساب محمي برمز. أدخله لإكمال تسجيل الدخول.';

  @override
  String get twoStepHint => 'رمز الحساب';

  @override
  String get errorGeneric => 'حدث خطأ ما.';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileLanguage => 'اللغة';

  @override
  String get profileLanguageSystem => 'لغة الهاتف';

  @override
  String get profileLanguageSubtitle => 'اختر لغة التطبيق';

  @override
  String get languageFrench => 'الفرنسية';

  @override
  String get languageEnglish => 'الإنجليزية';

  @override
  String get languageSpanish => 'الإسبانية';

  @override
  String get languageRussian => 'الروسية';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageItalian => 'الإيطالية';

  @override
  String get sparkTitle => 'Spark';

  @override
  String get sparkSubtitle => 'موعد اليوم';

  @override
  String get sparkTabDiscover => 'استكشاف';

  @override
  String get sparkTabMatches => 'التطابقات';

  @override
  String get sparkTabDates => 'المواعيد';

  @override
  String get sparkTabMe => 'أنا';

  @override
  String get sparkAddPhoto => 'إضافة صورة';

  @override
  String get sparkNoPhotoWarning => 'أضف صورة — بدونها لا يكاد أحد يعجب بك';

  @override
  String sparkPhotoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صورة',
      many: '$count صورة',
      few: '$count صور',
      two: 'صورتان',
      one: 'صورة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get sparkLike => 'إعجاب';

  @override
  String get sparkPass => 'تخطي';

  @override
  String get sparkAgeRestricted => 'Spark مخصّص لمن هم فوق 18 عامًا.';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get authWelcome => 'مرحبًا بك في Pokou';

  @override
  String get authSubtitle =>
      'أدخل رقمك وسنرسل إليك رمزًا. جديد على Pokou؟ يُنشأ حسابك في هذه الخطوة.';

  @override
  String get authPhoneHint => 'رقمك';

  @override
  String get authPrivacyNote =>
      'تسجيل دخول آمن. يُستخدم رقمك للتحقق من هويتك فقط.';

  @override
  String get authVerifyTitle => 'التحقق';

  @override
  String authCodeSentTo(String phone) {
    return 'أدخل الرمز المكوّن من 6 أرقام المُرسل إلى $phone';
  }

  @override
  String get authChangeNumber => 'تغيير الرقم';

  @override
  String authResendIn(String time) {
    return 'إعادة إرسال الرمز خلال $time';
  }

  @override
  String get authResendSms => 'إعادة الإرسال برسالة نصية';

  @override
  String get authResendWhatsapp => 'إعادة الإرسال عبر واتساب';

  @override
  String get authCodeSentSms => 'تم إرسال رمز جديد برسالة نصية.';

  @override
  String get authCodeSentWhatsapp => 'تم إرسال رمز جديد عبر واتساب.';

  @override
  String get otpCallByPhone => 'استلام الرمز عبر مكالمة';

  @override
  String otpCallByPhoneIn(String time) {
    return 'استلام الرمز عبر مكالمة (بعد $time)';
  }

  @override
  String get otpCallSent => 'ستتلقى مكالمة تقرأ لك الرمز.';

  @override
  String get chatsPin => 'تثبيت';

  @override
  String get chatsUnpin => 'إلغاء التثبيت';

  @override
  String get chatsArchive => 'أرشفة';

  @override
  String get chatsUnarchive => 'إلغاء الأرشفة';

  @override
  String get chatsMute => 'كتم';

  @override
  String get chatsUnmute => 'إلغاء الكتم';

  @override
  String get chatsTag => 'وسم';

  @override
  String chatsTagNamed(String name) {
    return 'وسم $name';
  }

  @override
  String get chatsBlock => 'حظر';

  @override
  String chatsBlockTitle(String name) {
    return 'حظر $name؟';
  }

  @override
  String get chatsBlockBody =>
      'لن يتمكّن هذا الشخص من مراسلتك أو الاتصال بك. ولن يُبلَّغ بذلك.';

  @override
  String get chatsPinLimit =>
      'هناك ثلاث محادثات مثبّتة بالفعل، وهو الحد الأقصى.';

  @override
  String get chatsMute8h => '٨ ساعات';

  @override
  String get chatsMute1w => 'أسبوع واحد';

  @override
  String get chatsMuteAlways => 'دائمًا';

  @override
  String get chatsAddContact => 'إضافة إلى جهات اتصالي';

  @override
  String get chatsActionFailed => 'تعذّر تنفيذ ذلك الآن.';

  @override
  String get chatsNoResult => 'لا توجد نتائج.';

  @override
  String get chatsConnectFailed => 'تعذّر الاتصال.';

  @override
  String get navModules => 'الوحدات';

  @override
  String get navBroadcasts => 'قوائم البث';

  @override
  String get navYou => 'أنت';

  @override
  String get convProductFallback => 'منتج';

  @override
  String get convOrderUpdated => 'تم تحديث الطلب';

  @override
  String get convReactionFailed => 'تعذّر إضافة التفاعل.';

  @override
  String get convPermissionDenied => 'تم رفض الإذن.';

  @override
  String get convAttachDocument => 'مستند';

  @override
  String get convAttachGallery => 'صورة (المعرض)';

  @override
  String get convAttachVideo => 'فيديو (المعرض)';

  @override
  String get convAttachCamera => 'الكاميرا';

  @override
  String get convEditTitle => 'تعديل الرسالة';

  @override
  String get convEditHint => 'رسالتك';

  @override
  String convForwarded(String name) {
    return 'تمت إعادة توجيه الرسالة إلى $name.';
  }

  @override
  String get convForwardFailed => 'تعذّرت إعادة التوجيه.';

  @override
  String get convRecordVoice => 'تسجيل رسالة صوتية';

  @override
  String get mediaVoiceNote => 'رسالة صوتية';

  @override
  String get mediaMessage => 'رسالة';

  @override
  String get newChatInviteAction => 'دعوة';

  @override
  String get profileGallery => 'المعرض';

  @override
  String get profileCamera => 'الكاميرا';

  @override
  String get profileEdit => 'تعديل الملف الشخصي';

  @override
  String get profileFullName => 'الاسم الكامل';

  @override
  String get profileAbout => 'نبذة';

  @override
  String get profileUpdateFailed => 'تعذّر التحديث.';

  @override
  String get profileVerifiedPhone => 'تم التحقق من الهوية عبر الهاتف';

  @override
  String get profilePrivacySecurity => 'الخصوصية والأمان';

  @override
  String get profileShieldMode => 'وضع الدرع';

  @override
  String get profileShieldOn => 'تم تفعيل وضع الدرع';

  @override
  String get profileShieldOff => 'تم إيقاف وضع الدرع';

  @override
  String get profileConnection => 'الاتصال';

  @override
  String get profileEncryptedTls => 'مشفّر (TLS)';

  @override
  String get profileStatusVisibility => 'ظهور الحالات';

  @override
  String get commonEnabled => 'مفعّل';

  @override
  String get commonDisabled => 'معطّل';

  @override
  String get commonLoading => 'جارٍ التحميل…';

  @override
  String get profileDevices => 'الأجهزة المرتبطة';

  @override
  String get profileNotifications => 'الإشعارات';

  @override
  String get profileStorage => 'التخزين والبيانات';

  @override
  String get profileDataSaver => 'توفير البيانات';

  @override
  String get profileSystemPrefs => 'تفضيلات النظام';

  @override
  String get profileSignOut => 'تسجيل الخروج';

  @override
  String modulesActivated(String name) {
    return 'تم تفعيل $name.';
  }

  @override
  String get modulesUnavailable => 'الوحدات غير متاحة';

  @override
  String get modulesCheckNetwork => 'تحقّق من اتصالك وأعد المحاولة.';

  @override
  String get modulesEmptyTitle => 'لا شيء للإضافة الآن';

  @override
  String get modulesEmptyBody =>
      'ستظهر الوحدات الجديدة هنا. لا شيء عليك فعله في الأثناء.';

  @override
  String get modulesMine => 'تطبيقاتي';

  @override
  String get modulesRecommended => 'مُوصى بها';

  @override
  String get modulesRecommendedBy => 'من اختيار فريقنا';

  @override
  String get modulesPopular => 'الأكثر رواجًا';

  @override
  String get modulesPopularSub => 'الأكثر تفعيلًا الآن';

  @override
  String get modulesEnable => 'تفعيل';

  @override
  String get modulesDisable => 'إيقاف';

  @override
  String get modulesEnableFailed => 'تعذّر التفعيل.';

  @override
  String modulesComingSoon(String name) {
    return '$name قريبًا. حدّث التطبيق للحصول عليه فور صدوره.';
  }

  @override
  String modulesUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص يستخدمونها',
      many: '$count شخصًا يستخدمونها',
      few: '$count أشخاص يستخدمونها',
      two: 'شخصان يستخدمانها',
      one: 'شخص واحد يستخدمها',
    );
    return '$_temp0';
  }

  @override
  String get sparkEnableLocation => 'فعّل تحديد الموقع على هاتفك.';

  @override
  String get sparkLocationNeeded =>
      'بدون الموقع، لا يمكن لـ Spark معرفة من حولك.';

  @override
  String get sparkLocationFailed => 'تعذّر تحديد موقعك.';

  @override
  String get sparkFeedUnavailable => 'التدفّق غير متاح';

  @override
  String get sparkPickIntentTitle => 'اختر بطاقة اليوم';

  @override
  String get sparkPickIntentBody =>
      'قل ما تبحث عنه اليوم لترى من يبحث عن الشيء نفسه.';

  @override
  String get sparkLocationStale => 'موقعك غير محدَّث';

  @override
  String get sparkLocationStaleBody =>
      'يعرض Spark الأشخاص ضمن 5 كم فقط. بدون موقع حديث لا يمكنه عرض شيء.';

  @override
  String get sparkShareLocation => 'مشاركة موقعي';

  @override
  String get sparkQuotaTitle => 'شاهدت ملفات اليوم';

  @override
  String get sparkQuotaBody => 'عد غدًا، أو احصل على Spark+ للتصفّح بلا حدود.';

  @override
  String get sparkNobodyTitle => 'لا أحد الآن';

  @override
  String get sparkNobodyBody =>
      'قلّة تبحث عن الشيء نفسه هنا والآن. حاول لاحقًا أو غيّر بطاقتك.';

  @override
  String get sparkPickCard => 'اختر بطاقتك';

  @override
  String get sparkTodayLooking => 'ما تبحث عنه اليوم';

  @override
  String get sparkCardExpired => 'انتهت صلاحية بطاقتك';

  @override
  String sparkHoursLeft(int hours) {
    return 'يتبقّى $hours ساعة';
  }

  @override
  String sparkMinutesLeft(int minutes) {
    return 'يتبقّى $minutes دقيقة';
  }

  @override
  String get sparkIntentSheetTitle => 'اليوم أبحث عن';

  @override
  String get sparkIntentSheetBody =>
      'تنتهي بطاقتك خلال 24 ساعة. سترى فقط من اختار الشيء نفسه.';

  @override
  String get sparkLikesExhausted =>
      'نفدت إعجاباتك لليوم. احصل على باقة من «أنا».';

  @override
  String get sparkMatchesUnavailable => 'التطابقات غير متاحة';

  @override
  String get sparkNoMatchTitle => 'لا يوجد تطابق بعد';

  @override
  String get sparkNoMatchBody =>
      'عندما يُعجب كلٌّ منكما بالآخر، تُفتح غرفة مدتها عشر دقائق. هناك يُحسم الأمر.';

  @override
  String get sparkOpenRooms => 'الغرف المفتوحة';

  @override
  String get sparkRoomsClose => 'تُغلق من تلقاء نفسها';

  @override
  String get sparkMyMatches => 'تطابقاتي';

  @override
  String get sparkNext => 'التالي';

  @override
  String get sparkPhotoFailed => 'تعذّر إضافة الصورة.';

  @override
  String get sparkGoFaster => 'تقدّم أسرع';

  @override
  String get sparkNoExpiry => 'بلا انتهاء';

  @override
  String get sparkPlusActive => 'نشِط — يمدّد اشتراكك';

  @override
  String get sparkPlusPitch => 'ملفات بلا حدود، لمدة شهر';

  @override
  String get sparkBoost => 'ملف مميّز';

  @override
  String get sparkBoostPitch => 'في صدارة التدفّق لمدة ساعة';

  @override
  String get sparkAroundMe => 'حولي';

  @override
  String get sparkSafety => 'الأمان';

  @override
  String get sparkSafetyPitch => 'تنبيه صامت ودائرة ثقة';

  @override
  String get sparkWingman => 'رأي أصدقائي';

  @override
  String get sparkWingmanPitch => 'ملفات يُطلب رأيك فيها';

  @override
  String get sparkUploading => 'جارٍ الرفع…';

  @override
  String get sparkKarma => 'Street Cred';

  @override
  String get sparkCanInvite => 'يمكنك الدعوة';

  @override
  String get sparkCannotInvite => 'منخفض جدًا للدعوة. التزم بمواعيدك.';

  @override
  String sparkLikersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص أعجبوا بك',
      many: '$count شخصًا أعجبوا بك',
      few: '$count أشخاص أعجبوا بك',
      two: 'شخصان أعجبا بك',
      one: 'شخص واحد أعجب بك',
    );
    return '$_temp0';
  }

  @override
  String get sparkSeeWho => 'شاهد من';

  @override
  String get sparkFindInDiscover => 'تجدهم في «استكشاف».';

  @override
  String get sparkPaymentPendingLikers => 'ستُفتح القائمة فور تأكيد الدفع.';

  @override
  String get sparkPaymentPendingLikes => 'ستصلك الإعجابات فور تأكيد الدفع.';

  @override
  String get sparkPaymentPendingPlus => 'سيُفعَّل Spark+ فور تأكيد الدفع.';

  @override
  String get sparkPaymentPendingBoost => 'سيرتفع ملفك فور تأكيد الدفع.';

  @override
  String get sparkBirthDateLabel => 'تاريخ ميلادك';

  @override
  String get sparkNameAndBirthNeeded => 'اسم وتاريخ ميلاد، على الأقل.';

  @override
  String get sparkProfileFailed => 'تعذّر إنشاء الملف.';

  @override
  String get sparkCreateProfile => 'أنشئ ملفك';

  @override
  String get sparkStep1Title => 'تقول ما تبحث عنه، اليوم';

  @override
  String get sparkStep1Body =>
      'تنتهي بطاقتك خلال 24 ساعة. ترى فقط من يبحث عن الشيء نفسه، ضمن 5 كم.';

  @override
  String get sparkStep2Title => 'عشر دقائق صوتية قبل الكتابة';

  @override
  String get sparkStep2Body =>
      'بعد التوافق تُفتح غرفة: صوت وملصقات فقط. الملفات المزيّفة لا تتجاوزها.';

  @override
  String get sparkStep3Title => 'أحبّاؤك يعرفون أين أنت';

  @override
  String get sparkStep3Body =>
      'إيماءة صامتة تنبّه دائرتك مع موقعك. ونسألك أيضًا إن كان كل شيء بخير أثناء الموعد.';

  @override
  String get sparkSeparateTitle => 'ملفك منفصل عن Pokou';

  @override
  String get sparkSeparateBody =>
      'لا يُعرض اسمك ورقمك في Pokou هنا أبدًا. اختر ما تريد إظهاره.';

  @override
  String get sparkDisplayName => 'الاسم المعروض';

  @override
  String get sparkNameExample => 'مثال: أما';

  @override
  String get sparkBirthDate => 'تاريخ الميلاد';

  @override
  String get sparkBirthDateLocked => 'لا يمكن تغييره لاحقًا.';

  @override
  String get sparkChoose => 'اختيار';

  @override
  String get sparkYouAre => 'أنت';

  @override
  String get sparkWoman => 'امرأة';

  @override
  String get sparkMan => 'رجل';

  @override
  String get sparkOther => 'آخر';

  @override
  String get sparkBioLabel => 'كلمتان عنك (اختياري)';

  @override
  String get sparkBioHint => 'ما يجدر معرفته قبل لقائك';

  @override
  String get sparkCreateAction => 'إنشاء ملفي';

  @override
  String get truthSubtitle => 'سؤال مدفوع، وإجابة حرّة';

  @override
  String get truthAsk => 'اطرح سؤالًا';

  @override
  String get truthForMe => 'لي';

  @override
  String get truthMine => 'أسئلتي';

  @override
  String get truthUnavailable => 'الأسئلة غير متاحة';

  @override
  String get truthEmptyTitle => 'لا أسئلة بعد';

  @override
  String get truthEmptyBody =>
      'عندما يدفع أحدهم ليطرح عليك سؤالًا، سيظهر هنا. وتبقى حرًّا في الرفض.';

  @override
  String get truthYourAnswer => 'إجابتك';

  @override
  String get truthAnswerPrivacy =>
      'تذهب فقط إلى من دفع. ولا يعيد Pokou نشرها في أي مكان.';

  @override
  String get truthWhatToSay => 'ما تريد قوله';

  @override
  String get truthSendAnswer => 'إرسال إجابتي';

  @override
  String get truthAskedAnon => 'سُئل بشكل مجهول';

  @override
  String get truthDecline => 'رفض';

  @override
  String get truthAnswer => 'إجابة';

  @override
  String get truthDeclineFree =>
      'الرفض لا يكلّفك شيئًا. تُدفع لك فقط عند الإجابة.';

  @override
  String get truthHistoryUnavailable => 'السجل غير متاح';

  @override
  String get truthNothingAsked => 'لم تسأل شيئًا بعد';

  @override
  String get truthNothingAskedBody =>
      'اطرح سؤالًا على أحدهم: سيرى المبلغ والسؤال، لا اسمك.';

  @override
  String get truthAnswered => 'تمت الإجابة';

  @override
  String get truthDeclined => 'مرفوض';

  @override
  String get truthPending => 'قيد الانتظار';

  @override
  String truthToSomeone(String name) {
    return 'إلى $name';
  }

  @override
  String get truthSomeone => 'شخص ما';

  @override
  String get truthPreferredNot => 'فضّل ألّا يجيب.';

  @override
  String get truthAwaitingAnswer => 'في انتظار إجابة.';

  @override
  String get truthToWhom => 'إلى مَن؟';

  @override
  String truthQuestionTo(String name) {
    return 'سؤال إلى $name';
  }

  @override
  String get truthAnonTitle => 'لا يُعرض اسمك';

  @override
  String get truthAnonBody => 'يرى المبلغ والسؤال، لا من أرسلهما.';

  @override
  String get truthFreeTitle => 'يبقى حرًّا في الرفض';

  @override
  String get truthFreeBody =>
      'الرفض لا يعود عليه بشيء: يُدفع له عند الإجابة فقط.';

  @override
  String get truthPrivateTitle => 'تصل الإجابة إليك وحدك';

  @override
  String get truthPrivateBody =>
      'لا يعيد Pokou نشرها، وتنتهي بعد سبعة أيام دون إجابة.';

  @override
  String get truthYourQuestion => 'سؤالك';

  @override
  String get truthQuestionHint => 'ما تودّ معرفته حقًّا';

  @override
  String get truthHowMuch => 'كم تعرض';

  @override
  String truthAskForAmount(int amount) {
    return 'اطرح السؤال — $amount فرنك';
  }

  @override
  String get truthWriteFirst => 'اكتب سؤالك أولًا.';

  @override
  String get truthPaymentPending => 'سيُرسل سؤالك فور تأكيد الدفع.';

  @override
  String get hypeFinished => 'انتهى';

  @override
  String get hypeSubtitle => 'هدف واحد، القاعة كلها';

  @override
  String get hypeLaunch => 'أطلق هدفًا';

  @override
  String get hypeOngoing => 'جارية';

  @override
  String get hypeMine => 'خاصتي';

  @override
  String get hypeNoneTitle => 'لا أهداف جارية';

  @override
  String get hypeNoneBody => 'عندما يطلق منشئ هدفًا، يظهر هنا حتى يتحقّق.';

  @override
  String get hypeMineEmpty => 'لا شيء بعد';

  @override
  String get hypeMineEmptyBody => 'ستظهر هنا أهدافك وتلك التي دعمتها.';

  @override
  String get hypeUnavailable => 'الأهداف غير متاحة';

  @override
  String get hypeCreator => 'منشئ';

  @override
  String get hypeTierReached => 'تحقّق الهدف';

  @override
  String get hypeGoal => 'هدف';

  @override
  String get hypeNotFound => 'الهدف غير موجود';

  @override
  String get hypeMaybeRemoved => 'ربما تمت إزالته.';

  @override
  String get hypeUnlocked => 'تحقّق الهدف. أُطلق الوعد.';

  @override
  String get hypeContribute => 'حرّك الشريط';

  @override
  String get hypePushers => 'من يدفع';

  @override
  String get hypeBeFirst => 'لا أحد بعد. كن الأول.';

  @override
  String get hypeContributor => 'مساهم';

  @override
  String commonDueToYou(int amount) {
    return 'مستحق لك: $amount فرنك';
  }

  @override
  String get commonManualPayout => 'يتم الصرف من فريق Pokou عند الطلب.';

  @override
  String get hypeStepTogetherTitle => 'الجميع يدفع معًا';

  @override
  String get hypeStepTogetherBody =>
      'كل مساهمة ترفع الشريط، والجميع يرى تحقّقه في الوقت نفسه.';

  @override
  String get hypeStepPromiseTitle => 'ما تَعِد به';

  @override
  String get hypeStepPromiseBody =>
      'ظاهر قبل أن يدفع أحد. إنه التزامك إذا تحقّق الهدف.';

  @override
  String get hypeStepOneTitle => 'هدف واحد في كل مرة';

  @override
  String get hypeStepOneBody =>
      'هدفان في آن واحد يضعان داعميك في منافسة مع أنفسهم.';

  @override
  String get commonTitle => 'العنوان';

  @override
  String get hypeTitleExample => 'مثال: 100000 وأغنّي';

  @override
  String get hypePromiseLabel => 'ما تفتحه إذا تحقّق الهدف';

  @override
  String get hypePromiseHint => 'كن دقيقًا: هذا ما يشتريه داعموك.';

  @override
  String get hypeGoalAmount => 'الهدف بالفرنك';

  @override
  String get commonDuration => 'المدة';

  @override
  String get hypeLaunchAction => 'إطلاق';

  @override
  String get hypeFieldsNeeded => 'العنوان والوعد والهدف مطلوبة.';

  @override
  String get hypeAlreadyRunning => 'لديك هدف جارٍ بالفعل.';

  @override
  String get hypeContributeNote =>
      'مساهمتك تحرّك الشريط وتفتح محتوى. وهي غير قابلة للاسترداد.';

  @override
  String get commonAmount => 'المبلغ';

  @override
  String hypeJoinForAmount(int amount) {
    return 'شارك — $amount فرنك';
  }

  @override
  String get hypePaymentPending => 'سيتحرّك الشريط فور تأكيد الدفع.';

  @override
  String get ceremonyWedding => 'زفاف';

  @override
  String get ceremonyBaptism => 'عمادة';

  @override
  String get ceremonyFuneral => 'عزاء';

  @override
  String get ceremonyOther => 'أخرى';

  @override
  String get ceremonyTitle => 'الصناديق';

  @override
  String get ceremonySubtitle => 'المساهمات، دون إلحاح';

  @override
  String get ceremonyNew => 'صندوق جديد';

  @override
  String get ceremonyUnavailable => 'الصناديق غير متاحة';

  @override
  String get ceremonyNone => 'لا صناديق';

  @override
  String get ceremonyNoneBody =>
      'زفاف، عمادة، عزاء: أنشئ الصندوق، وادعُ، ويساهم كلٌّ بما يستطيع.';

  @override
  String ceremonyGoalHint(int amount) {
    return 'هدف إرشادي: $amount فرنك';
  }

  @override
  String get ceremonyOne => 'صندوق';

  @override
  String get ceremonyNotFound => 'الصندوق غير موجود';

  @override
  String get ceremonyMaybeClosed => 'ربما أُغلق.';

  @override
  String get ceremonyJoin => 'شارك';

  @override
  String get ceremonyClose => 'إغلاق الصندوق';

  @override
  String get ceremonyContributions => 'المساهمات';

  @override
  String get ceremonyNobodyYet => 'لم يساهم أحد بعد.';

  @override
  String get ceremonyAnonGift => 'مساهمة مجهولة';

  @override
  String get ceremonyContributor => 'مساهم';

  @override
  String get ceremonyCollected => 'مُجمَّعة';

  @override
  String get ceremonyYouOrganize => 'أنت المنظّم';

  @override
  String get ceremonyNewSubtitle =>
      'تتابع المساهمات. ولا يُلحّ Pokou على من لم يعطِ.';

  @override
  String get ceremonyOccasion => 'المناسبة';

  @override
  String get ceremonyTitleExample => 'مثال: زفاف كوسي وأما';

  @override
  String get ceremonyFewWords => 'بضع كلمات (اختياري)';

  @override
  String get ceremonyFewWordsHint => 'التاريخ، المكان، وفيمَ سيُستخدم المال.';

  @override
  String get ceremonyGoalOptional => 'الهدف بالفرنك (اختياري)';

  @override
  String get ceremonyGoalNote => 'إرشادي: يواصل الصندوق القبول بعده.';

  @override
  String get ceremonyCreate => 'إنشاء الصندوق';

  @override
  String get ceremonyNeedTitle => 'امنح الصندوق عنوانًا.';

  @override
  String ceremonyJoinTo(String title) {
    return 'شارك — $title';
  }

  @override
  String get ceremonyOtherAmount => 'أو مبلغ آخر';

  @override
  String get ceremonyWordOptional => 'كلمة (اختياري)';

  @override
  String get ceremonyWordHint => 'ما تريد قوله لهم';

  @override
  String get ceremonyAnonToggle => 'المساهمة بشكل مجهول';

  @override
  String get ceremonyAnonNote => 'سيُخفى اسمك. ويبقى المبلغ ضمن المجموع.';

  @override
  String ceremonyJoinAmount(int amount) {
    return 'شارك — $amount فرنك';
  }

  @override
  String get ceremonyMinimum => 'الحد الأدنى 100 فرنك.';

  @override
  String get ceremonyPaymentPending => 'ستظهر مساهمتك فور تأكيد الدفع.';

  @override
  String get vipSubtitle => 'مشتركوك، فضاؤك';

  @override
  String get vipDiscover => 'استكشاف';

  @override
  String get vipMySubs => 'اشتراكاتي';

  @override
  String get vipMyRoom => 'غرفتي';

  @override
  String get vipNoRoomOpen => 'لا غرف مفتوحة';

  @override
  String get vipNoRoomOpenBody => 'ستظهر هنا الغرف التي يفتحها المنشئون.';

  @override
  String get vipNoSub => 'لا اشتراكات';

  @override
  String get vipNoSubBody => 'اشترك في غرفة لتجد هنا كل ما ينشره منشئها.';

  @override
  String get vipUnavailable => 'الغرف غير متاحة';

  @override
  String get vipCreator => 'منشئ';

  @override
  String vipUntil(String date) {
    return 'حتى $date';
  }

  @override
  String get vipPaymentPending => 'ستُفتح الغرفة فور تأكيد الدفع.';

  @override
  String get vipRoom => 'غرفة';

  @override
  String get vipNotFound => 'الغرفة غير موجودة';

  @override
  String get vipMaybeClosed => 'ربما أُغلقت.';

  @override
  String get vipStepAllTitle => 'كل ما يُنشر هنا';

  @override
  String get vipStepAllBody => 'ترى فورًا ما نُشر سلفًا، وكل ما سيليه.';

  @override
  String get vipStepDaysTitle => 'ثلاثون يومًا';

  @override
  String get vipStepDaysBody =>
      'ينتهي الوصول تلقائيًا عند الأجل. ولا شيء يستمر دون قرارك.';

  @override
  String get vipStepNoRenewTitle => 'لا تجديد تلقائي';

  @override
  String get vipStepNoRenewBody =>
      'لا يحتفظ Pokou بوسيلة دفعك. للمتابعة، تدفع مرة أخرى، مرّة واحدة.';

  @override
  String vipSubscribeFor(int amount) {
    return 'اشترك — $amount فرنك';
  }

  @override
  String get vipLockedTitle => 'محتوى للمشتركين فقط';

  @override
  String get vipLockedBody => 'يُفتح باقي الغرفة فور تأكيد الدفع.';

  @override
  String get vipNothingYet => 'لا شيء بعد';

  @override
  String get vipNothingYetBody => 'لا منشورات في هذه الغرفة بعد.';

  @override
  String get vipPosts => 'المنشورات';

  @override
  String get vipRoomUnavailable => 'الغرفة غير متاحة';

  @override
  String get vipOpenYourRoom => 'افتح غرفتك';

  @override
  String get vipOpenYourRoomBody =>
      'يدفع مشتركوك مرة واحدة لثلاثين يومًا ويرون كل ما تنشره. أنت تحدّد السعر.';

  @override
  String get vipOpenAction => 'افتح غرفتي';

  @override
  String get vipPublish => 'نشر';

  @override
  String get vipSeeMyRoom => 'شاهد غرفتي';

  @override
  String get vipOpen => 'مفتوحة';

  @override
  String get vipClosed => 'مغلقة';

  @override
  String get vipEarnings => 'أرباحك';

  @override
  String vipCollected(int amount) {
    return '$amount فرنك مُجمَّعة';
  }

  @override
  String get vipDueNote =>
      'المبلغ المستحق لك. يتم الصرف من فريق Pokou عند الطلب.';

  @override
  String get vipEditRoom => 'تعديل غرفتي';

  @override
  String get vipPriceNote =>
      'السعر الجديد يسري على الاشتراكات اللاحقة فقط: كلٌّ دفع اشتراكه مسبقًا.';

  @override
  String get vipRoomName => 'اسم الغرفة';

  @override
  String get vipRoomNameHint => 'مثال: من وراء الكواليس';

  @override
  String get vipPitchLabel => 'ما سيجده مشتركوك';

  @override
  String get vipPitchNote => 'ظاهر قبل الدفع — وهو ما يدفع للاشتراك.';

  @override
  String get vipPitchHint => 'صور، إعلانات، رسائل صوتية…';

  @override
  String get vipMonthlyPrice => 'السعر الشهري بالفرنك';

  @override
  String get vipAcceptNew => 'قبول مشتركين جدد';

  @override
  String get vipAcceptNewNote => 'يحتفظ مشتركوك الحاليون بوصولهم حتى الأجل.';

  @override
  String get vipFieldsNeeded => 'الاسم والوصف والسعر مطلوبة.';

  @override
  String get vipPublishTitle => 'النشر في غرفتي';

  @override
  String get vipPublishNote => 'مرئي لمشتركيك الحاليين فقط.';

  @override
  String get vipYourMessage => 'رسالتك';

  @override
  String get vipShareHint => 'ما تريد مشاركته';

  @override
  String vipEarningsSummary(int count, int amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اشتراك',
      many: '$count اشتراكًا',
      few: '$count اشتراكات',
      two: 'اشتراكان',
      one: 'اشتراك واحد',
    );
    return '$_temp0 • $amount فرنك مُجمَّعة';
  }

  @override
  String get datesUnavailable => 'المواعيد غير متاحة';

  @override
  String get datesNone => 'لا مواعيد مقرّرة';

  @override
  String get datesNoneBody =>
      'بعد الغرفة، اقترح مكانًا. تدفع مقدّمًا، ولا يُصرف المال إلا بعد تأكيدكما معًا.';

  @override
  String get datesNotNow => 'ليس هذا وقت ذلك.';

  @override
  String get datesCancelTitle => 'إلغاء الموعد؟';

  @override
  String get datesCancelFree => 'يفصلك أكثر من 24 ساعة: سيُعاد المبلغ كاملًا.';

  @override
  String get datesCancelLate =>
      'بقي أقل من 24 ساعة. حجز المكان بالفعل، ويبقى دفعك له.';

  @override
  String get datesKeep => 'الإبقاء';

  @override
  String get datesCancelAction => 'إلغاء الموعد';

  @override
  String get datesAwaitingPayment => 'في انتظار الدفع';

  @override
  String get datesPaidToConfirm => 'مدفوع — بانتظار التأكيد';

  @override
  String get datesDone => 'منتهٍ';

  @override
  String get datesRefunded => 'مُعاد';

  @override
  String get datesNoShow => 'تم الإبلاغ عن الغياب';

  @override
  String get datesCancelled => 'مُلغى';

  @override
  String get datesOne => 'موعد';

  @override
  String datesWithPeer(String venue, String name) {
    return '$venue • مع $name';
  }

  @override
  String get datesYourMatch => 'توافقك';

  @override
  String get datesWentWell => 'سارت الأمور جيدًا';

  @override
  String get datesYouConfirmed => 'لقد أكّدت. ننتظر تأكيد الطرف الآخر.';

  @override
  String get datesNoShowAction => 'لم يحضر';

  @override
  String get datesVoucher => 'قسيمتك، تُقدَّم في المكان';

  @override
  String get datesPickBoth => 'اختر صيغة ووقتًا.';

  @override
  String get datesVoucherPending => 'ستُصدر قسيمتك فور تأكيد الدفع.';

  @override
  String get datesBookingFailed => 'لم يكتمل الحجز.';

  @override
  String get datesWhereTo => 'إلى أين ستذهبان؟';

  @override
  String get datesStepPayTitle => 'تدفع مقدّمًا، ولا يُصرف شيء';

  @override
  String get datesStepPayBody =>
      'المال محجوز. ولا يصل إلى المكان إلا إذا أكّدتما معًا.';

  @override
  String get datesStepCancelTitle => 'إلغاء حرّ قبل 24 ساعة';

  @override
  String get datesStepCancelBody =>
      'استرداد كامل. دون ذلك، حجز المكان بالفعل ويحتفظ بدفعك.';

  @override
  String get datesStepNoShowTitle => 'إن لم يحضر الآخر';

  @override
  String get datesStepNoShowBody =>
      'يعود لك النصف. ولا يأخذ التطبيق شيئًا على موعد فائت.';

  @override
  String get datesThePackage => 'الصيغة';

  @override
  String get datesPacksUnavailable => 'الصيغ غير متاحة حاليًا.';

  @override
  String get datesNoPackNearby => 'لا صيغ مقترحة قربك بعد.';

  @override
  String get datesWhen => 'متى؟';

  @override
  String get datesPickWhen => 'اختر التاريخ والوقت';

  @override
  String get datesBook => 'احجز';

  @override
  String datesBookAmount(int amount) {
    return 'احجز — $amount فرنك';
  }

  @override
  String get roomNeedMic => 'بدون ميكروفون تبقى الملصقات فقط — الغرفة صوتية.';

  @override
  String get roomVoiceFailed => 'لم تُرسل الرسالة الصوتية.';

  @override
  String get roomBothYes => 'انطلقتما. يمكنك الآن اقتراح موعد.';

  @override
  String get roomWaitingOther => 'سُجّل. ننتظر رده قبل انتهاء العدّ التنازلي.';

  @override
  String get roomExtendPending => 'عشر دقائق إضافية فور تأكيد الدفع.';

  @override
  String get roomTitle => 'غرفة الدخول';

  @override
  String get roomNotFound => 'الغرفة غير موجودة';

  @override
  String get roomMaybeClosed => 'ربما أُغلقت.';

  @override
  String get roomVoiceOnly => 'صوت وملصقات فقط';

  @override
  String get roomTimeUp => 'انتهى الوقت.';

  @override
  String roomTimeLeft(String clock) {
    return 'يتبقّى $clock لتقرّرا معًا';
  }

  @override
  String get roomSaySomething => 'قل شيئًا';

  @override
  String get roomNoTextBody =>
      'لا نصّ هنا: رسالة صوتية أو ملصق. هذا ما يميّز شخصًا حقيقيًا عن رسالة منسوخة.';

  @override
  String get roomVoice => 'صوت';

  @override
  String get roomWaitingReply => 'بانتظار رده';

  @override
  String roomExtendFor(int amount) {
    return 'عشر دقائق إضافية — $amount فرنك';
  }

  @override
  String get roomBothSaidYes => 'قلتما نعم كلاكما.';

  @override
  String get roomSaved => 'نجا التوافق. يمكنك اقتراح موعد.';

  @override
  String get roomClosedNoAnswer => 'أُغلقت الغرفة دون إجابة.';

  @override
  String get roomSuggestDate => 'اقترح موعدًا';

  @override
  String get safetyCheckin => 'هل كل شيء بخير؟';

  @override
  String get safetyCheckinBody =>
      'إن لم تردّ خلال خمس دقائق، سيُبلَّغ دائرة أمانك مع موقعك.';

  @override
  String get safetyAllGood => 'نعم، كل شيء بخير';

  @override
  String get safetyCircleAlerted => 'تم تنبيه دائرتك.';

  @override
  String get safetyNoCircle =>
      'سُجّل التنبيه. أضف مقرّبين ليُبلَّغوا في المرة القادمة.';

  @override
  String get safetyWhoToAlert => 'مَن يُنبَّه؟';

  @override
  String get safetyWhoToAlertBody =>
      'سيتلقّى هؤلاء موقعك المباشر إن أطلقت تنبيهًا.';

  @override
  String get safetyTitle => 'الأمان';

  @override
  String get safetySubtitle => 'مَن يُبلَّغ إن ساءت الأمور';

  @override
  String get safetyQuietAlert => 'تنبيه صامت';

  @override
  String get safetyQuietAlertBody =>
      'يُنبّه دائرتك مع موقعك. ولا يظهر شيء على شاشة هاتفك.';

  @override
  String get safetyTrigger => 'أطلق تنبيهًا';

  @override
  String get safetyMyCircle => 'دائرتي';

  @override
  String get safetyThreeEnough => 'ثلاثة أشخاص يكفون';

  @override
  String get safetyNobodyYet =>
      'لا أحد بعد. بدون دائرة، يُسجَّل التنبيه لكنه لا يُبلّغ أحدًا.';

  @override
  String get safetyAddSomeone => 'أضف شخصًا';

  @override
  String get wingmanTitle => 'رأي الأصدقاء';

  @override
  String get wingmanAnon => 'يبقى رأيك مجهولًا';

  @override
  String get wingmanUnavailable => 'الطلبات غير متاحة';

  @override
  String get wingmanNothing => 'لا شيء للتقييم';

  @override
  String get wingmanNothingBody =>
      'عندما يسألك صديق عن رأيك في ملف، سيظهر هنا.';

  @override
  String wingmanAsksYou(String name) {
    return '$name يطلب رأيك';
  }

  @override
  String get wingmanMeh => 'لا بأس';

  @override
  String get wingmanWorthIt => 'يستحق';

  @override
  String get wingmanPrivacy =>
      'سيرى صديقك ما إذا وافقت المجموعة فقط، لا مَن قال ماذا.';

  @override
  String get marketLocationOff => 'خدمة الموقع معطّلة.';

  @override
  String get marketGpsDenied => 'تم رفض إذن الموقع.';

  @override
  String get marketGpsApplied => 'تم تطبيق موقع GPS.';

  @override
  String get marketGpsFailed => 'تعذّر الحصول على موقعك.';

  @override
  String get marketYourArea => 'منطقتك';

  @override
  String get marketCityOrArea => 'المدينة أو الحي';

  @override
  String get marketLocationCleared => 'أُلغي تحديد الموقع.';

  @override
  String get marketUseGps => 'استخدام موقعي عبر GPS';

  @override
  String get marketApply => 'تطبيق';

  @override
  String marketRemoveProduct(String name) {
    return 'إزالة «$name»؟';
  }

  @override
  String get marketProductUnavailable => 'المنتج غير متاح.';

  @override
  String get marketPaymentUnavailable => 'الدفع عبر Mobile Money غير متاح.';

  @override
  String get marketCheckoutUnreachable => 'تعذّر الوصول إلى صفحة الدفع.';

  @override
  String get marketBoostDone => 'تم الدفع: الإعلان مموَّل.';

  @override
  String get marketBoostPending => 'دفع التعزيز قيد الانتظار.';

  @override
  String get marketBoostFailed => 'تعذّر التعزيز الآن.';

  @override
  String get marketTitle => 'Assimé';

  @override
  String get marketBecomeSeller => 'كن بائعًا موثّقًا';

  @override
  String get marketAddProduct => 'أضف منتجًا';

  @override
  String get marketAroundYou => 'حولك';

  @override
  String get marketMyGps => 'موقعي عبر GPS';

  @override
  String get marketPickArea => 'اختر منطقة';

  @override
  String get marketNearYou => 'منتجات بالقرب منك';

  @override
  String get marketUnavailable => 'السوق غير متاح.';

  @override
  String get marketNoProduct => 'لا منتجات منشورة.';

  @override
  String get marketNoMatch => 'لا منتج يطابق هذا البحث.';

  @override
  String get marketAllShown => 'عُرضت كل المنتجات';

  @override
  String get marketMyCatalogue => 'كتالوجي';

  @override
  String get marketSwipeCatalogue => 'اسحب لرؤية كل منتجاتك';

  @override
  String get marketCatalogueEmpty => 'كتالوجك فارغ';

  @override
  String get marketCatalogueEmptyBody => 'أضف منتجك الأول لتبدأ البيع!';

  @override
  String get marketBoosted => 'مموَّل';

  @override
  String get vitrineSeeProduct => 'عرض المنتج';

  @override
  String get vitrineHint => 'المس المنتج لفتحه';

  @override
  String get vitrineTitle => 'واجهة السوق';

  @override
  String get versesMorning => 'آية الصباح';

  @override
  String get versesEvening => 'آية المساء';

  @override
  String get versesChannel => 'آيات اليوم';

  @override
  String get versesChannelDesc => 'آيات السادسة صباحًا والسادسة مساءً';

  @override
  String get versesSchedule => 'كل يوم في السادسة صباحًا والسادسة مساءً';

  @override
  String get versesThisMorning => 'هذا الصباح';

  @override
  String get versesThisEvening => 'هذا المساء';

  @override
  String get versesBibleTitle => 'آيات من الكتاب المقدس';

  @override
  String get versesQuranTitle => 'آيات من القرآن';

  @override
  String get versesShare => 'مشاركة';

  @override
  String get versesOfflineHint =>
      'تصل الآيات حتى دون اتصال: إنها موجودة بالفعل على هاتفك.';

  @override
  String get marketBoosted48h => 'مموَّل';

  @override
  String get marketBoost => 'تمييز';

  @override
  String get marketRemove => 'إزالة';

  @override
  String get marketGpsSaved => 'تم حفظ موقع GPS.';

  @override
  String get marketNameAndPrice => 'الاسم والسعر مطلوبان.';

  @override
  String get marketEditProduct => 'تعديل المنتج';

  @override
  String get marketMainPhoto => 'الصورة الرئيسية';

  @override
  String get marketOtherPhotos => 'صور أخرى';

  @override
  String get marketDescription => 'الوصف';

  @override
  String get marketCurrency => 'العملة';

  @override
  String get marketCategory => 'الفئة';

  @override
  String get marketPickCategory => 'اختر فئة';

  @override
  String get marketSpecifyCategory => 'حدّد الفئة';

  @override
  String marketGpsCoords(String lat, String lon) {
    return 'إحداثيات GPS: $lat، $lon';
  }

  @override
  String get marketUploadingPhoto => 'جارٍ رفع الصورة…';

  @override
  String get marketAddPhoto => 'أضف صورة';

  @override
  String get groupEditName => 'تعديل الاسم';

  @override
  String get groupAddPhoto => 'أضف صورة';

  @override
  String get groupChangePhoto => 'تغيير الصورة';

  @override
  String get groupRemovePhoto => 'إزالة الصورة';

  @override
  String get groupNoLink => 'لا رابط فعّال';

  @override
  String get groupLinkActive => 'يوجد رابط فعّال';

  @override
  String get groupCreator => 'المنشئ';

  @override
  String get groupAdmin => 'مشرف';

  @override
  String get groupAddMembers => 'إضافة مشاركين';

  @override
  String get groupLeave => 'مغادرة المجموعة';

  @override
  String get groupName => 'اسم المجموعة';

  @override
  String get groupCopyLink => 'نسخ الرابط';

  @override
  String get groupRegenLink => 'إعادة توليد الرابط';

  @override
  String get groupDisableLink => 'تعطيل الرابط';

  @override
  String get groupLinkCopied => 'تم نسخ الرابط.';

  @override
  String get groupLinkDisabled => 'تم تعطيل الرابط.';

  @override
  String get groupAllContactsIn =>
      'كل جهات اتصالك في Pokou موجودة في هذه المجموعة.';

  @override
  String get groupAddToGroup => 'إضافة إلى المجموعة';

  @override
  String groupMembersAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إضافة $count مشارك.',
      many: 'تمت إضافة $count مشاركًا.',
      few: 'تمت إضافة $count مشاركين.',
      two: 'تمت إضافة مشاركَين.',
      one: 'تمت إضافة مشارك.',
    );
    return '$_temp0';
  }

  @override
  String get groupLeaveTitle => 'مغادرة المجموعة؟';

  @override
  String groupLeaveBody(String name) {
    return 'لن تتلقّى بعد الآن رسائل «$name».';
  }

  @override
  String get groupLeaveAction => 'مغادرة';

  @override
  String get groupNoMessage => 'لا رسائل. ابدأ المحادثة.';

  @override
  String get groupNotEncryptedNotice =>
      'مشفّرة من طرف إلى طرف: الأعضاء فقط يمكنهم قراءتها.';

  @override
  String get botLabel => 'بوت';

  @override
  String get botConversationNotice =>
      'أنت تراسل بوت إحدى الشركات. هذه الرسائل غير مشفّرة تشفيرًا تامًّا بين الطرفين: الشركة تقرأ ما ترسله.';

  @override
  String get groupAdminsOnly => 'المشرفون فقط';

  @override
  String get groupCallOngoing => 'مكالمة جارية';

  @override
  String get communityEdit => 'تعديل المجتمع';

  @override
  String get commonName => 'الاسم';

  @override
  String get communityEditFailed => 'تعذّر التعديل.';

  @override
  String get communityAddGroup => 'إضافة مجموعة';

  @override
  String get communityNewGroup => 'إنشاء مجموعة جديدة';

  @override
  String get communityAttachGroup => 'إلحاق مجموعة قائمة';

  @override
  String communityDetachTitle(String name) {
    return 'فصل «$name»؟';
  }

  @override
  String get communityDetachBody =>
      'تغادر المجموعة المجتمع لكنها تبقى قائمة: محادثتها ومشاركوها لا يتغيّرون.';

  @override
  String get communityDetach => 'فصل';

  @override
  String get communityDetachFailed => 'تعذّر فصل هذه المجموعة.';

  @override
  String get communityLinkNote =>
      'مَن يملك هذا الرابط ينضم إلى المجتمع ومجموعة الإعلانات — لا إلى بقية المجموعات، فتُنضم واحدة تلو الأخرى.';

  @override
  String get communityActionFailed => 'تعذّر التنفيذ.';

  @override
  String get communityLeaveTitle => 'مغادرة المجتمع؟';

  @override
  String get communityLeaveBody =>
      'لن تتلقّى إعلاناته بعد الآن. وتبقى المجموعات التي انضممت إليها لك.';

  @override
  String get communityLeave => 'مغادرة المجتمع';

  @override
  String get communityLeaveFailed => 'تعذّرت مغادرة المجتمع.';

  @override
  String get communityOne => 'مجتمع';

  @override
  String get communityUnavailable => 'المجتمع غير متاح — تحقّق من اتصالك.';

  @override
  String get communityGroups => 'المجموعات';

  @override
  String get communityAnnouncements => 'إعلانات · للمشرفين فقط';

  @override
  String get communityOnlyAdminGroups =>
      'المجموعات التي تديرها فقط يمكنها الانضمام إلى مجتمع.';

  @override
  String get channelPostsUnavailable => 'المنشورات غير متاحة.';

  @override
  String get channelReactionFailed => 'لم يُسجَّل التفاعل.';

  @override
  String get channelPostFailed => 'تعذّر النشر.';

  @override
  String get channelEditPost => 'تعديل المنشور';

  @override
  String get channelEditTooOld => 'تعذّر التعديل — المنشور قديم جدًا.';

  @override
  String get channelDeletePost => 'حذف المنشور؟';

  @override
  String get channelDeleteBody => 'ستختفي لدى جميع المشتركين.';

  @override
  String get channelDeleteFailed => 'تعذّر الحذف.';

  @override
  String get channelLinkCopied => 'تم نسخ رابط القناة.';

  @override
  String get channelLinkUnavailable => 'الرابط غير متاح.';

  @override
  String get channelEdit => 'تعديل القناة';

  @override
  String get channelPublish => 'نشر';

  @override
  String channelFollowers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشترك',
      many: '$count مشتركًا',
      few: '$count مشتركين',
      two: 'مشتركان',
      one: 'مشترك واحد',
    );
    return '$_temp0';
  }

  @override
  String get channelFollowing => 'مشترك';

  @override
  String get channelEdited => '· مُعدّل';

  @override
  String get channelImageFailed => 'لم تُرسل الصورة.';

  @override
  String get channelNewPost => 'منشور جديد';

  @override
  String get channelPostHint => 'إعلانك…';

  @override
  String pollAnswerN(int index) {
    return 'إجابة $index';
  }

  @override
  String get pollAddAnswer => 'أضف إجابة';

  @override
  String get pollMultiple => 'يُسمح بإجابات متعددة';

  @override
  String get pollAddImage => 'أضف صورة';

  @override
  String get pollRemove => 'إزالة الاستطلاع';

  @override
  String get pollOne => 'استطلاع';

  @override
  String get pollQuestion => 'سؤالك';

  @override
  String get commonSending => 'جارٍ الإرسال…';

  @override
  String channelPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منشور',
      many: '$count منشورًا',
      few: '$count منشورات',
      two: 'منشوران',
      one: 'منشور واحد',
    );
    return '$_temp0';
  }

  @override
  String get lockChooseCode => 'اختر رمزًا';

  @override
  String get lockCodeRule =>
      'من 4 إلى 8 أرقام. لا يغادر الرمز هذا الجهاز أبدًا ولا يمكن استرجاعه — إذا نسيته، يُرفع القفل بالتحقق من رقم هاتفك.';

  @override
  String get lockCode => 'الرمز';

  @override
  String get lockConfirmCode => 'أكّد الرمز';

  @override
  String get lockTooShort => 'يجب أن يتكوّن الرمز من 4 أرقام على الأقل.';

  @override
  String get lockMismatch => 'الرمزان غير متطابقين.';

  @override
  String get lockCurrentCode => 'الرمز الحالي';

  @override
  String get lockValidate => 'تأكيد';

  @override
  String get lockEnabledToast => 'تم تفعيل القفل.';

  @override
  String get lockSaveFailed => 'تعذّر حفظ الرمز.';

  @override
  String get lockEnterCurrent => 'أدخل الرمز الحالي';

  @override
  String get lockWrongCode => 'رمز غير صحيح.';

  @override
  String get lockCodeChanged => 'تم تغيير الرمز.';

  @override
  String get lockEnterToDisable => 'أدخل الرمز للتعطيل';

  @override
  String get lockDisabledToast => 'تم تعطيل القفل.';

  @override
  String get lockTitle => 'قفل التطبيق';

  @override
  String get lockByCode => 'القفل برمز';

  @override
  String get lockOn => 'مفعّل';

  @override
  String get lockOff => 'معطّل';

  @override
  String get lockChangeCode => 'تغيير الرمز';

  @override
  String get lockFootnoteKeystore =>
      'يطلب Pokou الرمز في كل مرة يعود فيها إلى المقدمة. يُحفظ الرمز في مخزن النظام الآمن (Keystore) ولا يُرسل إلى الخادم: فهو يحمي الشاشة لا بيانات الجهاز نفسه.';

  @override
  String get lockFootnoteBiometrics =>
      'لم تُتَح بعد البصمة — فهي تتطلب تغييرًا في إعدادات أندرويد (FlutterFragmentActivity وإذن USE_BIOMETRIC).';

  @override
  String get lockScreenTitle => 'Pokou مقفل';

  @override
  String get lockEnterToContinue => 'أدخل رمزك للمتابعة.';

  @override
  String get lockUnlock => 'إلغاء القفل';

  @override
  String get lockForgotQuestion => 'هل نسيت الرمز؟';

  @override
  String get lockSendFailed => 'تعذّر الإرسال — تحقّق من اتصالك.';

  @override
  String get lockRemovedToast =>
      'تمت إزالة القفل. يمكنك اختيار رمز جديد من الملف الشخصي.';

  @override
  String get lockVerifyFailed => 'تعذّر التحقّق — تحقّق من اتصالك.';

  @override
  String get lockLogoutQuestion => 'تسجيل الخروج؟';

  @override
  String get lockLogoutBody =>
      'استخدم هذا إن لم يعد لديك وصول إلى هذا الرقم. تبقى محادثاتك على الخادم، لكنك ستحتاج إلى رقم يمكن الوصول إليه لتسجيل الدخول مجددًا.';

  @override
  String get lockLogout => 'تسجيل الخروج';

  @override
  String get lockForgotTitle => 'الرمز المنسي';

  @override
  String get lockNoPhoneOnDevice => 'تعذّر العثور على رقمك على هذا الجهاز.';

  @override
  String lockEnterSentCode(String phone) {
    return 'أدخل الرمز المُرسل إلى $phone عبر الرسائل القصيرة وواتساب.';
  }

  @override
  String lockForgotExplain(String phone) {
    return 'يُخزَّن رمز القفل على هذا الجهاز فقط ولا يمكن استرجاعه. لرفع القفل، تحقّق من رقمك $phone.';
  }

  @override
  String get lockLift => 'رفع القفل';

  @override
  String get lockSendCode => 'إرسال رمز';

  @override
  String get lockResendCode => 'إعادة إرسال الرمز';

  @override
  String get lockNoAccessToNumber => 'لم يعد لديّ وصول إلى هذا الرقم';

  @override
  String get notifInApp => 'داخل التطبيق';

  @override
  String get notifMessages => 'الرسائل';

  @override
  String get notifMessagesSub => 'المحادثات الفردية';

  @override
  String get notifMessagesSemantic => 'إشعارات الرسائل';

  @override
  String get notifGroups => 'المجموعات';

  @override
  String get notifGroupsSub => 'محادثات المجموعات';

  @override
  String get notifGroupsSemantic => 'إشعارات المجموعات';

  @override
  String get notifCallsSub => 'المكالمات الصوتية والمرئية الواردة';

  @override
  String get notifCallsSemantic => 'إشعارات المكالمات';

  @override
  String get notifSound => 'الصوت والاهتزاز';

  @override
  String get notifSoundSemantic => 'صوت الإشعارات';

  @override
  String get notifCallsFootnote =>
      'إيقاف المكالمات هنا يزيل فقط الشريط الذي يظهر عندما يكون Pokou مفتوحًا: تظل المكالمة الواردة ترنّ بملء الشاشة، وإلا لفاتتك مكالمات دون أن تدري.';

  @override
  String get notifSystem => 'النظام';

  @override
  String get notifWebEnable => 'تفعيل إشعارات المتصفح';

  @override
  String get notifWebEnableSub => 'السماح لهذا المتصفح بتلقي إشعارات Pokou.';

  @override
  String get notifWebEnabled => 'تم تفعيل إشعارات المتصفح.';

  @override
  String get notifWebEnableFailed =>
      'تعذر تفعيل الإشعارات. تحقق من إعدادات الموقع في المتصفح.';

  @override
  String get notifAndroidSettings => 'إعدادات أندرويد';

  @override
  String get notifAndroidSettingsSub => 'الإذن والقنوات وصوت كل قناة';

  @override
  String get notifSystemFootnote =>
      'عندما يكون Pokou مغلقًا، يعرض أندرويد الإشعارات الواردة بنفسه دون المرور بالتطبيق: إعدادات النظام أعلاه وحدها يمكنها تغييرها.';

  @override
  String get devicesRemoveTitle => 'إزالة هذا الجهاز؟';

  @override
  String get devicesRemoveCurrentBody =>
      'لن يتلقّى هذا الجهاز إشعارات حتى تفتح Pokou من جديد.';

  @override
  String get devicesRemoveOtherBody =>
      'لن يتلقّى هذا الجهاز إشعارات. يبقى مسجّل الدخول حتى تسجيل الخروج التالي.';

  @override
  String get devicesRemove => 'إزالة';

  @override
  String get devicesRemoveFailed => 'تعذّرت إزالة هذا الجهاز.';

  @override
  String get devicesTitle => 'الأجهزة المتصلة';

  @override
  String get devicesUnavailable =>
      'القائمة غير متاحة — تحقّق من اتصالك ثم اسحب للتحديث.';

  @override
  String get devicesEmpty =>
      'لا يوجد جهاز مسجَّل للإشعارات. تُفعَّل عند أول فتح لـ Pokou على جهاز.';

  @override
  String get devicesThisDevice => ' · هذا الجهاز';

  @override
  String devicesLastSeen(String date, String hint) {
    return 'نشِط في $date · …$hint';
  }

  @override
  String get devicesFootnote =>
      'يظهر الجهاز هنا بمجرّد تسجيله لإشعارات الدفع. إزالته توقف إشعاراته؛ ولا تُنهي جلسته التي تنتهي من تلقاء نفسها.';

  @override
  String get devicesBrowser => 'متصفّح';

  @override
  String devicesTodayAt(String time) {
    return 'اليوم في $time';
  }

  @override
  String get storageNoCachedMedia => 'لا توجد وسائط في الذاكرة المؤقتة.';

  @override
  String storageFilesCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُذف $count ملف من الذاكرة المؤقتة.',
      many: 'حُذف $count ملفًا من الذاكرة المؤقتة.',
      few: 'حُذفت $count ملفات من الذاكرة المؤقتة.',
      two: 'حُذف ملفان من الذاكرة المؤقتة.',
      one: 'حُذف ملف واحد من الذاكرة المؤقتة.',
    );
    return '$_temp0';
  }

  @override
  String get storageTitle => 'التخزين والبيانات';

  @override
  String get storageCachedMedia => 'الوسائط المؤقتة';

  @override
  String get storageMediaLabel => 'الصور والفيديوهات والرسائل الصوتية';

  @override
  String get storageComputing => 'جارٍ الحساب…';

  @override
  String get storageNoFile => 'لا توجد ملفات';

  @override
  String storageFileCount(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملف',
      many: '$count ملفًا',
      few: '$count ملفات',
      two: 'ملفان',
      one: 'ملف واحد',
    );
    return '$_temp0 · $size';
  }

  @override
  String get storageClearCache => 'إفراغ الذاكرة المؤقتة';

  @override
  String get storageClearFootnote =>
      'تُعاد الملفات المحذوفة عند الطلب حين تفتح المحادثة مجددًا: لا يضيع شيء، بل يُفرَّغ المكان فقط.';

  @override
  String get storageMobileData => 'بيانات الجوال';

  @override
  String get storageDataSaver => 'توفير البيانات';

  @override
  String get storageDataSaverSub => 'عدم تنزيل الوسائط تلقائيًا';

  @override
  String get storageDataSaverFootnote =>
      'عند تفعيله، تنتظر الصور والفيديوهات الواردة أن تلمسها لتُنزَّل، وتُضغط الصور التي ترسلها أكثر.';

  @override
  String get profileAvatarFailed => 'تعذّر تحديث صورة الملف الشخصي.';

  @override
  String get profileChooseMonitor => 'اختر مراقبًا';

  @override
  String get profileBabaMessaging => 'مراسلة Baba';

  @override
  String profileMonitorAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنبيهات $count مراقب',
      many: 'تنبيهات $count مراقبًا',
      few: 'تنبيهات $count مراقبين',
      two: 'تنبيهات مراقبين',
      one: 'تنبيهات مراقب واحد',
    );
    return '$_temp0';
  }

  @override
  String get profileBabaAssistant => 'مساعد Baba';

  @override
  String get profileShieldModeBody =>
      'يُبقي المكالمات في الانتظار ويُخفت المحادثات غير ذات الأولوية أثناء تركيزك. أمّا جهات الاتصال الموسومة بـ Business أو عميل أو مورّد أو مدير فتمرّ دائمًا.';

  @override
  String get contactConnectFailed => 'تعذّر الاتصال.';

  @override
  String get contactCallFailed => 'تعذّر إجراء المكالمة الآن.';

  @override
  String contactBlockTitle(String name) {
    return 'حظر $name؟';
  }

  @override
  String get contactBlockBody =>
      'لن يتمكّن هذا الشخص من مراسلتك أو الاتصال بك بعد الآن، ولن يُعلَم بذلك.';

  @override
  String get contactActionFailed => 'تعذّر تنفيذ الإجراء الآن.';

  @override
  String get contactSavedToast => 'تم حفظ جهة الاتصال';

  @override
  String get contactCall => 'مكالمة';

  @override
  String get contactSharedTitle => 'العناصر المتبادلة';

  @override
  String get contactSharedMedia => 'الوسائط';

  @override
  String get contactSharedDocuments => 'المستندات';

  @override
  String get contactSharedLinks => 'الروابط';

  @override
  String get contactNoMedia => 'لم تُتبادل صور أو فيديوهات.';

  @override
  String get contactNoDocuments => 'لم تُتبادل مستندات.';

  @override
  String get contactNoLinks => 'لم تُتبادل روابط.';

  @override
  String contactCommonGroups(int count) {
    return 'المجموعات المشتركة ($count)';
  }

  @override
  String contactCatalog(int count) {
    return 'الكتالوج ($count)';
  }

  @override
  String contactUnblockName(String name) {
    return 'إلغاء حظر $name';
  }

  @override
  String contactBlockName(String name) {
    return 'حظر $name';
  }

  @override
  String get contactUnblockHint =>
      'يمكن لهذا الشخص مراسلتك والاتصال بك مجددًا.';

  @override
  String get contactBlockHint =>
      'لن يتمكّن من مراسلتك أو الاتصال بك، ولن يُعلَم بذلك.';

  @override
  String get adNeedTitleBody => 'امنح إعلانك عنوانًا ونصًّا.';

  @override
  String get adSendFailed => 'تعذّر إرسال الطلب.';

  @override
  String get adCreateTitle => 'إنشاء إعلان';

  @override
  String get adWhoSeesTitle => 'من سيراه';

  @override
  String get adWhoSeesBody =>
      'جميع مستخدمي Pokou Messenger في تبويب السوق، أو بين حالتين — القرار لك.';

  @override
  String get adReviewTitle => 'مراجعة قبل النشر';

  @override
  String get adReviewBody =>
      'يقرأ فريقنا كل حملة قبل انطلاقها. توقّع بضع ساعات.';

  @override
  String get adCountdownTitle => 'يبدأ العدّ من لحظة الموافقة';

  @override
  String get adCountdownBody =>
      'تبدأ أيام النشر عند قبول الحملة، لا عند الدفع.';

  @override
  String get adRefundTitle => 'مرفوضة؟ تُعاد إليك النقود';

  @override
  String get adRefundBody =>
      'إن تعذّر نشر الحملة، تواصل معنا: يُعاد إليك المبلغ.';

  @override
  String get adTitleHint => 'مثال: إسمنت CIMTOGO بعرض خاص';

  @override
  String get adBodyHint => 'ما تعرضه، وكيف يمكن الوصول إليك.';

  @override
  String get adMediaLabel => 'صورة أو فيديو (اختياري)';

  @override
  String get adMediaHint =>
      'فيديو مدته 30 ثانية كحد أقصى. بدون صورة، يُنشر النص وحده.';

  @override
  String get adVideo30s => 'فيديو 30 ثانية';

  @override
  String get adPlacement => 'الموضع';

  @override
  String get adPlacementMarket => 'تبويب السوق';

  @override
  String get adPlacementStatus => 'بين الحالات';

  @override
  String get adDuration => 'المدة';

  @override
  String get adOneWeek => 'أسبوع';

  @override
  String get adTwoWeeks => 'أسبوعان';

  @override
  String get adOneMonth => 'شهر';

  @override
  String get adPayCaption => 'الدفع عبر Mobile Money';

  @override
  String get adPayAction => 'ادفع وأرسل';

  @override
  String productInterestedMessage(String name, String price, String currency) {
    return 'مرحبًا، أنا مهتم بـ$name بسعر $price $currency. هل هو متوفّر؟';
  }

  @override
  String get productWriteFailed => 'تعذّرت مراسلة البائع الآن.';

  @override
  String get productCallFirstWrite => 'تعذّر الاتصال — راسله أولًا.';

  @override
  String get productRateSeller => 'قيّم هذا البائع';

  @override
  String get productEditReview => 'تعديل تقييمي';

  @override
  String get productReviewScope =>
      'التقييم يخصّ البائع، لا المنتج: المهم هو الثقة بالشخص، وتبقى حتى لو خرجت السلعة من الكتالوج.';

  @override
  String get productReviewHint => 'تعليقك (اختياري)';

  @override
  String get productDeleteReview => 'حذف تقييمي';

  @override
  String get productReviewFailed => 'لم يُحفظ التقييم.';

  @override
  String get productTitle => 'منتج';

  @override
  String get productOpening => 'جارٍ الفتح…';

  @override
  String get productDiscuss => 'محادثة';

  @override
  String get productCallAction => 'اتصال';

  @override
  String get productReviews => 'التقييمات';

  @override
  String get productNoReviewYet => 'لا توجد تقييمات بعد';

  @override
  String productRatingSummary(String rating, int reviews) {
    String _temp0 = intl.Intl.pluralLogic(
      reviews,
      locale: localeName,
      other: '$reviews تقييم',
      many: '$reviews تقييمًا',
      few: '$reviews تقييمات',
      two: 'تقييمان',
      one: 'تقييم واحد',
    );
    return '$rating ★ · $_temp0';
  }

  @override
  String productCountSuffix(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتج',
      many: '$count منتجًا',
      few: '$count منتجات',
      two: 'منتجان',
      one: 'منتج واحد',
    );
    return ' · $_temp0';
  }

  @override
  String get productCertified => 'حساب موثّق من فريق Pokou.';

  @override
  String get productReviewMine => 'أنت';

  @override
  String get verifNeedDocument => 'أضف صورة لبطاقة هويتك.';

  @override
  String get verifTitle => 'كن بائعًا موثّقًا';

  @override
  String get verifBadgeTitle => 'شارة زرقاء على إعلاناتك';

  @override
  String get verifBadgeBody => 'يرى المشترون أنّ فريقنا قد تحقّق من هويتك.';

  @override
  String get verifWhyTitle => 'لماذا يغيّر ذلك كل شيء';

  @override
  String get verifWhyBody =>
      'يُرسل المشتري أموال Mobile Money بسهولة أكبر إلى شخص مؤكّدة هويته منه إلى مجهول.';

  @override
  String get verifNeedTitle => 'ما يجب تقديمه';

  @override
  String get verifNeedBody =>
      'صورة واضحة لبطاقة هويتك أو جواز سفرك أو رخصتك. يجب أن يكون الاسم مقروءًا.';

  @override
  String get verifUseTitle => 'ماذا نفعل بها';

  @override
  String get verifUseBody =>
      'يقرؤها فريقنا للتحقّق فقط، ولا تظهر أبدًا في ملفك الشخصي، ولا تُعرض على أي مشترٍ.';

  @override
  String get verifOneYearTitle => 'صالحة لمدة سنة';

  @override
  String get verifOneYearBody =>
      'تدوم الشارة اثني عشر شهرًا. توقّع بضعة أيام لدراسة الطلب.';

  @override
  String get verifDocumentLabel => 'وثيقة هويتك';

  @override
  String get verifPayCaption => 'الدفع عبر Mobile Money · سنة واحدة';

  @override
  String get verifChoosePhoto => 'اختر صورة';

  @override
  String get verifChange => 'تغيير';

  @override
  String get marketRemoveBody =>
      'يختفي الإعلان من السوق. تبقى محادثاتك بشأنه قابلة للقراءة، ويحتفظ المشترون الذين تلقّوه بسجلّهم.';

  @override
  String get marketRemoveFailed => 'تعذّرت إزالة الإعلان.';

  @override
  String get marketImageFailed => 'لم تُرسَل الصورة — أعد المحاولة.';

  @override
  String get marketMainPhotoHint => 'هي التي تمثّل المنتج في القائمة.';

  @override
  String get marketName => 'الاسم';

  @override
  String get marketPrice => 'السعر';

  @override
  String get marketNoReviewYet => 'لا تقييمات بعد';

  @override
  String get marketSearchHint => 'ابحث عن منتج…';

  @override
  String get callLogEmpty => 'لا توجد مكالمات بعد.';

  @override
  String get callLogUnknownUser => 'مستخدم';

  @override
  String get callStatusMissed => 'فائتة';

  @override
  String get callStatusNoAnswer => 'بلا ردّ';

  @override
  String get callStatusDeclined => 'مرفوضة';

  @override
  String get callStatusReceived => 'واردة';

  @override
  String get callStatusEnded => 'منتهية';

  @override
  String get callStatusOngoing => 'جارية';

  @override
  String get callStatusOutgoing => 'صادرة';

  @override
  String get callVideoTitle => 'مكالمة فيديو';

  @override
  String get callAudioTitle => 'مكالمة صوتية';

  @override
  String callRedialQuestion(String name) {
    return 'معاودة الاتصال بـ$name؟';
  }

  @override
  String get callJoinFailed => 'تعذّر الاتصال بالمكالمة.';

  @override
  String get callNobodyToAdd => 'لا أحد آخر لإضافته.';

  @override
  String get callAddToCall => 'إضافة إلى المكالمة';

  @override
  String get callAdd => 'إضافة';

  @override
  String get callAddFailed => 'تعذّرت إضافة هذا المشارك.';

  @override
  String get callReactionFailed => 'تعذّر إرسال هذا التفاعل.';

  @override
  String get callLeaveConfirmTitle => 'مغادرة المكالمة؟';

  @override
  String get callLeaveConfirmBody =>
      'قد يواصل المشاركون الآخرون الحديث. يمكنك إغلاق هذه الشاشة دون إنهاء المكالمة والعودة من شريط المكالمة.';

  @override
  String get callYou => 'أنت';

  @override
  String get callContact => 'جهة اتصال';

  @override
  String get callConnecting => 'جارٍ الاتصال بالمكالمة…';

  @override
  String get callPreparing => 'يجري تجهيز المكالمة';

  @override
  String get callWaiting => 'في الانتظار…';

  @override
  String get callJoinImpossible => 'تعذّر الانضمام إلى المكالمة.';

  @override
  String get callEncryptedJoinFailed =>
      'تعذّر فتح هذه المكالمة المشفّرة على هذا الهاتف. تم إبلاغ المتصل.';

  @override
  String get callIncoming => 'مكالمة واردة';

  @override
  String callIncomingFrom(String name) {
    return '$name يتّصل بك';
  }

  @override
  String get callIncomingGroup => 'مكالمة جماعية واردة';

  @override
  String get streakSubtitle => 'يوم فائت، ودقائق قليلة لتعويضه';

  @override
  String get streakUnavailable => 'السلاسل غير متاحة';

  @override
  String get streakCheckConnection => 'تحقّق من اتصالك وأعد المحاولة.';

  @override
  String get streakEmptyTitle => 'لا توجد سلسلة بعد';

  @override
  String get streakEmptyBody =>
      'تبادل رسالة كل يوم مع الشخص نفسه: تبدأ السلسلة من أول ردّ متبادل.';

  @override
  String get streakToRescue => 'لإنقاذها الآن';

  @override
  String get streakToRescueSub => 'بعد انقضاء المهلة، تبدأ السلسلة من الصفر';

  @override
  String get streakMine => 'سلاسلي';

  @override
  String get streakRunning => 'جارية';

  @override
  String streakRecord(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return 'الرقم القياسي: $_temp0';
  }

  @override
  String get streakLongest => 'أطول سلسلة لديك';

  @override
  String get streakRestorePending => 'ستستأنف سلسلتك فور تأكيد الدفع.';

  @override
  String get streakDeadlinePassed => 'ربما انقضت المهلة.';

  @override
  String streakBroken(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'انقطعت سلسلة $days يوم',
      many: 'انقطعت سلسلة $days يومًا',
      few: 'انقطعت سلسلة $days أيام',
      two: 'انقطعت سلسلة يومين',
      one: 'انقطعت سلسلة يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get streakExpired => 'انقضت المهلة. تبدأ السلسلة من الصفر.';

  @override
  String streakCountdown(String time) {
    return 'بقي $time لإنقاذها';
  }

  @override
  String streakRescueAction(int amount) {
    return 'أنقذ السلسلة — $amount فرنك';
  }

  @override
  String get leagueSubtitle => 'ترتفع فئتك بما تتلقّاه';

  @override
  String get leagueUnavailable => 'الترتيب غير متاح';

  @override
  String get leagueRanking => 'الترتيب';

  @override
  String get leagueProtectPending => 'ستُفعَّل حمايتك فور تأكيد الدفع.';

  @override
  String get leaguePaymentFailed => 'تعذّر بدء الدفع.';

  @override
  String get leagueAtTop => 'أنت في قمة الترتيب.';

  @override
  String leaguePointsNeeded(int points, String label) {
    return 'بقيت $points نقطة للوصول إلى $label.';
  }

  @override
  String get leagueProtected => 'نقاطك محميّة. لا شيء ينقص هذا الأسبوع.';

  @override
  String get leagueDecayNow => 'ستنقص نقاطك في الدورة القادمة.';

  @override
  String leagueDecayIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ستنقص نقاطك بعد $days يوم دون نشاط.',
      many: 'ستنقص نقاطك بعد $days يومًا دون نشاط.',
      few: 'ستنقص نقاطك بعد $days أيام دون نشاط.',
      two: 'ستنقص نقاطك بعد يومين دون نشاط.',
      one: 'ستنقص نقاطك بعد يوم واحد دون نشاط.',
    );
    return '$_temp0';
  }

  @override
  String get leagueProtectAction => 'احمِ نقاطي — 500 فرنك';

  @override
  String get leagueNobodyRanked => 'لا أحد في الترتيب بعد. كن الأول.';

  @override
  String leagueMyRank(int rank, int points) {
    return 'أنت في المركز $rank بـ$points نقطة.';
  }

  @override
  String get reactWith => 'تفاعل بـ…';

  @override
  String get reactPickEmoji => 'اختر رمزًا تعبيريًا من لوحة المفاتيح';

  @override
  String get reactAction => 'تفاعل';

  @override
  String get mediaPoll => 'استطلاع';

  @override
  String get mediaContact => 'جهة اتصال';

  @override
  String get mediaSharedContact => 'جهة اتصال مشتركة';

  @override
  String get convEdited => '· مُعدّل';

  @override
  String get convFallbackName => 'محادثة';

  @override
  String get convSomeone => 'شخص ما';

  @override
  String get contactsTagFailed => 'تعذّر تحديث التسمية.';

  @override
  String get contactsTag => 'وضع تسمية';

  @override
  String get contactsTitle => 'جهات الاتصال';

  @override
  String get contactsTyping => 'يكتب…';

  @override
  String contactsTypingNamed(String name) {
    return '$name يكتب…';
  }

  @override
  String contactsPreviewMine(String preview) {
    return 'أنت: $preview';
  }

  @override
  String contactsPreviewSender(String name, String preview) {
    return '$name: $preview';
  }

  @override
  String contactsNotInContacts(String preview) {
    return '$preview · ليس في جهات اتصالك';
  }

  @override
  String get contactsAssistantSub => 'مساعدك الذكي';

  @override
  String get addContactTitle => 'إضافة جهة اتصال';

  @override
  String get addContactName => 'الاسم';

  @override
  String get addContactAction => 'إضافة';

  @override
  String get addContactFirstName => 'الاسم الأول';

  @override
  String get addContactLastName => 'اسم العائلة';

  @override
  String get addContactPhone => 'رقم الهاتف';

  @override
  String get addContactPhoneLocked => 'رقم هذه المحادثة، ولا يمكن تغييره.';

  @override
  String get addContactSaveToPhone => 'الحفظ على هذا الهاتف أيضًا';

  @override
  String get addContactSaveToPhoneHint =>
      'ستظهر جهة الاتصال في تطبيق جهات الاتصال على هاتفك.';

  @override
  String get addContactNameRequired =>
      'أدخل الاسم الأول أو اسم العائلة على الأقل.';

  @override
  String get addContactInvalidPhone => 'يبدو أن هذا الرقم غير صالح.';

  @override
  String get addContactPhoneDenied =>
      'حُفظت جهة الاتصال في Pokou، لكن ليس على هاتفك: لا يملك Pokou إذنًا بالوصول إلى جهات اتصالك. يمكنك السماح بذلك من الإعدادات.';

  @override
  String get addContactPhoneFailed =>
      'حُفظت جهة الاتصال في Pokou، لكن تعذّر على هاتفك إضافتها إلى جهات الاتصال.';

  @override
  String get addContactOpenSettings => 'الإعدادات';

  @override
  String get addContactPhoneHidden =>
      'أخفى هذا الشخص رقمه، لذا لا يمكنك حفظه في جهات اتصالك. لكن يمكنك الرد عليه.';

  @override
  String get joinLinkTitle => 'الانضمام عبر رابط';

  @override
  String get joinLinkBody =>
      'الصق الرابط الذي أُرسل إليك. مجموعة كانت أم مجتمعًا، سنميّز أيّهما.';

  @override
  String get joinLinkContinue => 'متابعة';

  @override
  String get joinLinkUnreadable => 'رابط الدعوة غير مقروء.';

  @override
  String joinAlreadyMember(String name) {
    return 'أنت بالفعل في «$name».';
  }

  @override
  String joinGroupQuestion(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشارك',
      many: '$count مشاركًا',
      few: '$count مشاركين',
      two: 'مشاركان',
      one: 'مشارك واحد',
    );
    return '$_temp0. الانضمام إلى هذه المجموعة؟';
  }

  @override
  String get joinAction => 'انضمام';

  @override
  String get joinGroupFailed => 'تعذّر الانضمام إلى هذه المجموعة.';

  @override
  String joinCommunityCounts(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members عضو',
      many: '$members عضوًا',
      few: '$members أعضاء',
      two: 'عضوان',
      one: 'عضو واحد',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups مجموعة',
      many: '$groups مجموعة',
      few: '$groups مجموعات',
      two: 'مجموعتان',
      one: 'مجموعة واحدة',
    );
    return '$_temp0 · $_temp1.';
  }

  @override
  String get joinCommunityBody =>
      'ستتلقّى إعلاناته. أمّا المجموعات الأخرى فيُنضم إليها واحدة تلو الأخرى.';

  @override
  String get joinCommunityFailed => 'تعذّر الانضمام إلى هذا المجتمع.';

  @override
  String get newChatOwnNumber => 'هذا رقمك أنت.';

  @override
  String get phoneLookupFailed => 'رقم غير صالح أو تعذّر التحقّق منه.';

  @override
  String get phoneNotOnPokou => 'هذا الرقم لا يستخدم Pokou بعد.';

  @override
  String get phoneInviteWhatsApp => 'الدعوة عبر واتساب';

  @override
  String get phoneInviteText =>
      'مرحبًا! أدعوك لتجربة Pokou، تطبيق مراسلة خاص — نزّل التطبيق وأضِفني.';

  @override
  String get contactCardTitle => 'بطاقة تعريف';

  @override
  String get viewOnceSeen => 'شوهدت';

  @override
  String get viewOnceTapToSee => 'عرض لمرة واحدة — المس للمشاهدة';

  @override
  String get audioPlayFailed => 'تعذّر التشغيل';

  @override
  String mediaPhotoSize(Object size) {
    return 'صورة · $size';
  }

  @override
  String get mediaTapToDownload => 'المس للتنزيل';

  @override
  String get mediaVideoUnavailable => 'الفيديو غير متاح';

  @override
  String get mediaOpenDocFailed => 'تعذّر فتح هذا المستند.';

  @override
  String get mediaOpenRetry => 'فشل الفتح — المس لإعادة المحاولة';

  @override
  String get dayToday => 'اليوم';

  @override
  String get dayYesterday => 'أمس';

  @override
  String get weekdayMonday => 'الاثنين';

  @override
  String get weekdayTuesday => 'الثلاثاء';

  @override
  String get weekdayWednesday => 'الأربعاء';

  @override
  String get weekdayThursday => 'الخميس';

  @override
  String get weekdayFriday => 'الجمعة';

  @override
  String get weekdaySaturday => 'السبت';

  @override
  String get weekdaySunday => 'الأحد';

  @override
  String liveHoursLeft(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'بقيت $hours ساعة',
      many: 'بقيت $hours ساعة',
      few: 'بقيت $hours ساعات',
      two: 'بقيت ساعتان',
      one: 'بقيت ساعة',
    );
    return '$_temp0';
  }

  @override
  String liveMinutesLeft(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'بقيت $minutes دقيقة',
      many: 'بقيت $minutes دقيقة',
      few: 'بقيت $minutes دقائق',
      two: 'بقيت دقيقتان',
      one: 'بقيت دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get liveAlmostOver => 'على وشك الانتهاء';

  @override
  String liveLocation(String remaining) {
    return 'مباشر · $remaining';
  }

  @override
  String get openInMaps => 'الفتح في الخرائط';

  @override
  String get composerEditPhoto => 'تعديل الصورة';

  @override
  String get composerEditorFailed => 'تعذّر فتح المحرّر.';

  @override
  String get composerCropRotate => 'قصّ أو تدوير';

  @override
  String get composerCaptionHint => 'أضف تعليقًا…';

  @override
  String composerTo(String name) {
    return 'إلى $name';
  }

  @override
  String get composerSend => 'إرسال';

  @override
  String get convOfflineNotCached => 'دون اتصال — لم تُحفظ هذه المحادثة بعد.';

  @override
  String get convLoadFailed => 'تعذّر تحميل المحادثة.';

  @override
  String get convEmptyEdit => 'لا يمكن لرسالة فارغة أن تحلّ محل نص.';

  @override
  String get convEditFailed => 'تعذّر التعديل — تحقّق من اتصالك.';

  @override
  String get convOrderUpdateFailed => 'تعذّر تحديث الطلب.';

  @override
  String get convDeleteFailed => 'تعذّر حذف الرسالة.';

  @override
  String get convForwardFailedMsg => 'تعذّرت إعادة توجيه الرسالة.';

  @override
  String get convOfflineAttachment => 'دون اتصال — تحتاج المرفقات إلى اتصال.';

  @override
  String get convAttachmentFailed => 'لم يُرسَل المرفق — أعد المحاولة.';

  @override
  String get groupOfflineNotCached => 'دون اتصال — لم تُحفظ هذه المجموعة بعد.';

  @override
  String get groupLoadFailed => 'تعذّر تحميل المجموعة.';

  @override
  String get groupRenameFailed => 'تعذّرت إعادة تسمية المجموعة.';

  @override
  String get groupPhotoFailed => 'لم تُحفظ صورة المجموعة.';

  @override
  String get groupClearPhotoFailed => 'تعذّرت إزالة الصورة.';

  @override
  String get groupRoleFailed => 'تعذّر تغيير هذا الدور.';

  @override
  String get groupInviteCreateFailed => 'تعذّر إنشاء رابط الدعوة.';

  @override
  String get groupInviteRevokeFailed => 'تعذّر تعطيل الرابط.';

  @override
  String get groupLeaveFailed => 'تعذّرت مغادرة المجموعة.';

  @override
  String get groupRemoveMemberFailed => 'تعذّرت إزالة هذا العضو.';

  @override
  String get apiNetworkSilent => 'الشبكة لا تستجيب';

  @override
  String apiError(int code) {
    return 'خطأ ($code)';
  }

  @override
  String get orderProductDiscussed => 'السلعة قيد النقاش';

  @override
  String get orderValidate => 'تأكيد الطلب';

  @override
  String get orderMarkShipped => 'وسمه كمُرسَل';

  @override
  String get orderMarkDelivered => 'وسمه كمُسلَّم';

  @override
  String get orderBuyerWaiting => 'هذا المشتري ينتظر ردّك.';

  @override
  String get orderNextStep => 'الخطوة التالية من الطلب.';

  @override
  String get msgNotSentRetry => 'لم تُرسَل — المس لإعادة المحاولة';

  @override
  String get msgPendingSend => 'في انتظار الإرسال';

  @override
  String convSearchHint(String name) {
    return 'ابحث في $name…';
  }

  @override
  String get convSearchPrompt => 'اكتب كلمة للعثور على رسالة في هذه المحادثة.';

  @override
  String get convSearchEmpty => 'لم يُعثر على أي رسالة.';

  @override
  String get commonUnknownName => 'غير معروف';

  @override
  String get groupInviteLink => 'رابط الدعوة';

  @override
  String get groupDemoteAdmin => 'سحب صلاحية الإدارة';

  @override
  String get groupPromoteAdmin => 'تعيين مشرفًا';

  @override
  String get groupInviteLinkBody =>
      'كل من يفتح هذا الرابط ينضم إلى المجموعة مباشرةً دون أي خطوة أخرى. أعِد توليده لإبطال الرابط الذي شاركته سابقًا.';

  @override
  String get groupNewLinkCreated => 'أُنشئ رابط جديد — لم يعد القديم يعمل.';

  @override
  String get groupAddFailed => 'تعذّرت الإضافة.';

  @override
  String get groupCreateFailed => 'تعذّر إنشاء المجموعة.';

  @override
  String get groupNewTitle => 'مجموعة جديدة';

  @override
  String get groupCreateAction => 'إنشاء';

  @override
  String get groupNameHint => 'اسم المجموعة';

  @override
  String get groupPickParticipants => 'اختر المشاركين';

  @override
  String groupSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اختيار $count مشارك',
      many: 'تم اختيار $count مشاركًا',
      few: 'تم اختيار $count مشاركين',
      two: 'تم اختيار مشاركين',
      one: 'تم اختيار مشارك واحد',
    );
    return '$_temp0';
  }

  @override
  String get pushIncomingVideoCall => 'مكالمة فيديو واردة';

  @override
  String get pushIncomingAudioCall => 'مكالمة صوتية واردة';

  @override
  String get pushAnswer => 'ردّ';

  @override
  String get pushDecline => 'رفض';

  @override
  String get pushMessagesChannel => 'الرسائل';

  @override
  String get pushMessagesChannelDesc => 'إشعارات رسائل Pokou الجديدة';

  @override
  String get pushCallsChannel => 'المكالمات';

  @override
  String get pushCallsChannelDesc => 'إشعارات مكالمات Pokou الواردة';

  @override
  String get pushGroupFallback => 'مجموعة';

  @override
  String get notifNewMessage => 'رسالة جديدة';

  @override
  String get notifPhoto => '📷 صورة';

  @override
  String get notifVideo => '🎥 فيديو';

  @override
  String get notifVoice => '🎤 رسالة صوتية';

  @override
  String get notifDocument => '📄 مستند';

  @override
  String get notifSticker => 'ملصق';

  @override
  String get notifLocation => '📍 موقع';

  @override
  String get notifContact => '👤 جهة اتصال';

  @override
  String get notifPoll => '📊 استطلاع';

  @override
  String get notifMe => 'أنا';

  @override
  String get notifReply => 'رد';

  @override
  String get notifReplyHint => 'رسالتك';

  @override
  String get notifMarkRead => 'تعليم كمقروءة';

  @override
  String get notifReplyQueued => 'يُرسل عند فتح Pokou';

  @override
  String get notifReplyFailed => 'لم يُرسل الرد — افتح Pokou لإعادة المحاولة';

  @override
  String notifSummary(int count, int conversations) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسائل',
      one: 'رسالة واحدة',
    );
    String _temp1 = intl.Intl.pluralLogic(
      conversations,
      locale: localeName,
      other: '$conversations محادثات',
      one: 'محادثة واحدة',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get audienceContacts => 'جهات اتصالي';

  @override
  String get audienceNobody => 'لا أحد';

  @override
  String get audienceExcept => 'جهات اتصالي ما عدا…';

  @override
  String get audienceOnly => 'فقط…';

  @override
  String get audienceContactsDesc => 'كل من في دفتر عناوين Pokou لديك';

  @override
  String get audienceNobodyDesc => 'لن تكون حالاتك مرئية إلا لك';

  @override
  String get audienceExceptDesc => 'جهات اتصالك، باستثناء من تختارهم';

  @override
  String get audienceOnlyDesc => 'الأشخاص الذين تختارهم فقط';

  @override
  String get statusViewerFallback => 'مستخدم';

  @override
  String get statusPrivacySaved => 'تم حفظ إعدادات الظهور.';

  @override
  String get statusPrivacySaveFailed => 'تعذّر الحفظ — تحقّق من اتصالك.';

  @override
  String get statusPrivacyTitle => 'ظهور الحالات';

  @override
  String get statusExcludePeople => 'الأشخاص المستبعدون';

  @override
  String get statusAllowedPeople => 'الأشخاص المسموح لهم';

  @override
  String get statusNoContactToOffer => 'لا توجد جهة اتصال Pokou لعرضها الآن.';

  @override
  String get statusExceptFootnote =>
      'لن يرى هؤلاء حالاتك، حتى لو كانوا ضمن جهات اتصالك.';

  @override
  String get statusOnlyFootnote =>
      'هؤلاء وحدهم سيرون حالاتك، ولا يلزم أن تكون لديهم ضمن جهات الاتصال.';

  @override
  String get status24hFootnote =>
      'تختفي الحالة على أي حال بعد 24 ساعة، للجميع.';

  @override
  String get statusGallery => 'المعرض';

  @override
  String get statusCamera => 'الكاميرا';

  @override
  String get statusNewTitle => 'حالة جديدة';

  @override
  String get statusText => 'نص';

  @override
  String get statusTypeHint => 'اكتب حالتك…';

  @override
  String get statusPublish => 'نشر';

  @override
  String get statusFeedTitle => 'الحالات';

  @override
  String get statusFeedUnavailable => 'الحالات غير متاحة — أعد المحاولة';

  @override
  String get statusSection => 'الحالات';

  @override
  String get statusMine => 'أنا';

  @override
  String get channelsSection => 'القنوات';

  @override
  String get bcastNeedName => 'امنح هذه القائمة اسمًا.';

  @override
  String get bcastNeedRecipient => 'اختر مستلمًا واحدًا على الأقل.';

  @override
  String get bcastSaveFailed => 'تعذّر الحفظ.';

  @override
  String get bcastNewTitle => 'بث جديد';

  @override
  String get bcastEditTitle => 'تعديل القائمة';

  @override
  String get bcastNameHint => 'اسم القائمة (مرئي لك وحدك)';

  @override
  String get bcastNoRecipient => 'لا مستلمين';

  @override
  String bcastRecipientCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مستلم',
      many: '$count مستلمًا',
      few: '$count مستلمين',
      two: 'مستلمان',
      one: 'مستلم واحد',
    );
    return '$_temp0';
  }

  @override
  String get bcastContactsUnavailable => 'جهات الاتصال غير متاحة.';

  @override
  String get bcastNobodyOnPokou =>
      'لا أحد من جهات اتصالك على Pokou Messenger بعد.';

  @override
  String get bcastNewList => 'قائمة جديدة';

  @override
  String get bcastListsTitle => 'قوائم البث';

  @override
  String get bcastListsUnavailable => 'القوائم غير متاحة.';

  @override
  String bcastDeleteTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String get bcastDeleteBody =>
      'تبقى الرسائل المُرسلة لدى مستلميها. القائمة وحدها هي التي تختفي.';

  @override
  String get bcastEmptyTitle => 'أعلن مرة واحدة، للجميع';

  @override
  String get bcastEmptyBody =>
      'يتلقّى كل مستلم الرسالة في محادثته الخاصة. لا يرى الآخرين ويردّ عليك وحدك — بخلاف المجموعة حيث يرى الجميع بعضهم.';

  @override
  String bcastSentTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُرسلت إلى $count مستلم.',
      many: 'أُرسلت إلى $count مستلمًا.',
      few: 'أُرسلت إلى $count مستلمين.',
      two: 'أُرسلت إلى مستلمين.',
      one: 'أُرسلت إلى مستلم واحد.',
    );
    return '$_temp0';
  }

  @override
  String bcastSentPartly(int sent, int total, int skipped) {
    return 'أُرسلت إلى $sent من أصل $total — $skipped لم يعودوا يتلقّون رسائلك.';
  }

  @override
  String get bcastSendFailed => 'فشل الإرسال.';

  @override
  String get bcastEditRecipients => 'تعديل المستلمين';

  @override
  String get bcastHistoryUnavailable => 'السجل غير متاح.';

  @override
  String get bcastNothingSent => 'لم يُبثّ أي شيء بعد.';

  @override
  String get bcastMessageHint => 'رسالة للبثّ';

  @override
  String get bcastPrivacyNotice =>
      'يتلقّى كل مستلم هذه الرسالة على انفراد. لا يرى الآخرين، ويصلك ردّه في محادثتك معه.';

  @override
  String get channelNameRequired => 'اسم القناة إلزامي.';

  @override
  String get channelSaveFailed => 'تعذّر حفظ القناة.';

  @override
  String get channelEditTitle => 'تعديل القناة';

  @override
  String get channelNewTitle => 'قناة جديدة';

  @override
  String get channelAddImage => 'إضافة صورة';

  @override
  String get channelChangeImage => 'تغيير الصورة';

  @override
  String get channelRemoveImage => 'إزالة الصورة';

  @override
  String get channelNameLabel => 'اسم القناة';

  @override
  String get channelNameHint => 'مثال: أخبار شركتي';

  @override
  String get channelDescriptionLabel => 'الوصف';

  @override
  String get channelDescriptionHint => 'عرّف بقناتك';

  @override
  String get channelSaveChanges => 'حفظ التعديلات';

  @override
  String get channelCreateAction => 'إنشاء القناة';

  @override
  String get channelLinkCopiedClipboard => 'نُسخ الرابط إلى الحافظة.';

  @override
  String get channelLinkUnavailableShort => 'الرابط غير متاح.';

  @override
  String get channelSearchTooltip => 'البحث عن قناة';

  @override
  String get channelCreateTooltip => 'إنشاء قناة';

  @override
  String get channelEmptyHint => 'أنشئ قناة لمشاركة أخبارك.';

  @override
  String get channelGenerateLink => 'توليد رابط';

  @override
  String get channelEditTooltip => 'تعديل';

  @override
  String get channelSearchHint => 'ابحث عن قناة…';

  @override
  String get channelSearchPrompt =>
      'ابحث بالاسم أو الوصف. تظهر القنوات الموثّقة أولًا.';

  @override
  String get channelSearchEmpty => 'لم يُعثر على أي قناة.';

  @override
  String get channelNothingPublishedAdmin =>
      'لم يُنشر شيء بعد — المس + لأول منشور لك.';

  @override
  String get channelNothingPublished => 'لم تنشر هذه القناة أي شيء بعد.';

  @override
  String get channelFollow => 'اشترك';

  @override
  String get channelFallbackName => 'قناة';

  @override
  String get communityNewTitle => 'مجتمع جديد';

  @override
  String get communityNewBody =>
      'يجمع المجتمع عدة مجموعات حول الأشخاص أنفسهم. وتُنشأ معه مجموعة «إعلانات»: أنت وحدك من يكتب فيها، وجميع أعضائه يقرؤون.';

  @override
  String get communityNameHint => 'اسم المجتمع';

  @override
  String get communityDescriptionHint => 'الوصف (اختياري)';

  @override
  String get communityCreateAction => 'إنشاء';

  @override
  String get communityCreateFailed => 'تعذّر الإنشاء.';

  @override
  String get communityNoGroupToAttach =>
      'ليست لديك مجموعة أخرى لإلحاقها. لا يمكن أن تنضم إلى مجتمع إلا المجموعات التي تديرها.';

  @override
  String get communityAddGroupFailed => 'تعذّرت إضافة هذه المجموعة.';

  @override
  String get communityLinkFailed => 'تعذّر إنشاء الرابط.';

  @override
  String get communityCreateLink => 'إنشاء رابط';

  @override
  String get sparkOpenRoomsSub => 'تُغلق من تلقاء نفسها';

  @override
  String get sparkMore => 'المزيد';

  @override
  String sparkRoomOpen(String time) {
    return 'الغرفة مفتوحة — $time';
  }

  @override
  String get sparkBothYes => 'قلتما نعم كلاكما';

  @override
  String get sparkMatchSaved => 'تم إنقاذ التطابق';

  @override
  String get sparkRoomClosed => 'الغرفة مغلقة';

  @override
  String get sparkMatch => 'تطابق';

  @override
  String get sparkUnavailable => 'Spark غير متاح';

  @override
  String get sparkTodaysDate => 'موعد اليوم';

  @override
  String get sparkTabOutings => 'الخرجات';

  @override
  String sparkPersonAge(String name, int age) {
    return '$name، $age';
  }

  @override
  String get aiSuggestSummary => 'ملخّص';

  @override
  String get aiSuggestSummarySub => 'نظرة عامة سريعة';

  @override
  String get aiSuggestSummaryPrompt => 'قدّم لي ملخّصًا للوضع الحالي.';

  @override
  String get aiSuggestTrend => 'الاتجاه';

  @override
  String get aiSuggestTrendSub => 'تحليل تطوّر';

  @override
  String get aiSuggestTrendPrompt => 'ما الاتجاه خلال الأيام السبعة الماضية؟';

  @override
  String get aiSuggestAlerts => 'التنبيهات';

  @override
  String get aiSuggestAlertsSub => 'آخر الإشارات';

  @override
  String get aiSuggestAlertsPrompt => 'هل هناك تنبيهات حديثة ينبغي أن أعرفها؟';

  @override
  String get aiSuggestAdvice => 'نصيحة';

  @override
  String get aiSuggestAdviceSub => 'اطلب فكرة';

  @override
  String get aiSuggestAdvicePrompt => 'انصحني بكيفية تنظيم يومي.';

  @override
  String get aiSuggestWrite => 'الصياغة';

  @override
  String get aiSuggestWriteSub => 'كتابة نص';

  @override
  String get aiSuggestWritePrompt => 'ساعدني في صياغة رسالة.';

  @override
  String get aiSuggestQuestion => 'سؤال';

  @override
  String get aiSuggestQuestionSub => 'أي شيء';

  @override
  String get aiSuggestQuestionPrompt => 'لديّ سؤال أطرحه عليك.';

  @override
  String get aiMessageHint => 'رسالة…';

  @override
  String get aiHowCanIHelp => 'كيف يمكنني مساعدتك؟';

  @override
  String get aiAskAnything => 'اسألني عمّا تشاء.';

  @override
  String get aiAskAboutData => 'اطرح سؤالًا عن بياناتك المتصلة.';

  @override
  String get aiThinking => 'Baba يفكّر';

  @override
  String aiHelloIm(String name) {
    return 'مرحبًا، أنا $name';
  }

  @override
  String get aiPartner => 'شريكك الرقمي';

  @override
  String get aiGreetMorning => 'صباح الخير';

  @override
  String get aiGreetAfternoon => 'مساء الخير';

  @override
  String get aiGreetEvening => 'مساء الخير';

  @override
  String get aiNewChat => 'محادثة جديدة';

  @override
  String get aiCopy => 'نسخ';

  @override
  String get aiCopied => 'تم النسخ';

  @override
  String get aiGenerated => 'مُنشأ بالذكاء الاصطناعي';

  @override
  String get aiVoiceListening => 'أنا أستمع…';

  @override
  String get aiVoiceTranscribing => 'جارٍ التفريغ…';

  @override
  String get aiVoiceFailed => 'لم أتمكن من سماعك. حاول مرة أخرى.';

  @override
  String get aiVoiceSpeak => 'التحدث إلى المساعد';

  @override
  String get aiVoiceRestart => 'البدء من جديد';

  @override
  String get aiVoiceSend => 'إرسال';

  @override
  String get aiVoiceStop => 'إنهاء';

  @override
  String get aiSendFailed => 'لم تُرسَل الرسالة — أعد المحاولة.';

  @override
  String get digestTitle => 'ملخّص اليوم';

  @override
  String get digestUnread => 'الرسائل غير المقروءة:';

  @override
  String get digestMissedCalls => 'المكالمات الفائتة:';

  @override
  String get digestVideoSuffix => ' (فيديو)';

  @override
  String digestShieldDeferred(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة محتجزة بواسطة وضع الدرع.',
      many: '$count رسالة محتجزة بواسطة وضع الدرع.',
      few: '$count رسائل محتجزة بواسطة وضع الدرع.',
      two: 'رسالتان محتجزتان بواسطة وضع الدرع.',
      one: 'رسالة واحدة محتجزة بواسطة وضع الدرع.',
    );
    return '$_temp0';
  }

  @override
  String digestMonitorSignals(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إشارة من مراقبيك للاطّلاع.',
      many: '$count إشارة من مراقبيك للاطّلاع.',
      few: '$count إشارات من مراقبيك للاطّلاع.',
      two: 'إشارتان من مراقبيك للاطّلاع.',
      one: 'إشارة واحدة من مراقبيك للاطّلاع.',
    );
    return '$_temp0';
  }

  @override
  String get digestNothing => 'لا جديد اليوم — طاب مساؤك!';

  @override
  String get shieldUnknownNumber => 'رقم غير معروف';

  @override
  String shieldFlushSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة محتجزة أثناء اجتماعك.',
      many: '$count رسالة محتجزة أثناء اجتماعك.',
      few: '$count رسائل محتجزة أثناء اجتماعك.',
      two: 'رسالتان محتجزتان أثناء اجتماعك.',
      one: 'رسالة واحدة محتجزة أثناء اجتماعك.',
    );
    return '$_temp0';
  }

  @override
  String get shieldPendingMessages => 'الرسائل المعلّقة';

  @override
  String shieldHandleSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة محتجزة بواسطة وضع الدرع — اسحب للأسفل لعرضها',
      many: '$count رسالة محتجزة بواسطة وضع الدرع — اسحب للأسفل لعرضها',
      few: '$count رسائل محتجزة بواسطة وضع الدرع — اسحب للأسفل لعرضها',
      two: 'رسالتان محتجزتان بواسطة وضع الدرع — اسحب للأسفل لعرضهما',
      one: 'رسالة واحدة محتجزة بواسطة وضع الدرع — اسحب للأسفل لعرضها',
    );
    return '$_temp0';
  }

  @override
  String shieldCallFrom(Object name) {
    return 'مكالمة من $name';
  }

  @override
  String get shieldCallHeld => 'في الانتظار — وضع الدرع';

  @override
  String get statusViewersUnavailable => 'قائمة المشاهدات غير متاحة.';

  @override
  String statusRewrapPending(String name) {
    return 'نُشرت هذه الحالة قبل أن تغيّر هاتفك. ستظهر فور أن يفتح $name تطبيق Pokou.';
  }

  @override
  String get statusRewrapUnavailable =>
      'لم تعد هذه الحالة متاحة على هذا الهاتف.';

  @override
  String statusSeenBy(int count) {
    return 'شاهده $count';
  }

  @override
  String get statusNobodySeen => 'لم يشاهده أحد بعد.';

  @override
  String get statusDeleteTitle => 'حذف هذه الحالة؟';

  @override
  String get statusDeleteBody => 'ستختفي لدى كل من يمكنه رؤيتها.';

  @override
  String get statusDeleteFailed => 'تعذّر الحذف — تحقّق من اتصالك.';

  @override
  String get statusPublishFailed =>
      'تعذّر النشر — تحقّق من اتصالك وأعد المحاولة.';

  @override
  String get modulesSubtitle => 'أضف ما يفيدك، ودع الباقي';

  @override
  String get modulePaymentFailed => 'تعذّر بدء الدفع.';

  @override
  String deeplinkFollowedChannel(String name) {
    return 'تم الاشتراك في قناة «$name»';
  }

  @override
  String get deeplinkOpenFailed => 'تعذّر فتح رابط الدعوة هذا الآن.';

  @override
  String get cropTitle => 'قصّ';

  @override
  String get cropHint => 'اقرص للتكبير، واسحب للتأطير';

  @override
  String get cropConfirm => 'تأكيد';

  @override
  String get inviteJoinMe => 'انضم إليّ على Pokou Messenger';

  @override
  String inviteJoinMeNamed(String name) {
    return '$name، انضم إليّ على Pokou Messenger';
  }

  @override
  String get otpNoCodeReceived => 'ألم تتلقَّ رمزًا؟';

  @override
  String get countryDialCode => 'رمز الاتصال الدولي';

  @override
  String get countrySearchHint => 'البلد أو الرمز (مثال: بنين، 229)';

  @override
  String get countryNoneFound => 'لم يُعثر على أي بلد.';

  @override
  String get presenceSomeone => 'شخص ما';

  @override
  String atTime(String time) {
    return 'في $time';
  }

  @override
  String dateAtTime(String date, String time) {
    return '$date في $time';
  }

  @override
  String truthAskedTo(String name) {
    return 'إلى $name';
  }

  @override
  String get devicesNoPushHere => 'هذا الجهاز لا يتلقّى الإشعارات.';

  @override
  String get devicesNoPushHereBody =>
      'لم يتمكّن من التسجيل في خدمة الإشعارات. المس لإعادة المحاولة.';

  @override
  String get devicesRetryDone => 'أصبح هذا الجهاز يتلقّى الإشعارات الآن.';

  @override
  String get devicesRetryFailed =>
      'ما زال التسجيل متعذّرًا — أعد المحاولة لاحقًا.';

  @override
  String get chatsProfileMissing =>
      'الملف الشخصي غير متاح — تحقّق من اتصالك ثم أعد المحاولة.';

  @override
  String get recSlideToCancel => 'اسحب للإلغاء';

  @override
  String get recReleaseToCancel => 'اترك للإلغاء';

  @override
  String get recLocked => 'مثبّت';

  @override
  String get recSlideUpToLock => 'اسحب للأعلى للتثبيت';

  @override
  String get recDelete => 'حذف التسجيل';

  @override
  String get recHoldToRecord => 'اضغط مطولًا للتسجيل';

  @override
  String get composerViewOnce => 'عرض لمرة واحدة';

  @override
  String get composerViewOnceOn =>
      'العرض لمرة واحدة مفعّل — ستختفي الصورة بعد فتحها.';

  @override
  String get composerViewOnceOff => 'العرض لمرة واحدة معطّل.';

  @override
  String get channelSuggestedTitle => 'قنوات تستحق المتابعة';

  @override
  String get channelSuggestedBody => 'لا تتابع أي قناة بعد. إليك بعضها.';

  @override
  String get channelSuggestedNone => 'لا توجد قناة لاقتراحها الآن.';

  @override
  String channelFollowed(String name) {
    return 'تتابع الآن «$name»';
  }

  @override
  String get channelFollowFailed => 'تعذّرت المتابعة — تحقّق من اتصالك.';

  @override
  String get certifyTitle => 'قناة موثّقة';

  @override
  String get certifyWhyTitle => 'شارة، وصدارة الاقتراحات';

  @override
  String get certifyWhyBody =>
      'تظهر القنوات الموثّقة أولًا لمن يبحث عمّا يتابعه، وتظهر الشارة على كل منشور.';

  @override
  String get certifyReviewTitle => 'مراجعة، لا عملية شراء';

  @override
  String get certifyReviewBody =>
      'يقرأ فريقنا قناتك قبل منح الشارة. شارة تُشترى دون مراجعة لا قيمة لها — وهذا ما يمنحها قيمتها.';

  @override
  String get certifyRefundTitle => 'مرفوضة؟ تُعاد إليك النقود';

  @override
  String get certifyRefundBody =>
      'إن تعذّر منح الشارة، تواصل معنا: يُعاد إليك المبلغ.';

  @override
  String get certifyRenewTitle => 'اشتراك، لا امتياز دائم';

  @override
  String get certifyRenewBody =>
      'تدوم الشارة بمدة الصيغة المختارة. التجديد قبل انتهائها يمدّدها دون فقدان شيء.';

  @override
  String get certifyPlanMonthly => 'شهري — 3000 فرنك';

  @override
  String get certifyPlanAnnual => 'سنوي — 30000 فرنك (شهران مجانًا)';

  @override
  String get certifyAction => 'ادفع وأرسل الطلب';

  @override
  String get certifyPending => 'يصل طلبك إلى الفريق فور تأكيد الدفع.';

  @override
  String get certifyFailed => 'تعذّر الطلب — أعد المحاولة.';

  @override
  String get certifyAlready => 'هذه القناة موثّقة';

  @override
  String get certifyTooltip => 'توثيق هذه القناة';

  @override
  String get chatsStartTitle => 'ابدأ محادثة';

  @override
  String get chatsStartBody =>
      'جهات اتصالك موجودة على Pokou. المس اسمًا لمراسلته.';

  @override
  String get chatsSeeAllContacts => 'عرض كل جهات اتصالي';

  @override
  String get chatsNoNetworkTitle => 'شبكتك ليست على Pokou بعد';

  @override
  String get chatsNoNetworkBody =>
      'ادعُ شخصًا، أو تابع قناة ريثما يردّ عليك أحد.';

  @override
  String get chatsInviteContacts => 'دعوة جهات اتصال';

  @override
  String get chatsDiscoverChannels => 'اكتشف قنوات';

  @override
  String get e2eeEncrypted => 'مشفّر من طرف إلى طرف';

  @override
  String get e2eeNotEncrypted => 'غير مشفّر';

  @override
  String get e2eeNotEncryptedBody =>
      'يجب على هذا الشخص تحديث Pokou لتفعيل التشفير.';

  @override
  String get e2eeIdentityChangedTitle =>
      'تغيّرت معلومات الأمان لجهة الاتصال هذه';

  @override
  String e2eeIdentityChangedBody(String name) {
    return 'تغيّر مفتاح أمان $name (هاتف جديد أو إعادة تثبيت). إن شككت، تحقّق مع $name.';
  }

  @override
  String get e2eeIdentityAccept => 'تحقّقت، متابعة';

  @override
  String get e2eeBlockedTitle => 'لم تُرسل الرسالة';

  @override
  String get e2eeBlockedLookup =>
      'تعذّر الحصول على مفتاح التشفير. لم تُرسل الرسالة — لن يرسلها Pokou دون تشفير من وراء ظهرك.';

  @override
  String get e2eeBlockedInvalid =>
      'المفتاح المستلَم غير صالح. لم تُرسل الرسالة، احتياطًا.';

  @override
  String get e2eeBlockedIdentity =>
      'تغيّر مفتاح جهة الاتصال هذه. تحقّق من هويتها قبل الإرسال.';

  @override
  String get e2eeBlockedCrypto => 'فشل التشفير. لم تُرسل الرسالة.';

  @override
  String get e2eeRetry => 'إعادة المحاولة';

  @override
  String get profileTheme => 'المظهر';

  @override
  String get themeSystem => 'حسب إعداد الهاتف';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeHint =>
      'الوضع الداكن أرفق بالعين ليلًا ويوفّر البطارية على شاشات OLED.';

  @override
  String get a11yBack => 'رجوع';

  @override
  String get a11yRefresh => 'تحديث';

  @override
  String get a11yMoreOptions => 'خيارات أخرى';

  @override
  String get a11yVoiceCall => 'مكالمة صوتية';

  @override
  String get a11yVideoCall => 'مكالمة فيديو';

  @override
  String get a11yAttach => 'إرفاق ملف';

  @override
  String get a11yRate => 'تقييم';

  @override
  String get a11yAudioLevel => 'مستوى الصوت';

  @override
  String get marketCreateAd => 'إنشاء إعلان';

  @override
  String get adSponsored => 'مُموَّل';

  @override
  String get adYours => 'إعلانك';

  @override
  String get adContact => 'تواصل';

  @override
  String get adContactFailed => 'تعذّر التواصل مع المعلِن.';

  @override
  String get mediaSaveToPhone => 'حفظ في الهاتف';

  @override
  String get mediaUndecryptable =>
      'تعذّرت قراءة المرفق المشفّر على هذا الهاتف.';

  @override
  String get mediaSaved => 'حُفظ في معرض الصور';

  @override
  String get mediaExported => 'اختر مكان الحفظ';

  @override
  String get mediaSavePermission =>
      'يحتاج Pokou إلى الوصول إلى صورك لحفظ هذا الملف.';

  @override
  String get mediaSaveNoSpace => 'لا توجد مساحة كافية على الهاتف.';

  @override
  String get mediaSaveFailed => 'تعذّر الحفظ.';

  @override
  String get composerEmoji => 'الرموز التعبيرية';

  @override
  String get convAttachGif => 'صورة متحركة';

  @override
  String get stickerTabEmoji => 'الرموز التعبيرية';

  @override
  String get stickerTabStickers => 'الملصقات';

  @override
  String get stickerSearchHint => 'ابحث عن ملصق';

  @override
  String get stickerRecents => 'الأخيرة';

  @override
  String get stickerFavorites => 'المفضلة';

  @override
  String get stickerNoResult => 'لم يُعثر على أي ملصق';

  @override
  String get stickerEmptyPanel => 'لا توجد ملصقات بعد';

  @override
  String get stickerBrowsePacks => 'تصفح الحزم';

  @override
  String get stickerManagePacks => 'إدارة الحزم';

  @override
  String get stickerPacksTitle => 'حزم الملصقات';

  @override
  String get stickerPackAdd => 'إضافة';

  @override
  String get stickerPackAdded => 'مضافة';

  @override
  String get stickerPackRemove => 'إزالة';

  @override
  String get stickerPackDelete => 'حذف الحزمة';

  @override
  String get stickerPackDeleteConfirm => 'هل تريد حذف هذه الحزمة وكل ملصقاتها؟';

  @override
  String get stickerMyPackName => 'ملصقاتي';

  @override
  String get stickerCreateFromPhoto => 'إنشاء من صورة';

  @override
  String get stickerCreated => 'أُضيف الملصق إلى ملصقاتك';

  @override
  String get stickerLimitReached => 'حزمتك الشخصية ممتلئة';

  @override
  String get stickerSendFailed => 'لم يُرسل الملصق — أعد المحاولة';

  @override
  String get stickerLabel => 'ملصق';

  @override
  String get stickerFavoriteAdded => 'أُضيف إلى المفضلة';

  @override
  String get stickerFavoriteRemoved => 'أُزيل من المفضلة';

  @override
  String get stickerStoreEmpty => 'لا توجد حزم متاحة بعد';

  @override
  String get stickerSaveToMine => 'إضافة إلى ملصقاتي';

  @override
  String get stickerSaved => 'أُضيف الملصق إلى ملصقاتك';

  @override
  String get navBaba => 'بابا';

  @override
  String get appBarOnline => 'متصل';

  @override
  String get appBarOffline => 'غير متصل';

  @override
  String get marketNegotiate => 'تفاوض';

  @override
  String get callsCallBack => 'إعادة الاتصال';

  @override
  String get callsFilterMissed => 'الفائتة';

  @override
  String get callsFilterAll => 'الكل';

  @override
  String get chatsFilterAll => 'الكل';

  @override
  String get chatsFilterUnread => 'غير المقروءة';

  @override
  String get chatsFilterGroups => 'المجموعات';

  @override
  String get chatsSearchOrAsk => 'ابحث أو اسأل بابا…';

  @override
  String get convEncryptedHint => 'رسالة مشفّرة…';

  @override
  String get chatsArchivedSection => 'المحادثات المؤرشفة';

  @override
  String get statusMineTitle => 'حالتي';

  @override
  String get statusMineBody => 'اضغط للنشر (24 ساعة)';

  @override
  String get statusMineVisibility => 'مرئي لجهات اتصالي';

  @override
  String get callLeaveConference => 'مغادرة المكالمة';

  @override
  String get callQualityExcellent => 'ممتاز';

  @override
  String get callQualityGood => 'جيد';

  @override
  String get callQualityPoor => 'ضعيف';

  @override
  String get callYouShort => 'أنت';

  @override
  String get callMutedShort => 'مكتوم';

  @override
  String get callMuteLabel => 'الميكروفون';

  @override
  String get callCameraLabel => 'الكاميرا';

  @override
  String get callSpeakerLabel => 'مكبر الصوت';

  @override
  String get callFlipCamera => 'تبديل الكاميرا';

  @override
  String get callFlipCameraFailed => 'تعذّر تبديل الكاميرا.';

  @override
  String get callNoAnswer => 'لا يوجد رد.';

  @override
  String callOngoingBanner(String duration) {
    return 'مكالمة جارية · $duration — اضغط للعودة';
  }

  @override
  String get callOngoingBannerRinging => 'مكالمة جارية — اضغط للعودة';

  @override
  String get callHangUp => 'إنهاء المكالمة';

  @override
  String get callInviteLabel => 'دعوة';

  @override
  String get e2eeReassurance =>
      'مشفّرة من طرف إلى طرف: لا يمكن لأحد غيركما، ولا حتى Pokou، قراءتها.';

  @override
  String get chatsEncryptionFooter => 'محادثاتك مشفّرة من طرف إلى طرف.';

  @override
  String get callsRecentSection => 'الأخيرة';

  @override
  String get callsGroupChip => 'مجموعة';

  @override
  String get callGroupNotEncrypted =>
      'مكالمة جماعية عادية — غير مشفّرة من طرف إلى طرف';

  @override
  String get marketCatalogueSeeAll => 'عرض الكل';

  @override
  String get marketCatalogueOpen => 'فتح كتالوجي';

  @override
  String get marketCatalogueTotal => 'الإعلانات';

  @override
  String get marketCatalogueOnline => 'منشورة';

  @override
  String get marketCatalogueBoostedLabel => 'مُعزَّزة';

  @override
  String get marketCatalogueWithdrawn => 'مسحوبة';

  @override
  String get marketFilterAll => 'الكل';

  @override
  String get marketCertifiedSellers => 'البائعون المعتمدون';

  @override
  String get marketCatalogueNoneInFilter => 'لا توجد إعلانات ضمن هذا التصنيف.';

  @override
  String get marketStatusModerated => 'أُزيل من السوق';

  @override
  String get marketStatusModeratedBody =>
      'لم يعد المشترون يرونه. راسل الدعم إذا كنت ترى أن هذا خطأ.';

  @override
  String get callsFilterDirect => 'فردي';

  @override
  String get profileMyAccount => 'حسابي';

  @override
  String get profileVerifyAccount => 'توثيق حسابي';

  @override
  String get profileVerifyAccountBody =>
      'احصل على شارة البائع الموثّق في السوق';

  @override
  String get profileCertificationPending => 'التوثيق قيد المراجعة';

  @override
  String get profileCertificationPendingBody => 'طلبك قيد المراجعة الآن.';

  @override
  String get profileCertificationActive => 'حساب موثّق';

  @override
  String get profileCertificationActiveBody => 'تظهر شارة التوثيق بجانب اسمك.';

  @override
  String get profileSellerCertified => 'بائع موثّق';

  @override
  String profileSellerCertifiedUntil(String date) {
    return 'شارة البائع سارية حتى $date.';
  }

  @override
  String get verifPlanLabel => 'اختر صيغتك';

  @override
  String get callEventAudio => 'مكالمة صوتية';

  @override
  String get callEventVideo => 'مكالمة فيديو';

  @override
  String get callEventGroup => 'مكالمة جماعية';

  @override
  String get callEventMissed => 'مكالمة فائتة';

  @override
  String get callEventNoAnswer => 'بلا ردّ';

  @override
  String get callEventDeclined => 'مرفوضة';

  @override
  String get callEventYouDeclined => 'رفضتها';

  @override
  String get callEventEnded => 'انتهت';

  @override
  String callEventSeconds(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ث',
    );
    return '$_temp0';
  }

  @override
  String callEventMinutes(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count د',
    );
    return '$_temp0';
  }

  @override
  String callEventHours(Object hours, Object minutes) {
    return '$hours س $minutes';
  }

  @override
  String callEventParticipants(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشارك',
    );
    return '$_temp0';
  }

  @override
  String get mediaCall => 'مكالمة';

  @override
  String get mediaSticker => 'ملصق';

  @override
  String get identityVerifiedAccount => 'حساب موثّق';

  @override
  String get privacyTitle => 'الخصوصية';

  @override
  String get privacyIntro =>
      'هذه الإعدادات يطبّقها الخادم: ما تخفيه لا يُرسل إلى الآخرين، لا يُخفى في التطبيق فحسب.';

  @override
  String get privacySectionWhoSees => 'من يمكنه رؤية معلوماتي';

  @override
  String get privacySectionMessages => 'الرسائل';

  @override
  String get privacySectionGroups => 'المجموعات';

  @override
  String get privacyLastSeen => 'آخر ظهور';

  @override
  String get privacyLastSeenBody => 'متى كنت متصلاً آخر مرة.';

  @override
  String get privacyOnline => 'الحضور على الإنترنت';

  @override
  String get privacyOnlineBody =>
      'النقطة الخضراء التي تعني أنك متاح الآن. مستقلة عن آخر ظهور.';

  @override
  String get privacyProfilePhoto => 'صورة الملف الشخصي';

  @override
  String get privacyProfilePhotoBody => 'صورتك أينما ظهرت.';

  @override
  String get privacyProfileInfo => 'معلومات الملف الشخصي';

  @override
  String get privacyProfileInfoBody => 'وصفك وما دوّنته عن نفسك.';

  @override
  String get privacyReadReceipts => 'إشعارات القراءة';

  @override
  String get privacyReadReceiptsBody =>
      'تعطيلها يحرمك أيضاً من إشعارات الآخرين. تبقى علامة التسليم ظاهرة.';

  @override
  String get privacyGroupInvites => 'من يمكنه دعوتي إلى مجموعة';

  @override
  String get privacyGroupInvitesBody =>
      'السماح ليس قبولاً: القرار الأخير يبقى لك في كل دعوة.';

  @override
  String get privacyGroupMembership => 'ظهور عضويتي في المجموعات';

  @override
  String get privacyGroupMembershipBody =>
      'من يرى المجموعات التي تنتمي إليها. أعضاء المجموعة يظلّون يعرفون بعضهم.';

  @override
  String get privacyEveryone => 'الجميع';

  @override
  String get privacyMyContacts => 'جهات اتصالي';

  @override
  String get privacyNobody => 'لا أحد';

  @override
  String get privacySaveFailed => 'لم يُحفظ الإعداد — أعد المحاولة.';

  @override
  String get privacyUnavailable => 'إعدادات الخصوصية غير متاحة.';

  @override
  String get privacyStatusesNote =>
      'تُضبط خصوصية الحالات من تبويب المستجدّات، حيث يمكنك أيضاً استثناء أشخاص بعينهم.';

  @override
  String groupInvitesSent(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُرسلت $count دعوة',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationTitle => 'دعوة إلى مجموعة';

  @override
  String groupInvitationFrom(Object name) {
    return '$name يدعوك';
  }

  @override
  String groupInvitationMembers(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationAccept => 'انضمام';

  @override
  String get groupInvitationReject => 'رفض';

  @override
  String groupInvitationExpires(Object hours) {
    return 'تنتهي خلال $hours س';
  }

  @override
  String get groupInvitationExpiresSoon => 'تنتهي قريباً';

  @override
  String groupInvitationsHeader(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دعوة',
    );
    return '$_temp0';
  }

  @override
  String get groupInvitationFailed =>
      'تعذّر التنفيذ — ربما لم تعد الدعوة صالحة.';

  @override
  String get mediaStatePreparing => 'جارٍ التحضير…';

  @override
  String get mediaStateSending => 'جارٍ الإرسال…';

  @override
  String mediaStateSendingPercent(Object percent) {
    return 'الإرسال · $percent ٪';
  }

  @override
  String get mediaStateWaitingNetwork => 'في انتظار الاتصال';

  @override
  String get mediaStateFailed => 'تعذّر الإرسال';

  @override
  String get mediaStateFileGone => 'لم يعد الملف على هذا الجهاز';

  @override
  String get channelPrivateLabel => 'قناة خاصة';

  @override
  String get channelPrivateBody =>
      'لا تظهر في البحث. لا ينضم ويقرأ منشوراتها إلا من تعطيه الرابط. لا يمكن تغيير ذلك لاحقاً.';

  @override
  String get channelPrivateBadge => 'خاصة';

  @override
  String get mahizuConnectTitle => 'اربط حسابك على Mahizu';

  @override
  String mahizuConnectBody(String phone) {
    return 'المساعد خدمة من Mahizu، منفصلة عن Pokou. لاستخدامه، اربط حسابك على Mahizu: سيُرسل رمز إلى $phone.';
  }

  @override
  String get mahizuSendCode => 'استلام الرمز';

  @override
  String get mahizuCodeLabel => 'الرمز المستلم';

  @override
  String get mahizuPinLabel => 'الرمز السري لحساب Mahizu';

  @override
  String get mahizuConfirm => 'ربط';

  @override
  String get mahizuRestart => 'البدء من جديد';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navKory => 'Kory';

  @override
  String get navMore => 'المزيد';

  @override
  String homeGreeting(String name) {
    return 'مرحبًا $name';
  }

  @override
  String get homeSeeAll => 'عرض الكل';

  @override
  String get homeNoChats => 'لا توجد محادثات بعد';

  @override
  String get homeKoryEmpty => 'لا يوجد صندوق جارٍ';

  @override
  String get homeSearchHint => 'ابحث عن محادثة';

  @override
  String get moreCertifiedTitle => 'Pokou موثَّق';

  @override
  String get moreCertifiedSub => 'اسم موثّق ووضع الإثبات · تجربة لمدة شهر';

  @override
  String get accountEmailTitle => 'البريد الإلكتروني';

  @override
  String get accountEmailSub => 'اختياري · للتواصل معك عند الحاجة';

  @override
  String get accountEmailAdd => 'إضافة';

  @override
  String get accountEmailHint => 'your.address@example.com';

  @override
  String get accountEmailSave => 'حفظ';

  @override
  String get accountEmailRemove => 'إزالة العنوان';

  @override
  String get accountEmailSaved => 'تم حفظ البريد الإلكتروني.';

  @override
  String get accountEmailRemoved => 'تمت إزالة البريد الإلكتروني.';

  @override
  String get moreCertifiedBody => 'هوية موثَّقة ووضع الإثبات: قريبًا.';

  @override
  String get moreSectionServices => 'الخدمات';

  @override
  String get moreSectionSettings => 'الإعدادات';

  @override
  String get moreAccount => 'الحساب والأمان';

  @override
  String get moreEdit => 'تعديل';

  @override
  String get koryTitle => 'Kory';

  @override
  String get korySubtitle => 'صناديق وجمعيات ادخار';

  @override
  String get koryMyPots => 'صناديقي';

  @override
  String get koryMonthTotal => 'مساهماتي المؤكَّدة هذا الشهر';

  @override
  String get koryNoMoney =>
      'لا يلمس Pokou المال: ينتقل مباشرة من حسابك على Mobile Money إلى حساب الجامع.';

  @override
  String get koryCreate => 'إنشاء صندوق';

  @override
  String get koryJoin => 'انضمام';

  @override
  String get koryJournalTab => 'السجل';

  @override
  String get koryJoinTitle => 'الانضمام برمز';

  @override
  String get koryJoinHint => 'رمز الصندوق';

  @override
  String get koryJoinUnknown => 'رمز غير معروف أو صندوق مغلق.';

  @override
  String get koryNone => 'لا يوجد صندوق جارٍ';

  @override
  String get koryNoneBody =>
      'أنشئ صندوقًا لزفاف أو عقيقة أو اشتراك دوري، أو انضم إلى صندوق برمزه.';

  @override
  String get koryUnavailable => 'Kory غير متاح';

  @override
  String get koryKindCagnotte => 'صندوق';

  @override
  String get koryKindCotisation => 'اشتراك';

  @override
  String get koryTotalConfirmed => 'المجموع المؤكَّد';

  @override
  String koryGoal(String amount) {
    return 'الهدف: $amount';
  }

  @override
  String koryDue(String date) {
    return 'الموعد: $date';
  }

  @override
  String koryMyShare(String amount) {
    return 'حصتي المؤكَّدة: $amount';
  }

  @override
  String koryToReview(String count) {
    return 'بانتظار التأكيد: $count';
  }

  @override
  String get koryClosed => 'مغلق';

  @override
  String get koryOpen => 'مفتوح';

  @override
  String koryCollector(String name) {
    return 'الجامع: $name';
  }

  @override
  String koryPayTo(String phone) {
    return 'أرسل مساهمتك من حسابك على Mobile Money إلى $phone، ثم صرِّح بها هنا.';
  }

  @override
  String koryPerMember(String amount, String period) {
    return '$amount لكل عضو، $period';
  }

  @override
  String get koryDeclare => 'لقد ساهمت';

  @override
  String get koryDeclareTitle => 'التصريح بمساهمة';

  @override
  String get koryAmount => 'المبلغ (FCFA)';

  @override
  String get koryWalletRef => 'مرجع المعاملة (اختياري)';

  @override
  String get koryWalletRefHelp =>
      'تجده في رسالة المشغِّل. لا يراه إلا أنت والجامع.';

  @override
  String get koryNote => 'رسالة (اختياري)';

  @override
  String get koryPeriodLabel => 'الفترة المشمولة (مثل 2026-11)';

  @override
  String get koryJournal => 'سجل المساهمات';

  @override
  String get koryJournalEmpty => 'لم يُصرَّح بأي مساهمة بعد.';

  @override
  String get koryStatusDeclared => 'بانتظار الجامع';

  @override
  String get koryStatusConfirmed => 'مؤكَّدة';

  @override
  String get koryStatusRejected => 'متنازع عليها';

  @override
  String get koryConfirm => 'استُلم';

  @override
  String get koryReject => 'لم يُستلَم';

  @override
  String get koryCloseAction => 'إغلاق';

  @override
  String get koryCloseConfirm =>
      'إغلاق الصندوق؟ لن يتمكن أحد من التصريح بمساهمة بعد ذلك.';

  @override
  String koryShareCode(String code) {
    return 'الرمز: $code';
  }

  @override
  String koryShareText(String title, String code) {
    return 'انضم إلى صندوق «$title» على Pokou بالرمز $code.';
  }

  @override
  String get koryCreateTitle => 'صندوق جديد';

  @override
  String get koryFieldTitle => 'العنوان';

  @override
  String get koryFieldDescription => 'الوصف (اختياري)';

  @override
  String get koryFieldGoal => 'الهدف بالـ FCFA (اختياري)';

  @override
  String get koryFieldPerMember => 'المبلغ لكل عضو (FCFA)';

  @override
  String get koryPeriodMonthly => 'كل شهر';

  @override
  String get koryPeriodWeekly => 'كل أسبوع';

  @override
  String get koryFieldDue => 'الموعد (اختياري)';

  @override
  String get koryNeedTitle => 'أدخل عنوانًا (3 أحرف على الأقل).';

  @override
  String get koryNeedAmount => 'أدخل مبلغًا لا يقل عن 100 FCFA.';

  @override
  String get koryCollectorIsYou =>
      'أنت الجامع: تصل المساهمات إلى حسابك على Mobile Money، وأنت من يؤكدها.';

  @override
  String get koryYou => 'أنت';

  @override
  String get koryTontinePlus => 'جمعية ادخار دوّارة: قريبًا مع Kory Plus';

  @override
  String get koryDeclared => 'تم التصريح بالمساهمة. سيؤكدها الجامع.';

  @override
  String get koryCopyPhone => 'نسخ الرقم';

  @override
  String get koryCopied => 'تم النسخ';

  @override
  String get koryActionFailed => 'لم تنجح العملية. حاول مرة أخرى.';

  @override
  String get welcomePromise => 'أكثر من تطبيق مراسلة، إنه مجتمع.';

  @override
  String get welcomeSignature => 'معًا، أقوى.';

  @override
  String get welcomeServiceChats => 'محادثات ومجموعات ومكالمات';

  @override
  String get welcomeServiceKory => 'صناديق وجمعيات ادخار';

  @override
  String get legalPrivacy => 'الخصوصية';

  @override
  String get legalTerms => 'شروط الاستخدام';

  @override
  String get legalSales => 'الشروط العامة للبيع';

  @override
  String get legalUnavailable => 'المستند غير متاح حاليًا.';

  @override
  String onbStep(String step) {
    return 'الخطوة $step من 3';
  }

  @override
  String get onbProfileTitle => 'ملفك الشخصي';

  @override
  String get onbProfileBody =>
      'اسمك الأول أو لقب، 25 حرفًا كحد أقصى. الصورة اختيارية.';

  @override
  String get onbDisplayName => 'الاسم المعروض';

  @override
  String get onbNameRequired => 'أدخل اسمًا (حرفان على الأقل).';

  @override
  String get onbPhotoLater => 'يمكنك إضافة صورة لاحقًا من ملفك الشخصي.';

  @override
  String get onbContinue => 'متابعة';

  @override
  String get onbTermsTitle => 'قبل أن تبدأ';

  @override
  String get onbAcceptTerms =>
      'قرأت شروط الاستخدام وسياسة الخصوصية وأوافق عليهما.';

  @override
  String get onbAge => 'أبلغ السن المطلوبة لاستخدام Pokou.';

  @override
  String get onbOptional => 'اختياري، ويمكن تغييره في أي وقت من الإعدادات';

  @override
  String get onbAnalytics => 'مشاركة إحصاءات الاستخدام لتحسين Pokou';

  @override
  String get onbMarketing => 'تلقي أخبار Pokou وعروضه';

  @override
  String get onbFinish => 'إنهاء';

  @override
  String get onbFailed => 'تعذّر الحفظ. حاول مرة أخرى.';

  @override
  String get moreConsents => 'الإحصاءات والمراسلات';

  @override
  String get navHonam => 'Honam';

  @override
  String get honamSubtitle => 'صيدليات وتوصيل';

  @override
  String get honamIntro =>
      'ترسل إليك صيدلية قريبة عرض السعر. ادفع من حسابك على Mobile Money وسيوصل الطلب مندوب.';

  @override
  String get honamSend => 'إرسال وصفة طبية';

  @override
  String get honamPhotograph => 'تصوير الوصفة';

  @override
  String get honamFromGallery => 'اختيار صورة';

  @override
  String get honamUrgent => 'طوارئ';

  @override
  String get honamNotEmergency => 'Pokou ليس خدمة طوارئ.';

  @override
  String get honamNearby => 'صيدليات قريبة';

  @override
  String get honamOnDuty => 'مناوبة';

  @override
  String get honamNoPharmacy => 'لا توجد صيدلية شريكة حاليًا.';

  @override
  String get honamCurrentOrder => 'طلب جارٍ';

  @override
  String get honamMyOrders => 'طلباتي';

  @override
  String get honamChoosePharmacy => 'اختر الصيدلية';

  @override
  String get honamAddress => 'عنوان التوصيل';

  @override
  String get honamNote => 'ملاحظة للصيدلي (اختياري)';

  @override
  String get honamSubmit => 'إرسال إلى الصيدلية';

  @override
  String get honamNeedPhoto => 'أضف صورة الوصفة.';

  @override
  String get honamNeedAddress => 'أدخل عنوان التوصيل.';

  @override
  String get honamFailed => 'لم تنجح العملية. حاول مرة أخرى.';

  @override
  String honamOrderTitle(String id) {
    return 'الطلب رقم $id';
  }

  @override
  String get honamStSubmitted => 'أُرسلت، بانتظار الصيدلي';

  @override
  String get honamStQuoted => 'تم استلام عرض السعر';

  @override
  String get honamStAccepted => 'تم قبول العرض، بانتظار الدفع';

  @override
  String get honamStPaid => 'مدفوع، قيد التحضير';

  @override
  String get honamStReady => 'جاهز، بانتظار المندوب';

  @override
  String get honamStInDelivery => 'قيد التوصيل';

  @override
  String get honamStDelivered => 'تم التوصيل';

  @override
  String get honamStRejected => 'رُفضت الوصفة';

  @override
  String get honamStExpired => 'انتهت صلاحية العرض';

  @override
  String get honamStCancelled => 'أُلغي';

  @override
  String get honamQuote => 'عرض السعر';

  @override
  String get honamUnavailableItem => 'غير متوفر';

  @override
  String get honamMedicines => 'الأدوية';

  @override
  String get honamDelivery => 'التوصيل';

  @override
  String get honamTotal => 'المجموع المستحق';

  @override
  String get honamAcceptQuote => 'قبول العرض';

  @override
  String honamPayTo(String amount, String phone) {
    return 'أرسل $amount من حسابك على Mobile Money إلى $phone (الصيدلية)، ثم أكّد.';
  }

  @override
  String get honamDeclarePaid => 'لقد دفعت للصيدلية';

  @override
  String get honamPaidDeclared => 'تم الإبلاغ عن الدفع: ستؤكده الصيدلية.';

  @override
  String get honamPaymentNotReceived =>
      'لم تستلم الصيدلية دفعتك. تحقق من الرقم والمبلغ.';

  @override
  String get honamCode => 'رمز الاستلام';

  @override
  String get honamCodeHelp =>
      'أعطِ هذا الرمز للمندوب فقط عندما يكون الطرد في يدك.';

  @override
  String get honamOriginal => 'سيستلم المندوب الوصفة الأصلية.';

  @override
  String honamRefundDue(String amount, String reason) {
    return 'تدين لك الصيدلية بـ $amount: $reason';
  }

  @override
  String get honamRefundReceived => 'استلمت المبلغ المسترد';

  @override
  String get honamCancel => 'إلغاء الطلب';

  @override
  String get honamResend => 'إرسال إلى صيدلية أخرى';

  @override
  String honamReason(String reason) {
    return 'السبب: $reason';
  }

  @override
  String get honamTimeline => 'التتبع';

  @override
  String get honamOrderMessages => 'رسائل الطلب';

  @override
  String get honamWriteMessage => 'اكتب رسالة';

  @override
  String get honamCourierMode => 'وضع المندوب';

  @override
  String get honamCourierJoin => 'الانضمام إلى Win Pokou';

  @override
  String get honamCourierJoinBody =>
      '5 توصيلات تجريبية بلا عمولة لمدة شهر. بعد ذلك: عضوية Win Pokou وباقة مدفوعة مسبقًا.';

  @override
  String honamRidesLeft(String count) {
    return 'التوصيلات المتبقية: $count';
  }

  @override
  String get honamUnlimited => 'توصيلات غير محدودة';

  @override
  String honamMembership(String amount) {
    return 'عضوية Win Pokou: $amount دون ضريبة / شهر';
  }

  @override
  String get honamPayMembership => 'دفع العضوية';

  @override
  String get honamPacks => 'باقات التوصيل';

  @override
  String honamPackPrice(String amount) {
    return '$amount دون ضريبة';
  }

  @override
  String get honamAvailableRides => 'التوصيلات المتاحة';

  @override
  String get honamMyRides => 'توصيلاتي';

  @override
  String get honamNoRides => 'لا توجد توصيلات حاليًا.';

  @override
  String get honamAcceptRide => 'قبول التوصيل';

  @override
  String get honamPickup => 'تم استلام الطرد';

  @override
  String get honamDeliver => 'تأكيد التسليم';

  @override
  String get honamEnterCode => 'الرمز الذي قدّمه المريض';

  @override
  String get honamCoursePaid => 'استلمت أجرة التوصيل';

  @override
  String get honamPaymentLinkOpened => 'أكمل الدفع في الصفحة التي ستُفتح.';

  @override
  String get honamCourierSuspended =>
      'عُلّق حساب المندوب بعد 3 إخفاقات في التوصيل. تواصل مع الدعم للطعن.';

  @override
  String get honamPriceNote => 'الأسعار دون ضريبة؛ تُضاف ضريبة البلد.';

  @override
  String get certTitle => 'Pokou موثَّق';

  @override
  String get certPitch => 'اسمك الموثّق، وأثر ما يُكتب لك.';

  @override
  String get certHowItWorks =>
      'يتم التحقق من هويتك عبر اسم صاحب حساب Mobile Money الذي تدفع منه.';

  @override
  String certStartTrial(String days) {
    String _temp0 = intl.Intl.selectLogic(days, {
      '30': 'ابدأ تجربة شهر',
      'other': 'ابدأ تجربة $days يوماً',
    });
    return '$_temp0';
  }

  @override
  String get certTrialNote =>
      'خلال التجربة يتوفر وضع الإثبات. تظهر الشارة عند أول دفعة تتحقّق من اسمك.';

  @override
  String certPlanPrice(String ht, String ttc) {
    return '$ht دون ضريبة · $ttc مع الضريبة';
  }

  @override
  String get certSubscribe => 'اختيار';

  @override
  String get certActive => 'الشارة مفعّلة';

  @override
  String certTrialUntil(String date) {
    return 'تجربة حتى $date';
  }

  @override
  String certActiveUntil(String date) {
    return 'مفعّل حتى $date';
  }

  @override
  String get certExpired => 'انتهى الاشتراك';

  @override
  String get certMismatchTitle => 'الاسمان غير متطابقين';

  @override
  String get certMismatchBody =>
      'الاسم المُدخل لا يطابق اسم صاحب حساب Mobile Money الذي تمّ الدفع منه. صحّحه كما هو في بطاقة الهوية.';

  @override
  String get proofModeTitle => 'وضع الإثبات';

  @override
  String get proofModeOnBanner =>
      'وضع الإثبات مفعّل. تبقى الرسائل المحذوفة ظاهرة، مشطوبة، للجميع.';

  @override
  String get proofModeEnable => 'تفعيل وضع الإثبات';

  @override
  String get proofModeDisable => 'إيقاف وضع الإثبات';

  @override
  String get proofModeNeedsCert =>
      'يتطلب وضع الإثبات Pokou موثَّق (تتوفر تجربة مجانية).';

  @override
  String get deleteForAll => 'حذف لدى الجميع';

  @override
  String get deleteProofWarning =>
      'وضع الإثبات مفعّل: ستبقى الرسالة ظاهرة ومشطوبة لجميع الأعضاء.';

  @override
  String get deletedKept => 'رسالة محذوفة، احتفظ بها وضع الإثبات';

  @override
  String get certCorrectName => 'الاسم الكامل لصاحب حساب Mobile Money';

  @override
  String get certRetryName => 'تحقق من هذا الاسم';

  @override
  String get certStillMismatch => 'هذا الاسم لا يزال غير مطابق.';

  @override
  String get proofExport => 'تصدير المحادثة (PDF)';

  @override
  String proofModeOn(String name) {
    return 'فعّل $name وضع الإثبات';
  }

  @override
  String proofModeOff(String name) {
    return 'أوقف $name وضع الإثبات';
  }

  @override
  String proofOriginal(String text) {
    return 'النسخة الأصلية: $text';
  }

  @override
  String get proofDisableReserved =>
      'لا يمكن إيقافه إلا لمن فعّله أو لمشرف يملك شارة مدفوعة.';

  @override
  String get marketBoost3 => '3 أيام · 600 FCFA';

  @override
  String get marketBoost7 => '7 أيام · 1300 FCFA';

  @override
  String get marketUseHonam => 'لا تُباع الأدوية على Assimé: استخدم Honam.';

  @override
  String get honamMissingTitle => 'هناك منتج ناقص';

  @override
  String honamMissingBody(String amount, String reason) {
    return 'ينقص $amount: $reason. ماذا تفضّل؟';
  }

  @override
  String get honamKeepRest => 'استلام الباقي';

  @override
  String get honamCancelAll => 'إلغاء الكل';

  @override
  String get honamRefundDelay =>
      'تعيد الصيدلية المبلغ خلال ساعتين إلى الرقم الذي دفع.';

  @override
  String get honamZones => 'المناطق والأوقات (مثل Bè وTokoin — مساءً)';

  @override
  String get honamWallet => 'رقم حساب Mobile Money الذي يستلم أجرة التوصيل';

  @override
  String get honamRules =>
      'أقبل القواعد الذهبية: أسلّم الطرد مقابل الرمز فقط، ولا أطّلع على الوصفات، وأبقى مهذّبًا.';

  @override
  String get honamApply => 'إرسال طلبي';

  @override
  String get honamPending => 'أُرسل الطلب: يراجعه فريق Pokou.';

  @override
  String get honamLaunch =>
      'مدينة تفتح: شهران من العضوية هدية و5 توصيلات مجانية، ثم باقتك.';

  @override
  String get honamQueenLocked =>
      'تُفتح Queen Pokou بعد شهر دون إخفاق في التوصيل.';

  @override
  String koryDeclaredTotal(String amount) {
    return 'المجموع المصرّح به: $amount';
  }

  @override
  String koryRemaining(String amount) {
    return 'المتبقي للجمع: $amount';
  }

  @override
  String get onbBabaWelcome => 'أنا Baba، مساعد Pokou. بماذا تحب أن نناديك؟';

  @override
  String get onbContactsTitle => 'العثور على أحبّائك';

  @override
  String get onbContactsBody =>
      'يمكن لـ Baba العثور على جهات اتصالك الموجودة على Pokou. يمكنك الرفض: سنسألك لاحقًا.';

  @override
  String get onbContactsAllow => 'سماح';

  @override
  String get onbLater => 'لاحقًا';

  @override
  String get proofModeDirectHint =>
      'كل ما يُكتب يبقى قابلاً للإثبات: الرسالة المحذوفة تبقى مشطوبة، والتعديل يحتفظ بالأصل. أنت وحدك من يستطيع إيقافه.';

  @override
  String get proofDisableReservedDirect =>
      'وحده من فعّل وضع الإثبات يمكنه إيقافه.';

  @override
  String get proofExportMe => 'أنا';

  @override
  String get proofExportTitle => 'Pokou — تصدير وضع الإثبات';

  @override
  String proofExportBetween(String me, String contact) {
    return 'محادثة بين $me و$contact';
  }

  @override
  String proofExportPeriod(String since, String now) {
    return 'وضع الإثبات مفعّل منذ $since · صُدِّر في $now من هذا الهاتف';
  }

  @override
  String proofExportFooter(String page, String pages) {
    return 'الصفحة $page من $pages — أُنشئ على الجهاز: لا يصل خادم Pokou إلى الرسائل المشفّرة.';
  }

  @override
  String get proofExportAttachment => '[مرفق]';

  @override
  String proofExportEdited(String at) {
    return 'عُدّل في $at';
  }

  @override
  String proofExportDeleted(String at) {
    return 'حُذف في $at، واحتفظ به وضع الإثبات';
  }

  @override
  String get proTitle => 'Pokou موثّق Pro';

  @override
  String get proTeaser => 'لنشاط تجاري: الاسم التجاري و«يديره»';

  @override
  String get proPitch =>
      'يظهر اسمك التجاري أولاً، مع «يديره» واسمك الموثّق. سيضم ملف Pro إعلاناتك على Assimé.';

  @override
  String proSteps(String hours) {
    return '1. ترسل الوثيقة. 2. يتحقق منها الدعم خلال $hours ساعة. 3. لا تدفع إلا بعد الموافقة.';
  }

  @override
  String proPending(String due) {
    return 'التحقق جارٍ. الرد في موعد أقصاه $due.';
  }

  @override
  String get proApproved =>
      'تمت الموافقة على الوثيقة: يمكنك تفعيل Pokou موثّق Pro.';

  @override
  String get proPay => 'ادفع Pokou موثّق Pro';

  @override
  String get proCorrection => 'الوثيقة بحاجة إلى تصحيح';

  @override
  String get proRejected => 'رُفض الطلب';

  @override
  String get proActivity => 'نشاطك';

  @override
  String get proBusinessName => 'الاسم التجاري';

  @override
  String get proActivityField => 'النشاط (خياطة، متجر، نقل…)';

  @override
  String get proDocument => 'أضف الوثيقة';

  @override
  String get proDocumentChosen => 'أُضيفت الوثيقة — المس للتغيير';

  @override
  String get proDocumentNote =>
      'السجل التجاري أو البطاقة المهنية أو الرخصة. يراها الدعم فقط، ولا تُعرض أبداً.';

  @override
  String get proSend => 'أرسل للتحقق';

  @override
  String proManagedBy(String name) {
    return 'يديره $name';
  }

  @override
  String get proProfileNote => 'هكذا يرى الآخرون ملفك Pro.';

  @override
  String get actionDone => 'تم';

  @override
  String get badgeProLabel => 'Pokou موثّق برو';

  @override
  String get certAdvantageNameTitle => 'اسم موثّق';

  @override
  String get certAdvantageNameBody =>
      'تُظهر شارتك أنك أنت فعلاً، بفضل حساب Mobile Money الذي تدفع منه.';

  @override
  String get certAdvantageProofTitle => 'وضع الإثبات';

  @override
  String get certAdvantageProofBody =>
      'في المحادثة، تبقى الرسائل المحذوفة ظاهرة، مشطوبة، للجميع.';

  @override
  String get certAdvantageExportTitle => 'التصدير المؤرَّخ';

  @override
  String get certAdvantageExportBody =>
      'احفظ محادثة بصيغة PDF مع التواريخ والأوقات.';

  @override
  String get certFormulaLabel => 'الخطة';

  @override
  String get certMonthlyLabel => 'شهرياً';

  @override
  String get certYearlyLabel => 'سنوياً';

  @override
  String certMonthsOffered(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months أشهر مجانية',
      two: 'شهران مجانيان',
      one: 'شهر مجاني',
    );
    return '$_temp0';
  }

  @override
  String certTtcPerMonth(String amount) {
    return '$amount شاملة الضريبة شهرياً';
  }

  @override
  String certTtcPerYear(String amount) {
    return '$amount شاملة الضريبة سنوياً';
  }

  @override
  String get certSeeProOffer => 'محترف؟ اطّلع على Pokou موثّق برو';

  @override
  String get certPayNowShowBadge => 'ادفع الآن واعرض شارتي';

  @override
  String get certPayTitle => 'التحقق والدفع';

  @override
  String get certNameFieldLabel => 'الاسم واللقب كما في بطاقة هويتك';

  @override
  String get certNameFieldHelp =>
      'يقارنه Pokou باسم صاحب حساب Mobile Money الذي تحقّق منه مشغّلك. سيظهر هذا الاسم مع شارتك.';

  @override
  String get certPayWith => 'الدفع بواسطة';

  @override
  String get certOwnWallet => 'حساب Mobile Money لهذا الرقم';

  @override
  String get certOtherWallet => 'حساب Mobile Money آخر';

  @override
  String get certOtherWalletHint => 'رقم حساب Mobile Money';

  @override
  String certVatLabel(String rate) {
    return 'الضريبة $rate %';
  }

  @override
  String get certTotalLabel => 'المجموع';

  @override
  String get certPaymentNote =>
      'دفع آمن على pokou.app. الفاتورة متاحة في حسابك.';

  @override
  String certVerifyAndPay(String amount) {
    return 'تحقّق وادفع $amount';
  }

  @override
  String get certMismatchAlertBody =>
      'اسم صاحب حساب Mobile Money هذا لا يطابق اسمك. صحّح اسمك أو ادفع من حسابك على Mobile Money.';

  @override
  String get certNameNeverShown =>
      'لا يُعرض اسم صاحب حساب Mobile Money أبداً. تستمر تجربتك ووضع الإثبات في الأثناء.';

  @override
  String get certBadgeActiveTitle => 'شارتك مفعّلة';

  @override
  String get certBadgeActiveBody => 'يرى جهات اتصالك الآن اسمك الموثّق.';

  @override
  String certNameVerifiedBy(String operator) {
    return 'اسم تحقّق منه $operator';
  }

  @override
  String get certNextPaymentLabel => 'الدفعة القادمة';

  @override
  String get certDownloadInvoice => 'تنزيل الفاتورة';

  @override
  String get proofModeActivatesAnywhere =>
      'يُفعَّل وضع الإثبات في كل محادثاتك، الثنائية أو الجماعية.';

  @override
  String certTrialEndingTitle(String days, String date) {
    return 'تنتهي تجربتك بعد $days أيام، في $date.';
  }

  @override
  String get certIfYouPay => 'إذا دفعت';

  @override
  String get certIfYouPayBadge =>
      'تظهر شارتك ويُتحقّق من اسمك عبر حسابك على Mobile Money';

  @override
  String get certIfYouPayProof => 'يستمر وضع الإثبات والتصدير المؤرَّخ';

  @override
  String get certWithoutPayment => 'دون دفع';

  @override
  String get certWithoutPaymentActivate =>
      'لن تتمكّن من تفعيل وضع الإثبات في محادثة جديدة';

  @override
  String get certWithoutPaymentTraces => 'ما سُجّل يبقى ظاهراً للجميع';

  @override
  String get certPayAndShowBadge => 'ادفع واعرض شارتي';

  @override
  String get certLater => 'لاحقاً';

  @override
  String get certPausedScreenTitle => 'الشارة متوقفة';

  @override
  String get proofLearnMore => 'اعرف المزيد';

  @override
  String get proofLearnMoreBody =>
      'وضع الإثبات لا يُخفى أبداً: رسالة نظام تعلنه وشريط يبقى في الأعلى. تبقى الرسالة التي يحذفها كاتبها ظاهرة، مشطوبة، للجميع مع وقت الحذف، وتحتفظ الرسالة المعدّلة بنسختها الأصلية. يبقى الأثر لدى بقية المشاركين حتى لو حذف أحدهم المحادثة أو غادر المجموعة أو غيّر هاتفه. يمكنك تصدير المحادثة في ملف PDF مؤرَّخ.';

  @override
  String get proofDirectHeaderSubtitle => 'محادثة ثنائية · وضع الإثبات مفعّل';

  @override
  String proofGroupHeaderSubtitle(String count) {
    return '$count أعضاء · وضع الإثبات مفعّل';
  }

  @override
  String get proofActivateTitle => 'تفعيل وضع الإثبات؟';

  @override
  String proofActivateGroupBody(String name, String count) {
    return 'في «$name» ستبقى الرسالة التي يحذفها كاتبها ظاهرة، مشطوبة، للأعضاء الـ$count مع وقت الحذف.';
  }

  @override
  String proofActivateGroupBodyAll(String name) {
    return 'في «$name» ستبقى الرسالة التي يحذفها كاتبها ظاهرة، مشطوبة، لجميع الأعضاء مع وقت الحذف.';
  }

  @override
  String proofActivateDirectBody(String name) {
    return 'في محادثتك مع $name ستبقى الرسالة التي يحذفها كاتبها ظاهرة، مشطوبة، لكليكما مع وقت الحذف.';
  }

  @override
  String get proofActivateBulletGroupNotice =>
      'يُبلَّغ جميع الأعضاء: رسالة في المجموعة وشريط دائم.';

  @override
  String proofActivateBulletDirectNotice(String name) {
    return 'يُبلَّغ $name: رسالة في المحادثة وشريط دائم.';
  }

  @override
  String get proofActivateBulletFromNow =>
      'لا يشمل إلا الرسائل المرسلة من الآن.';

  @override
  String get proofActivateBulletCanDisable =>
      'يمكنك إيقافه؛ وتحتفظ الرسائل المرسلة خلاله بالقاعدة.';

  @override
  String get proofDeactivateTitle => 'إيقاف وضع الإثبات؟';

  @override
  String get proofDeactivateBulletNotice =>
      'يُبلَّغ المشاركون برسالة في المحادثة.';

  @override
  String get proofDeactivateBulletKeepsRule =>
      'تحتفظ الرسائل المرسلة خلاله بالقاعدة: تبقى نسختها الأصلية ظاهرة.';

  @override
  String get proofDeactivateBulletReenable => 'يمكنك إعادة تفعيله متى شئت.';

  @override
  String get proofKeepMode => 'الإبقاء على وضع الإثبات';

  @override
  String get proofReservedTitle => 'إيقاف وضع الإثبات';

  @override
  String get proofReservedBody =>
      'في المجموعة يوقفه من فعّله أو مشرف لديه شارة مدفوعة، Pokou موثّق أو برو. التجربة لا تكفي.';

  @override
  String get proofReservedYourBadge => 'شارتك';

  @override
  String get proofReservedLevelRequired => 'المستوى المطلوب';

  @override
  String get proofReservedPaidBadge => 'شارة مدفوعة';

  @override
  String get proofReservedTrial => 'تجربة';

  @override
  String get proofReservedNote =>
      'يتحقّق الدفع من اسمك ويعرض شارتك، فيمكنك عندها إيقاف وضع الإثبات. يمكن للتجار والجمعيات اختيار Pokou موثّق برو.';

  @override
  String get proofDeleteTitle => 'حذف هذه الرسالة؟';

  @override
  String get proofDeleteWarningTitle => 'وضع الإثبات مفعّل.';

  @override
  String get proofDeleteForMeOnly => 'الحذف لي فقط';

  @override
  String proofBannerBy(String name) {
    return 'فعّل $name وضع الإثبات.';
  }

  @override
  String get proofBannerRule => 'تبقى الرسائل المحذوفة ظاهرة، مشطوبة، للجميع.';

  @override
  String get proofChooseDiscussion => 'اختر محادثة';

  @override
  String get proofChooseDiscussionNote =>
      'مع شارتك، يُفعَّل وضع الإثبات في أي محادثة، ثنائية أو جماعية، سواء كنت مشرفاً أم لا. يُبلَّغ المشاركون دائماً.';

  @override
  String get proofSearchDiscussion => 'ابحث عن محادثة';

  @override
  String get proofDirectSubtitle => 'محادثة ثنائية';

  @override
  String get proofGroupSubtitle => 'مجموعة';

  @override
  String proofActivatedFor(String name) {
    return 'فُعّل وضع الإثبات في «$name»';
  }

  @override
  String get proofExportOptionsTitle => 'تصدير المحادثة';

  @override
  String get proofExportPeriodLabel => 'الفترة';

  @override
  String get proofExportSinceActivation => 'منذ تفعيل وضع الإثبات';

  @override
  String get proofExportAllDiscussion => 'المحادثة كاملة';

  @override
  String get proofExportCustomDates => 'اختيار تواريخ';

  @override
  String get proofIncludeMedia => 'تضمين الصور والمستندات';

  @override
  String get proofIncludeMediaNote => 'سيكون ملف PDF أكبر حجماً';

  @override
  String get proofExportContains => 'يحتوي ملف PDF على';

  @override
  String get proofExportContainsDates => 'تاريخ ووقت كل رسالة';

  @override
  String get proofExportContainsDeleted =>
      'الرسائل المحذوفة أو المعدّلة مع نسختها الأصلية';

  @override
  String get proofExportContainsHash => 'بصمة سلامة الملف (SHA-256)';

  @override
  String get proofExportLegalNote =>
      'يُنشأ ملف PDF على هاتفك ولا يحتفظ Pokou بأي نسخة. يقدّر القاضي قيمته القانونية.';

  @override
  String get proofCreatePdf => 'إنشاء ملف PDF';

  @override
  String get proofReadyTitle => 'ملف PDF جاهز';

  @override
  String proofReadySubtitle(String name, String size) {
    return '$name · $size ك.ب';
  }

  @override
  String get proofReadyPreviewNote =>
      'يتضمن ملف PDF كل رسالة بتاريخها ووقتها، والمحذوفة مشطوبة، والنسخ الأصلية.';

  @override
  String get proofIntegrityHash => 'بصمة السلامة (SHA-256)';

  @override
  String get proofIntegrityNote =>
      'احتفظ بالملف كما هو: أدنى تعديل يغيّر البصمة.';

  @override
  String get proOfferTitle => 'للتجار والمنظمات';

  @override
  String get proOfferAudience => 'تجار، باعة، شركات، جمعيات';

  @override
  String get proOfferPointName => 'اسمك التجاري موثّقاً مع شارة برو';

  @override
  String get proOfferPointProfile => 'ملف برو: العنوان، المواعيد، النشاط';

  @override
  String get proOfferPointBadge =>
      'شارة برو على حالاتك ثم على إعلاناتك في Assimé';

  @override
  String get proOfferPointBadgeLot1 => 'شارة برو على ملفك وحالاتك';

  @override
  String get proOfferPointProof =>
      'وضع الإثبات والتصدير المؤرَّخ، مثل Pokou موثّق';

  @override
  String get proPerMonth => 'شهرياً';

  @override
  String proPriceTtcCancel(String amount) {
    return '$amount شاملة الضريبة · يمكن الإلغاء في أي وقت';
  }

  @override
  String get proHowItWorks => 'كيف يعمل';

  @override
  String get proStepSendTitle => 'أرسل وثيقتك';

  @override
  String get proStepSendBody => 'RCCM أو NIF أو وصل جمعية';

  @override
  String proStepCheckTitle(String hours) {
    return 'يتحقّق Pokou خلال $hours س';
  }

  @override
  String get proStepCheckBody => 'تُبلَّغ فور صدور القرار';

  @override
  String get proStepPayTitle => 'تدفع فتظهر شارتك';

  @override
  String get proStepPayBody => 'لا دفع قبل الموافقة';

  @override
  String get proStart => 'ابدأ';

  @override
  String proStepOf(String step) {
    return 'Pokou موثّق برو · الخطوة $step من 3';
  }

  @override
  String get proActivityLabel => 'النشاط';

  @override
  String get proAddressLabel => 'العنوان أو معلم';

  @override
  String get proDocumentLabel => 'الوثيقة';

  @override
  String get proDocRccm => 'RCCM';

  @override
  String get proDocNif => 'NIF';

  @override
  String get proDocRecepisse => 'وصل';

  @override
  String proDocumentSize(String size) {
    return 'صورة · $size م.ب';
  }

  @override
  String get proChange => 'تغيير';

  @override
  String get proDocumentNameNote =>
      'يجب أن يظهر الاسم التجاري في الوثيقة. يبقى اسمك الموثّق ظاهراً تحته: «يديره…».';

  @override
  String get proPendingTitle => 'التحقق جارٍ';

  @override
  String proPendingBody(String hours) {
    return 'يتحقّق دعم Pokou من وثيقتك خلال $hours س. يصلك إشعار فور صدور القرار.';
  }

  @override
  String get proStepSent => 'أُرسلت الوثيقة';

  @override
  String get proStepSupport => 'تحقق الدعم';

  @override
  String proAtTheLatest(String date) {
    return 'في موعد أقصاه $date';
  }

  @override
  String get proStepPayBadge => 'الدفع وشارة برو';

  @override
  String get proAfterValidation => 'بعد الموافقة';

  @override
  String get proPendingKeep =>
      'في الأثناء تحتفظ بشارة Pokou موثّق ومحادثاتك ووضع الإثبات.';

  @override
  String get proNameMismatchTitle => 'الاسم غير مطابق';

  @override
  String get proWhatToDo => 'ماذا تريد أن تفعل؟';

  @override
  String proUseDocumentName(String name) {
    return 'استخدام «$name»';
  }

  @override
  String proNameOnDocument(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'الاسم المسجّل في NIF',
      'RECEPISSE': 'الاسم المسجّل في وصلك',
      'other': 'الاسم المسجّل في RCCM',
    });
    return '$_temp0';
  }

  @override
  String get proSendOtherDocument => 'إرسال وثيقة أخرى';

  @override
  String get proNoPaymentTaken =>
      'لم يُقتطع أي مبلغ. يمكنك إعادة الإرسال كلما لزم.';

  @override
  String get proCorrectAndResend => 'التصحيح وإعادة الإرسال';

  @override
  String get proContactSupport => 'التواصل مع الدعم';

  @override
  String get proSupportHint => 'ردّ على إشعار القرار، فهو يصل إلى الدعم.';

  @override
  String proGoodNews(String name) {
    return 'خبر سار: تم التحقق من $name.';
  }

  @override
  String proDocumentVerifiedBySupport(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'NIF': 'NIF تحقّق منه الدعم',
      'RECEPISSE': 'وصل تحقّق منه الدعم',
      'other': 'RCCM تحقّق منه الدعم',
    });
    return '$_temp0';
  }

  @override
  String get proNameShownAfterPayment => 'يظهر اسمك التجاري فور الدفع';

  @override
  String get proReplacesCertified =>
      'تتوقف شارة Pokou موثّق: تحلّ محلها شارة برو دون دفع مزدوج.';

  @override
  String proPayTtc(String amount) {
    return 'ادفع $amount شاملة الضريبة';
  }

  @override
  String get proProfileTitle => 'الملف';

  @override
  String proManagedByVerified(String name) {
    return 'يديره $name · اسم موثّق';
  }

  @override
  String get proDeclaredAddress => 'العنوان المصرّح به';

  @override
  String proHoursLine(String days, String open, String close) {
    return '$days، من $open إلى $close';
  }

  @override
  String get proOpenNow => 'مفتوح';

  @override
  String get proClosedNow => 'مغلق';

  @override
  String proSinceDate(String date) {
    return 'Pokou موثّق برو منذ $date';
  }

  @override
  String contactReport(String name) {
    return 'الإبلاغ عن $name';
  }

  @override
  String get contactReportReasonHint => 'ما المشكلة';

  @override
  String get contactReportSend => 'إبلاغ';

  @override
  String get contactReportSent => 'أُرسل البلاغ إلى فريق Pokou.';

  @override
  String get honamCity => 'المدينة';

  @override
  String get honamOtherCity => 'مدينة أخرى';

  @override
  String get honamYourCity => 'مدينتك';

  @override
  String get honamNotServed =>
      'لا يوصّل Honam بعد إلى هذه المدينة. سجّل وسنخبرك عند الافتتاح.';

  @override
  String get honamJoinWaitlist => 'سجّلني في قائمة الانتظار';

  @override
  String honamWaitlistDone(String city) {
    return 'مسجّل لـ$city';
  }

  @override
  String get honamWaitlistBody =>
      'سنخبرك فور بدء Honam التوصيل في مدينتك. لا شيء غير ذلك.';

  @override
  String get honamReferralCodeField => 'رمز الإحالة (اختياري)';

  @override
  String get honamReferralTitle => 'ادعُ ساعياً';

  @override
  String honamReferralBody(String rides) {
    return '$rides توصيلات مجانية عند أول توصيل لمن دعوته.';
  }

  @override
  String get honamReferralShare => 'شارك رمزي';

  @override
  String honamReferralMessage(String code) {
    return 'وصّل لـHonam مع Pokou: استخدم رمز الإحالة $code في وضع الساعي.';
  }

  @override
  String honamReferralCount(String count) {
    return 'المدعوون: $count';
  }

  @override
  String get honamTrialEnded => 'انتهت فترتك التجريبية';

  @override
  String honamRecommendedPack(String pack) {
    return 'بحسب توصيلاتك هذا الشهر، تكفيك باقة $pack.';
  }

  @override
  String get honamNavigate => 'المسار في تطبيق الخرائط';

  @override
  String get honamLocationShared =>
      'تُشارك موقعك كل 15 ثانية أثناء التوصيل، ولا تُشارك بعده.';

  @override
  String get honamLocationDenied => 'اسمح بتحديد الموقع ليتابع المريض التوصيل.';

  @override
  String get honamCourier => 'الساعي';

  @override
  String honamTrackingTitle(String name) {
    return '$name في الطريق';
  }

  @override
  String get honamTrackingWaiting => 'لم يصل الموقع بعد.';

  @override
  String honamTrackingDistance(String km) {
    return 'على بعد $km كم منك';
  }

  @override
  String honamTrackingUpdated(String minutes) {
    return 'حُدّث منذ $minutes دقيقة';
  }

  @override
  String get honamTrackingStale => 'الموقع غير محدّث';

  @override
  String get honamTrackingShowMap => 'اعرض على الخريطة';

  @override
  String get honamTrackingMapDataSaver => 'اعرض على الخريطة (يستهلك البيانات)';

  @override
  String get assimeFavoritesAlerts => 'المفضلة والتنبيهات';

  @override
  String get assimeFavorites => 'المفضلة';

  @override
  String get assimeAlerts => 'التنبيهات';

  @override
  String get assimeNoFavorites => 'لا مفضلات';

  @override
  String get assimeFavoritesHint => 'المس القلب في الإعلان لتحتفظ به هنا.';

  @override
  String get assimeAddFavorite => 'أضف إلى المفضلة';

  @override
  String get assimeRemoveFavorite => 'أزل من المفضلة';

  @override
  String get assimeNewAlert => 'تنبيه جديد';

  @override
  String get assimeAlertQuery => 'ما تبحث عنه';

  @override
  String get assimeAlertMaxPrice => 'أقصى سعر (اختياري)';

  @override
  String get assimeAlertNote =>
      'سنخبرك عند ظهور إعلان مطابق. لا يقرأ التنبيه سوى الإعلانات، ولا يقرأ رسائلك أبداً.';

  @override
  String get assimeNoAlerts => 'لا تنبيهات حالياً.';

  @override
  String assimeAlertUpTo(String price) {
    return 'حتى $price فرنك';
  }

  @override
  String assimeAlertMatches(String count) {
    return '$count إعلان موجود';
  }

  @override
  String get assimeSponsored => 'مُموَّل';

  @override
  String get assimeWhyTitle => 'لماذا أرى هذا';

  @override
  String get assimeWhyNotSponsored => 'لم يعد هذا الإعلان مُروَّجاً.';

  @override
  String get assimeReportTitle => 'حصيلة الترويج';

  @override
  String get assimeReportEmpty => 'لا ترويج لهذا الإعلان بعد.';

  @override
  String assimeReportPeriod(String days, String start, String end) {
    return '$days أيام · من $start إلى $end';
  }

  @override
  String assimeReportImpressions(String count) {
    return 'ظهر أعلى النتائج: $count مرة';
  }

  @override
  String assimeReportStatusViews(String count) {
    return 'شوهد في الحالات: $count مرة';
  }

  @override
  String assimeReportContacts(String count) {
    return 'أشخاص تواصلوا معك: $count';
  }

  @override
  String get assimeStatusPending => 'مكان في الحالات: قيد مراجعة الإشراف';

  @override
  String get assimeStatusRejected => 'رفض الإشراف المكان في الحالات';

  @override
  String get koryKindTontine => 'تونتين';

  @override
  String get koryFieldStake => 'مساهمة كل عضو في الدورة (فرنك)';

  @override
  String get koryRotation => 'ترتيب الدورات';

  @override
  String get koryRotationHint =>
      'اسحب للترتيب. يُثبَّت الترتيب عند الفتح ولا يتغير.';

  @override
  String get koryRemoveFromRotation => 'أزل من التونتين';

  @override
  String get koryNeedRotation => 'يحتاج التونتين إلى مشاركَين على الأقل.';

  @override
  String get koryTontineNote =>
      'في كل دورة، يرسل كل عضو مساهمته إلى حساب Mobile Money الخاص بالمستفيد، الذي يؤكد ما استلمه. لا يلمس Pokou المال أبداً.';

  @override
  String get koryRounds => 'الدورات';

  @override
  String koryRoundNumber(String number) {
    return 'الدورة $number';
  }

  @override
  String koryRoundConfirmed(String confirmed, String expected) {
    return '$confirmed مؤكَّد من $expected';
  }

  @override
  String get koryNextRound => 'انتقل إلى الدورة التالية';

  @override
  String get koryNextRoundBody =>
      'تنتهي الدورة الحالية. تبقى المساهمات المعلنة بانتظار تأكيد مستفيدها.';

  @override
  String get koryLastRoundBody =>
      'كانت هذه الدورة الأخيرة: سيُغلق التونتين. يبقى السجل متاحاً.';

  @override
  String get welcomeStart => 'ابدأ';

  @override
  String get authAcceptAndContinue => 'الموافقة والمتابعة';

  @override
  String get authAcceptNotice =>
      'بلمس «الموافقة والمتابعة»، فإنك توافق على شروط الاستخدام وسياسة الخصوصية، وتقرّ بأنك بالغ السن المطلوب.';

  @override
  String get deleteAccountTitle => 'حذف حسابي';

  @override
  String get deleteAccountWarning => 'هذا الإجراء نهائي.';

  @override
  String get deleteAccountRemovedTitle => 'ما سيُحذف';

  @override
  String get deleteAccountRemovedProfile =>
      'ملفك الشخصي وصورتك ونسختك الاحتياطية';

  @override
  String get deleteAccountRemovedChats => 'محادثاتك على هذا الهاتف';

  @override
  String get deleteAccountRemovedBadge => 'شارتك، دون استرداد الشهر الجاري';

  @override
  String get deleteAccountKeptTitle => 'ما يبقى';

  @override
  String get deleteAccountKeptMessages =>
      'الرسائل التي استلمها جهات اتصالك بالفعل';

  @override
  String get deleteAccountKeptProof =>
      'سجلات وضع الإثبات لدى المشاركين الآخرين';

  @override
  String get deleteAccountKeptKory => 'سجل صناديق Kory الذي لا يُمحى';

  @override
  String get deleteAccountConfirmLabel => 'أكّد رقمك';

  @override
  String get deleteAccountMismatch => 'هذا الرقم لا يطابق حسابك.';

  @override
  String get deleteAccountFailed => 'فشل الحذف. حاول مرة أخرى.';

  @override
  String get helpTitle => 'المساعدة والدعم';

  @override
  String get helpSearchHint => 'ابحث في المساعدة';

  @override
  String get helpAskBaba => 'اسأل بابا';

  @override
  String get helpAskBabaSub => 'يجيب المساعد الذكي فورًا';

  @override
  String get helpFaqTitle => 'الأسئلة الشائعة';

  @override
  String get helpQMoney => 'هل يتعامل Pokou مع أموالي؟';

  @override
  String get helpAMoney =>
      'لا. تُدفع الصناديق والصيدليات والمندوبون من حساب Mobile Money إلى حساب Mobile Money. لا يحتفظ Pokou بأموالك أبدًا.';

  @override
  String get helpQProof => 'كيف يعمل وضع الإثبات؟';

  @override
  String get helpAProof =>
      'يفعّله حامل شارة Pokou الموثّق، فتبقى الرسائل المحذوفة أو المعدّلة ظاهرة مشطوبة. ويُعرض ذلك دائمًا أعلى المحادثة.';

  @override
  String get helpQSms => 'لا يصلني رمز الرسائل القصيرة';

  @override
  String get helpASms =>
      'تحقق من الرقم والشبكة، ثم انتظر انتهاء العد التنازلي لطلب رمز جديد. لن يطلب منك Pokou هذا الرمز أبدًا، لا برسالة ولا بمكالمة.';

  @override
  String get helpQCourier => 'كيف أنضم إلى Win Pokou؟';

  @override
  String get helpACourier =>
      'في «المزيد»، افتح بطاقة Win Pokou: الهوية والمناطق وحساب Mobile Money والقواعد الذهبية. يفتح Win Pokou مدينةً تلو الأخرى.';

  @override
  String get helpQScam => 'كيف أكتشف عملية احتيال؟';

  @override
  String get helpAScam =>
      'احذر ممن يطلب رمز رسالة قصيرة أو رمزك السري أو دفعًا عاجلًا. Pokou لا يفعل ذلك أبدًا. احظر جهة الاتصال وأبلغ عنها.';

  @override
  String get helpSupport => 'راسل الدعم';

  @override
  String get helpSupportSub => 'الرد داخل التطبيق';

  @override
  String get helpReport => 'الإبلاغ عن مشكلة';

  @override
  String get supportContactIntro =>
      'اطرح سؤالك: يرد عليك فريق Pokou هنا، داخل التطبيق.';

  @override
  String get supportMessageHint => 'رسالتك';

  @override
  String get supportSend => 'إرسال';

  @override
  String get supportSent => 'أُرسلت الرسالة إلى الدعم.';

  @override
  String get supportMyRequests => 'طلباتي';

  @override
  String get supportNoRequests => 'لا توجد طلبات حتى الآن.';

  @override
  String get supportStatusOpen => 'قيد الانتظار';

  @override
  String get supportStatusAnswered => 'تم الرد';

  @override
  String get supportStatusClosed => 'مغلق';

  @override
  String get supportKindQuestion => 'سؤال إلى الدعم';

  @override
  String get supportKindProblem => 'مشكلة مُبلغ عنها';

  @override
  String get supportReplyLabel => 'رد الفريق';

  @override
  String supportSentOn(String date) {
    return 'أُرسل في $date';
  }

  @override
  String get supportTooShort => 'اكتب 10 أحرف على الأقل.';

  @override
  String get supportTooMany =>
      'لقد أرسلت عدة طلبات بالفعل. الفريق يعمل عليها: حاول لاحقًا.';

  @override
  String get supportFailed => 'تعذّر الإرسال. تحقق من اتصالك وحاول مجددًا.';

  @override
  String get supportLoadFailed => 'تعذّر تحميل طلباتك.';

  @override
  String get supportProblemIntro =>
      'أخبرنا بما لا يعمل: سيتولى فريق Pokou الأمر.';

  @override
  String get supportCategoryLabel => 'الفئة';

  @override
  String get supportCategoryAccount => 'الحساب وتسجيل الدخول';

  @override
  String get supportCategoryMessages => 'الرسائل';

  @override
  String get supportCategoryCalls => 'المكالمات';

  @override
  String get supportCategoryNotifications => 'الإشعارات';

  @override
  String get supportCategoryCrash => 'التطبيق يُغلق أو يتجمد';

  @override
  String get supportCategoryOther => 'أخرى';

  @override
  String get supportDescriptionLabel => 'الوصف';

  @override
  String get supportDescriptionHint => 'ماذا حدث؟ وماذا كنت تتوقع؟';

  @override
  String get supportScreenshotAdd => 'إضافة لقطة شاشة';

  @override
  String get supportScreenshotOptional => 'اختياري';

  @override
  String get supportScreenshotRemove => 'إزالة';

  @override
  String get supportDiagnosticsNote =>
      'يُرفق إصدار التطبيق ونظام هاتفك فقط، لا شيء غير ذلك. تبقى رسائلك مشفّرة: لا يراها الفريق.';

  @override
  String get supportProblemSentTitle => 'شكرًا، تم الإرسال';

  @override
  String get supportProblemSentBody =>
      'سيطّلع فريق Pokou على بلاغك. يمكنك متابعته في «مراسلة الدعم».';

  @override
  String get supportDone => 'تم';

  @override
  String get helpNoResult => 'لا يوجد سؤال مطابق. اسأل بابا.';

  @override
  String get aboutTitle => 'حول Pokou';

  @override
  String aboutVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get aboutTagline => 'التطبيق الشامل الأفريقي';

  @override
  String get aboutIntro =>
      'يجمع Pokou محادثاتك ومجتمعك وخدماتك اليومية في تطبيق واحد. يمكنك الدردشة، والمساهمة الجماعية، وتوصيل الأدوية، والشراء أو البيع بالقرب منك.\n\nوُلد Pokou من ثقافاتنا الأفريقية وصُنع لجميع شعوب العالم. إنه للجميع.';

  @override
  String get aboutNamesTitle => 'معنى أسمائنا';

  @override
  String get aboutPokou => 'اسم من لغة الباولي';

  @override
  String get aboutKory => 'صدفة الودع';

  @override
  String get aboutHonam => '«ساعدني» بلغة الإيوي';

  @override
  String get aboutAssime => '«في السوق» بلغة الإيوي';

  @override
  String get aboutKimia => '«السلام» بلغة اللينغالا';

  @override
  String get aboutKomi => 'تعني بلغة الإيوي المولودين يوم السبت.';

  @override
  String get aboutNanaOhene =>
      'تُنطق «نانا أوهيني» بلغة الأكان (غانا)، وتعني «الجد، الحكيم»';

  @override
  String get aboutNanaOhemaa => 'تعني «الملكة الأم، الجدة، السلف»';

  @override
  String get aboutNana => 'لقب ملكي يعني «سموّكم».';

  @override
  String get aboutWetri => '«شهر» بلغة الإيوي';

  @override
  String get aboutEpe => '«سنة» بلغة الإيوي';

  @override
  String get aboutNextNames =>
      'ستحمل خدماتنا القادمة أيضًا أسماءً من لغات أفريقية.';

  @override
  String get aboutCommitmentTitle => 'التزامنا';

  @override
  String get aboutCommitmentBody =>
      'Pokou منظومة خدمات رقمية تديرها P & ASSOCIÉS.\n\nلا يُصدر Pokou نقودًا إلكترونية، ولا يدير حسابات دفع، ولا يحتفظ بأي أموال. تتم مدفوعاتك مباشرة من حساب Mobile Money الخاص بك عبر مزودي خدمات دفع مرخّصين.\n\nلا تبيع HONAM الأدوية. بل تسهّل إرسال وصفاتك الطبية وتنظيم التوصيل، تحت مسؤولية الصيدلي.';

  @override
  String get aboutContactTitle => 'اتصل بنا';

  @override
  String get aboutContactSupport => 'خدمة العملاء';

  @override
  String get aboutContactGeneral => 'التواصل';

  @override
  String get aboutContactPrivacy => 'حماية البيانات';

  @override
  String get aboutContactPhone => 'الهاتف وPokou';

  @override
  String get aboutLicenses => 'تراخيص البرمجيات الحرة';

  @override
  String get legalEssentials => 'الأساسيات';

  @override
  String get legalFullText => 'النص الكامل';

  @override
  String get termsE1 =>
      'لا يتعامل Pokou مع الأموال أبدًا: تُدفع الصناديق والصيدليات والمندوبون من حساب Mobile Money إلى حساب Mobile Money.';

  @override
  String get termsE2 =>
      'يحتفظ وضع الإثبات بأثر الرسائل المحذوفة، ويُعرض ذلك دائمًا.';

  @override
  String get termsE3 => 'Honam ليس خدمة طوارئ.';

  @override
  String get termsE4 => 'يمكن إلغاء الشارات المدفوعة في أي وقت.';

  @override
  String get privacyE1 => 'لا يُعرض رقمك أبدًا على بائع أو مندوب.';

  @override
  String get privacyE2 =>
      'لا يقرأ Pokou رسائلك. البلاغ يرسل آخر 5 رسائل فقط إلى الدعم.';

  @override
  String get privacyE3 => 'لا يُحتفظ بموقع المندوب بعد التسليم.';

  @override
  String get privacyE4 =>
      'تُستهدف الإعلانات الممولة حسب المدينة، وليس أبدًا من رسائلك.';

  @override
  String get languageNote =>
      'لغة التطبيق لا تغيّر لغة رسائلك. تبقى أسماء Pokou وKory وHonam وAssimé كما هي في كل اللغات.';

  @override
  String get securityPinWarning =>
      'لن يطلب منك Pokou أبدًا رمزك السري ولا رمز الرسائل القصيرة، لا برسالة ولا بمكالمة.';

  @override
  String get statusReplyPrivate => 'يصل ردك بشكل خاص، في محادثتكما الثنائية.';

  @override
  String get statusViewersNote =>
      'أنت وحدك ترى هذه القائمة. تصل الردود بشكل خاص في محادثاتك.';

  @override
  String get statusWhoSees => 'من يرى حالاتي';

  @override
  String get attachCompressNote =>
      'تُضغط الصور ومقاطع الفيديو قبل الإرسال لتوفير بياناتك.';

  @override
  String get otpTitle => 'أدخل الرمز';

  @override
  String get pinForgot => 'نسيت الرمز السري؟';

  @override
  String get pinTitle => 'رمزك السري';

  @override
  String statusReplyHint(String name) {
    return 'الرد على $name…';
  }

  @override
  String get statusReplyQuote => '↩ ردًا على حالتك';

  @override
  String get statusReplySent => 'تم إرسال الرد بشكل خاص.';

  @override
  String get changeNumberTitle => 'تغيير الرقم';

  @override
  String get changeNumberOld => 'الرقم القديم';

  @override
  String get changeNumberNew => 'الرقم الجديد';

  @override
  String get changeNumberNotify => 'إبلاغ جهات اتصالي';

  @override
  String get changeNumberNotifyAll => 'كل جهات اتصالي';

  @override
  String get changeNumberNotifyChatted => 'من تحدثت معهم';

  @override
  String get changeNumberNotifyNone => 'لا أحد';

  @override
  String get changeNumberNotifyNoneSub => 'تُبلَّغ مجموعاتك دائمًا';

  @override
  String get changeNumberInfo =>
      'يتبعك حسابك ومحادثاتك وشارة Pokou الموثّقة وصناديق Kory. يُرسل رمز إلى الرقم الجديد.';

  @override
  String get changeNumberKoryWarning =>
      'إذا كنت جامع صندوق، فلن يتغير رقم الجمع تلقائيًا: عدّله في Kory وسيُبلَّغ الأعضاء.';

  @override
  String get changeNumberSendCode => 'إرسال الرمز';

  @override
  String get changeNumberCodeLabel => 'الرمز المستلم بالرسائل القصيرة';

  @override
  String get changeNumberConfirm => 'تأكيد التغيير';

  @override
  String get changeNumberDone => 'تم تغيير رقمك.';

  @override
  String get pinForgotIntro => 'من دون رمز PIN، تستعيد حسابك هكذا:';

  @override
  String get pinForgotWait => 'الانتظار 7 أيام';

  @override
  String get pinForgotWaitSub =>
      'بعدها تسجّل الدخول دون رمز سري برمز الرسائل القصيرة، شرط الاحتفاظ برقمك';

  @override
  String get pinForgotWarning =>
      'تمنع مهلة 7 أيام من سرق شريحتك من الاستيلاء على حسابك فورًا.';

  @override
  String get pinForgotMeanwhile =>
      'أثناء الانتظار، تظل جهات اتصالك تراك ورسائلك بانتظارك.';

  @override
  String get pinForgotContinue => 'متابعة';

  @override
  String pinForgotScheduled(String date) {
    return 'تم. ابتداءً من $date سيكفي رمز الرسائل القصيرة لتسجيل الدخول.';
  }

  @override
  String get groupDelete => 'حذف المجموعة';

  @override
  String groupDeleteTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String get groupDeleteBody =>
      'تختفي المجموعة لدى جميع أعضائها مع رسائلها. هذا الإجراء نهائي.';

  @override
  String get groupDeleteFailed => 'تعذّر الحذف — حاول مرة أخرى.';

  @override
  String get groupManageTitle => 'إدارة المجموعة';

  @override
  String get groupManageSubtitle => 'الأذونات، الأعضاء الجدد، الرسائل المؤقتة';

  @override
  String get groupPermissions => 'الأذونات';

  @override
  String get groupEditInfoSetting => 'تعديل الاسم والصورة';

  @override
  String get groupSendSetting => 'إرسال الرسائل';

  @override
  String get groupApproveSetting => 'الموافقة على الأعضاء الجدد';

  @override
  String get groupApproveSettingSub => 'يوافق مشرف على كل انضمام عبر الرابط';

  @override
  String get groupAllMembers => 'جميع الأعضاء';

  @override
  String get groupDisappearing => 'الرسائل المؤقتة';

  @override
  String get groupDisappearingOff => 'معطّلة';

  @override
  String get groupDisappearing24h => '24 ساعة';

  @override
  String get groupDisappearing7d => '7 أيام';

  @override
  String get groupDisappearing90d => '90 يومًا';

  @override
  String get groupJoinRequests => 'طلبات الانضمام';

  @override
  String get groupNoJoinRequest => 'لا توجد طلبات معلّقة.';

  @override
  String get groupApprove => 'قبول';

  @override
  String get groupReject => 'رفض';

  @override
  String get groupJoinPending =>
      'تم إرسال الطلب: يجب أن يوافق مشرف على انضمامك.';

  @override
  String get groupSettingsSaveFailed => 'لم يُحفظ الإعداد — حاول مجددًا.';

  @override
  String get groupLeaveKoryNote =>
      'مغادرة المجموعة لا تحذف الصندوق الجاري: تبقى مساهماتك في سجل Kory.';

  @override
  String get messageWaiting => 'بانتظار هذه الرسالة…';

  @override
  String get messageUnavailable => 'لم تعد هذه الرسالة متاحة';

  @override
  String get messageWaitingTitle => 'في انتظار هذه الرسالة';

  @override
  String get messageWaitingHelp =>
      'هذه الرسالة مشفّرة من طرف إلى طرف ولم يتمكن هاتفك من فتحها، مثلًا بعد إعادة التثبيت. طلب Pokou من المرسل إعادة إرسالها: ستظهر بمجرد اتصال هاتفه بالإنترنت.';

  @override
  String get messageUnavailableHelp =>
      'لم يعد بإمكان المرسل إعادة إرسال هذه الرسالة: لم تعد على هاتفه، أو لم تكن بعد في المجموعة عند كتابتها. يمكنك أن تطلب منه كتابتها من جديد.';

  @override
  String get messageWaitingRetry => 'اطلب مجددًا';

  @override
  String get callWaitingNotice =>
      'أنت في مكالمة بالفعل. الرفض يبقيها؛ القبول ينهيها.';

  @override
  String get callEndAndAccept => 'إنهاء وقبول';

  @override
  String get koryOverline => 'ادخار تضامني';

  @override
  String koryActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نشطة',
      one: '1 نشطة',
    );
    return '$_temp0';
  }

  @override
  String get searchIntro => 'ابحث في رسائلك والقنوات وإعلانات Assimé.';

  @override
  String get searchRecent => 'عمليات البحث الأخيرة';

  @override
  String get homeTagline => 'كل ما يهمّ، في مكان واحد.';

  @override
  String get homeWhatToDo => 'ماذا تريد أن تفعل؟';

  @override
  String get homeInProgress => 'قيد التنفيذ';

  @override
  String get homeKoryPitch =>
      'اجمعوا المال معًا لمشروع أو مناسبة أو جمعية ادخار.';

  @override
  String get homeHonamPitch => 'أرسل وصفتك واحصل على عروض الصيدليات القريبة.';

  @override
  String get homeAssimeTitle => 'Assimé';

  @override
  String get homeAssimeSubtitle => 'إعلانات مبوبة';

  @override
  String get homeAssimePitch => 'اشترِ وبِع بالقرب منك بكل ثقة.';

  @override
  String get homeAssimeCta => 'تصفح الإعلانات';

  @override
  String get koryPledgeTitle => 'أتعهّد';

  @override
  String koryPledgeSubtitleDue(Object date, Object title) {
    return '$title · الإغلاق في $date';
  }

  @override
  String get koryPledgeStart => 'المبلغ الأولي';

  @override
  String get koryPledgeDailyToggle => 'إضافة مبلغ يومي';

  @override
  String get koryPledgeDailyToggleSub => 'يُضاف كل يوم إلى تعهّدك حتى الإغلاق';

  @override
  String get koryPledgePerDay => 'المبلغ في اليوم';

  @override
  String get koryPledgeStartRow => 'البداية';

  @override
  String koryPledgeDailyRow(Object amount, Object days) {
    return '$amount × $days يوم';
  }

  @override
  String koryPledgeTotalAt(Object date) {
    return 'إجمالي التعهّد حتى $date';
  }

  @override
  String get koryPledgeEditableNotice =>
      'يمكنك تعديل تعهّدك لمدة 8 ساعات. بعدها يصبح نهائيًا: يُسجَّل في السجل ويراه الجامع.';

  @override
  String get koryPledgeConfirm => 'تأكيد تعهّدي';

  @override
  String get koryPledgeNeedDue => 'يتطلّب المبلغ اليومي تاريخ انتهاء.';

  @override
  String get koryMyPledgeTitle => 'تعهّدي';

  @override
  String koryEditableFor(Object duration) {
    return 'قابل للتعديل لمدة $duration';
  }

  @override
  String koryFirmToday(Object time) {
    return 'يصبح نهائيًا اليوم الساعة $time';
  }

  @override
  String koryFirmOn(Object date, Object time) {
    return 'يصبح نهائيًا في $date الساعة $time';
  }

  @override
  String get koryDailyRow => 'المبلغ اليومي';

  @override
  String koryPerDay(Object amount) {
    return '$amount في اليوم';
  }

  @override
  String get koryPledgeEdit => 'تعديل تعهّدي';

  @override
  String get koryTimelineSaved => 'تم تسجيل التعهّد';

  @override
  String get koryTimelineEditable => 'قابل للتعديل لمدة 8 ساعات';

  @override
  String koryTimelineUntil(Object time) {
    return 'حتى $time · لا يراه الجامع بعد';
  }

  @override
  String get koryTimelineFirm => 'تعهّد نهائي';

  @override
  String get koryTimelineFirmSub => 'مسجَّل في السجل ومرئي للجامع';

  @override
  String get koryPayNowOrLater =>
      'يمكنك الدفع الآن أو انتظار الإغلاق: سيذكّرك Pokou بما تبقّى للدفع.';

  @override
  String get koryPayNow => 'ادفع الآن';

  @override
  String koryFirmSince(Object date) {
    return 'نهائي منذ $date';
  }

  @override
  String get koryPaidConfirmed => 'مدفوع ومؤكَّد';

  @override
  String get koryRemainingToPay => 'المتبقّي للدفع';

  @override
  String koryNextDailyAdd(Object amount) {
    return 'الإضافة اليومية التالية: غدًا، +$amount';
  }

  @override
  String get koryFirmNotice =>
      'لا يمكن تعديل التعهّد النهائي. في حال طارئ، راسل الجامع: هو وحده يستطيع إلغاءه، ويُسجَّل ذلك في السجل.';

  @override
  String koryPayAmount(Object amount) {
    return 'ادفع $amount';
  }

  @override
  String koryWriteTo(Object name) {
    return 'راسل $name';
  }

  @override
  String koryMyPledgeTotal(Object amount) {
    return 'المتعهَّد به: $amount';
  }

  @override
  String get koryContestedTitle => 'مساهمة متنازَع عليها';

  @override
  String koryContestedHead(Object name) {
    return 'لم يجد $name تحويلك';
  }

  @override
  String koryContestedDeclared(Object amount, Object time) {
    return '$amount مصرَّح بها الساعة $time';
  }

  @override
  String koryContestedReason(Object reason) {
    return 'السبب: «$reason»';
  }

  @override
  String get koryCheckReference => 'تحقّق من المرجع';

  @override
  String get koryAddSmsCapture => 'أضف لقطة من الرسالة القصيرة';

  @override
  String get koryContestedOperatorNotice =>
      'إذا أرسلتَ إلى رقم آخر، فلا يستطيع استرجاع المال إلا مشغّلك: فهو لا يمرّ أبدًا عبر Pokou.';

  @override
  String get koryResubmitted => 'أُعيد إرساله إلى الجامع للتحقّق مجددًا.';

  @override
  String get koryRejectReasonTitle => 'لماذا لم تستلمه؟';

  @override
  String get koryRejectReasonHint =>
      'مثال: لم يصل شيء إلى حسابي على Mobile Money في ذلك الوقت.';

  @override
  String get koryFinishTitle => 'نهاية الجمع';

  @override
  String koryFinishSubtitle(Object title) {
    return '$title · عرض الجامع';
  }

  @override
  String get koryFinishDueNotice =>
      'وصل تاريخ الانتهاء: الأمر لك للإغلاق أو التمديد.';

  @override
  String get koryEngaged => 'المتعهَّد به';

  @override
  String koryParticipantsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشاركين',
      one: 'مشارك واحد',
    );
    return '$_temp0';
  }

  @override
  String get koryConfirmedLabel => 'مؤكَّد';

  @override
  String koryOnGoal(Object amount) {
    return 'من $amount';
  }

  @override
  String get koryToConfirmLabel => 'بانتظار التأكيد';

  @override
  String koryDeclarationsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تصريحات',
      one: 'تصريح واحد',
    );
    return '$_temp0';
  }

  @override
  String get koryWhatDoYouDo => 'ماذا ستفعل؟';

  @override
  String get koryCloseCollect => 'إغلاق الجمع';

  @override
  String get koryCloseCollectSub =>
      'يتلقّى كل واحد ما تبقّى عليه دفعه، ورابط حسابه على Mobile Money';

  @override
  String get koryExtend => 'تمديد';

  @override
  String koryExtendSub(Object date) {
    return 'تاريخ الانتهاء الجديد: $date · تبقى التعهّدات نهائية';
  }

  @override
  String get koryFinishJournalNote =>
      'يُبلَّغ المشاركون بإشعار. يحتفظ السجل بالتاريخ وباختيارك.';

  @override
  String koryCloseAndNotify(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إغلاق وإبلاغ $count مشاركين',
      one: 'إغلاق وإبلاغ المشارك',
    );
    return '$_temp0';
  }

  @override
  String koryExtendTo(Object date) {
    return 'تمديد حتى $date';
  }

  @override
  String get koryFinishCta => 'إغلاق أو تمديد';

  @override
  String get koryClosedTitle => 'تم إغلاق الجمع';

  @override
  String koryClosedSubtitle(Object title) {
    return '$title · عرض المشارك';
  }

  @override
  String koryClosedBody(Object date, Object name) {
    return 'أغلق $name الجمع في $date. يتبقّى عليك دفع بقية تعهّدك.';
  }

  @override
  String get koryAlreadyConfirmed => 'مؤكَّد مسبقًا';

  @override
  String get koryToPay => 'للدفع';

  @override
  String get korySendTo => 'أرسل إلى';

  @override
  String koryReferenceToGive(Object reference) {
    return 'المرجع الذي يجب ذكره $reference';
  }

  @override
  String get koryCopyReference => 'نسخ المرجع';

  @override
  String koryPayFromWallet(Object amount) {
    return 'ادفع $amount من حسابي على Mobile Money';
  }

  @override
  String get koryAlreadySent => 'لقد أرسلت بالفعل';

  @override
  String get notifCenterTitle => 'الإشعارات';

  @override
  String get notifReadAll => 'قراءة الكل';

  @override
  String get notifToday => 'اليوم';

  @override
  String get notifYesterday => 'أمس';

  @override
  String get notifEarlier => 'في وقت سابق';

  @override
  String get notifMessagesElsewhere =>
      'لا تظهر الرسائل هنا: تبقى في المحادثات.';

  @override
  String get notifEmpty => 'لا توجد إشعارات بعد.';

  @override
  String get notifServiceCertified => 'Pokou المعتمد';

  @override
  String get notifSettings => 'إعدادات الإشعارات';

  @override
  String get certPausedTitle => 'الشارة متوقفة مؤقتًا';

  @override
  String certPausedBody(Object days, Object due, Object since) {
    return 'لم يكتمل دفع $due. شارتك مخفية منذ $since، بعد $days أيام من المهلة.';
  }

  @override
  String get certWhatRemains => 'ما يبقى';

  @override
  String get certRemainsChats => 'محادثاتك وجهات اتصالك';

  @override
  String get certRemainsTraces => 'الآثار التي سجّلها وضع الإثبات';

  @override
  String get certWhatPaused => 'ما هو متوقف';

  @override
  String get certPausedBadge => 'الشارة والاسم الموثَّق';

  @override
  String get certPausedProof => 'وضع الإثبات للرسائل الجديدة والتصدير المؤرَّخ';

  @override
  String get certPausedWallet =>
      'يتم الدفع من حسابك على Mobile Money. إذا كان رصيدك غير كافٍ، اشحنه ثم أعد المحاولة.';

  @override
  String certPausedPay(Object amount) {
    return 'ادفع $amount وأعد إظهار شارتي';
  }

  @override
  String get certChangePlan => 'تغيير الباقة';

  @override
  String get annSoldTitle => 'وضع علامة كمباع';

  @override
  String get annSoldWho => 'لمن بعتَه؟ سيتمكّن هذا الشخص من تقييم المعاملة.';

  @override
  String annSoldDiscussionOf(Object date) {
    return 'محادثة $date';
  }

  @override
  String get annSoldOutside => 'شخص خارج Pokou';

  @override
  String get annSoldOutsideSub => 'لا يمكن تقييم هذا البيع';

  @override
  String get annSoldFinalPrice => 'السعر النهائي';

  @override
  String get annSoldPriceHelp => 'مرئي لك وللمشتري فقط';

  @override
  String get annSoldConfirm => 'تأكيد البيع';

  @override
  String get annSoldBadge => 'مباع';

  @override
  String get annSoldDone => 'تم تسجيل البيع.';

  @override
  String get annRateTitle => 'قيّم المعاملة';

  @override
  String get annRateHow => 'كيف كانت معاملتك؟';

  @override
  String get annRate1 => 'مخيّب';

  @override
  String get annRate2 => 'متوسط';

  @override
  String get annRate3 => 'جيد';

  @override
  String get annRate4 => 'جيد جدًا';

  @override
  String get annRate5 => 'ممتاز';

  @override
  String annRateStars(Object count) {
    return '$count نجوم من 5';
  }

  @override
  String get annRateWentWell => 'ما سار على ما يرام';

  @override
  String get annTagAsDescribed => 'مطابق للإعلان';

  @override
  String get annTagPunctual => 'في الموعد';

  @override
  String get annTagFairPrice => 'السعر محترم';

  @override
  String get annTagFriendly => 'لطيف';

  @override
  String get annTagCommunication => 'تواصل جيد';

  @override
  String get annRateComment => 'رأيك (اختياري)';

  @override
  String get annRateNotice =>
      'يظهر رأيك باسمك الأول والحرف الأول من اسم عائلتك. لا يمكن تقييم إلا بيع أكّده البائع، ومرة واحدة فقط.';

  @override
  String get annRatePublish => 'نشر رأيي';

  @override
  String get annRatePublished => 'شكرًا، تم نشر رأيك.';

  @override
  String get annRateAlready => 'لقد قيّمتَ هذا البيع بالفعل.';

  @override
  String annRateSubtitle(Object product, Object seller) {
    return '$seller · $product';
  }

  @override
  String get backupTitle => 'النسخ الاحتياطي';

  @override
  String get backupWhere => 'Pokou، مشفّرة على هاتفك';

  @override
  String get backupLast => 'آخر نسخة';

  @override
  String get backupContent => 'المحتوى';

  @override
  String backupContentValue(num count, Object size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محادثات',
      one: 'محادثة واحدة',
    );
    return '$_temp0 · $size';
  }

  @override
  String get backupNever => 'أبدًا';

  @override
  String get backupExplain =>
      'تُشفَّر محادثاتك على هذا الهاتف بكلمة مرورك قبل إرسالها. بدونها لا يستطيع أحد قراءتها، ولا حتى Pokou: احتفظ بها جيدًا.';

  @override
  String get backupSetPassword => 'اختر كلمة مرور';

  @override
  String get backupChangePassword => 'تغيير كلمة المرور';

  @override
  String get backupPasswordLabel => 'كلمة مرور النسخة';

  @override
  String get backupPasswordConfirm => 'أكّد كلمة المرور';

  @override
  String get backupPasswordTooShort => '8 أحرف على الأقل.';

  @override
  String get backupPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get backupNow => 'انسخ الآن';

  @override
  String get backupDone => 'اكتمل النسخ.';

  @override
  String get backupDaily => 'تُنشأ نسخة كل يوم عند فتح Pokou.';

  @override
  String get backupDelete => 'حذف النسخة';

  @override
  String get backupFailed => 'لم يكتمل النسخ. أعد المحاولة.';

  @override
  String welcomeBackBaba(Object name) {
    return 'مرحبًا بعودتك يا $name! وجدتُ حسابك ونسختك الاحتياطية. مجموعاتك وصناديق Kory وشارتك تتبعك.';
  }

  @override
  String get welcomeBackOrder =>
      'المحادثات وحالة وضع الإثبات أولًا؛ ثم الصور ومقاطع الفيديو عبر الواي فاي.';

  @override
  String get welcomeBackOldPhone => 'سيتم فصل هاتفك القديم.';

  @override
  String get welcomeBackRestore => 'استعادة';

  @override
  String get welcomeBackSkip => 'المتابعة دون استعادة';

  @override
  String get restoreWrongPassword => 'كلمة المرور هذه لا تطابق النسخة.';

  @override
  String get restoreCardTitle => 'استعادة محادثاتك';

  @override
  String restoreCardBody(Object done, Object total) {
    return '$done من $total محادثة. الصور ومقاطع الفيديو لاحقًا عبر الواي فاي.';
  }

  @override
  String get restoreDone => 'عادت محادثاتك.';

  @override
  String get koryParticipantsTitle => 'المشاركون';

  @override
  String koryStepOf(Object step, Object title, Object total) {
    return '$title · الخطوة $step من $total';
  }

  @override
  String get koryLastName => 'اسم العائلة';

  @override
  String get koryFirstName => 'الاسم الأول';

  @override
  String get koryPhoneField => 'الرقم';

  @override
  String get koryAddParticipant => 'إضافة';

  @override
  String koryAddedCount(Object count) {
    return 'المضافون · $count';
  }

  @override
  String get koryFromContacts => 'من جهات اتصالي';

  @override
  String get koryOnPokou => 'على Pokou';

  @override
  String get koryInvitedChip => 'مدعو';

  @override
  String get koryCollectorChip => 'الجامع';

  @override
  String koryRemoveParticipant(Object name) {
    return 'إزالة $name';
  }

  @override
  String get koryInviteNote =>
      'من دون Pokou، يتلقّى الشخص رسالة دعوة قصيرة. يبقى «مدعوًا» حتى يسجّل، ثم يتعهّد مثل الآخرين.';

  @override
  String koryContinueWith(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متابعة مع $count مشاركين',
      one: 'متابعة مع مشارك واحد',
      zero: 'المتابعة دون مشاركين',
    );
    return '$_temp0';
  }

  @override
  String get koryInvalidPhone => 'هذا الرقم غير صالح.';

  @override
  String get storageManage => 'إدارة التخزين';

  @override
  String get storageBigFiles => 'ملفات أكبر من 5 ميغابايت';

  @override
  String get storageAutoDownload => 'التنزيل التلقائي';

  @override
  String get storageOnWifi => 'عبر Wi-Fi';

  @override
  String get autoDownloadNone => 'لا شيء';

  @override
  String get autoDownloadPhotos => 'الصور';

  @override
  String get autoDownloadPhotosVideos => 'الصور ومقاطع الفيديو';

  @override
  String get autoDownloadAll => 'الكل';

  @override
  String get storageCallSaver => 'توفير البيانات أثناء المكالمات';

  @override
  String get storageCallSaverSub => 'جودة أقل ومكالمة أكثر استقرارًا';

  @override
  String storagePokouUses(Object size) {
    return 'Pokou · $size';
  }

  @override
  String get storageOtherDiscussion => 'ملفات أخرى';

  @override
  String get callReconnecting => 'جارٍ إعادة الاتصال…';

  @override
  String get homeSearchEverything => 'ابحث عن جهة اتصال أو خدمة أو إعلان';

  @override
  String get homeBabaTitle => 'تحتاج إلى مساعدة؟';

  @override
  String get homeBabaSub => 'اسأل Baba، وهو يتكفّل بالباقي.';

  @override
  String homeAlertsActive(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تنبيهات نشطة',
      one: 'تنبيه نشط واحد',
    );
    return '$_temp0';
  }

  @override
  String homeSeeAllUnread(Object count) {
    return 'عرض الكل ($count غير مقروءة)';
  }

  @override
  String get homeServicesSub => 'خدمات بسيطة مصمَّمة لحياتك اليومية.';

  @override
  String get homeKoryOverline => 'الصناديق والجمعيات';

  @override
  String get homeHonamOverline => '«ساعدني»';

  @override
  String get homeAssimeOverline => '«في السوق»';

  @override
  String get homeKoryInProgress => 'KORY • صندوق';

  @override
  String get homeHonamInProgress => 'HONAM • صحة';

  @override
  String get homeKoryNoMoney => 'Pokou لا يلمس المال';

  @override
  String get discussionsStatusesNews => 'الحالات والأخبار';

  @override
  String get statusMyStatus => 'حالتي';

  @override
  String get babaAlwaysThere =>
      'دائمًا هنا للترجمة والتلخيص والإجابة عن أسئلتك.';

  @override
  String get koryHeadline => 'Kory · الودعة';

  @override
  String get koryWalletChip => 'من حساب Mobile Money إلى حساب Mobile Money';

  @override
  String get koryNeverTouches =>
      'لا يلمس Pokou مالك أبدًا. تنتقل المساهمات مباشرة من حساب Mobile Money إلى حساب Mobile Money دون وسيط.';

  @override
  String get koryMonthActivity => 'نشاط الشهر';

  @override
  String get backupDestTitle => 'أين يتم النسخ';

  @override
  String get backupDestDrive => 'Google Drive';

  @override
  String get backupDestDriveSub =>
      'على حسابك في Google، في مجلد مخفي لا يقرؤه إلا Pokou';

  @override
  String get backupDestPokou => 'Pokou';

  @override
  String get backupGoogleAccount => 'حساب Google';

  @override
  String get backupChangeAccount => 'تغيير الحساب';

  @override
  String get backupNoAccount => 'لم يتم اختيار حساب';

  @override
  String backupWhereDrive(Object email) {
    return 'Google Drive · $email';
  }

  @override
  String get restoreFindDrive => 'ابحث عن نسختي على Google Drive';

  @override
  String get restoreNoDrive => 'لا توجد نسخة Pokou على حساب Google هذا.';

  @override
  String get restoreWelcomeNoBackup =>
      'مرحبًا بعودتك! إذا نسختَ محادثاتك على Google Drive فاستعدها من هنا.';

  @override
  String get marketPriceInvalid =>
      'هذا السعر غير صالح. اكتب المبلغ فقط، مثلاً 5000.';

  @override
  String get marketPublishFailed =>
      'تعذّر نشر الإعلان. لم يُفقد شيء: تحقق من الاتصال وحاول مجدداً.';

  @override
  String get statusChangeFont => 'تغيير الخط';

  @override
  String get statusChangeBackground => 'تغيير الخلفية';

  @override
  String statusBackgroundNumber(String number) {
    return 'الخلفية $number';
  }

  @override
  String get statusVisible24h =>
      'يظهر لمدة 24 ساعة لجهات الاتصال التي اخترتها.';

  @override
  String homeUnreadSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسائل غير مقروءة',
      one: 'رسالة واحدة غير مقروءة',
    );
    return '$_temp0';
  }

  @override
  String get homeServicesTitle => 'الخدمات';

  @override
  String get homeKoryShort => 'صناديق وجمعيات مشتركة';

  @override
  String get homeHonamShort => 'أدويتك تصلك';

  @override
  String get homeAssimeShort => 'اشترِ وبِع بالقرب منك';

  @override
  String homeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days أيام',
      one: 'يوم واحد',
      zero: 'ينتهي اليوم',
    );
    return '$_temp0';
  }

  @override
  String get emojiNoRecents => 'ستظهر هنا رموزك التعبيرية الأخيرة.';

  @override
  String get emojiSearchHint => 'ابحث عن رمز تعبيري';

  @override
  String get composerBackspace => 'حذف';

  @override
  String get messageCopy => 'نسخ';

  @override
  String get messageCopied => 'تم نسخ الرسالة';

  @override
  String get messageSelectText => 'تحديد النص';

  @override
  String get messageSelectHint =>
      'اضغط مطولاً على كلمة لتحديدها، ثم وسّع التحديد.';

  @override
  String get messageCopyAll => 'نسخ الكل';

  @override
  String get honamUiFilterToReceive => 'قيد الاستلام';

  @override
  String get honamUiFilterCompleted => 'مكتملة';

  @override
  String get honamUiFilterCancelled => 'ملغاة';

  @override
  String honamUiInProgressCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلبًا جاريًا',
      few: '$count طلبات جارية',
      two: 'طلبان جاريان',
      one: 'طلب واحد جارٍ',
    );
    return '$_temp0';
  }

  @override
  String honamUiOrderNo(String id) {
    return 'رقم $id';
  }

  @override
  String get honamUiPrescription => 'وصفة طبية';

  @override
  String get honamUiQuotePending => 'بانتظار عرض السعر';

  @override
  String get honamUiQuotePendingBody => 'لم يرسل الصيدلي عرض السعر بعد.';

  @override
  String honamUiItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتجًا',
      few: '$count منتجات',
      two: 'منتجان اثنان',
      one: 'منتج واحد',
    );
    return '$_temp0';
  }

  @override
  String get honamUiSeeMore => 'عرض المزيد';

  @override
  String get honamUiSeeLess => 'عرض أقل';

  @override
  String get honamUiSeeOrder => 'عرض الطلب';

  @override
  String honamUiDateAt(String date, String time) {
    return '$date الساعة $time';
  }

  @override
  String honamUiSubmittedOn(String date) {
    return 'أُرسل في $date';
  }

  @override
  String honamUiQuotedOn(String date) {
    return 'وصل عرض السعر في $date';
  }

  @override
  String honamUiDeliveredOn(String date) {
    return 'تم التوصيل في $date';
  }

  @override
  String honamUiRejectedOn(String date) {
    return 'رُفض في $date';
  }

  @override
  String honamUiExpiredOn(String date) {
    return 'انتهت صلاحية العرض في $date';
  }

  @override
  String honamUiCancelledOn(String date) {
    return 'أُلغي في $date';
  }

  @override
  String honamUiStepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get honamUiEmptyTitle => 'لا يوجد طلب جارٍ';

  @override
  String get honamUiEmptyBody =>
      'صوّر وصفتك الطبية: ترسل إليك صيدلية قريبة عرض السعر.';

  @override
  String get honamUiEmptyCompleted => 'لا توجد طلبات مكتملة حتى الآن.';

  @override
  String get honamUiEmptyCancelled => 'لا توجد طلبات ملغاة.';

  @override
  String get honamUiOrdersError => 'تعذّر تحميل طلباتك';

  @override
  String get honamUiPharmaciesError => 'تعذّر تحميل الصيدليات';

  @override
  String honamUiKm(String km) {
    return '$km كم';
  }

  @override
  String honamUiCall(String name) {
    return 'اتصل بـ $name';
  }

  @override
  String get honamUiSamu => 'الإسعاف';

  @override
  String get honamUiFire => 'الإطفاء';

  @override
  String get honamUiPolice => 'الشرطة';

  @override
  String get honamUiHeadSubmitted => 'أُرسلت الوصفة';

  @override
  String get honamUiHelpSubmitted =>
      'يجهّز الصيدلي عرض السعر. سنخبرك فور وصوله.';

  @override
  String get honamUiHeadQuoted => 'وصل عرض السعر';

  @override
  String get honamUiHelpQuoted => 'راجع المنتجات والمجموع ثم اقبل العرض.';

  @override
  String get honamUiHeadAccepted => 'ادفع للصيدلية';

  @override
  String get honamUiHelpAccepted =>
      'أرسل المبلغ من حسابك على Mobile Money ثم أكّد الدفع.';

  @override
  String get honamUiHeadPaid => 'الطلب قيد التحضير';

  @override
  String get honamUiHelpPaid =>
      'تجهّز الصيدلية طردك. احتفظ برمز الاستلام في متناول يدك.';

  @override
  String get honamUiHeadReady => 'طردك جاهز';

  @override
  String get honamUiHelpReady => 'مندوب في طريقه لاستلامه من الصيدلية.';

  @override
  String get honamUiHeadInDelivery => 'طلبك في الطريق';

  @override
  String get honamUiHelpInDelivery =>
      'أعطِ الرمز للمندوب فقط عندما يكون الطرد في يدك.';

  @override
  String get honamUiHeadDelivered => 'تم توصيل الطلب!';

  @override
  String get honamUiHelpDelivered => 'شكرًا لطلبك عبر Honam. اعتنِ بنفسك.';

  @override
  String get honamUiHeadRejected => 'رُفضت الوصفة';

  @override
  String get honamUiHelpRejected => 'يمكنك إرسالها إلى صيدلية أخرى.';

  @override
  String get honamUiHeadExpired => 'انتهت صلاحية العرض';

  @override
  String get honamUiHelpExpired =>
      'لم يُقبل العرض في الوقت المحدد. يمكنك إرسال وصفتك من جديد.';

  @override
  String get honamUiHeadCancelled => 'أُلغي الطلب';

  @override
  String get honamUiHelpCancelled => 'لن يُستكمل هذا الطلب.';

  @override
  String get honamUiDeliveryInfo => 'تتبّع التوصيل';

  @override
  String get honamUiNoSteps => 'لا توجد مراحل مسجّلة حتى الآن.';

  @override
  String get honamUiItemsTitle => 'منتجات الطلب';

  @override
  String get honamUiOrderId => 'رقم الطلب';

  @override
  String get honamUiCopy => 'نسخ';

  @override
  String get honamUiOrderIdCopied => 'تم نسخ رقم الطلب';

  @override
  String get honamUiOrderTime => 'تاريخ الطلب';

  @override
  String get honamUiQuoteTime => 'استلام عرض السعر';

  @override
  String get honamUiPaymentTime => 'تأكيد الدفع';

  @override
  String get honamUiShipTime => 'انطلاق المندوب';

  @override
  String get honamUiDeliveredTime => 'تسليم الطرد';

  @override
  String get honamUiClosedTime => 'إغلاق الطلب';

  @override
  String get honamUiPharmacy => 'الصيدلية';

  @override
  String get honamUiCourier => 'المندوب';

  @override
  String get honamUiNoMessages => 'لا توجد رسائل حتى الآن.';

  @override
  String get honamUiTrack => 'تتبّع طلبي';

  @override
  String get honamUiRefundTitle => 'استرداد المبلغ';

  @override
  String honamUiUnitPrice(String price) {
    return '$price للقطعة';
  }

  @override
  String get koryHomeNewPot => 'صندوق جديد';

  @override
  String koryHomeActivePots(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صندوقًا نشطًا',
      few: '$count صناديق نشطة',
      two: 'صندوقان نشطان',
      one: 'صندوق نشط واحد',
      zero: 'لا يوجد صندوق نشط',
    );
    return '$_temp0';
  }

  @override
  String koryHomeCollected(String amount) {
    return 'تم جمع $amount';
  }

  @override
  String get koryHomeSearchHint => 'ابحث عن صندوق';

  @override
  String get koryHomeSearchClear => 'مسح البحث';

  @override
  String get koryHomeFilterAll => 'الكل';

  @override
  String get koryHomeFilterCagnottes => 'الصناديق';

  @override
  String get koryHomeFilterCotisations => 'الاشتراكات';

  @override
  String get koryHomeFilterTontines => 'التونتين';

  @override
  String get koryHomeFilterOpen => 'جارية';

  @override
  String get koryHomeFilterClosed => 'مغلقة';

  @override
  String get koryHomeFeatured => 'في الواجهة';

  @override
  String koryHomeDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بقي $days يومًا',
      few: 'بقيت $days أيام',
      two: 'بقي يومان اثنان',
      one: 'بقي يوم واحد',
      zero: 'اليوم آخر يوم',
    );
    return '$_temp0';
  }

  @override
  String get koryHomeOverdue => 'انتهى الموعد';

  @override
  String get koryHomeContribute => 'ساهِم';

  @override
  String get koryHomeView => 'عرض';

  @override
  String koryHomeRoundOf(String current, String total) {
    return 'الدورة $current من $total';
  }

  @override
  String koryHomeBeneficiary(String name) {
    return 'المستفيد: $name';
  }

  @override
  String get koryHomeNoMatch => 'لا يوجد صندوق مطابق';

  @override
  String get koryHomeNoMatchBody => 'جرّب اسمًا آخر أو أزِل عامل التصفية.';

  @override
  String get koryHomeShowAll => 'عرض الكل';

  @override
  String koryHomePercent(String percent) {
    return '$percent%';
  }

  @override
  String get groupClosedDeleted => 'تم حذف هذه المجموعة.';

  @override
  String get groupClosedRemoved => 'لم تعد عضوًا في هذه المجموعة.';

  @override
  String get statusVideoTooLong =>
      'الفيديو طويل جدًا: 60 ثانية كحد أقصى للحالة.';

  @override
  String get statusVideoLimitHint => 'مقاطع فيديو حتى 60 ثانية';

  @override
  String get homeAdLabel => 'إعلان ممول';

  @override
  String get homeAdCta => 'اكتشف';

  @override
  String get homeBabaHello => 'مرحبًا، أنا بابا.';

  @override
  String get homeBabaCta => 'تحدث إلى بابا';

  @override
  String get koryXAcceptInvite => 'قبول الدعوة';

  @override
  String get koryXAcceptSwap => 'قبول التبادل';

  @override
  String get koryXAccepted => 'مقبول';

  @override
  String koryXAcceptedOf(String accepted, String total) {
    return 'قبلوا: $accepted من أصل $total';
  }

  @override
  String get koryXAcceptedToast => 'تم: أنت الآن عضو في التونتين.';

  @override
  String get koryXAddMemberHint =>
      'إضافة عضو: يساهم ابتداءً من الاستحقاق التالي';

  @override
  String koryXAdminOnly(String title) {
    return '$title · للمسؤول فقط';
  }

  @override
  String koryXAdminWithDeputy(String admin, String deputy) {
    return '$admin · النائب $deputy';
  }

  @override
  String get koryXAdministrator => 'المسؤول';

  @override
  String koryXAllAccepted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل جميع الأعضاء ($count) الدعوة. التونتين مفتوحة.',
      one: 'قبل العضو الدعوة. التونتين مفتوحة.',
    );
    return '$_temp0';
  }

  @override
  String get koryXAllGroupMembers => 'جميع أعضاء المحادثة';

  @override
  String get koryXAllPaid => 'أنت ملتزم: لا يوجد استحقاق للدفع حاليًا.';

  @override
  String get koryXAmount => 'المبلغ';

  @override
  String get koryXAmountHidden => 'مبلغًا مخفيًا';

  @override
  String get koryXAmountLabel => 'المبلغ';

  @override
  String koryXAmountPer(String amount, String period) {
    return '$amount، $period';
  }

  @override
  String koryXAmountTo(String amount, String name) {
    return '$amount إلى $name';
  }

  @override
  String get koryXAmountsLabel => 'المبالغ الفردية';

  @override
  String get koryXApproveSwap => 'اعتماد التبادل';

  @override
  String get koryXBeneficiary => 'المستفيد';

  @override
  String get koryXBeneficiaryField => 'المستفيد (اختياري)';

  @override
  String get koryXCalendar => 'جدول الدورات';

  @override
  String koryXCalendarDay(String day) {
    return 'جدول الدورات · الاستلام يوم $day';
  }

  @override
  String get koryXCalendarUpdated => 'تم اعتماد التبادل: الجدول محدَّث.';

  @override
  String get koryXCancelled => 'ملغى';

  @override
  String get koryXCancelledRounds => 'الدورات الملغاة';

  @override
  String get koryXCaptureAdded => 'تمت إضافة لقطة الرسالة';

  @override
  String get koryXChangeAmount => 'تغيير المبلغ';

  @override
  String get koryXChangeCollector => 'تغيير الجامع';

  @override
  String get koryXChangeCollectorSub => 'عضو في الاشتراك؛ يتم إخطار الجميع';

  @override
  String get koryXCheckAndCreate => 'مراجعة وإنشاء';

  @override
  String get koryXCheckWallet =>
      'تحقّق في تطبيق Mobile Money أو في رسالة المشغّل. كل رد يُسجَّل بتاريخه ووقته في السجل.';

  @override
  String get koryXCheckWalletShort => 'تحقّق من حسابك على Mobile Money ثم أجب';

  @override
  String get koryXChoose => 'اختيار';

  @override
  String get koryXChooseMembers => 'اختيار الأعضاء';

  @override
  String get koryXChooseMembersSub => 'مثلًا، البالغون فقط في المجموعة';

  @override
  String koryXClosesOn(String date) {
    return 'يُغلق في $date';
  }

  @override
  String get koryXClosing => 'تاريخ الإغلاق';

  @override
  String get koryXCoOrganizer => 'منظم مشارك · يؤكد';

  @override
  String get koryXCollectType => 'نوع الجمع';

  @override
  String get koryXCollectorLabel => 'الجامع';

  @override
  String koryXCollectorWallet(String wallet) {
    return 'الجامع · $wallet';
  }

  @override
  String koryXConcernedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الأعضاء المعنيون · $count',
      one: 'العضو المعني · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXConfirmReceipts => 'يؤكدون الاستلام';

  @override
  String koryXConfirmedOf(String done, String total) {
    return 'المؤكدة: $done من أصل $total';
  }

  @override
  String koryXConfirmedOnExpected(String expected) {
    return 'مؤكدة من أصل $expected متوقعة';
  }

  @override
  String koryXConfirmedOnPlanned(String planned) {
    return 'مؤكدة من أصل $planned مقررة';
  }

  @override
  String koryXContestedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معترض عليها',
      one: '1 معترض عليها',
    );
    return '$_temp0';
  }

  @override
  String get koryXContestedThenConfirmed => 'اعتُرض عليها ثم أُكّدت';

  @override
  String get koryXContinue => 'متابعة';

  @override
  String koryXContinueWithMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متابعة مع $count أعضاء',
      one: 'متابعة مع عضو واحد',
    );
    return '$_temp0';
  }

  @override
  String koryXContributeAmount(String amount) {
    return 'المساهمة بـ $amount';
  }

  @override
  String koryXContributionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مساهمات',
      one: 'مساهمة واحدة',
      zero: 'لا توجد مساهمات',
    );
    return '$_temp0';
  }

  @override
  String get koryXCotisationJournal => 'سجل الاشتراك';

  @override
  String get koryXCotisationStopped =>
      'تم إيقاف هذا الاشتراك. يبقى السجل متاحًا.';

  @override
  String get koryXCreateCagnotte => 'إنشاء الصندوق';

  @override
  String get koryXCreateCotisation => 'إنشاء الاشتراك';

  @override
  String get koryXCsvAmount => 'المبلغ (FCFA)';

  @override
  String get koryXCsvDate => 'التاريخ';

  @override
  String get koryXCsvEvent => 'الحدث';

  @override
  String get koryXCsvPerson => 'الشخص';

  @override
  String get koryXCsvReference => 'المرجع';

  @override
  String get koryXCsvStatus => 'الحالة';

  @override
  String get koryXDeclared => 'مُصرَّح بها';

  @override
  String get koryXDeclaredLabel => 'إجمالي المُصرَّح به';

  @override
  String koryXDeclaredUntil(String name) {
    return 'تبقى مساهمتك «مُصرَّحًا بها» حتى يؤكد $name استلامها. ستُبلَّغ فور تأكيدها أو الاعتراض عليها.';
  }

  @override
  String get koryXDeclineConfirm =>
      'لن تكون عضوًا في التونتين. سيتم إخطار المسؤول.';

  @override
  String get koryXDeclineInvite => 'رفض الدعوة';

  @override
  String get koryXDeclinedInvite => 'رفض الدعوة';

  @override
  String get koryXDeputy => 'النائب';

  @override
  String koryXDeputyIs(String name) {
    return 'نائب المسؤول: $name';
  }

  @override
  String koryXDeputyNotice(String name) {
    return 'لـ $name الصلاحيات نفسها التي لديك في التونتين: التذكير، اعتماد تبادل الأشهر، الانتقال إلى الدورة التالية، الحل.';
  }

  @override
  String koryXDialUssd(String operator) {
    return 'طلب رمز USSD لـ $operator';
  }

  @override
  String get koryXDissolve => 'حل التونتين';

  @override
  String get koryXDissolveFinal => 'الحل يوقف التونتين للجميع. هذا نهائي.';

  @override
  String get koryXDissolveNoMoreRounds => 'لن تُستدعى أي دورة بعد الآن.';

  @override
  String koryXDissolveNotified(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يُخطَر الأعضاء ($count) مع ذكر السبب.',
      one: 'يُخطَر العضو مع ذكر السبب.',
    );
    return '$_temp0';
  }

  @override
  String get koryXDissolveSettle =>
      'ما دُفع بين الأعضاء يُسوّى بينكم: لم يلمس Pokou المال أبدًا.';

  @override
  String get koryXDissolved => 'منحلّة';

  @override
  String koryXDissolvedReason(String reason) {
    return 'السبب: «$reason». يبقى السجل والتقرير متاحين.';
  }

  @override
  String get koryXDissolvedTitle => 'تم حل التونتين';

  @override
  String koryXDrawAt(String date, String time) {
    return 'القرعة · $date، $time';
  }

  @override
  String get koryXDrawAtStart => 'قرعة عند البدء';

  @override
  String get koryXDrawAtStartSub => 'تجريها Pokou، مسجّلة، غير قابلة للإعادة';

  @override
  String get koryXDrawLogged => 'قرعة مسجّلة';

  @override
  String koryXDrawnOn(String date) {
    return 'تحدد الترتيب بالقرعة في $date، وهو مسجَّل.';
  }

  @override
  String get koryXDue => 'قادم';

  @override
  String koryXDueOn(String month, String day) {
    return '$month · الاستحقاق في $day';
  }

  @override
  String koryXEach(String amount) {
    return '$amount لكل واحد';
  }

  @override
  String get koryXEditCotisation => 'تعديل الاشتراك أو إيقافه';

  @override
  String get koryXEditCotisationTitle => 'تعديل الاشتراك';

  @override
  String koryXEditNotice(int count, String month) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ما هو مستحق عن $month يبقى مستحقًا، والأشهر السابقة تبقى في السجل. يُخطَر الأعضاء ($count).',
      one:
          'ما هو مستحق عن $month يبقى مستحقًا، والأشهر السابقة تبقى في السجل. يُخطَر العضو.',
    );
    return '$_temp0';
  }

  @override
  String koryXEditableRemaining(String amount) {
    return 'قابل للتعديل · يتبقى $amount للدفع';
  }

  @override
  String get koryXEnd => 'النهاية';

  @override
  String get koryXEveryFortnight => 'كل أسبوعين';

  @override
  String get koryXEveryMonth => 'كل شهر';

  @override
  String get koryXEveryQuarter => 'كل ثلاثة أشهر';

  @override
  String get koryXEveryWeek => 'كل أسبوع';

  @override
  String get koryXEvtClosed => 'تم إغلاق الجمع.';

  @override
  String koryXEvtConfirmed(String reviewer, String amount, String who) {
    return 'أكّد $reviewer مبلغ $amount من $who';
  }

  @override
  String koryXEvtContested(String reviewer, String amount, String who) {
    return 'اعترض $reviewer على $amount من $who';
  }

  @override
  String koryXEvtContestedReason(
    String reviewer,
    String amount,
    String who,
    String reason,
  ) {
    return 'اعترض $reviewer على $amount من $who: «$reason»';
  }

  @override
  String koryXEvtCreated(String name, String kind) {
    return 'أنشأ $name الجمع ($kind)';
  }

  @override
  String koryXEvtDeclared(String who, String amount) {
    return 'صرّح $who بمبلغ $amount';
  }

  @override
  String koryXEvtDeclaredRef(String who, String amount, String ref) {
    return 'صرّح $who بمبلغ $amount · المرجع $ref';
  }

  @override
  String koryXEvtDissolved(String reason) {
    return 'تم حل التونتين: «$reason»';
  }

  @override
  String koryXEvtDrawn(String seal) {
    return 'أجرت Pokou قرعة ترتيب الدورات · البصمة $seal';
  }

  @override
  String koryXEvtExtended(String date) {
    return 'تم تمديد الجمع حتى $date';
  }

  @override
  String get koryXEvtOrderFixed => 'تم تثبيت ترتيب الدورات؛ تبدأ التونتين';

  @override
  String koryXEvtSwap(String a, String b) {
    return 'تبادل $a و$b شهريهما';
  }

  @override
  String get koryXExportCsv => 'تصدير CSV';

  @override
  String get koryXExportPdf => 'تصدير PDF';

  @override
  String get koryXFilterAll => 'الكل';

  @override
  String get koryXFilterConfirmed => 'المؤكدة';

  @override
  String get koryXFilterContested => 'المعترض عليها';

  @override
  String koryXFirmRemaining(String amount) {
    return 'نهائي · يتبقى $amount للدفع';
  }

  @override
  String get koryXFirstDue => 'أول استحقاق';

  @override
  String get koryXFirstRound => 'الدورة الأولى';

  @override
  String get koryXFixOrder => 'أحدد الترتيب بنفسي';

  @override
  String get koryXFixOrderSub => 'يرى كل واحد شهره منذ الافتتاح';

  @override
  String koryXFixedAt(String date) {
    return 'ترتيب حدده المسؤول · $date';
  }

  @override
  String koryXFixedOn(String date) {
    return 'حدد المسؤول الترتيب في $date، وهو مسجَّل.';
  }

  @override
  String get koryXFixedOrder => 'ترتيب حدده المسؤول';

  @override
  String get koryXFreeNotice =>
      'بدون رسوم. لا تلمس Pokou المال: يدفع كل واحد للجامع من حسابه على Mobile Money.';

  @override
  String koryXFromDueOf(String date) {
    return 'ابتداءً من استحقاق $date';
  }

  @override
  String get koryXGoalLabel => 'الهدف';

  @override
  String koryXGroupPeople(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count أشخاص',
      one: '$name · شخص واحد',
    );
    return '$_temp0';
  }

  @override
  String koryXHaveContributed(String done, String total) {
    return 'دفعوا: $done من أصل $total';
  }

  @override
  String koryXHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count ساعات',
      one: 'قبل ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get koryXISent => 'لقد أرسلت';

  @override
  String get koryXInProgress => 'جارية';

  @override
  String koryXIncludingYou(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count، بمن فيهم أنت',
      one: 'أنت فقط',
    );
    return '$_temp0';
  }

  @override
  String get koryXIndividualAmounts => 'المبالغ الفردية';

  @override
  String get koryXInvitation => 'دعوة';

  @override
  String get koryXJoinAndPledge => 'الانضمام والالتزام';

  @override
  String get koryXJoinNotice =>
      'لا تلمس Pokou المال. تلتزم بمبلغ، ثم تدفع للجامع من حسابك على Mobile Money وتصرّح بدفعتك.';

  @override
  String get koryXJournalLocked =>
      'كل إجراء مؤرَّخ ولا يمكن محوه، حتى من قِبل المنظِّم.';

  @override
  String get koryXKoryPlus => 'Kory Plus';

  @override
  String get koryXLastDue => 'آخر استحقاق';

  @override
  String koryXLastDueOn(String date) {
    return 'آخر استحقاق: $date';
  }

  @override
  String get koryXLate => 'متأخر';

  @override
  String koryXLateCount(String count) {
    return 'متأخرون · $count';
  }

  @override
  String koryXLeveeCaption(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أعضاء × $amount',
      one: 'عضو واحد × $amount',
    );
    return '$_temp0';
  }

  @override
  String get koryXLeveePerRound => 'المبلغ المستلم في كل دورة';

  @override
  String koryXLinkFrom(String name) {
    return 'ينظمها $name';
  }

  @override
  String get koryXLinkedChat => 'المحادثة المرتبطة';

  @override
  String get koryXMakeCoOrganizer => 'تعيين منظم مشارك';

  @override
  String get koryXMakeDeputy => 'تعيين نائب';

  @override
  String get koryXMembersAndOrder => 'الأعضاء والترتيب';

  @override
  String get koryXMembersAndRounds => 'الأعضاء والدورات';

  @override
  String koryXMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الأعضاء · $count',
      one: 'الأعضاء · 1',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersLabel => 'الأعضاء';

  @override
  String get koryXMembersNoticeAlone =>
      'أنت من يؤكد الاستلام. من ينضم إلى المجموعة لاحقًا لا يساهم تلقائيًا: تضيفه من الاشتراك، فيساهم ابتداءً من الاستحقاق التالي.';

  @override
  String koryXMembersNoticeWith(String name) {
    return 'أنت و$name تؤكدان الاستلام. من ينضم إلى المجموعة لاحقًا لا يساهم تلقائيًا: تضيفه من الاشتراك، فيساهم ابتداءً من الاستحقاق التالي.';
  }

  @override
  String koryXMembersTimes(int count, String amount, String period) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أعضاء × $amount، $period',
      one: 'عضو واحد × $amount، $period',
    );
    return '$_temp0';
  }

  @override
  String get koryXMembersTitle => 'الأعضاء';

  @override
  String get koryXMessageOptional => 'رسالة (اختيارية)';

  @override
  String koryXMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'قبل $count دقائق',
      one: 'قبل دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get koryXMoreActions => 'إجراءات أخرى';

  @override
  String get koryXMyDues => 'استحقاقاتي';

  @override
  String get koryXMyLevee => 'دوري في الاستلام';

  @override
  String koryXMyLeveeOf(String month) {
    return 'استلامك لشهر $month';
  }

  @override
  String koryXMyPledgeAmount(String amount) {
    return 'التزامي · $amount';
  }

  @override
  String get koryXName => 'الاسم';

  @override
  String get koryXNeedFirstDue => 'اختر تاريخ أول استحقاق.';

  @override
  String get koryXNeedGroup => 'تُفتح التونتين من محادثة جماعية: اخترها.';

  @override
  String get koryXNewAmountPerMember => 'المبلغ الجديد لكل عضو';

  @override
  String get koryXNewCotisation => 'اشتراك جديد';

  @override
  String get koryXNewTontine => 'تونتين جديدة';

  @override
  String koryXNextDueIn(int days, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'الاستحقاق القادم · $date، بعد $days أيام',
      one: 'الاستحقاق القادم · $date، غدًا',
      zero: 'الاستحقاق القادم · $date، اليوم',
    );
    return '$_temp0';
  }

  @override
  String get koryXNextDues => 'الاستحقاقات القادمة';

  @override
  String get koryXNextRounds => 'الدورات القادمة';

  @override
  String get koryXNoDeputyNotice =>
      'بدون نائب، أنت وحدك من يدير التونتين: التذكيرات، تبادل الأشهر، الدورة التالية، الحل.';

  @override
  String get koryXNoDueYet =>
      'لا يوجد استحقاق بعد: يبدأ الجدول من أول تاريخ تم اختياره.';

  @override
  String get koryXNoEnd => 'بدون تاريخ نهاية';

  @override
  String get koryXNoGroups => 'لا توجد محادثات جماعية حتى الآن.';

  @override
  String get koryXNoLinkedChat => 'بدون محادثة';

  @override
  String get koryXNoSwapPossible => 'لا يمكن تبادل أي شهر قادم.';

  @override
  String get koryXNoTransferNotice =>
      'لا تحوّل Pokou المال. تحقّق من اسم المستلم الذي يعرضه مشغّلك قبل التأكيد. تُطبَّق رسوم مشغّلك.';

  @override
  String get koryXNotNow => 'ليس الآن';

  @override
  String get koryXNothingToConfirm => 'لا شيء للتأكيد حاليًا.';

  @override
  String koryXOfWhichToConfirm(String amount) {
    return 'منها $amount بانتظار التأكيد';
  }

  @override
  String koryXOnDay(String date) {
    return 'في $date';
  }

  @override
  String koryXOnGoalOf(String amount) {
    return 'من هدف قدره $amount';
  }

  @override
  String get koryXOnlyYouConfirm =>
      'تحقّق في تطبيق Mobile Money أو في رسالة المشغّل. أنت وحدك من يؤكد ما استلمته؛ كل رد يُسجَّل بتاريخه ووقته.';

  @override
  String get koryXOnlyYouConfirmShort => 'إنه دورك في الاستلام: أنت وحدك تؤكد';

  @override
  String koryXOpenAndInvite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فتح ودعوة $count أعضاء',
      one: 'فتح ودعوة عضو واحد',
    );
    return '$_temp0';
  }

  @override
  String get koryXOpenPot => 'عرض الجمع';

  @override
  String get koryXOrganizerCollector => 'المنظِّم · الجامع';

  @override
  String get koryXOrganizerSide => 'عرض المنظِّم';

  @override
  String koryXOrganizerView(String title) {
    return '$title · عرض المنظِّم';
  }

  @override
  String koryXOutOf(String done, String total) {
    return '$done من أصل $total';
  }

  @override
  String koryXOverdueSince(String date) {
    return 'تجاوز استحقاق $date';
  }

  @override
  String koryXPaidOf(String paid, String total) {
    return 'ملتزمون: $paid من أصل $total';
  }

  @override
  String get koryXParticipants => 'المشاركون';

  @override
  String get koryXPastRounds => 'الدورات الماضية';

  @override
  String get koryXPause => 'إيقاف مؤقت';

  @override
  String koryXPauseSub(String date) {
    return 'لا استحقاق في $date؛ الاستئناف في الاستحقاق التالي';
  }

  @override
  String koryXPendingSubtitle(String group) {
    return 'Kory Plus · $group · بانتظار الأعضاء';
  }

  @override
  String koryXPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أشخاص',
      one: 'شخص واحد',
    );
    return '$_temp0';
  }

  @override
  String get koryXPeriodBiweekly => 'كل أسبوعين';

  @override
  String koryXPeriodCounts(String up, String pending, String late) {
    return 'ملتزمون: $up · بانتظار التأكيد: $pending · متأخرون: $late';
  }

  @override
  String get koryXPeriodQuarterly => 'كل ثلاثة أشهر';

  @override
  String get koryXPeriodicity => 'الدورية';

  @override
  String get koryXPickCollector => 'اختر الجامع الجديد.';

  @override
  String get koryXPlannedPerDue => 'الإجمالي المقرر لكل استحقاق';

  @override
  String koryXPlannedTo(String name) {
    return 'مقررة · تُدفع إلى $name';
  }

  @override
  String get koryXPreviousDues => 'الاستحقاقات السابقة';

  @override
  String get koryXReasonRequired => 'السبب (إلزامي)';

  @override
  String koryXRecapNotice(int count, String group) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يُخطَر الأعضاء ($count) بإشعار من «$group».',
      one: 'يُخطَر العضو بإشعار من «$group».',
    );
    return '$_temp0';
  }

  @override
  String get koryXRecapNoticeAlone =>
      'بعد ذلك، أضف الأعضاء بأرقامهم أو شارك رابط الاشتراك.';

  @override
  String koryXRefShort(String ref) {
    return 'المرجع $ref';
  }

  @override
  String get koryXReferenceLabel => 'المرجع الواجب ذكره';

  @override
  String get koryXRefuse => 'رفض';

  @override
  String get koryXRejectNeedsReason =>
      '«لم يصل» يتطلب سببًا؛ تصبح المساهمة «معترضًا عليها» ويُخطَر صاحبها.';

  @override
  String get koryXRemainingLabel => 'المتبقي للجمع';

  @override
  String get koryXRemindHint => 'ذكّرهم: يتلقى كل واحد إشعارًا.';

  @override
  String get koryXRemindLate => 'تذكير المتأخرين';

  @override
  String koryXRemindMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تذكير $count أعضاء',
      one: 'تذكير عضو واحد',
      zero: 'أجاب الجميع',
    );
    return '$_temp0';
  }

  @override
  String get koryXRemindTooSoon => 'تم إرسال تذكير قبل أقل من 12 ساعة.';

  @override
  String koryXReminded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تذكير $count أشخاص.',
      one: 'تم تذكير شخص واحد.',
      zero: 'لا أحد لتذكيره.',
    );
    return '$_temp0';
  }

  @override
  String koryXRemindedAt(String date, String time) {
    return 'تم التذكير في $date الساعة $time؛ يمكن لكل واحد كتم إشعاراته.';
  }

  @override
  String get koryXRemoveCapture => 'إزالة اللقطة';

  @override
  String get koryXReport => 'التقرير';

  @override
  String get koryXReportKept =>
      'يبقى التقرير والسجل متاحين وقابلين للتصدير للجميع، حتى لو تم حل التونتين.';

  @override
  String get koryXReportMeaning =>
      '«دفع» تعني «أكّد ذلك مستفيد الدورة»: لا ترى Pokou المال أبدًا.';

  @override
  String get koryXReportTitle => 'تقرير التونتين';

  @override
  String get koryXRequestSent => 'تم إرسال الطلب.';

  @override
  String koryXRoundCounts(String confirmed, String declared, String late) {
    return 'مؤكدة: $confirmed · مُصرَّح بها: $declared · متأخرة: $late';
  }

  @override
  String koryXRoundOfMonth(String number, String total, String month) {
    return 'الدورة $number من $total · $month';
  }

  @override
  String koryXRoundsSpan(int count, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count · من $from إلى $to',
      one: '1 · في $from',
    );
    return '$_temp0';
  }

  @override
  String koryXSaveAndNotify(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حفظ وإخطار الأعضاء ($count)',
      one: 'حفظ وإخطار العضو',
    );
    return '$_temp0';
  }

  @override
  String get koryXSavedAndNotified => 'تم الحفظ. تم إخطار الأعضاء.';

  @override
  String koryXSeal(String seal) {
    return 'تجريها Pokou، مسجّلة، غير قابلة للإعادة · البصمة $seal';
  }

  @override
  String get koryXSeeJournal => 'عرض السجل كاملًا';

  @override
  String get koryXSeeReport => 'عرض تقرير التونتين';

  @override
  String get koryXSendRequest => 'إرسال الطلب';

  @override
  String koryXSendRequestTo(String name) {
    return 'إرسال الطلب إلى $name';
  }

  @override
  String get koryXSentAt => 'أُرسل';

  @override
  String get koryXShareLink => 'مشاركة الرابط';

  @override
  String get koryXSmsCaptureAttached => 'لقطة الرسالة مرفقة';

  @override
  String get koryXSomeoneDeclined =>
      'رفض أحدهم: عندما يقبل الآخرون جميعًا، يمكنك البدء من دونه أو الحل.';

  @override
  String koryXStakeDue(String amount, String date) {
    return '$amount لكل عضو · الاستحقاق في $date';
  }

  @override
  String get koryXStakeLabel => 'المساهمة لكل عضو';

  @override
  String get koryXStakePerMember => 'المساهمة لكل عضو';

  @override
  String koryXStartWithout(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'البدء من دون الأشخاص الذين رفضوا ($count)',
      one: 'البدء من دون الشخص الذي رفض',
    );
    return '$_temp0';
  }

  @override
  String get koryXStartsWhenAllAccept =>
      'تبدأ التونتين عندما يقبل جميع الأعضاء الدعوة. يُخطَر الجميع، ويُثبَّت حينها ترتيب الدورات.';

  @override
  String get koryXStatusAfter => 'الحالة بعد التصريح';

  @override
  String get koryXStepParams => 'الخطوة 1 من 3 · الإعدادات';

  @override
  String get koryXStopConfirm =>
      'لا استحقاقات بعد الاستحقاق الحالي. ما هو مستحق يبقى مستحقًا، ويبقى السجل متاحًا.';

  @override
  String get koryXStopCotisation => 'إيقاف الاشتراك';

  @override
  String get koryXSwapCalendarNotice =>
      'يتغير الجدول للجميع؛ ويُسجَّل ذلك في السجل.';

  @override
  String get koryXSwapMyMonth => 'تبادل شهري';

  @override
  String get koryXSwapNotice =>
      'يرى الجميع هذا الجدول. يتم تبادل الأشهر بين عضوين بموافقة المسؤول.';

  @override
  String koryXSwapRequest(String a, String b) {
    return 'تبادل الأشهر بين $a و$b';
  }

  @override
  String koryXSwapRounds(String a, String b) {
    return 'الدورة $a مقابل الدورة $b';
  }

  @override
  String get koryXSwapStep1 => 'ترسل الطلب';

  @override
  String koryXSwapStep2(String name) {
    return 'يقبل $name';
  }

  @override
  String koryXSwapStep3(String name) {
    return '$name، المسؤول، يعتمد';
  }

  @override
  String get koryXSwapWaitingAdmin => 'مقبول · بانتظار المسؤول';

  @override
  String koryXSwapWaitingMember(String name) {
    return 'بانتظار رد $name';
  }

  @override
  String get koryXThisRound => 'هذه الدورة';

  @override
  String koryXToConfirmCount(String count) {
    return 'بانتظار التأكيد · $count';
  }

  @override
  String koryXTodayAt(String time) {
    return 'اليوم، $time';
  }

  @override
  String get koryXTontineDone => 'انتهت التونتين: جرت كل الدورات.';

  @override
  String koryXTontineInviteFrom(String name) {
    return 'تونتين Kory Plus · دعوة من $name';
  }

  @override
  String get koryXTontinePlus => 'تونتين Plus';

  @override
  String get koryXTontineStarts => 'تبدأ التونتين';

  @override
  String koryXTontineStep(String step) {
    return 'Kory Plus · الخطوة $step من 3';
  }

  @override
  String koryXTontineStepOf(String title, String step) {
    return '$title · الخطوة $step من 3';
  }

  @override
  String get koryXTransactionRef => 'مرجع المعاملة';

  @override
  String get koryXTransactionRefHelp => 'تجده في رسالة التأكيد من مشغّلك.';

  @override
  String get koryXUpcoming => 'قادمة';

  @override
  String get koryXVisibleToAll => 'مرئية للجميع';

  @override
  String koryXVisibleToAllMembers(String title) {
    return '$title · مرئي لجميع الأعضاء';
  }

  @override
  String get koryXVisibleToCollector => 'مرئية للجامع فقط';

  @override
  String get koryXWaiting => 'قيد الانتظار';

  @override
  String get koryXWhatHappensNext => 'ما سيحدث بعد ذلك';

  @override
  String get koryXWhatToChange => 'ماذا تريد أن تغيّر؟';

  @override
  String get koryXWhichJournal => 'أي سجل تريد فتحه؟';

  @override
  String get koryXWithAnotherMember => 'مع عضو آخر';

  @override
  String get koryXWithWhom => 'مع من؟';

  @override
  String get koryXWithdrawRequest => 'سحب طلبي';

  @override
  String get koryXYouAccepted => 'لقد قبلت. تبدأ التونتين بمجرد أن يرد الجميع.';

  @override
  String koryXYouAnd(String name) {
    return 'أنت و$name';
  }

  @override
  String get koryXYouDeclined => 'لقد رفضت هذه الدعوة.';

  @override
  String get koryXYouReceive => 'تستلم مبلغ هذه الدورة';

  @override
  String get koryXYourContributions => 'مساهماتك';

  @override
  String get koryXYourMonth => 'شهرك';

  @override
  String get koryXUpToDate => 'ملتزمون';

  @override
  String get koryXPlusFeeTitle => 'رسوم فتح Kory Plus';

  @override
  String koryXPlusFeeBody(String ht, String ttc) {
    return '$ht دون ضريبة ($ttc مع الضريبة) لكل عضو، مرة واحدة، عبر Mobile Money أو البطاقة.';
  }

  @override
  String koryXPlusFeePaidOf(String paid, String total) {
    return 'دفع $paid من أصل $total أعضاء';
  }

  @override
  String koryXPayAndJoin(String amount) {
    return 'ادفع $amount وانضم';
  }

  @override
  String koryXPayMyFee(String amount) {
    return 'ادفع رسومي · $amount';
  }

  @override
  String get koryXFeePaymentPending =>
      'جارٍ تأكيد الدفع. تُحدَّث الصفحة فور استلامه.';

  @override
  String get koryXFeePaid => 'مدفوع';

  @override
  String get koryXFeeYouPaid => 'تم دفع رسومك: أنت عضو في الجمعية.';

  @override
  String get koryXStartsWhenAllPaid =>
      'تبدأ الجمعية بمجرد أن يدفع جميع الأعضاء رسوم الفتح.';

  @override
  String get linkCall => 'اتصال';

  @override
  String get linkWriteOnPokou => 'راسل على Pokou';

  @override
  String get linkCopy => 'نسخ';

  @override
  String get linkCopied => 'تم النسخ';

  @override
  String get linkDial => 'اطلب هذا الرمز';

  @override
  String get linkOpen => 'افتح الرابط';

  @override
  String get linkSendEmail => 'أرسل بريدًا إلكترونيًا';

  @override
  String get linkOpenFailed => 'تعذّر فتح هذا الرابط على هذا الهاتف.';

  @override
  String get koryFrozenTitle => 'علّق فريق Pokou هذه الجمعية';

  @override
  String koryFrozenBody(String reason) {
    return 'أثناء التحقق يمكنك الاطلاع عليها لكن لا شيء يتغير. السبب: $reason';
  }

  @override
  String get courierStatusRejected => 'تم رفض الطلب';

  @override
  String get courierRejectedBody =>
      'لم يقبل فريق Pokou طلبك كعامل توصيل. يمكنك مراسلة الدعم لمعرفة المزيد.';

  @override
  String get welcomeServiceStatus => 'شارك حالاتك، تظهر لمدة 24 ساعة';

  @override
  String get welcomeServiceProof => 'احتفظ بإثبات محادثاتك';

  @override
  String get authPhoneGenericHint => 'رقم الهاتف';

  @override
  String get authContactsNotice =>
      'سيتمكن الأشخاص الذين لديهم رقمك في جهات اتصالهم من العثور عليك على Pokou.';

  @override
  String get authAcceptIntro =>
      'بالمتابعة، تؤكد أن عمرك 13 سنة على الأقل وتوافق على ';

  @override
  String get authAcceptAnd => ' و';

  @override
  String get authAcceptEnd => '.';

  @override
  String get authVerifyButton => 'تحقّق';

  @override
  String get otpDigitsLabel => 'رمز من 6 أرقام';

  @override
  String get otpAutoFilled => 'تم ملء الرمز تلقائيًا';

  @override
  String get otpAutoVerifyNote =>
      'بمجرد إدخال الأرقام الستة، يبدأ التحقق تلقائيًا.';

  @override
  String get otpErrorHint =>
      'تحقّق من آخر رسالة SMS وصلتك. عند المحاولة الخاطئة الخامسة، يُحظر الإدخال لمدة 15 دقيقة.';

  @override
  String otpWrongAttempts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رمز غير صحيح. بقيت لك $count محاولة.',
      few: 'رمز غير صحيح. بقيت لك $count محاولات.',
      two: 'رمز غير صحيح. بقيت لك محاولتان.',
      one: 'رمز غير صحيح. بقيت لك محاولة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get twoStepPinLabel => 'رمز PIN من 6 أرقام';

  @override
  String get twoStepRecoveryNote =>
      'بدون رمز PIN، تبقى إعادة الاتصال ممكنة بعد 7 أيام. تمنع هذه المهلة أي شخص قد يكون استولى على رقمك.';

  @override
  String get homeKoryCardSubtitle => 'الصناديق';

  @override
  String get homeHonamCardSubtitle => 'الصيدليات';

  @override
  String get marketSubtitle => 'إعلانات مبوّبة';

  @override
  String get onbAnalyticsSub => 'مجهولة الهوية، لتحسين التطبيق';

  @override
  String get onbMarketingSub => 'عبر الإشعارات أو الرسائل القصيرة';

  @override
  String get onbStart => 'هيا بنا';

  @override
  String get onbAiTag => 'ذكاء اصطناعي';

  @override
  String get onbBabaRole => 'مساعد Pokou';

  @override
  String get onbBabaAiNotice =>
      'بابا ذكاء اصطناعي: لا تُرسل إلى خدمة الذكاء الاصطناعي الخاصة به سوى الرسائل التي تكتبها له، وبموافقتك. لا يقرأ محادثاتك الأخرى ولن يطلب منك أبدًا رمزًا وصلك عبر الرسائل القصيرة.';

  @override
  String onbBabaReady(String name) {
    return 'حسابك جاهز يا $name! أنا هنا لمساعدتك على التعرّف على Pokou.';
  }

  @override
  String onbFoundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم! $count من جهات اتصالك موجودة على Pokou:',
      few: 'تم! $count من جهات اتصالك موجودة على Pokou:',
      two: 'تم! جهتا اتصال من جهاتك موجودتان على Pokou:',
      one: 'تم! جهة اتصال واحدة من جهاتك موجودة على Pokou:',
    );
    return '$_temp0';
  }

  @override
  String onbSeeAllFound(int count) {
    return 'عرض جهات الاتصال الـ$count';
  }

  @override
  String get onbWrite => 'مراسلة';

  @override
  String get onbInviteOthers =>
      'أما الآخرون، فسأجهّز لهم دعوة تُرسل عبر SMS أو WhatsApp، إن أردت.';

  @override
  String get onbInviteMine => 'دعوة أقاربي';

  @override
  String get onbGoToChats => 'الذهاب إلى محادثاتي';

  @override
  String get emptyChatsTitle => 'ستظهر محادثاتك هنا';

  @override
  String get emptyChatsBody =>
      'اعثر على أقاربك الموجودين على Pokou، أو ادعُ الآخرين عبر SMS.';

  @override
  String get emptyChatsFind => 'العثور على أقاربي';

  @override
  String get emptyChatsInviteSms => 'الدعوة عبر SMS';

  @override
  String get emptyKoryTitle => 'لا يوجد أي صندوق حاليًا';

  @override
  String get emptyKoryBody =>
      'عيد ميلاد، زفاف، تونتين بين الزملاء: يلتزم كل واحد، ثم يدفع من حسابه على Mobile Money.';

  @override
  String get emptyKoryJoinLink => 'الانضمام عبر رابط';

  @override
  String get emptyKoryNoMoney =>
      'لا يلمس Pokou المال أبدًا ولا يأخذ أي عمولة على الصناديق.';

  @override
  String get emptyHonamNotEmergency =>
      'Honam ليس خدمة طوارئ. في حالة الطوارئ، اتصل بالإسعاف.';

  @override
  String get emptyAssimeTitle => 'لا توجد إعلانات';

  @override
  String emptyAssimeTitleIn(String city) {
    return 'لا توجد إعلانات في $city';
  }

  @override
  String emptyAssimeBody(String query) {
    return 'لا أحد يبيع «$query» بالقرب منك حاليًا.';
  }

  @override
  String get emptyAssimeAlert => 'إنشاء تنبيه';

  @override
  String get emptyAssimeAlertDone =>
      'تم إنشاء التنبيه: ستُبلَّغ فور ظهور إعلان مطابق.';

  @override
  String emptyAssimeWholeCountry(String country) {
    return 'البحث في كل أنحاء $country';
  }

  @override
  String get emptyAssimeEverywhere => 'البحث في كل مكان';

  @override
  String get emptyAssimeAlertNote =>
      'يرسل لك التنبيه إشعارًا واحدًا على الأكثر في اليوم.';

  @override
  String get lot1SoonTitle => 'قريبًا: Kory وHonam وAssimé';

  @override
  String get lot1SoonBody =>
      'الصناديق والصيدلية والإعلانات المبوّبة تصل مدينةً تلو الأخرى.';

  @override
  String get lot1SoonNotify => 'أعلمني';

  @override
  String get lot1SoonNoted => 'تم التسجيل: ستُبلَّغ فور الافتتاح في مدينتك.';

  @override
  String welcomeBackBabaLot1(String name) {
    return 'مرحبًا بعودتك يا $name! وجدت حسابك ونسختك الاحتياطية. مجموعاتك ومحادثاتك وشارتك تبقى معك.';
  }

  @override
  String get notifDirect => 'المحادثات الثنائية';

  @override
  String get notifPreview => 'معاينة الرسالة';

  @override
  String get notifPreviewSub => 'لا يظهر النص على شاشة القفل';

  @override
  String get notifReactions => 'التفاعلات';

  @override
  String get notifRingtone => 'نغمة الرنين';

  @override
  String get notifVibrate => 'الاهتزاز';

  @override
  String get notifModules => 'الخدمات';

  @override
  String get notifModuleKorySub => 'الالتزامات، تذكيرات الدفع، الإغلاقات';

  @override
  String get notifModuleHonamSub => 'عروض الأسعار، التوصيل، رمز التسليم';

  @override
  String get notifModuleAssimeSub =>
      'تنبيهات البحث، تنبيه واحد يوميًا على الأكثر';

  @override
  String get notifRingtoneNote => 'نغمة Pokou هي الوحيدة المتاحة حاليًا.';

  @override
  String get accountSecurityTitle => 'الحساب والأمان';

  @override
  String get accountSecurityWarning =>
      'لن يطلب منك Pokou أبدًا رمز PIN ولا الرمز الذي يصلك عبر SMS، لا برسالة ولا بمكالمة.';

  @override
  String get accountPinTitle => 'رمز PIN';

  @override
  String get accountPinRowSub => 'يُطلب على هاتف جديد';

  @override
  String get accountPinOn => 'مفعّل';

  @override
  String get accountPinOff => 'معطّل';

  @override
  String get accountPinUnknown => 'غير متاح';

  @override
  String get accountPinIntro =>
      'اختر رمزًا من 6 أرقام. يُطلب عندما يتصل رقمك من هاتف جديد.';

  @override
  String get accountPinCurrent => 'رمزك الحالي';

  @override
  String get accountPinChoose => 'اختر رمزك';

  @override
  String get accountPinConfirm => 'أكّد رمزك';

  @override
  String get accountPinMismatch => 'الرمزان غير متطابقين. اختره من جديد.';

  @override
  String get accountPinReminder => 'اطلبه مني من حين لآخر';

  @override
  String get accountPinReminderSub => 'كي لا تنساه';

  @override
  String get accountPinNote =>
      'يحمي رمز PIN حسابك إذا استولى أحد على شريحة SIM الخاصة بك. لا تدوّنه في هاتفك.';

  @override
  String get accountPinEnable => 'تفعيل رمز PIN';

  @override
  String get accountPinSave => 'حفظ رمز PIN';

  @override
  String get accountPinEnabled => 'تم تفعيل رمز PIN.';

  @override
  String get accountPinChanged => 'تم تغيير رمز PIN.';

  @override
  String get accountPinChange => 'تغيير رمز PIN';

  @override
  String get accountPinDisable => 'تعطيل رمز PIN';

  @override
  String get accountPinDisableConfirm => 'تعطيل';

  @override
  String get accountPinDisabled => 'تم تعطيل رمز PIN.';

  @override
  String get accountPinReminderTitle => 'رمز PIN الخاص بك';

  @override
  String get accountPinReminderBody => 'أدخل رمز PIN للتأكد من أنك تتذكره.';

  @override
  String get accountPinReminderLater => 'لاحقًا';

  @override
  String get accountPinReminderOk => 'هذا هو رمزك فعلًا.';

  @override
  String get accountExport => 'تنزيل بياناتي';

  @override
  String get accountExportSub =>
      'الملف الشخصي وجهات الاتصال والإعدادات، في ملف';

  @override
  String get accountExportFailed => 'تعذّر التصدير — تحقّق من اتصالك.';

  @override
  String get privacyWhoCanSee => 'من يمكنه الرؤية';

  @override
  String get privacySeenAt => 'آخر ظهور';

  @override
  String get privacyStatuses => 'الحالات';

  @override
  String get privacyReadReceiptsTitle => 'إشعارات القراءة';

  @override
  String get privacyReadReceiptsSub => 'عند تعطيلها، لن ترى إشعارات الآخرين';

  @override
  String get privacyGroupsAndStrangers => 'المجموعات والغرباء';

  @override
  String get privacyGroupAdd => 'من يمكنه إضافتي إلى المجموعات';

  @override
  String get privacyGroupAddSub => 'يرسل لك الآخرون دعوة';

  @override
  String get privacySilenceUnknown => 'كتم مكالمات الغرباء';

  @override
  String get privacySilenceUnknownSub => 'تبقى في قائمة المكالمات';

  @override
  String get privacyBlocked => 'المحظورون';

  @override
  String get privacyBlockedEmpty => 'لا يوجد أي شخص محظور.';

  @override
  String get privacyBlockedNote =>
      'لا يمكن للشخص المحظور مراسلتك ولا الاتصال بك، ولا يتم إعلامه بذلك.';

  @override
  String get privacyUnblock => 'إلغاء الحظر';

  @override
  String storagePhone(Object size) {
    return 'الهاتف · $size';
  }

  @override
  String storagePokouOnly(Object size) {
    return 'Pokou · $size';
  }

  @override
  String storageFreeSpace(Object size) {
    return '$size متاحة';
  }

  @override
  String get storageOthers => 'أخرى';

  @override
  String get storageFreeLabel => 'متاح';

  @override
  String storageFree(Object size) {
    return 'تحرير $size';
  }

  @override
  String storageFreed(Object size) {
    return 'تم تحرير $size.';
  }

  @override
  String get storageFreeBody =>
      'تُزال الصور ومقاطع الفيديو والمستندات الخاصة بهذه المحادثة من الهاتف. ستُنزَّل من جديد إذا فتحتها مرة أخرى؛ أما الرسائل فتبقى.';

  @override
  String get languageNoteLot1 =>
      'لغة التطبيق لا تغيّر لغة رسائلك. يبقى اسم Pokou كما هو في جميع اللغات.';

  @override
  String get helpQCertified => 'كيف أدفع مقابل Pokou موثَّق؟';

  @override
  String get helpACertified =>
      'في الإعدادات، المس «Pokou موثَّق» واختر باقتك. يتم الدفع من حسابك على Mobile Money: يُتحقّق من هويتك عبر اسم صاحبه. يمكن إلغاء الشارة في أي وقت.';

  @override
  String get helpQBlock => 'كيف أحظر شخصًا مجهولًا؟';

  @override
  String get helpABlock =>
      'افتح المحادثة، والمس اسمه في الأعلى، ثم «حظر». لن يتمكن من مراسلتك ولا الاتصال بك، ولن يُعلَم بذلك. في الإعدادات › الخصوصية، يمكنك أيضًا كتم مكالمات الغرباء.';

  @override
  String get aboutNameTitle => 'معنى اسمنا';

  @override
  String get legalPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String legalUpdatedOn(Object date) {
    return 'آخر تحديث: $date';
  }

  @override
  String get legalDownloadPdf => 'تنزيل بصيغة PDF';

  @override
  String get legalPdfFailed => 'تعذّر إنشاء ملف PDF حاليًا.';

  @override
  String get termsLot1Messaging =>
      'Pokou تطبيق مراسلة: كل شخص مسؤول عمّا يرسله.';

  @override
  String get privacyLot1Numbers =>
      'لا يُعرض أي رقم هاتف في المحادثات الجماعية.';

  @override
  String get privacyLot1Codes =>
      'يُكتشف طلب الرمز السري على هاتفك دون أن يقرأ Pokou الرسالة.';

  @override
  String get actionEdit => 'تعديل';

  @override
  String statusVisibleBy(Object audience) {
    return 'مرئي لـ: $audience';
  }

  @override
  String get statusFeedSubtitle => 'تظهر لمدة 24 ساعة، ثم تختفي';

  @override
  String get statusRecent => 'الأحدث';

  @override
  String get statusSeen => 'تمت مشاهدتها';

  @override
  String get statusNoneYet => 'لا توجد حالات حاليًا.';

  @override
  String get statusJustNow => 'الآن';

  @override
  String statusMinutesAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count دقيقة',
      few: 'منذ $count دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة',
    );
    return '$_temp0';
  }

  @override
  String statusHoursAgo(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعة',
      few: 'منذ $count ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة',
    );
    return '$_temp0';
  }

  @override
  String statusYesterdayAt(Object time) {
    return 'أمس، $time';
  }

  @override
  String get statusLikeAction => 'إعجاب';

  @override
  String statusReportBody(Object name) {
    return 'هل تريد الإبلاغ عن حالة $name لفريق Pokou؟';
  }

  @override
  String get statusReportSent => 'تم الإبلاغ عن الحالة.';

  @override
  String get changeNumberHint => 'الرقم';

  @override
  String get changeNumberInfoLot1 =>
      'حسابك ومحادثاتك وشارة Pokou موثَّق تبقى معك. يُرسل رمز إلى الرقم الجديد.';

  @override
  String statusExcludedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهة اتصال مستثناة',
      few: '$count جهات اتصال مستثناة',
      two: 'جهتا اتصال مستثناتان',
      one: 'جهة اتصال واحدة مستثناة',
      zero: 'لا توجد جهة اتصال مستثناة',
    );
    return '$_temp0';
  }

  @override
  String statusAllowedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهة اتصال',
      few: '$count جهات اتصال',
      two: 'جهتا اتصال',
      one: 'جهة اتصال واحدة',
      zero: 'لا أحد حاليًا',
    );
    return '$_temp0';
  }

  @override
  String get statusRule24h => 'تختفي الحالة بعد 24 ساعة';

  @override
  String get statusRuleViewers => 'أنت وحدك ترى من شاهد حالاتك';

  @override
  String get statusRuleViewersSub => 'لا أحد غيرك يرى هذا العدد';

  @override
  String get statusRuleReply => 'يصل الرد بشكل خاص';

  @override
  String get statusRuleReplySub => 'في محادثتكما الثنائية';

  @override
  String get statusRuleReport => 'يمكن الإبلاغ عن أي حالة';

  @override
  String get statusProofNote =>
      'الحالات ليست رسائل في محادثة: وضع الإثبات لا يشملها.';

  @override
  String get koryMqVerified => 'موثّق';

  @override
  String koryMqCollectorLine(String name, String wallet) {
    return 'الجامع: $name · $wallet · تم التحقق بالرمز';
  }

  @override
  String koryMqBeneficiaryLine(String name) {
    return 'المستفيد: $name';
  }

  @override
  String koryMqOpenOperatorApp(String operator) {
    return 'فتح تطبيق $operator';
  }

  @override
  String get koryMqDialUssd => 'طلب رمز USSD';

  @override
  String get koryMqPrefilled => 'مملوء مسبقًا';

  @override
  String koryMqCheckWalletOf(String operator) {
    return 'تحقّق في تطبيق $operator أو في رسالة SMS من المشغّل. كل ردّ مؤرَّخ في السجل.';
  }

  @override
  String koryMqRoundSubtitle(String title, String current, String total) {
    return '$title · الدورة $current من $total';
  }

  @override
  String koryMqAmountConfirmed(String amount) {
    return '$amount مؤكَّدة';
  }

  @override
  String koryMqOnExpected(String amount) {
    return 'من أصل $amount متوقَّعة';
  }

  @override
  String koryMqTimesStake(String count, String amount) {
    return '$count × $amount';
  }

  @override
  String koryMqLeveeCounts(String confirmed, String toConfirm, String late) {
    return '$confirmed مؤكَّدة · $toConfirm بانتظار التأكيد · $late متأخرة';
  }

  @override
  String koryMqReminded(String when) {
    return 'تذكير $when';
  }

  @override
  String get koryMqThisMorning => 'هذا الصباح';

  @override
  String koryMqTodayAt(String time) {
    return 'اليوم الساعة $time';
  }

  @override
  String get koryMqYesterday => 'أمس';

  @override
  String koryMqOnDay(String day) {
    return 'يوم $day';
  }

  @override
  String get koryMqLeveeDay => 'يوم الاستلام';

  @override
  String get koryMqDueDay => 'يوم الموعد';

  @override
  String get koryMqDue => 'الموعد';

  @override
  String koryMqEveryWeekday(String weekday) {
    return 'كل $weekday';
  }

  @override
  String koryMqDayOfMonth(String day) {
    return 'يوم $day من الشهر';
  }

  @override
  String get koryMqBeneficiary => 'المستفيد';

  @override
  String get koryMqGoalOptional => 'الهدف (اختياري)';

  @override
  String get koryMqAmountPerMember => 'المبلغ لكل عضو';

  @override
  String get koryMqMembers => 'الأعضاء';

  @override
  String get koryMqRounds => 'الدورات';

  @override
  String koryMqPlusFeeNotice(String ht, String ttc) {
    return 'Kory Plus · $ht دون ضريبة ($ttc شاملة الضريبة) لكل عضو، مرة واحدة، عند الفتح. تذهب المساهمات مباشرة إلى مستفيد كل دورة.';
  }

  @override
  String get koryMqFreeNoticeDue =>
      'بلا رسوم. لا يلمس Pokou المال: في كل موعد، يدفع كل واحد من حسابه على Mobile Money إلى الجامع.';

  @override
  String koryMqRoundCounts(String confirmed, String declared, String late) {
    return '$confirmed مؤكَّدة · $declared مصرَّح بها · $late متأخرة';
  }

  @override
  String get koryMqStake => 'المساهمة';

  @override
  String koryMqTtc(String amount) {
    return '$amount شاملة الضريبة';
  }

  @override
  String koryMqFeeHtOnce(String amount) {
    return '$amount دون ضريبة، مرة واحدة، عبر Mobile Money أو البطاقة';
  }

  @override
  String koryMqPayForRemaining(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الدفع عن الأعضاء الـ$count المتبقين · $amount شاملة الضريبة',
      few: 'الدفع عن الأعضاء الـ$count المتبقين · $amount شاملة الضريبة',
      two: 'الدفع عن العضوين المتبقيين · $amount شاملة الضريبة',
      one: 'الدفع عن العضو الأخير · $amount شاملة الضريبة',
    );
    return '$_temp0';
  }

  @override
  String koryMqPayTtcByCashPay(String amount) {
    return 'ادفع $amount شاملة الضريبة';
  }

  @override
  String get koryMqStartsWhenAllPaid =>
      'يبدأ التونتين عندما يدفع الجميع رسومهم ويوافقون. الرسوم غير قابلة للاسترداد بعد فتح التونتين.';

  @override
  String get koryMqAdd => 'إضافة';

  @override
  String get koryMqAddMember => 'إضافة عضو';

  @override
  String get koryMqEveryoneIn =>
      'جميع أعضاء المحادثة موجودون بالفعل في التونتين.';

  @override
  String get koryMqOnPokou => 'على Pokou';

  @override
  String get koryMqRemoveDeputy => 'إزالة دور النائب';

  @override
  String get koryMqRemoveMember => 'إزالة من التونتين';

  @override
  String koryMqAndOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و$count آخرين',
      few: 'و$count آخرين',
      two: 'وشخصان آخران',
      one: 'وشخص آخر',
    );
    return '$_temp0';
  }

  @override
  String get koryMqRemindersTitle => 'تذكيرات هذه المساهمة';

  @override
  String get koryMqRemindersSub => 'قبل يومين، يوم الموعد، وتذكير بعده بيوم';

  @override
  String koryMqConfirmedOf(String done, String total) {
    return '$done مؤكَّدة من أصل $total';
  }

  @override
  String get koryMqUpToDate => 'منتظم';

  @override
  String koryMqConfirmedDeclared(String confirmed, String declared) {
    return '$confirmed مؤكَّدة · $declared مصرَّح بها';
  }

  @override
  String koryMqLateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضوًا متأخرًا',
      few: '$count أعضاء متأخرين',
      two: 'عضوان متأخران',
      one: 'عضو واحد متأخر',
    );
    return '$_temp0';
  }

  @override
  String koryMqHaveContributed(String done, String total) {
    return 'ساهم $done من أصل $total';
  }

  @override
  String get koryMqPlusFeeNotRefunded => 'رسوم Kory Plus غير قابلة للاسترداد.';

  @override
  String get koryMqSeeTontine => 'عرض التونتين';

  @override
  String koryMqAllPaid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'دفع الأعضاء الـ$count رسومهم. التونتين مفتوح.',
      few: 'دفع الأعضاء الـ$count رسومهم. التونتين مفتوح.',
      two: 'دفع العضوان رسومهما. التونتين مفتوح.',
      one: 'دفع العضو رسومه. التونتين مفتوح.',
    );
    return '$_temp0';
  }

  @override
  String get koryMqAmounts => 'المبالغ';

  @override
  String get koryMqVerifiedByCode => 'تم التحقق بالرمز';

  @override
  String koryMqOnPlanned(String amount) {
    return 'من أصل $amount مقرَّرة';
  }

  @override
  String koryMqPeriodCounts(String up, String pending, String late) {
    return '$up منتظمون · $pending بانتظار التأكيد · $late متأخرون';
  }

  @override
  String get koryMqPreviousMonths => 'الأشهر السابقة';

  @override
  String koryMqAmountMonthlyOn(String amount, String day) {
    return '$amount، يوم $day من كل شهر';
  }

  @override
  String get koryMqOutsidersAfter => 'من خارج المجموعة: بعد الإنشاء';

  @override
  String get koryMqAddOutside => 'إضافة من خارج المجموعة';

  @override
  String get koryMqConfirms => 'يؤكّد';

  @override
  String koryMqAndOtherMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'و$count عضوًا آخر',
      few: 'و$count أعضاء آخرين',
      two: 'وعضوان آخران',
      one: 'وعضو آخر',
    );
    return '$_temp0';
  }

  @override
  String koryMqDueFrom(String day, String date) {
    return '$day، ابتداءً من $date';
  }

  @override
  String get koryMqRemindersNotice =>
      'تذكير قبل يومين ويوم الموعد، وتذكير بعده بيوم إن لم يُصرَّح بشيء؛ ويمكن لكل واحد إيقافها لنفسه.';

  @override
  String get koryMqChangeCollectorSub =>
      'رقم جديد يُتحقَّق منه بالرمز؛ ويُبلَّغ الجميع';

  @override
  String get offiEntryTitle => 'فضاء الصيدلية';

  @override
  String offiEntryToDo(String pharmacy, int count) {
    return '$pharmacy · $count للمعالجة';
  }

  @override
  String get offiNotStaffTitle => 'لا توجد صيدلية مرتبطة بهذا الحساب';

  @override
  String get offiNotStaffBody =>
      'هذا الرقم غير مرتبط بفريق أي صيدلية في Honam.';

  @override
  String get offiTabOrders => 'الطلبات';

  @override
  String get offiTabHistory => 'السجل';

  @override
  String get offiTabSubscription => 'الاشتراك';

  @override
  String get offiTabAccount => 'الحساب';

  @override
  String get offiLeave => 'مغادرة فضاء الصيدلية';

  @override
  String get offiOpen => 'مفتوحة';

  @override
  String get offiHidden => 'غير ظاهرة';

  @override
  String offiSuspended(String reason) {
    return 'الصيدلية موقوفة: $reason';
  }

  @override
  String get offiWalletNotVerified =>
      'لا يراكم المرضى بعد: يجب أن يتحقق فريق Pokou من حسابكم على Mobile Money.';

  @override
  String get offiRenewToShow =>
      'لم يعد المرضى يرونكم: يجب تجديد الاشتراك أو الرصيد.';

  @override
  String get offiPatient => 'المريضة';

  @override
  String get offiAgoNow => 'الآن';

  @override
  String offiAgoMinutes(int minutes) {
    return 'منذ $minutes د';
  }

  @override
  String offiAgoHours(int hours) {
    return 'منذ $hours س';
  }

  @override
  String get offiStepReceived => 'مستلَمة';

  @override
  String get offiStepQuote => 'عرض السعر';

  @override
  String get offiStepPaid => 'مدفوعة';

  @override
  String get offiStepReady => 'جاهزة';

  @override
  String get offiStepDelivered => 'موصَّلة';

  @override
  String offiStepSemantics(String step) {
    return 'المرحلة الحالية: $step';
  }

  @override
  String get offiTimelineQuoted => 'أُرسل عرض السعر';

  @override
  String get offiTimelineAccepted => 'قُبل عرض السعر';

  @override
  String get offiOrdersTitle => 'الطلبات';

  @override
  String offiSegToDo(int count) {
    return 'للمعالجة · $count';
  }

  @override
  String offiSegOngoing(int count) {
    return 'جارية · $count';
  }

  @override
  String offiSegDelivered(int count) {
    return 'موصَّلة · $count';
  }

  @override
  String get offiEmptyToDo => 'لا شيء للمعالجة';

  @override
  String get offiEmptyOngoing => 'لا توجد طلبات جارية';

  @override
  String get offiEmptyDelivered => 'لا توجد طلبات موصَّلة';

  @override
  String get offiEmptyBody =>
      'تصل الوصفات الجديدة إلى هنا فور أن ترسلها إليكم مريضة.';

  @override
  String get offiTagNew => 'وصفة جديدة';

  @override
  String get offiTagQuoteSent => 'أُرسل عرض السعر';

  @override
  String get offiTagPaymentToConfirm => 'دفع بانتظار التأكيد';

  @override
  String get offiTagPaymentAwaited => 'بانتظار الدفع';

  @override
  String get offiTagMissingChoice => 'بانتظار اختيار المريضة';

  @override
  String get offiTagReadyToGo => 'جاهزة للانطلاق';

  @override
  String get offiTagSearching => 'جارٍ البحث عن مندوب';

  @override
  String get offiTagCourierComing => 'المندوب في الطريق';

  @override
  String get offiTagInDelivery => 'قيد التوصيل';

  @override
  String get offiTagCourseToPay => 'أجرة توصيل مستحقة';

  @override
  String get offiTagDelivered => 'موصَّلة';

  @override
  String get offiTagCancelled => 'ملغاة';

  @override
  String get offiTagRejected => 'مرفوضة';

  @override
  String get offiTagExpired => 'منتهية الصلاحية';

  @override
  String get offiTagRefunded => 'مستردَّة';

  @override
  String offiAwaitedOnWallet(String amount) {
    return '$amount متوقَّعة على حسابكم على Mobile Money';
  }

  @override
  String offiPaidAt(String amount, String time) {
    return 'دُفعت $amount الساعة $time';
  }

  @override
  String get offiNoCourierYet => 'لا يوجد مندوب حتى الآن';

  @override
  String offiDeliveredBy(String time, String courier) {
    return 'وُصِّلت الساعة $time · $courier';
  }

  @override
  String get offiMakeQuote => 'إعداد عرض السعر';

  @override
  String get offiCheckPayment => 'التحقق من الدفع';

  @override
  String get offiAskCourier => 'طلب مندوب';

  @override
  String offiQuoteTitle(String patient) {
    return 'عرض سعر لـ $patient';
  }

  @override
  String offiReceivedAt(String time) {
    return 'استُلمت الساعة $time';
  }

  @override
  String offiPrescriptionOf(String patient) {
    return 'وصفة $patient';
  }

  @override
  String get offiZoom => 'تكبير';

  @override
  String get offiOriginalToCollect => 'الوصفة الأصلية للاستلام';

  @override
  String offiOriginalNotice(String patient) {
    return 'ستُبلَّغ $patient: «جهّز أصل وصفتك للمندوب». يعيده المندوب إلى الصيدلية.';
  }

  @override
  String get offiProducts => 'المنتجات';

  @override
  String get offiAddProduct => 'إضافة منتج';

  @override
  String get offiAddProductTitle => 'إضافة منتج';

  @override
  String get offiEditProduct => 'تعديل المنتج';

  @override
  String get offiRemoveProduct => 'إزالة المنتج';

  @override
  String get offiProductName => 'المنتج';

  @override
  String get offiProductNameHint => 'مثال: أموكسيسيلين 500 ملغ، 12 كبسولة';

  @override
  String get offiProductQuantity => 'الكمية';

  @override
  String get offiProductUnitPrice => 'سعر الوحدة';

  @override
  String get offiAvailable => 'متوفر';

  @override
  String get offiUnavailable => 'غير متوفر';

  @override
  String get offiAvailableHint =>
      'يبقى المنتج غير المتوفر ظاهرًا في عرض السعر، دون أن يُحتسب.';

  @override
  String offiQuantity(int count) {
    return '× $count';
  }

  @override
  String get offiSave => 'حفظ';

  @override
  String get offiMedicines => 'الأدوية';

  @override
  String get offiCourseAddedByHonam => 'أجرة التوصيل، يضيفها Honam';

  @override
  String get offiOriginalReturn => 'إعادة الأصل';

  @override
  String get offiTotalToPay => 'المجموع المستحق';

  @override
  String get offiCourseNote =>
      'يحدد Honam أجرة التوصيل حسب البلد؛ وتدفعونها للمندوب بعد التوصيل.';

  @override
  String offiQuoteSend(String patient) {
    return 'إرسال عرض السعر إلى $patient';
  }

  @override
  String get offiQuoteUpdate => 'تعديل عرض السعر';

  @override
  String offiQuoteSent(String patient) {
    return 'أُرسل عرض السعر إلى $patient';
  }

  @override
  String get offiQuoteNothingAvailable =>
      'لا يوجد أي منتج متوفر: الأفضل أن ترفضوا الوصفة.';

  @override
  String offiQuoteWaiting(String patient, String date) {
    return 'أُرسل عرض السعر: أمام $patient حتى $date لقبوله.';
  }

  @override
  String get offiRejectPrescription => 'رفض الوصفة';

  @override
  String get offiRejectTitle => 'رفض الوصفة';

  @override
  String offiPatientReceivedAt(String patient, String time) {
    return '$patient · استُلمت الساعة $time';
  }

  @override
  String get offiReason => 'السبب';

  @override
  String get offiReasonUnavailable => 'منتجات غير متوفرة';

  @override
  String offiReasonUnavailableHint(String patient) {
    return 'سترى $patient صيدليات أخرى قريبة';
  }

  @override
  String get offiReasonIllegible => 'وصفة غير مقروءة أو ناقصة';

  @override
  String get offiReasonIllegibleHint => 'غالبًا ما تكفي صورة جديدة';

  @override
  String get offiReasonInPerson => 'التسليم الشخصي إلزامي';

  @override
  String offiReasonInPersonHint(String patient) {
    return 'ستتمكن $patient من استلامها من الصيدلية';
  }

  @override
  String get offiReasonExpired => 'وصفة منتهية الصلاحية أو مشكوك فيها';

  @override
  String get offiReasonExpiredHint => 'يجب تقديمها شخصيًا إلى صيدلي';

  @override
  String get offiReasonOutOfZone => 'خارج منطقة التوصيل الخاصة بكم';

  @override
  String offiReasonOutOfZoneHint(String patient) {
    return 'سترى $patient صيدليات أقرب';
  }

  @override
  String get offiReasonOther => 'سبب آخر';

  @override
  String get offiReasonOtherHint => 'اشرحوه في الرسالة';

  @override
  String offiMessageFor(String patient) {
    return 'رسالة إلى $patient';
  }

  @override
  String offiRejectMsgUnavailable(String patient) {
    return 'مرحبًا $patient، لا تتوفر لدينا اليوم جميع منتجات وصفتكم. يقترح عليكم Honam صيدليات قريبة يمكنها خدمتكم.';
  }

  @override
  String offiRejectMsgIllegible(String patient) {
    return 'مرحبًا $patient، وصفتكم غير مقروءة أو ناقصة في الصورة. هل يمكنكم إعادة إرسالها مسطّحة وواضحة؟';
  }

  @override
  String offiRejectMsgInPerson(String patient) {
    return 'مرحبًا $patient، يجب صرف هذا العلاج شخصيًا. يمكنكم الحضور لاستلامه من الصيدلية.';
  }

  @override
  String offiRejectMsgExpired(String patient) {
    return 'مرحبًا $patient، هذه الوصفة منتهية الصلاحية أو لا يمكننا اعتمادها عن بُعد. قدّموها شخصيًا إلى صيدلي.';
  }

  @override
  String offiRejectMsgOutOfZone(String patient) {
    return 'مرحبًا $patient، عنوانكم خارج منطقة التوصيل لدينا. يقترح عليكم Honam صيدليات أقرب.';
  }

  @override
  String offiRejectMsgOther(String patient) {
    return 'مرحبًا $patient، لا يمكننا صرف هذه الوصفة: ';
  }

  @override
  String get offiAskNewPhoto => 'طلب صورة جديدة بدلًا من ذلك';

  @override
  String offiAskPhotoMessage(String patient) {
    return 'مرحبًا $patient، صورة وصفتكم غير واضحة. هل يمكنكم إرسال صورة جديدة، مسطّحة وواضحة؟';
  }

  @override
  String offiMessageSentTo(String patient) {
    return 'أُرسلت الرسالة إلى $patient';
  }

  @override
  String offiRejectAndNotify(String patient) {
    return 'الرفض وإبلاغ $patient';
  }

  @override
  String get offiRejectedTitle => 'رُفضت الوصفة';

  @override
  String get offiExpiredTitle => 'انتهت صلاحية عرض السعر';

  @override
  String get offiExpiredBody =>
      'لم يُقبل عرض السعر في الوقت المحدد: أُغلق الطلب، ولا شيء للاسترداد.';

  @override
  String offiPatientNotifiedAt(String patient, String time) {
    return '$patient · أُبلغت الساعة $time';
  }

  @override
  String offiRejectedNothingPaid(String patient) {
    return 'لم تدفع $patient شيئًا: لا يوجد ما يُسترد.';
  }

  @override
  String offiMessageSentToTitle(String patient) {
    return 'أُرسلت الرسالة إلى $patient';
  }

  @override
  String get offiWhatNext => 'ما سيحدث بعد ذلك';

  @override
  String offiNext1(String patient) {
    return 'تتلقى $patient رسالتكم والسبب.';
  }

  @override
  String get offiNext2 =>
      'يقترح عليها Honam أقرب الصيدليات المفتوحة: فتعيد إرسال وصفتها إليها بلمسة واحدة.';

  @override
  String get offiNext3 => 'ينتقل الطلب إلى سجلكم مع سببه.';

  @override
  String offiPaymentTitle(String patient) {
    return 'دفع $patient';
  }

  @override
  String get offiPaymentPendingTitle => 'الدفع قيد الانتظار';

  @override
  String offiQuoteSentAt(String time) {
    return 'أُرسل عرض السعر الساعة $time';
  }

  @override
  String offiPatientRemindedAt(String patient, String time) {
    return '$patient · ذُكّرت الساعة $time';
  }

  @override
  String get offiAmountAwaited => 'المبلغ المتوقَّع';

  @override
  String offiOnYourWallet(String wallet) {
    return 'على حسابكم على Mobile Money · $wallet';
  }

  @override
  String get offiPending => 'قيد الانتظار';

  @override
  String offiPatientDeclaredPaid(String patient, String time) {
    return 'أبلغت $patient عن دفعها الساعة $time';
  }

  @override
  String get offiCheckBeforeValidating =>
      'تحقّقوا من الاستلام في تطبيق Mobile Money أو في رسالة SMS من المشغّل قبل التأكيد. لا يمر المال عبر Pokou.';

  @override
  String get offiFollowUp => 'المتابعة';

  @override
  String get offiOrder => 'الطلب';

  @override
  String get offiCourse => 'التوصيل';

  @override
  String offiOtherNumberNote(String patient) {
    return 'إذا دفعت $patient على رقم آخر، فمشغّلها وحده يمكنه استرجاع المال: فهو لا يمر أبدًا عبر Pokou.';
  }

  @override
  String get offiPaymentReceived => 'تم استلام الدفع، أبدأ التحضير';

  @override
  String get offiPaymentFinallyReceived => 'تم استلام الدفع أخيرًا';

  @override
  String get offiNotYetReceived => 'لم يصل بعد';

  @override
  String get offiConfirmPaymentTitle => 'هل تم استلام الدفع؟';

  @override
  String offiConfirmPaymentBody(String amount) {
    return 'هل تؤكدون استلام $amount على حساب Mobile Money الخاص بكم؟ ينتقل الطلب إلى التحضير وتُخصم 100 FCFA من رصيدكم.';
  }

  @override
  String get offiConfirmPaymentYes => 'نعم، تم الاستلام';

  @override
  String get offiCancelOrder => 'إلغاء الطلب';

  @override
  String get offiCancelOrderTitle => 'إلغاء الطلب؟';

  @override
  String get offiCancelOrderYes => 'إلغاء الطلب';

  @override
  String get offiCancelUnpaidBody =>
      'لم يُستلم أي شيء: أُغلق الطلب دون استرداد، وأُبلغت المريضة.';

  @override
  String get offiCancelUnpaidReason => 'لم تستلم الصيدلية الدفع';

  @override
  String get offiPaymentMissingTitle => 'لم يُستلم الدفع';

  @override
  String offiPatientAwaits(String patient, String amount) {
    return '$patient · $amount متوقَّعة';
  }

  @override
  String offiWhatPatientSaid(String patient) {
    return 'ما أبلغت عنه $patient';
  }

  @override
  String get offiTime => 'الساعة';

  @override
  String get offiAmount => 'المبلغ';

  @override
  String get offiWhatYouSee => 'ما تلاحظونه';

  @override
  String get offiNothingReceived => 'لم يصل شيء';

  @override
  String offiNothingReceivedHint(String patient) {
    return 'على $patient التحقق من الرقم والمبلغ';
  }

  @override
  String get offiDifferentAmount => 'وصل مبلغ مختلف';

  @override
  String offiDifferentAmountHint(String patient) {
    return 'أدخلوه: ستدفع $patient الباقي';
  }

  @override
  String get offiAmountReceived => 'المبلغ المستلَم';

  @override
  String get offiDontPrepareYet =>
      'لا تحضّروا شيئًا ما لم يظهر المال في حسابكم. لقطة الشاشة أو رسالة SMS المُعاد توجيهها لا تُثبت الدفع.';

  @override
  String offiNotifyPatient(String patient) {
    return 'إبلاغ $patient';
  }

  @override
  String get offiWaitMore => 'الانتظار أكثر';

  @override
  String offiNotReceivedMessage(String patient, String amount, String wallet) {
    return 'مرحبًا $patient، لم تستلم الصيدلية مبلغ $amount على $wallet. تحقّقوا من الرقم والمبلغ، ثم أعيدوا إرسال مرجع الدفع.';
  }

  @override
  String offiDifferentAmountMessage(
    String patient,
    String received,
    String expected,
    String rest,
  ) {
    return 'مرحبًا $patient، استلمت الصيدلية $received بدلًا من $expected. يبقى $rest للدفع حتى نحضّر طلبكم.';
  }

  @override
  String offiPreparationTitle(String patient) {
    return 'تحضير طلب $patient';
  }

  @override
  String get offiProductsToPrepare => 'المنتجات المطلوب تحضيرها';

  @override
  String get offiMissing => 'ناقص';

  @override
  String get offiMissingProduct => 'منتج ناقص';

  @override
  String offiMissingReason(String names) {
    return 'ناقص: $names';
  }

  @override
  String offiHonamProposes(String patient) {
    return 'يقترح Honam على $patient';
  }

  @override
  String get offiReceiveRest => 'استلام الباقي';

  @override
  String get offiReceiveRestHint => 'تُوصَّل المنتجات الأخرى';

  @override
  String get offiCancelAll => 'إلغاء الكل';

  @override
  String get offiCancelAllHint => 'والطلب من مكان آخر';

  @override
  String get offiRefunded => 'مستردَّة';

  @override
  String offiWaitingChoice(String patient) {
    return 'بانتظار اختيار $patient';
  }

  @override
  String get offiWaitingChoiceShort => 'بانتظار الاختيار';

  @override
  String get offiPatientKeeps => 'تستلم الباقي';

  @override
  String offiRefundToDo(String amount, String patient) {
    return 'ردّ $amount إلى $patient';
  }

  @override
  String offiRefundConfirmedShort(String amount) {
    return 'تأكّد ردّ $amount';
  }

  @override
  String get offiNoCourierYetNote =>
      'لم يُستدعَ أي مندوب بعد: لا يُستدعى إلا بعد أن يجهز الطلب. يُبلَّغ عن النقص الآن، لا لاحقًا.';

  @override
  String get offiCancelWholeOrder => 'إلغاء الطلب بالكامل';

  @override
  String offiCancelPaidBody(String patient, String amount) {
    return 'سيُردّ إلى $patient مبلغ $amount كاملًا، خلال ساعتين، وعلى الرقم الذي دفع فقط.';
  }

  @override
  String get offiCancelPaidReason => 'ألغت الصيدلية الطلب؛ استرداد كامل';

  @override
  String offiRefundTitle(String patient) {
    return 'الردّ إلى $patient';
  }

  @override
  String offiCancelledAt(String time) {
    return 'أُلغي الطلب الساعة $time';
  }

  @override
  String offiRequestedAt(String time) {
    return 'طُلب الساعة $time';
  }

  @override
  String offiPatientKeepsRest(String patient) {
    return 'تستلم $patient الباقي';
  }

  @override
  String offiPatientCancelsAll(String patient) {
    return 'تفضّل $patient إلغاء الكل';
  }

  @override
  String get offiToRefund => 'للردّ';

  @override
  String offiOnTheirNumber(String phone) {
    return 'على رقمها · $phone';
  }

  @override
  String get offiTheNumberThatPaid => 'الرقم الذي دفع لكم';

  @override
  String get offiCopyNumber => 'نسخ الرقم';

  @override
  String get offiRefundOnlyThisNumber =>
      'لا تردّوا المبلغ إلا إلى هذا الرقم، حتى لو أعطاكم أحدهم رقمًا آخر.';

  @override
  String get offiTransferReference => 'مرجع التحويل';

  @override
  String get offiTransferReferenceHint => 'تجدونه في رسالة SMS للتأكيد';

  @override
  String offiRefundBefore(String time, String patient, String amount) {
    return 'يجب القيام به قبل $time. يجب أن تستلم $patient مبلغ $amount: إن وُجدت رسوم فهي على حسابكم.';
  }

  @override
  String offiIRefunded(String patient) {
    return 'رددت المبلغ إلى $patient';
  }

  @override
  String offiWaitingPatientConfirm(String patient) {
    return 'بانتظار تأكيد $patient';
  }

  @override
  String get offiCancelledTitle => 'أُلغي الطلب';

  @override
  String offiPatientCancelledAt(String patient, String time) {
    return '$patient · ألغت الساعة $time';
  }

  @override
  String get offiRefundConfirmed => 'تأكّد الاسترداد';

  @override
  String offiRefundSentTo(String amount, String patient) {
    return 'أُرسل $amount إلى $patient';
  }

  @override
  String offiRefundSentToAt(String amount, String patient, String time) {
    return 'أُرسل $amount إلى $patient الساعة $time';
  }

  @override
  String offiReference(String reference) {
    return 'المرجع $reference';
  }

  @override
  String offiPatientConfirmedAt(String patient, String time) {
    return 'أكّدت $patient الاستلام الساعة $time';
  }

  @override
  String get offiCancelledNothingPaid =>
      'أُلغي الطلب قبل الدفع: لا شيء للاسترداد.';

  @override
  String offiCollectedFrom(String patient) {
    return 'المحصَّل من $patient';
  }

  @override
  String offiRefundedTo(String patient) {
    return 'المردود إلى $patient';
  }

  @override
  String get offiCourseNoCourier => 'التوصيل، لم يُستدعَ أي مندوب';

  @override
  String get offiLeftForPharmacy => 'المتبقي للصيدلية';

  @override
  String get offiWhatHonamKeeps => 'ما يقتطعه Honam';

  @override
  String offiKeptInHistory(String reason) {
    return 'يبقى الطلب في سجلكم مع سببه: $reason';
  }

  @override
  String get offiAskCourierTitle => 'طلب مندوب';

  @override
  String offiOrderOf(String patient, String address) {
    return 'طلب $patient · $address';
  }

  @override
  String get offiSearching => 'جارٍ البحث…';

  @override
  String offiSince(int minutes, int seconds) {
    return 'منذ $minutes د $seconds';
  }

  @override
  String get offiProposedAttached => 'معروضة على مندوبيكم المرتبطين';

  @override
  String offiProposedAttachedHint(int minutes) {
    return 'يرونها قبل الآخرين بـ$minutes د';
  }

  @override
  String get offiProposedZone => 'معروضة على مندوبي المنطقة';

  @override
  String get offiCourierAccepts => 'يقبل أحد المندوبين';

  @override
  String get offiCourierAcceptsHint => 'ترون اسمه، وتنتقل الشاشة إلى التوصيل';

  @override
  String get offiCoursePaidToCourier => 'أجرة توصيل مدفوعة للمندوب';

  @override
  String get offiBy => 'بواسطة';

  @override
  String get offiByYourWallet => 'صيدليتكم، من حسابها على Mobile Money';

  @override
  String offiSealedNote(String patient) {
    return 'يبقى الطرد مغلقًا، باسم $patient. لا يرى المندوب الوصفة ولا المنتجات.';
  }

  @override
  String get offiNoCourierTitle => 'لا يوجد مندوب متاح';

  @override
  String offiNoCourierBody(int minutes) {
    return 'لم يقبل أي مندوب التوصيل منذ $minutes دقيقة.';
  }

  @override
  String get offiRetrySearch => 'تحديث البحث';

  @override
  String get offiProposePickupTitle => 'اقتراح الاستلام من الصيدلية';

  @override
  String offiProposePickupBody(String patient, String amount) {
    return 'أُبلغت $patient. إذا قبلت الحضور، تردّون لها أجرة التوصيل البالغة $amount.';
  }

  @override
  String get offiProposePickup => 'اقتراح الاستلام';

  @override
  String offiPickupMessage(String patient, String amount) {
    return 'مرحبًا $patient، لا يوجد مندوب متاح حاليًا. يمكنكم استلام طلبكم من الصيدلية: وسنردّ لكم حينها أجرة التوصيل البالغة $amount.';
  }

  @override
  String get offiInviteCouriers => 'دعوة مندوبيكم المعتادين';

  @override
  String get offiBackToOrders => 'العودة إلى الطلبات';

  @override
  String offiDeliveryTitle(String patient) {
    return 'توصيل طلب $patient';
  }

  @override
  String get offiVerifiedCourier => 'مندوب موثّق';

  @override
  String offiAcceptedAt(String time) {
    return 'قبل التوصيل الساعة $time.';
  }

  @override
  String get offiWrite => 'مراسلة';

  @override
  String get offiHandover => 'تسليم الطرد';

  @override
  String offiCheckSealed(String patient) {
    return 'كيس مغلق، باسم $patient.';
  }

  @override
  String get offiCheckDosage => 'الجرعة مكتوبة على كل علبة';

  @override
  String get offiCheckPhoto => 'الشخص عند المنضدة هو صاحب الصورة';

  @override
  String get offiAfterDelivery => 'بعد التوصيل';

  @override
  String offiAfterDeliveryBody(String patient, String courier) {
    return 'تعطي $patient رمزها إلى $courier، الذي يدخله في Honam: فيُغلق الطلب.';
  }

  @override
  String offiCourseToPay(String courier) {
    return 'أجرة توصيل مستحقة لـ $courier';
  }

  @override
  String offiHandedTo(String courier) {
    return 'سُلّم الطرد إلى $courier';
  }

  @override
  String get offiFollowDelivery => 'متابعة التوصيل';

  @override
  String get offiReportDefault => 'الإبلاغ عن تقصير المندوب';

  @override
  String offiHandedAt(String courier, String time) {
    return 'سُلّم الطرد إلى $courier الساعة $time';
  }

  @override
  String get offiTrackingNote =>
      'يُحدَّث الموقع كل 15 ثانية، ويبقى ظاهرًا حتى إدخال الرمز. ولا يُحتفظ به بعد التوصيل.';

  @override
  String offiDeliveredTo(String patient) {
    return 'وُصّلت إلى $patient';
  }

  @override
  String offiCodeEnteredBy(String courier, String time) {
    return 'أدخل $courier الرمز الساعة $time';
  }

  @override
  String get offiToSettle => 'للتسوية';

  @override
  String offiPayCourierOn(String courier) {
    return 'ادفعوا لـ $courier على حسابه على Mobile Money:';
  }

  @override
  String get offiNoFeeOnPayment => 'لا يقتطع Pokou شيئًا من هذا الدفع.';

  @override
  String offiPaidToCourier(String courier) {
    return 'دُفعت أجرة التوصيل إلى $courier';
  }

  @override
  String offiIPaid(String courier) {
    return 'دفعت لـ $courier';
  }

  @override
  String offiWaitingCourierConfirm(String courier) {
    return 'بانتظار تأكيد $courier';
  }

  @override
  String get offiOriginal => 'الوصفة الأصلية';

  @override
  String get offiOriginalBack => 'مستلَمة';

  @override
  String offiOriginalCollected(String courier, String time) {
    return 'استلمها $courier الساعة $time، ويعيدها في زيارته القادمة.';
  }

  @override
  String offiOriginalWithCourier(String courier) {
    return 'لدى $courier، يعيدها في زيارته القادمة.';
  }

  @override
  String offiOriginalReturnedAt(String date) {
    return 'أُعيدت إلى الصيدلية يوم $date.';
  }

  @override
  String get offiOriginalReceived => 'تم استلام الأصل';

  @override
  String get offiClosedTitle => 'طلب مغلق';

  @override
  String offiPatientDeliveredAt(String patient, String time) {
    return '$patient · وُصّلت الساعة $time';
  }

  @override
  String get offiCourseSettled => 'تمت تسوية أجرة التوصيل';

  @override
  String offiCourseSettledBody(String amount, String courier, String time) {
    return 'دُفع $amount إلى $courier؛ وأكّد $courier الاستلام الساعة $time.';
  }

  @override
  String get offiReportDeliveryDefault => 'الإبلاغ عن خلل في التوصيل';

  @override
  String get offiCouriersTitle => 'مندوبوكم';

  @override
  String get offiInviteYourCouriers => 'ادعوا مندوبيكم المعتادين';

  @override
  String offiInviteYourCouriersBody(int minutes) {
    return 'تُعرض عليهم طلبات التوصيل الخاصة بكم أولًا، لمدة $minutes د، قبل مندوبي المنطقة الآخرين. ويبقون أحرارًا في قبول صيدليات أخرى. يجب أن يكونوا مندوبين معتمدين لدى Pokou.';
  }

  @override
  String get offiNoAttachedCourier => 'لا يوجد مندوب مرتبط حتى الآن.';

  @override
  String offiDefaults(int count) {
    return 'حالات التقصير: $count';
  }

  @override
  String offiUnpaidCourses(int count) {
    return 'توصيلات مستحقة الدفع: $count';
  }

  @override
  String offiCoursesCount(int count) {
    return 'التوصيلات: $count';
  }

  @override
  String get offiAttached => 'مرتبط';

  @override
  String get offiCourierSuspended => 'موقوف';

  @override
  String get offiShareLink => 'مشاركة الرابط';

  @override
  String get offiAttachByNumber => 'ربط';

  @override
  String get offiAttachHint => 'رقم مندوب Pokou معتمد مسبقًا.';

  @override
  String get offiCourierNumber => 'رقم المندوب';

  @override
  String get offiAttach => 'ربط';

  @override
  String get offiCourierAttached => 'تم ربط المندوب';

  @override
  String get offiCouriersNote =>
      'إن لم يتوفر مندوب مرتبط، يُعرض التوصيل على مندوبي المنطقة، كالمعتاد.';

  @override
  String get offiDetachHint => 'اضغطوا مطوّلًا على مندوب لإزالته.';

  @override
  String offiDetachTitle(String name) {
    return 'إزالة $name؟';
  }

  @override
  String get offiDetachBody =>
      'لن يرى طلبات التوصيل الخاصة بكم أولًا بعد الآن.';

  @override
  String get offiDetach => 'إزالة';

  @override
  String offiCourierInviteText(String pharmacy) {
    return 'وصّل لصالح $pharmacy مع Honam: ثبّت Pokou وكن مندوبًا';
  }

  @override
  String offiChatSubtitle(String patient) {
    return 'مندوب موثّق · توصيل طلب $patient';
  }

  @override
  String offiChatNotice(String patient) {
    return 'محادثة بين الصيدلية والمندوب، مرتبطة بتوصيل طلب $patient. لا تراها المريضة. وتبقى الأرقام مخفية.';
  }

  @override
  String get offiQuickReady => 'الطرد جاهز';

  @override
  String get offiQuickWhere => 'أين أنتم؟';

  @override
  String get offiQuickThanks => 'شكرًا';

  @override
  String offiWriteTo(String courier) {
    return 'اكتبوا إلى $courier…';
  }

  @override
  String get offiSend => 'إرسال';

  @override
  String get offiDefectTitle => 'الإبلاغ عن تقصير';

  @override
  String offiCourseOf(String courier, String date) {
    return 'توصيل $courier · $date';
  }

  @override
  String get offiWhatHappened => 'ماذا حدث؟';

  @override
  String get offiDefectNoShow => 'لم يحضر المندوب أبدًا';

  @override
  String get offiDefectLate => 'تأخير كبير، دون إشعار';

  @override
  String get offiDefectDamaged => 'طرد مفتوح أو تالف';

  @override
  String get offiDefectOriginal => 'لم تُعَد الوصفة الأصلية';

  @override
  String get offiDefectBehaviour => 'سلوك غير لائق';

  @override
  String get offiDetails => 'تفاصيل';

  @override
  String offiDefectNoteOngoing(String courier) {
    return 'يُحتسب التقصير على $courier ويعود الطلب إلى حالة «جاهز» لمندوب آخر. عند التقصير الثالث، يُوقف حساب المندوب.';
  }

  @override
  String offiDefectNoteDelivered(String courier) {
    return 'يُحتسب التقصير على $courier. عند التقصير الثالث، يُوقف حساب المندوب.';
  }

  @override
  String get offiSendReport => 'إرسال البلاغ';

  @override
  String get offiDefaultSent => 'أُرسل البلاغ';

  @override
  String get offiHistoryTitle => 'السجل';

  @override
  String get offiPreviousMonth => 'الشهر السابق';

  @override
  String get offiNextMonth => 'الشهر التالي';

  @override
  String get offiStatDelivered => 'موصَّلة';

  @override
  String get offiStatCollected => 'المحصَّل';

  @override
  String get offiStatCollectedHint => 'الأدوية والتوصيل';

  @override
  String get offiStatCancelled => 'ملغاة';

  @override
  String get offiFilterAll => 'الكل';

  @override
  String get offiFilterDelivered => 'موصَّلة';

  @override
  String get offiFilterCancelled => 'ملغاة';

  @override
  String get offiHistoryEmpty => 'لا شيء هذا الشهر';

  @override
  String get offiHistoryEmptyBody =>
      'تظهر هنا الطلبات الموصَّلة أو المرفوضة أو الملغاة.';

  @override
  String offiDeliveredAtShort(String time) {
    return 'وُصّلت الساعة $time';
  }

  @override
  String get offiExportMonth => 'تصدير الشهر بصيغة CSV';

  @override
  String get offiCsvDate => 'التاريخ';

  @override
  String get offiCsvOrder => 'الطلب';

  @override
  String get offiCsvPatient => 'المريضة';

  @override
  String get offiCsvStatus => 'الحالة';

  @override
  String get offiCsvMedicines => 'الأدوية (FCFA)';

  @override
  String get offiCsvCourse => 'التوصيل (FCFA)';

  @override
  String get offiCsvTotal => 'المحصَّل (FCFA)';

  @override
  String get offiCsvRefunded => 'المردود (FCFA)';

  @override
  String get offiCsvCourier => 'المندوب';

  @override
  String get offiSubscriptionTitle => 'الاشتراك';

  @override
  String get offiPlanWetri => 'Wétri HONAM';

  @override
  String get offiPlanEpe => 'ÉPÉ HONAM';

  @override
  String get offiActive => 'نشط';

  @override
  String offiPerMonthHt(String amount) {
    return '$amount دون ضريبة شهريًا';
  }

  @override
  String offiTtcWithVat(String amount, int vat) {
    return 'أي $amount شاملة ضريبة القيمة المضافة البالغة $vat٪';
  }

  @override
  String offiNextPayment(String date) {
    return 'الدفعة القادمة يوم $date';
  }

  @override
  String get offiRenewNow => 'التجديد الآن';

  @override
  String get offiChoose => 'اختيار هذه الباقة';

  @override
  String get offiPaidByCashPay =>
      'الدفع على pokou.app: Mobile Money أو البطاقة';

  @override
  String offiFreeMonths(int months) {
    return 'أشهر مجانية: $months';
  }

  @override
  String offiEpePitch(String price, String instead, String ttc) {
    return '$price دون ضريبة سنويًا بدلًا من $instead، أي $ttc شاملة الضريبة';
  }

  @override
  String get offiSwitchToYearly => 'الانتقال إلى الاشتراك السنوي';

  @override
  String get offiCreditTitle => 'رصيد الطلبات';

  @override
  String get offiCreditSubtitle => '100 FCFA لكل طلب مدفوع';

  @override
  String get offiCreditBalance => 'الرصيد';

  @override
  String offiOrdersLeft(int count) {
    return 'أي ما يعادل $count من الطلبات المدفوعة';
  }

  @override
  String get offiCreditLow => 'الرصيد على وشك النفاد';

  @override
  String offiBuyCredit(String ht, String ttc) {
    return 'شراء $ht دون ضريبة · $ttc شاملة الضريبة';
  }

  @override
  String get offiPricesHt =>
      'الأسعار دون ضريبة، وتُضاف ضريبة القيمة المضافة للبلد. لا يُمنح شيء قبل تأكيد الدفع.';

  @override
  String get offiPaymentPending =>
      'الدفع جارٍ: يظهر الاشتراك أو الرصيد فور تأكيده.';

  @override
  String get offiAccountTitle => 'الحساب';

  @override
  String get offiOpeningHours => 'ساعات العمل';

  @override
  String get offiCounterPhone => 'هاتف المنضدة';

  @override
  String get offiReceivingWallet => 'حساب Mobile Money للاستلام';

  @override
  String get offiWalletVerified => 'موثّق';

  @override
  String get offiWalletPending => 'التحقق قيد الانتظار';

  @override
  String offiAttachedCount(int count) {
    return 'المرتبطون: $count';
  }

  @override
  String get offiOnDuty => 'صيدلية مناوبة';

  @override
  String get offiOnDutyHint => 'يرى المرضى عبارة «مناوبة» في الدليل.';

  @override
  String get offiTeamNote =>
      'لتغيير العنوان أو ساعات العمل أو حساب Mobile Money أو لإضافة زميل، راسلوا دعم Pokou.';

  @override
  String get courierTransportMoto => 'دراجة نارية';

  @override
  String get courierTransportBike => 'دراجة هوائية';

  @override
  String get courierTransportWalk => 'سيرًا على الأقدام';

  @override
  String get honamPAddAddress => 'إضافة عنوان التوصيل';

  @override
  String get honamPAmountToSend => 'المبلغ المطلوب إرساله';

  @override
  String honamPArrivesAround(String name, String time) {
    return 'يصل $name حوالي الساعة $time';
  }

  @override
  String honamPArrivesIn(String name, int minutes) {
    return 'يصل $name خلال $minutes د';
  }

  @override
  String honamPAtKm(String km) {
    return 'على بعد $km كم';
  }

  @override
  String honamPCallRelayed(String name) {
    return 'الاتصال بـ $name عبر Pokou، برقم مخفي';
  }

  @override
  String honamPCancelAllBody(String amount) {
    return 'لن يُوصَّل شيء. تردّ لك الصيدلية $amount.';
  }

  @override
  String honamPCheckRecipient(String pharmacy) {
    return 'تأكّد أن مشغّلك يعرض فعلًا «$pharmacy» قبل التأكيد. تُطبَّق رسوم المشغّل.';
  }

  @override
  String get honamPCodeLater =>
      'يظهر رمز التسليم عندما يكون المندوب في الطريق. لا تعطه إلا له، لحظة تسليمك الطرد.';

  @override
  String get honamPCopyAmount => 'نسخ المبلغ';

  @override
  String honamPCurrentLine(String pharmacy, String amount) {
    return '$pharmacy · $amount، شاملة أجرة التوصيل';
  }

  @override
  String get honamPCurrentOrder => 'الطلب الجاري';

  @override
  String honamPDeliverTo(String address) {
    return 'التوصيل إلى $address';
  }

  @override
  String get honamPDeliveryByHonam => 'أجرة التوصيل، يضيفها Honam';

  @override
  String get honamPDialUssd => 'طلب رمز USSD';

  @override
  String get honamPFollowOrder => 'متابعة طلبي';

  @override
  String get honamPFollowWithoutMap => 'المتابعة بدون الخريطة';

  @override
  String get honamPGeneric => 'دواء جنيس';

  @override
  String honamPGenericOffered(String names) {
    return 'يُقترح عليك دواء جنيس لـ: $names. لديك سؤال؟ راسل الصيدلية قبل الدفع.';
  }

  @override
  String honamPGiveCodeOnly(String name) {
    return 'لا تعطه إلا لـ $name، عندما يسلّمك الطرد.';
  }

  @override
  String honamPGoingToPharmacy(String name) {
    return '$name في طريقه لاستلام طلبك من الصيدلية';
  }

  @override
  String get honamPHome => 'منزلك';

  @override
  String get honamPInDelivery => 'الطلب قيد التوصيل';

  @override
  String get honamPInProgress => 'جارية';

  @override
  String honamPKeepRestBody(String amount) {
    return 'يُوصَّل باقي طلبك. تردّ لك الصيدلية $amount.';
  }

  @override
  String honamPLandmark(String landmark) {
    return 'علامة مميزة: $landmark';
  }

  @override
  String get honamPLandmarkHint => 'بوابة زرقاء مقابل الكشك';

  @override
  String get honamPLandmarkLabel => 'علامة مميزة للمندوب';

  @override
  String get honamPLater => 'لاحقًا';

  @override
  String get honamPLightTracking =>
      'متابعة خفيفة، شبه خالية من استهلاك البيانات: لا تُحمَّل الخريطة إلا إذا طلبتها. إنه الوضع الافتراضي مع توفير البيانات.';

  @override
  String get honamPMessageHint => 'يُرجى التوصيل قبل الساعة 13، شكرًا';

  @override
  String get honamPMessageToPharmacy => 'رسالة إلى الصيدلية';

  @override
  String honamPMissingLead(String pharmacy, String reason) {
    return 'لم يعد هذا المنتج متوفرًا لدى $pharmacy: $reason. ماذا تفضّل؟';
  }

  @override
  String get honamPMissingNoAnswer =>
      'إن لم تردّ خلال 15 دقيقة، يُلغى كل شيء ويُردّ المبلغ.';

  @override
  String get honamPMore => 'خيارات أخرى';

  @override
  String get honamPMyOrder => 'طلبي';

  @override
  String honamPNothingPaid(String pharmacy) {
    return '$pharmacy · لم يُدفع شيء';
  }

  @override
  String get honamPOnItsWallet => 'على تطبيق Mobile Money الخاص بها';

  @override
  String honamPOrderOf(String pharmacy) {
    return 'طلب من $pharmacy';
  }

  @override
  String honamPPaidOrderOf(String pharmacy) {
    return '$pharmacy · طلب مدفوع';
  }

  @override
  String get honamPPast => 'السابقة';

  @override
  String get honamPPastQuestion =>
      'لديك سؤال عن طلب سابق؟ افتحه: تبقى المحادثة مع الصيدلية فيه.';

  @override
  String honamPPayAmount(String amount) {
    return 'دفع $amount';
  }

  @override
  String get honamPPayDirectly =>
      'تدفع للصيدلية مباشرة من حسابك على Mobile Money. لا يلمس Pokou المال ولا يأخذ شيئًا من ثمن الأدوية.';

  @override
  String get honamPPayTitle => 'الدفع للصيدلية';

  @override
  String honamPPharmacyHonam(String pharmacy) {
    return '$pharmacy · Honam';
  }

  @override
  String get honamPPhotoAdded => 'أُضيفت الصورة';

  @override
  String get honamPPhotoHelp => 'الصفحة كاملة ظاهرة، بما فيها اسم الطبيب.';

  @override
  String get honamPPillCancelled => 'ملغى';

  @override
  String get honamPPillDelivered => 'تم التوصيل';

  @override
  String get honamPPillExpired => 'منتهي الصلاحية';

  @override
  String get honamPPillOnTheWay => 'في الطريق';

  @override
  String get honamPPillPreparing => 'قيد التحضير';

  @override
  String get honamPPillRefundPending => 'بانتظار الاسترداد';

  @override
  String get honamPPillRefunded => 'مستردّ';

  @override
  String get honamPPillRejected => 'مرفوض';

  @override
  String get honamPPillToPay => 'عرض سعر للدفع';

  @override
  String get honamPPillWaitingQuote => 'بانتظار عرض السعر';

  @override
  String get honamPPrescriptionSent => 'أُرسلت الوصفة';

  @override
  String get honamPPrivacyNotice =>
      'لا ترى صورتك إلا الصيدلية المختارة. لا يرى المندوب الوصفة ولا المنتجات.';

  @override
  String honamPProducts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتجًا',
      few: '$count منتجات',
      two: 'منتجان',
      one: 'منتج واحد',
    );
    return '$_temp0';
  }

  @override
  String honamPQuoteFrom(String pharmacy) {
    return 'عرض سعر من $pharmacy';
  }

  @override
  String get honamPReason => 'السبب';

  @override
  String honamPReceivedAt(String when) {
    return 'استُلم $when';
  }

  @override
  String honamPRef(String reference) {
    return 'المرجع $reference';
  }

  @override
  String honamPReferenceHelp(String operator) {
    return 'في رسالة SMS للتأكيد من $operator';
  }

  @override
  String honamPRefundDone(String amount) {
    return 'تم استلام مبلغ الاسترداد $amount.';
  }

  @override
  String honamPRefundToPayer(String wallet) {
    return 'يصل المبلغ المردود خلال ساعتين، وعلى الرقم الذي دفع فقط: $wallet.';
  }

  @override
  String get honamPRefuseQuote => 'رفض عرض السعر';

  @override
  String get honamPRefusedTitle => 'رُفضت الوصفة';

  @override
  String get honamPRetake => 'إعادة التصوير';

  @override
  String get honamPSamePhoto => 'تُرسل الصورة نفسها: لا داعي لإعادة أي شيء.';

  @override
  String get honamPSeeQuoteAndPay => 'عرض السعر والدفع';

  @override
  String get honamPSendElsewhere => 'الإرسال إلى صيدلية أخرى';

  @override
  String honamPSendTo(String pharmacy) {
    return 'الإرسال إلى $pharmacy';
  }

  @override
  String honamPSentAt(String pharmacy, String when) {
    return '$pharmacy · أُرسلت $when';
  }

  @override
  String get honamPShowMap => 'عرض الخريطة';

  @override
  String get honamPStepDelivered => 'تم التوصيل';

  @override
  String get honamPStepOnTheWay => 'في الطريق';

  @override
  String get honamPStepPaid => 'مدفوع';

  @override
  String get honamPStepPaymentReceived => 'استلمت الصيدلية دفعتك';

  @override
  String get honamPStepPaymentSignaled => 'تم الإبلاغ عن الدفع';

  @override
  String get honamPStepPharmacyChecks => 'تتحقق الصيدلية من الاستلام';

  @override
  String get honamPStepPreparing => 'التحضير، ثم انطلاق المندوب';

  @override
  String get honamPStepPreparingBody => 'تتابع التوصيل وتتلقى رمزك';

  @override
  String get honamPStepQuote => 'عرض السعر';

  @override
  String get honamPStepSent => 'مُرسَل';

  @override
  String honamPToPharmacy(String pharmacy) {
    return 'إلى $pharmacy';
  }

  @override
  String honamPTodayAt(String time) {
    return 'اليوم، $time';
  }

  @override
  String honamPTomorrowAt(String time) {
    return 'غدًا، $time';
  }

  @override
  String get honamPTotalToPay => 'المجموع المستحق';

  @override
  String honamPUpdatedSecondsAgo(int seconds) {
    return 'حُدّث منذ $seconds ث';
  }

  @override
  String honamPValidUntil(String when) {
    return 'صالح حتى $when';
  }

  @override
  String get honamPValidateChoice => 'تأكيد اختياري';

  @override
  String get honamPVerifiedCourier => 'مندوب موثّق';

  @override
  String honamPWaitingQuoteBody(String pharmacy) {
    return 'تقرأ $pharmacy وصفتك وتُعدّ عرض السعر. ستتلقى إشعارًا فور وصوله.';
  }

  @override
  String get honamPWriteToPharmacy => 'مراسلة الصيدلية';

  @override
  String honamPYesterdayAt(String time) {
    return 'أمس، $time';
  }

  @override
  String get courierAccept => 'قبول';

  @override
  String get courierAcceptConditions => 'أوافق على شروط المندوب';

  @override
  String get courierAccident => 'حادث أو عطل';

  @override
  String get courierAccidentBody => 'تُبلَّغ الصيدلية ويُعاد إسناد التوصيل';

  @override
  String get courierAddZone => 'إضافة حي';

  @override
  String get courierAddressNotFound => 'العنوان غير موجود';

  @override
  String courierAddressNotFoundBody(String name) {
    return 'تم إبلاغ $name ويمكنه إرشادك عبر الرسائل';
  }

  @override
  String courierAfterHandover(String pharmacy, String amount) {
    return 'بعد التسليم: تُخصم التوصيلة من فترتك التجريبية أو من باقتك، وتدفع لك $pharmacy مبلغ $amount على حسابك على Mobile Money. وتؤكد الاستلام في وضع المندوب.';
  }

  @override
  String get courierAfternoon => 'بعد الظهر';

  @override
  String get courierAlreadyValidated => 'معتمد مسبقًا';

  @override
  String get courierAnswerIn30 => 'أجب خلال 30 ثانية';

  @override
  String get courierApplicationOpen30 => 'يبقى طلبك مفتوحًا لمدة 30 يومًا.';

  @override
  String courierAskCode(String name) {
    return 'اطلب الرمز من $name: يظهر في تطبيقه. أدخله عندما تسلّمه الطرد.';
  }

  @override
  String courierAtTheLatest(String when) {
    return 'في موعد أقصاه $when';
  }

  @override
  String get courierAvailable => 'متاح';

  @override
  String get courierAvailableBody => 'تصلك التوصيلات، حتى وأنت تتحدث';

  @override
  String get courierAwaitingPayment => 'تم التوصيل · بانتظار دفع الصيدلية';

  @override
  String get courierBack => 'الوجه الخلفي';

  @override
  String get courierBackToPokou => 'العودة إلى Pokou';

  @override
  String get courierBackWhereYouWere => 'كنت في قسم آخر: ستعود إليه بعد ردّك.';

  @override
  String get courierBecome => 'أنضم إلى Win Pokou';

  @override
  String courierBefore(String when) {
    return 'قبل $when';
  }

  @override
  String get courierBirthDate => 'تاريخ الميلاد';

  @override
  String courierCallAgain(String name) {
    return 'معاودة الاتصال بـ $name، برقم مخفي';
  }

  @override
  String courierCallPatient(String name) {
    return 'الاتصال بـ $name';
  }

  @override
  String get courierCallRelayed => 'مكالمة عبر Pokou، برقم مخفي';

  @override
  String get courierChooseDate => 'اختيار التاريخ';

  @override
  String courierChoosePack(String pack) {
    return 'اختيار $pack';
  }

  @override
  String get courierChooseYourPack => 'اختر باقتك لتواصل التوصيل';

  @override
  String get courierCodeRefused => 'الرمز مرفوض';

  @override
  String courierCodeRefusedBody(String name) {
    return 'تحقّق من الأرقام مع $name، ثم أعد المحاولة';
  }

  @override
  String get courierContactSupport => 'التواصل مع الدعم';

  @override
  String get courierContest => 'اعتراض';

  @override
  String get courierContestDefault => 'الاعتراض على هذا التقصير';

  @override
  String get courierContestHint => 'ما حدث، في بضع كلمات';

  @override
  String get courierContestHow =>
      'إذا اعترضت، يقارن الدعم وقت الاستلام وموقعك أثناء التوصيل والمكالمات التي أُجريت عبر Pokou.';

  @override
  String get courierContestSent => 'أُرسل الاعتراض إلى الدعم';

  @override
  String get courierContinue => 'متابعة';

  @override
  String get courierCopyLink => 'نسخ رابطي';

  @override
  String get courierCouldNotVerify => 'لم يتمكن الدعم من التحقق من هويتك.';

  @override
  String courierCountOf(int count, int total) {
    return '$count من $total';
  }

  @override
  String courierDefaultLead(String pharmacy, String when) {
    return 'أبلغت $pharmacy عن تقصير في توصيلة $when.';
  }

  @override
  String get courierDefaultTitle => 'تم الإبلاغ عن تقصير';

  @override
  String get courierDefaults => 'حالات التقصير';

  @override
  String get courierDefaultsInProgress => 'حالات تقصير قيد المعالجة';

  @override
  String get courierDelivered => 'سُلّم الطرد: تم اعتماد التوصيلة.';

  @override
  String get courierDelivery => 'التوصيل';

  @override
  String courierDeliveryAt(String address) {
    return 'التوصيل: $address';
  }

  @override
  String courierDeliveryTo(String name) {
    return 'التوصيل إلى $name';
  }

  @override
  String get courierDocCni => 'بطاقة الهوية الوطنية';

  @override
  String get courierDocPassport => 'جواز السفر';

  @override
  String get courierDocVoter => 'بطاقة الناخب';

  @override
  String get courierDone => 'تم';

  @override
  String courierEarned(String amount) {
    return 'ربحت $amount';
  }

  @override
  String courierEarningsNote(String wallet) {
    return 'تدفع لك كل صيدلية أجرة التوصيل على حسابك على Mobile Money $wallet. يُبلَّغ عن الدفع المتأخر من صفحة التوصيلة.';
  }

  @override
  String get courierEarningsTitle => 'توصيلاتي وأرباحي';

  @override
  String get courierEnterCode => 'إدخال الرمز';

  @override
  String get courierEvening => 'المساء';

  @override
  String get courierFirstDeliveryDone => 'تمت أول توصيلة';

  @override
  String get courierFiveAttempts => '5 محاولات كحد أقصى. تُسجَّل كل محاولة.';

  @override
  String get courierFree => 'مجاني';

  @override
  String get courierFri => 'الجمعة';

  @override
  String get courierFriendActive => 'مندوب نشط';

  @override
  String get courierFriendApplying => 'التسجيل جارٍ';

  @override
  String get courierFriendDeclined => 'لم يُقبل';

  @override
  String courierFriendMessage(String code) {
    return 'مرحبًا! أوصّل لصالح Honam مع Pokou: أُدفع عن كل توصيلة، قرب منزلك، وفي الوقت الذي تريده. انضم إليّ برمزي $code.';
  }

  @override
  String get courierFriendNotice =>
      'تحصل على توصيلات مجانية عندما يُنهي صديقك أول توصيلة له. الدعوة مخصصة لمن بلغوا 18 عامًا فأكثر، في مدينة يعمل فيها Honam.';

  @override
  String courierFromPerMonth(String amount) {
    return '$amount شهريًا';
  }

  @override
  String get courierFront => 'الوجه الأمامي';

  @override
  String get courierGains => 'الأرباح';

  @override
  String courierGiftNotice(int count) {
    return 'تحصل على $count توصيلات مجانية عندما يُنهي من دعوته أول توصيلة له.';
  }

  @override
  String get courierGoOffline => 'التحوّل إلى غير متاح';

  @override
  String get courierGoOnline => 'التحوّل إلى متاح';

  @override
  String get courierGoToMode => 'الانتقال إلى وضع المندوب';

  @override
  String get courierHandoverCode => 'رمز التسليم';

  @override
  String get courierHonamOpen => 'Honam متاح';

  @override
  String get courierHowDoYouDeliver => 'كيف توصّل؟';

  @override
  String get courierHowMuch => 'كم يمكنني أن أربح؟';

  @override
  String courierHt(String amount) {
    return '$amount دون ضريبة';
  }

  @override
  String get courierIdDocument => 'وثيقة الهوية';

  @override
  String get courierIdNameNotice =>
      'يجب أن يكون الاسم على وثيقتك هو اسم صاحب حسابك على Mobile Money.';

  @override
  String get courierIdPrivacy =>
      'تُستخدم وثيقتك فقط للتحقق من هويتك. وهي مشفّرة وتُحذف بعد 30 يومًا من صدور القرار.';

  @override
  String courierInviteMessage(String code, String link) {
    return 'وصّل لصالح Honam معي: تُدفع عن كل توصيلة، قرب منزلك. رمزي: $code — $link';
  }

  @override
  String courierInviteSubtitle(int count) {
    return '$count توصيلات مجانية بعد أول توصيلة له';
  }

  @override
  String get courierInviteTitle => 'ادعُ مندوبًا';

  @override
  String courierInvitedBy(String name) {
    return 'بدعوة من $name';
  }

  @override
  String courierInviterCodeApplied(String code) {
    return 'مندوب موثّق · تم تطبيق الرمز $code';
  }

  @override
  String courierInviterGets(String name, int count) {
    return 'أوصى بك $name: سيحصل على $count توصيلات مجانية عندما تُنهي أول توصيلة لك.';
  }

  @override
  String get courierItemBack => 'الوجه الخلفي للوثيقة غير مقروء';

  @override
  String get courierItemFront => 'الوجه الأمامي للوثيقة غير مقروء';

  @override
  String get courierItemSelfie => 'صورة سيلفي';

  @override
  String get courierItemWallet => 'حساب Mobile Money';

  @override
  String get courierItinerary => 'المسار';

  @override
  String courierKmAfterPickup(String km) {
    return '$km كم بعد الاستلام';
  }

  @override
  String courierKmFromYou(String km) {
    return 'على بعد $km كم منك';
  }

  @override
  String get courierLaunchCaption =>
      '5 توصيلات مجانية وشهران من العضوية هدية: لا تدفع إلا باقتك';

  @override
  String get courierLaunchLine => 'إذا افتُتح Honam للتو في مدينتك';

  @override
  String get courierLetGo => 'تفويت هذه التوصيلة';

  @override
  String courierMembershipAndPack(String pack) {
    return 'العضوية وباقة $pack';
  }

  @override
  String courierMembershipAndPackOf(String month) {
    return 'العضوية وباقة $month';
  }

  @override
  String courierMembershipAndPackTtc(String amount) {
    return 'العضوية والباقة: $amount شاملة الضريبة شهريًا';
  }

  @override
  String get courierMembershipFirst =>
      'تُدفع العضوية أولًا؛ ثم تُختار الباقة في الشاشة نفسها.';

  @override
  String get courierMembershipLine => 'عضوية Win Pokou';

  @override
  String courierMinutesOf(int minutes, int total) {
    return '$minutes د من $total';
  }

  @override
  String get courierMon => 'الإثنين';

  @override
  String get courierMonthEarnings => 'أرباح الشهر';

  @override
  String get courierMoreRides => 'توصيلات إضافية هذا الشهر';

  @override
  String get courierMorning => 'الصباح';

  @override
  String get courierNeedAge => '18 عامًا فأكثر، ووثيقة هوية';

  @override
  String get courierNeedPhone => 'هاتف ذكي وحساب Mobile Money';

  @override
  String get courierNeedVehicle =>
      'رخصة A للدراجة النارية وB للسيارة؛ وإلا فدراجة هوائية أو قدماك للتوصيلات القريبة';

  @override
  String get courierNetForYou => 'الصافي لك';

  @override
  String get courierNewRide => 'توصيلة جديدة';

  @override
  String get courierNewRideMode => 'توصيلة جديدة · وضع المندوب';

  @override
  String get courierNewRideNearby => 'توصيلة جديدة بالقرب منك';

  @override
  String courierNoAnswer(String name) {
    return '$name لا يردّ';
  }

  @override
  String get courierNoAnswerBody =>
      'يتصل به Pokou ويُبلغه. انتظر 10 دقائق في المكان.';

  @override
  String courierNoAnswerReturn(String pharmacy) {
    return 'إن لم يردّ خلال 10 دقائق، تعيد الطرد مغلقًا إلى $pharmacy. ولا يُعدّ ذلك تقصيرًا منك.';
  }

  @override
  String get courierNoReferrals => 'لا أحد بعد: شارك رابطك.';

  @override
  String get courierNoon => 'الظهر';

  @override
  String get courierNotNow => 'ليس الآن';

  @override
  String courierNotYetBody(String city) {
    return 'لم تنضم أي صيدلية في $city إلى Honam بعد: لن تكون هناك توصيلات لك. سنُبلغك فور وصولها.';
  }

  @override
  String courierNotYetIn(String city) {
    return 'Honam غير متاح بعد في $city';
  }

  @override
  String get courierNotifyMe => 'أعلمني';

  @override
  String courierOfferCityOpen(String city) {
    return '$city · Honam متاح';
  }

  @override
  String get courierOfferTitle => 'انضم إلى Win Pokou';

  @override
  String get courierOriginalToReturn => 'أصل يجب إعادته';

  @override
  String courierPackDifference(String from, String to) {
    return 'الفرق $from ← $to';
  }

  @override
  String courierPackExhausted(String pack) {
    return 'نفدت باقتك $pack';
  }

  @override
  String courierPackExhaustedBody(String amount, String pack) {
    return 'تُكسبك هذه التوصيلة $amount. انتقل إلى $pack بدفع الفرق فقط واقبلها.';
  }

  @override
  String get courierPackExhaustedNoNext =>
      'لديك أكبر باقة: انتظر الشهر القادم أو فوّت هذه التوصيلة.';

  @override
  String get courierPackForYou => 'الباقة التي تناسبك';

  @override
  String courierPackLeft(String pack, int left, int total) {
    return '$pack: $left توصيلات متبقية من $total';
  }

  @override
  String courierPackLine(String pack) {
    return 'باقة $pack';
  }

  @override
  String courierPackRides(String pack, int count) {
    return '$pack · $count توصيلات';
  }

  @override
  String get courierPaid => 'مدفوعة';

  @override
  String get courierPaidByPharmacy =>
      'تدفعها الصيدلية على حسابك على Mobile Money، في الوقت الذي تريده، قرب منزلك';

  @override
  String get courierPaidByPharmacyShort =>
      'تدفعها الصيدلية على حسابك على Mobile Money';

  @override
  String get courierPaidOnYourWallet =>
      'دفعتها الصيدلية على حسابك على Mobile Money.';

  @override
  String courierPaidRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توصيلة مدفوعة',
      few: '$count توصيلات مدفوعة',
      two: 'توصيلتان مدفوعتان',
      one: 'توصيلة مدفوعة واحدة',
      zero: 'لا توجد توصيلات مدفوعة',
    );
    return '$_temp0';
  }

  @override
  String courierPayByCashPay(String amount) {
    return 'دفع $amount';
  }

  @override
  String get courierPending => 'قيد الانتظار';

  @override
  String courierPeopleWaiting(String city) {
    return 'من الأشخاص ينتظرون Honam في $city، مندوبين ومرضى';
  }

  @override
  String courierPerRide(String amount) {
    return '$amount لكل توصيلة';
  }

  @override
  String get courierPharmacyWrote => 'ما كتبته الصيدلية';

  @override
  String courierPickedUpAt(String when) {
    return 'استُلم الطرد $when';
  }

  @override
  String courierPickupAt(String pharmacy) {
    return 'الاستلام: $pharmacy';
  }

  @override
  String courierPlusRides(int count) {
    return '+$count توصيلات';
  }

  @override
  String courierPositionShared(String name) {
    return 'موقعك مُشارك مع $name والصيدلية حتى التسليم.';
  }

  @override
  String get courierProblem => 'هل من مشكلة؟';

  @override
  String get courierProblemDuringRide => 'مشكلة أثناء التوصيل؟';

  @override
  String get courierProposeToFriend => 'اقتراح على صديق';

  @override
  String courierProposedFirst(String pharmacy) {
    return 'عُرضت عليك أولًا: لقد دعتك $pharmacy';
  }

  @override
  String get courierQueenUnlocked => 'مفتوحة: لا تقصير في الشهر الماضي';

  @override
  String courierQuestionOf(int index, int total) {
    return 'السؤال $index من $total';
  }

  @override
  String get courierQuiz1 =>
      'يريد المريض أن يدفع لك أجرة التوصيل نقدًا. ماذا تفعل؟';

  @override
  String get courierQuiz1Right => 'أرفض: الصيدلية هي التي تدفع لي';

  @override
  String get courierQuiz1Wrong => 'أقبل، فهذا أبسط';

  @override
  String get courierQuiz2 => 'يطلب منك المريض فتح الطرد. ماذا تفعل؟';

  @override
  String get courierQuiz2Right => 'يبقى الطرد مغلقًا: يفتحه هو بعد التسليم';

  @override
  String get courierQuiz2Wrong => 'أفتحه أمامه';

  @override
  String get courierQuiz3 => 'لا يجد المريض رمزه. ماذا تفعل؟';

  @override
  String get courierQuiz3Right => 'لا أسلّم شيئًا دون الرمز: يجده في تطبيقه';

  @override
  String get courierQuiz3Wrong => 'أسلّم الطرد رغم ذلك';

  @override
  String get courierQuizPassed => 'نجحت في الاختبار: أنت تعرف القواعد الذهبية.';

  @override
  String get courierQuizRetry =>
      'ليست هذه الإجابة الصحيحة: أعد قراءة القواعد وحاول مجددًا.';

  @override
  String get courierRecommended => 'مُوصى بها';

  @override
  String get courierReminder =>
      'تذكير: يبقى الطرد مغلقًا، ولا تتقاضى أي شيء من المريض، والمريض هو من يعطيك رمز التسليم.';

  @override
  String get courierRequestReview => 'طلب إعادة النظر';

  @override
  String get courierResendCode => 'إعادة إرسال الرمز';

  @override
  String courierRetake(String item) {
    return 'إعادة التصوير: $item';
  }

  @override
  String get courierReturnParcel => 'إعادة الطرد إلى الصيدلية';

  @override
  String get courierReviewNotice =>
      'يمكنك طلب إعادة النظر من الدعم. وفي الأثناء، تبقى محادثاتك وKory وطلباتك على Honam متاحة.';

  @override
  String get courierReviewRequested => 'تم طلب إعادة النظر';

  @override
  String get courierRides => 'التوصيلات';

  @override
  String courierRidesAndDefaults(int rides, int defaults) {
    return 'توصيلات منجزة: $rides · حالات تقصير: $defaults';
  }

  @override
  String courierRidesLeftOf(int left, int total) {
    return '$left توصيلات متبقية من $total';
  }

  @override
  String courierRidesPerMonth(int count) {
    return '$count توصيلات شهريًا';
  }

  @override
  String get courierRule1 => 'يبقى الطرد مغلقًا';

  @override
  String get courierRule1Body => 'لا ترى الوصفة ولا المنتجات.';

  @override
  String get courierRule2 => 'لا تتقاضى أي شيء من المريض';

  @override
  String get courierRule2Body =>
      'تدفع لك الصيدلية أجرة التوصيل على حسابك على Mobile Money.';

  @override
  String get courierRule3 => 'الرمز يأتي من المريض';

  @override
  String get courierRule3Body => 'يظهر في تطبيقه، عند التسليم.';

  @override
  String get courierRule4 => '3 حالات تقصير، والحساب موقوف';

  @override
  String get courierRule4Body => 'مع إمكانية التظلّم لدى الدعم.';

  @override
  String get courierRulesAccepted => 'تم قبول القواعد الذهبية';

  @override
  String get courierSat => 'السبت';

  @override
  String get courierSeeAllPacks => 'عرض كل الباقات';

  @override
  String get courierSeeDefault => 'عرض التقصير';

  @override
  String get courierSelfieDone => 'تم التقاط السيلفي';

  @override
  String get courierSendCode => 'تلقي الرمز عبر SMS';

  @override
  String get courierSendInvite => 'إرسال الدعوة';

  @override
  String get courierSentBody =>
      'يتحقق الدعم من هويتك خلال 48 ساعة. ستتلقى إشعارًا فور تفعيل وضع المندوب.';

  @override
  String get courierSentStep1 => 'أُرسل التسجيل';

  @override
  String get courierSentStep2 => 'التحقق من الهوية';

  @override
  String get courierSentStep3 => 'تم تفعيل وضع المندوب';

  @override
  String get courierSentStep3Body => 'تتحول إلى «متاح» متى شئت';

  @override
  String get courierShareLink => 'مشاركة رابطي';

  @override
  String courierShoot(String side) {
    return 'تصوير $side';
  }

  @override
  String courierShotDone(String side) {
    return '$side · تم التصوير';
  }

  @override
  String get courierShowOrShare => 'لعرضه، أو لمشاركته كرابط';

  @override
  String get courierSkip => 'تخطٍّ';

  @override
  String get courierSlots => 'الفترات';

  @override
  String get courierSmsCode => 'الرمز المستلم عبر SMS';

  @override
  String get courierStepBefore => 'قبل البدء';

  @override
  String get courierStepIdentity => 'هويتك';

  @override
  String courierStepOf(int step, int total) {
    return 'الانضمام إلى Win Pokou · الخطوة $step من $total';
  }

  @override
  String get courierStepRules => 'القواعد الذهبية';

  @override
  String get courierStepSent => 'أُرسل الطلب';

  @override
  String get courierStepWallet => 'أين تستلم أرباحك';

  @override
  String get courierStepZones => 'مناطقك وفتراتك';

  @override
  String get courierSun => 'الأحد';

  @override
  String courierSuspendedLead(int count) {
    return 'تلقيت $count حالات تقصير مؤكدة. لم تعد تصلك توصيلات.';
  }

  @override
  String get courierSuspendedTitle => 'حساب المندوب موقوف';

  @override
  String get courierSuspensionScope =>
      'لا يشمل الإيقاف إلا وضع المندوب، لا حسابك على Pokou.';

  @override
  String courierSwitchTo(String pack, String amount) {
    return 'الانتقال إلى $pack · $amount';
  }

  @override
  String get courierTakeSelfie => 'التقاط صورة سيلفي';

  @override
  String get courierThePatient => 'المريض';

  @override
  String get courierThenWinPokou => 'بعد ذلك، عضوية Win Pokou';

  @override
  String get courierThenWinPokouCaption => 'إضافة إلى باقة توصيلات من اختيارك';

  @override
  String get courierThirdDefault =>
      'عند التقصير المؤكد الثالث، يُوقف حساب المندوب الخاص بك.';

  @override
  String get courierThisMonth => 'هذا الشهر مع Pokou';

  @override
  String get courierThu => 'الخميس';

  @override
  String get courierToComplete => 'طلب يجب استكماله';

  @override
  String get courierToPay => 'للدفع';

  @override
  String get courierToRedo => 'يجب إعادته';

  @override
  String get courierTooYoung => 'وضع المندوب غير متاح قبل سن 18 عامًا.';

  @override
  String get courierTransportBikeTitle => 'دراجة هوائية';

  @override
  String get courierTransportMotoTitle => 'دراجة نارية';

  @override
  String get courierTransportNote =>
      'تراعي التوصيلات المعروضة وسيلة تنقلك. وضع المندوب غير متاح قبل سن 18 عامًا.';

  @override
  String get courierTransportWalkTitle => 'سيرًا على الأقدام';

  @override
  String get courierTrial => 'تجربة';

  @override
  String get courierTrialCaption => 'فور الاعتماد، لمدة شهر';

  @override
  String get courierTrialEndTitle => 'انتهت فترتك التجريبية';

  @override
  String courierTrialLeft(int left, int total) {
    return 'التجربة: $left توصيلات متبقية من $total';
  }

  @override
  String courierTrialLeftAfter(int count) {
    return 'ستتبقى لك $count توصيلات تجريبية.';
  }

  @override
  String courierTrialOffered(int count) {
    return '$count توصيلات تجريبية مجانية';
  }

  @override
  String get courierTrialOfferedBody =>
      'دون عضوية ولا باقة، لمدة شهر. تخص توصيلاتك الأولى طلبات تقل قيمتها عن 15 000 FCFA.';

  @override
  String courierTrialRides(int count) {
    return '$count توصيلات مجانية';
  }

  @override
  String courierTrialWaiting(int count) {
    return 'فور التفعيل، تنتظرك $count توصيلات تجريبية، دون عضوية ولا باقة.';
  }

  @override
  String courierTtc(String amount) {
    return '$amount شاملة الضريبة';
  }

  @override
  String get courierTue => 'الثلاثاء';

  @override
  String get courierUnavailable => 'غير متاح';

  @override
  String get courierUnavailableBody =>
      'لا تصلك توصيلات. تحوّل إلى «متاح» عندما تريد التوصيل.';

  @override
  String get courierUnderstood => 'فهمت';

  @override
  String courierUntil(String when) {
    return 'حتى $when';
  }

  @override
  String courierUpToKm(String km) {
    return 'حتى $km كم';
  }

  @override
  String get courierValidateHandover => 'تأكيد التسليم';

  @override
  String get courierWaitingOnSite => 'انتظار في المكان';

  @override
  String get courierWaitlistHelps =>
      'تساعد هذه التسجيلات Pokou على اختيار المدن القادمة.';

  @override
  String get courierWaitlistJoined => 'سيتم إعلامك';

  @override
  String get courierWallet => 'حساب Mobile Money';

  @override
  String courierWalletLabel(String wallet) {
    return 'حساب Mobile Money $wallet';
  }

  @override
  String get courierWalletNotice =>
      'تدفع لك الصيدليات مباشرة على حساب Mobile Money هذا بعد كل توصيلة. لا يلمس Pokou هذا المال أبدًا.';

  @override
  String get courierWalletNumber => 'رقم حساب Mobile Money';

  @override
  String get courierWalletVerified => 'تم التحقق من الرقم عبر SMS.';

  @override
  String get courierWed => 'الأربعاء';

  @override
  String courierWelcomeBody(String name) {
    return 'تم التحقق من هويتك يا $name. وضع المندوب مفعّل.';
  }

  @override
  String get courierWelcomeTitle => 'مرحبًا بك بين المندوبين';

  @override
  String get courierWhatItCosts => 'التكلفة';

  @override
  String get courierWhenAvailable => 'متى تكون متاحًا عادةً؟';

  @override
  String courierWriteToPatient(String name) {
    return 'مراسلة $name';
  }

  @override
  String get courierYouEarn => 'تربح';

  @override
  String get courierYouNeed => 'تحتاج إلى';

  @override
  String get courierYourCode => 'رمزك';

  @override
  String courierYourCodeIs(String code) {
    return 'رمزك: $code';
  }

  @override
  String get courierYourMessage => 'رسالتك، قابلة للتعديل';

  @override
  String get courierYourReferrals => 'مَن دعوتهم';

  @override
  String get courierZones => 'المناطق';

  @override
  String get courierZonesAndSlots => 'المناطق والفترات';

  @override
  String get courierZonesNotice =>
      'تُستخدم هذه الاختيارات لعرض التوصيلات عليك. وتبقى حرًا: لا يُعتدّ إلا بزر «متاح».';

  @override
  String get courierZonesTitle => 'الأحياء التي توصّل فيها';

  @override
  String get courierRideReleased =>
      'أُعيدت التوصيلة إلى الصيدلية، التي تُسندها من جديد. لا يُعدّ ذلك تقصيرًا.';

  @override
  String get courierParcelReturned =>
      'يجب إعادة الطرد مغلقًا إلى الصيدلية. لا يُعدّ ذلك تقصيرًا.';

  @override
  String get courierBecomeHonam => 'الانضمام إلى Win Pokou';

  @override
  String get courierOfferSubtitle => 'تُدفع عن كل توصيلة، قرب منزلك';

  @override
  String get courierLaunchShort => 'الإطلاق · العضوية هدية';

  @override
  String courierTrialRidesLeftShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توصيلة تجريبية متبقية',
      few: '$count توصيلات تجريبية متبقية',
      two: 'توصيلتان تجريبيتان متبقيتان',
      one: 'توصيلة تجريبية واحدة متبقية',
    );
    return '$_temp0';
  }

  @override
  String get courierBannerTitle => 'اكسب ابتداءً من 1000 فرنك للرحلة';

  @override
  String get courierDiscover => 'اكتشاف';

  @override
  String courierAfterDelivery(String who) {
    return 'وصّلها $who. أنت أيضًا يمكنك التوصيل لصالح Honam متى شئت.';
  }

  @override
  String get courierLearnMore => 'معرفة المزيد';

  @override
  String get courierDontPropose => 'عدم اقتراحه عليّ مجددًا';

  @override
  String courierByAt(String name, String when) {
    return '$name $when';
  }

  @override
  String get forwardTitle => 'إعادة توجيه إلى…';

  @override
  String get forwardLimit => 'حتى 5 محادثات';

  @override
  String get forwardSearch => 'بحث';

  @override
  String get forwardRecent => 'الأخيرة';

  @override
  String get forwardContacts => 'جهات الاتصال';

  @override
  String get forwardGroup => 'مجموعة';

  @override
  String get forwardNote =>
      'تحمل الرسالة عبارة «مُعاد توجيهها». وإذا أُرسلت أكثر من 5 مرات، تصبح «مُعاد توجيهها عدة مرات».';

  @override
  String forwardSendTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الإرسال إلى $count محادثة',
      few: 'الإرسال إلى $count محادثات',
      two: 'الإرسال إلى محادثتين',
      one: 'الإرسال إلى محادثة واحدة',
      zero: 'اختر حتى 5 محادثات',
    );
    return '$_temp0';
  }

  @override
  String get forwardMaxReached => '5 محادثات كحد أقصى.';

  @override
  String forwardDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُعيد التوجيه إلى $count محادثة.',
      few: 'أُعيد التوجيه إلى $count محادثات.',
      two: 'أُعيد التوجيه إلى محادثتين.',
      one: 'أُعيد التوجيه إلى محادثة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String forwardPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّرت إعادة التوجيه إلى $count محادثة.',
      few: 'تعذّرت إعادة التوجيه إلى $count محادثات.',
      two: 'تعذّرت إعادة التوجيه إلى محادثتين.',
      one: 'تعذّرت إعادة التوجيه إلى محادثة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get forwardedLabel => 'مُعاد توجيهها';

  @override
  String get forwardedManyLabel => 'مُعاد توجيهها عدة مرات';

  @override
  String get contactAvailable => 'متاح';

  @override
  String reportTitle(String name) {
    return 'الإبلاغ عن $name';
  }

  @override
  String get reportGroup => 'الإبلاغ عن المجموعة';

  @override
  String get reportReasonScam => 'احتيال أو طلب مال';

  @override
  String get reportReasonImpersonation => 'ينتحل شخصية شخص آخر';

  @override
  String get reportReasonSpam => 'رسائل مزعجة أو إعلانات';

  @override
  String get reportReasonShocking => 'محتوى صادم';

  @override
  String get reportReasonOther => 'سبب آخر';

  @override
  String get reportNote =>
      'يُرسل بلاغك إلى دعم Pokou مع السبب المختار. لا تُرفق الرسائل إلا إذا حدّدت الخانة أدناه.';

  @override
  String get reportAttachConsent =>
      'إرفاق آخر 5 رسائل من هذه المحادثة لمساعدة الدعم على التحقق (ستُفك تشفيرها على هاتفك وتُرسل إلى الدعم بشكل مشفّر)';

  @override
  String get reportAlsoBlock => 'حظر هذا الرقم أيضًا';

  @override
  String get reportSend => 'إرسال البلاغ';

  @override
  String get reportSent => 'أُرسل البلاغ. شكرًا.';

  @override
  String get reportSentBlocked => 'أُرسل البلاغ، وحُظر الرقم.';

  @override
  String get reportFailed => 'لم يُرسل البلاغ — تحقّق من اتصالك.';

  @override
  String get blockedTitle => 'جهات الاتصال المحظورة';

  @override
  String blockedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخصًا',
      few: '$count أشخاص',
      two: 'شخصان',
      one: 'شخص واحد',
      zero: 'لا أحد',
    );
    return '$_temp0';
  }

  @override
  String get blockedEmpty => 'لم تحظر أي شخص.';

  @override
  String get blockedInfo =>
      'لا يمكن للشخص المحظور الاتصال بك ولا مراسلتك. ولا يرى صورتك ولا «آخر ظهور» ولا حالاتك. ولا يتم إعلامه بذلك.';

  @override
  String get blockedGroupsNote =>
      'يسري الحظر أيضًا في المجموعات المشتركة: لن تصلك مكالماته الجماعية.';

  @override
  String get blockedAdd => 'حظر جهة اتصال';

  @override
  String get blockedUnblock => 'إلغاء الحظر';

  @override
  String blockedUnblocked(String name) {
    return 'تم إلغاء حظر $name.';
  }

  @override
  String blockedOn(String date) {
    return 'حُظر في $date';
  }

  @override
  String blockedOnAfterReport(String date) {
    return 'حُظر في $date · بعد بلاغ';
  }

  @override
  String get unknownSenderTitle => 'هذا الرقم ليس ضمن جهات اتصالك';

  @override
  String get unknownSenderBody =>
      'الاسم المعروض يختاره المرسل: وهو غير موثّق. لن يطلب منك Pokou أبدًا رمزك السري ولا مالًا.';

  @override
  String get unknownSenderSubtitle => 'ليس ضمن جهات اتصالك';

  @override
  String get unknownSenderBlock => 'حظر';

  @override
  String get unknownSenderReport => 'إبلاغ';

  @override
  String get unknownSenderAdd => 'إضافة';

  @override
  String get secretCodeAlertTitle => 'تطلب هذه الرسالة رمزًا سريًا.';

  @override
  String get secretCodeAlertBody => 'لا تعطه أبدًا، حتى لموظف.';

  @override
  String convEditWindow(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'خلال $minutes دقيقة بعد الإرسال',
      few: 'خلال $minutes دقائق بعد الإرسال',
      two: 'خلال دقيقتين بعد الإرسال',
      one: 'خلال دقيقة واحدة بعد الإرسال',
    );
    return '$_temp0';
  }

  @override
  String get messageInfoTitle => 'معلومات الرسالة';

  @override
  String messageInfoSentAt(String time) {
    return 'أُرسلت $time';
  }

  @override
  String messageInfoDeliveredAt(String time) {
    return 'وصلت $time';
  }

  @override
  String messageInfoReadAt(String time) {
    return 'قُرئت $time';
  }

  @override
  String get messageInfoSentOnly => 'أُرسلت';

  @override
  String attachTo(String name) {
    return 'إرفاق إلى $name';
  }

  @override
  String get attachGallery => 'المعرض';

  @override
  String get attachCamera => 'الكاميرا';

  @override
  String get attachPoll => 'استطلاع';

  @override
  String get attachKory => 'صندوق Kory';

  @override
  String get attachKoryGroupsOnly => 'لا يُنشأ الصندوق إلا داخل مجموعة.';

  @override
  String get chatsMenuDirectChat => 'محادثة ثنائية';

  @override
  String get chatsMenuGroupChat => 'مجموعة';

  @override
  String get chatsPinHint => 'ثلاث محادثات مثبّتة كحد أقصى';

  @override
  String get chatsAddFavorite => 'إضافة إلى المفضلة';

  @override
  String get chatsRemoveFavorite => 'إزالة من المفضلة';

  @override
  String get chatsFavoriteHint => 'تجدها في فلتر «المفضلة»';

  @override
  String get chatsArchiveHint => 'تختفي من القائمة دون أن تُحذف';

  @override
  String get archivedScreenTitle => 'المؤرشفة';

  @override
  String archivedScreenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محادثة',
      few: '$count محادثات',
      two: 'محادثتان',
      one: 'محادثة واحدة',
      zero: 'لا توجد محادثات',
    );
    return '$_temp0';
  }

  @override
  String get archivedScreenNote =>
      'تبقى المحادثة المؤرشفة هنا عند وصول رسالة. لا يتغير محتواها ولا وضع الإثبات.';

  @override
  String get archivedScreenHelpTitle => 'اضغط مطوّلًا على محادثة';

  @override
  String get archivedScreenUnarchive => 'إلغاء الأرشفة';

  @override
  String get archivedScreenAddFavorite => 'إضافة إلى المفضلة';

  @override
  String get archivedScreenEmpty => 'لا توجد محادثات مؤرشفة.';

  @override
  String get callGroupTitle => 'مكالمة جماعية';

  @override
  String callParticipants(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مشاركًا',
      few: '$count مشاركين',
      two: 'مشاركان',
      one: 'مشارك واحد',
    );
    return '$_temp0';
  }

  @override
  String callSpeaking(String name) {
    return '$name يتحدث';
  }

  @override
  String get callPoorNetwork => 'الشبكة ضعيفة. المكالمة مستمرة.';

  @override
  String callPoorNetworkVideoPaused(String name) {
    return 'الشبكة ضعيفة. فيديو $name متوقف مؤقتًا، والمكالمة مستمرة بالصوت.';
  }

  @override
  String get callMinimize => 'تصغير';

  @override
  String get callFlipShort => 'قلب';

  @override
  String get callVideoShort => 'فيديو';

  @override
  String get callQuit => 'مغادرة';

  @override
  String get callHangUpShort => 'إنهاء';

  @override
  String get callIncomingAudioTitle => 'مكالمة صوتية واردة';

  @override
  String get callIncomingVideoTitle => 'مكالمة فيديو واردة';

  @override
  String get callIncomingPokouAudio => 'Pokou · مكالمة صوتية';

  @override
  String get callIncomingPokouVideo => 'Pokou · مكالمة فيديو';

  @override
  String get callReplyWithMessage => 'الرد برسالة';

  @override
  String get callReplyCallBack => 'سأعاود الاتصال بك';

  @override
  String get callReplyCantTalk => 'لا أستطيع التحدث';

  @override
  String get callReplyWriteMe => 'راسلني';

  @override
  String get callReplyFailed => 'لم تُرسل الرسالة — تم رفض المكالمة.';

  @override
  String get callDecline => 'رفض';

  @override
  String get callAccept => 'قبول';

  @override
  String get callsSearchHint => 'البحث عن اسم';

  @override
  String get callsIncoming => 'واردة';

  @override
  String get callsOutgoing => 'صادرة';

  @override
  String get callsGroupAudio => 'مكالمة صوتية جماعية';

  @override
  String get callsGroupVideo => 'مكالمة فيديو جماعية';

  @override
  String callsPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخصًا',
      few: '$count أشخاص',
      two: 'شخصان',
      one: 'شخص واحد',
    );
    return '$_temp0';
  }

  @override
  String callsDurationSeconds(int seconds) {
    return '$seconds ث';
  }

  @override
  String callsDurationMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String callsDurationMinSec(int minutes, String seconds) {
    return '$minutes د $seconds';
  }

  @override
  String get offlineMessagesWillSend =>
      'لا يوجد اتصال. ستُرسل رسائلك فور عودة الشبكة.';

  @override
  String get groupInfoTitle => 'معلومات المجموعة';

  @override
  String groupInfoSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مجموعة · $count عضوًا',
      few: 'مجموعة · $count أعضاء',
      two: 'مجموعة · عضوان',
      one: 'مجموعة · عضو واحد',
    );
    return '$_temp0';
  }

  @override
  String get groupInfoAudio => 'صوت';

  @override
  String get groupInfoVideo => 'فيديو';

  @override
  String get groupInfoAdd => 'إضافة';

  @override
  String get groupInfoProofOn => 'وضع الإثبات: مفعّل';

  @override
  String get groupInfoProofOff => 'وضع الإثبات: معطّل';

  @override
  String get groupInfoProofHint => 'يمكن لأي عضو يحمل الشارة تفعيله';

  @override
  String get groupInfoProofEnable => 'تفعيل';

  @override
  String get groupInfoProofDisable => 'تعطيل';

  @override
  String get groupInfoInviteHint => 'قابل للإلغاء في أي وقت، ومخصص للمسؤولين';

  @override
  String groupInfoMessage(String name) {
    return 'مراسلة $name';
  }

  @override
  String get groupSettingsMembers => 'الأعضاء';

  @override
  String get groupSettingsAdmins => 'المسؤولون';

  @override
  String get groupSettingsMe => 'أنت';

  @override
  String get groupSettingsProof => 'وضع الإثبات';

  @override
  String get groupSettingsProofOn => 'مفعّل';

  @override
  String get groupSettingsProofOff => 'معطّل';

  @override
  String groupKoryOngoing(String title) {
    return 'صندوق جارٍ · $title';
  }

  @override
  String groupKoryProgress(String collected, String goal) {
    return '$collected من $goal FCFA';
  }

  @override
  String groupKoryCollected(String collected) {
    return '$collected FCFA مؤكَّدة';
  }

  @override
  String groupKoryCloses(String date) {
    return 'يُغلق يوم $date';
  }

  @override
  String get contactNotifications => 'الإشعارات';

  @override
  String get contactNotificationsOn => 'مفعّلة';

  @override
  String get contactNotificationsMuted => 'مكتومة';

  @override
  String get contactInfoTitle => 'معلومات جهة الاتصال';

  @override
  String get composerWriteHint => 'اكتب رسالة…';

  @override
  String newChatOnPokouCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهة اتصال على Pokou',
      few: '$count جهات اتصال على Pokou',
      two: 'جهتا اتصال على Pokou',
      one: 'جهة اتصال واحدة على Pokou',
      zero: 'لا توجد جهات اتصال على Pokou',
    );
    return '$_temp0';
  }

  @override
  String get newChatNewGroupHint => 'اجمع أقاربك في محادثة واحدة';

  @override
  String get newChatInviteRow => 'الدعوة إلى Pokou';

  @override
  String get newChatInviteRowHint => 'مشاركة رابط دعوة';

  @override
  String get newChatOnPokouSection => 'جهات الاتصال على Pokou';

  @override
  String get mentionPickerTitle => 'إشارة';

  @override
  String statusReplyCardTitle(String name) {
    return '$name · حالة';
  }

  @override
  String get statusReplyCardMine => 'حالتك';

  @override
  String get statusReplyUnavailable => 'انتهت صلاحية هذه الحالة أو تم حذفها.';

  @override
  String statusReplyNotice(String name) {
    return 'وصل ردّك على حالة $name إلى هنا، بشكل خاص. لا تراه جهات الاتصال الأخرى.';
  }

  @override
  String get proofEditNote =>
      'وضع الإثبات مفعّل. ستبقى النسخة الأصلية من رسالتك ظاهرة لكليكما، مع وقت التعديل.';

  @override
  String get pollKindSingle => 'استطلاع · خيار واحد';

  @override
  String get pollKindMultiple => 'استطلاع · خيارات متعددة';

  @override
  String pollVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صوتًا',
      few: '$count أصوات',
      two: 'صوتان',
      one: 'صوت واحد',
      zero: 'لا أصوات',
    );
    return '$_temp0';
  }

  @override
  String get pollSeeVotes => 'عرض الأصوات';

  @override
  String get pollVoterUnknown => 'أحد الأعضاء';

  @override
  String get searchScopeAll => 'الكل';

  @override
  String get searchScopeChats => 'المحادثات';

  @override
  String get searchScopeMessages => 'الرسائل';

  @override
  String get searchScopePhotos => 'الصور';

  @override
  String get searchScopeLinks => 'الروابط';

  @override
  String get searchChatsSection => 'المحادثات';

  @override
  String searchMessagesSection(int count) {
    return 'الرسائل · $count';
  }

  @override
  String searchPhotosSection(int count) {
    return 'الصور · $count';
  }

  @override
  String searchLinksSection(int count) {
    return 'الروابط · $count';
  }

  @override
  String searchLastMessage(String text) {
    return 'آخر رسالة: $text';
  }

  @override
  String get viewerReply => 'رد';

  @override
  String get viewerForward => 'إعادة توجيه';

  @override
  String get viewerSave => 'حفظ';

  @override
  String get viewerReact => 'تفاعل';

  @override
  String viewerSubtitle(String place, String when) {
    return '$place · $when';
  }

  @override
  String composerSendTo(String name) {
    return 'الإرسال إلى $name';
  }

  @override
  String get composerCompressedNote => 'صور مضغوطة لتوفير بياناتك.';

  @override
  String groupMembersChosen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضوًا مختارًا',
      few: '$count أعضاء مختارين',
      two: 'عضوان مختاران',
      one: 'عضو واحد مختار',
      zero: 'لم يُختر أي عضو',
    );
    return '$_temp0';
  }

  @override
  String groupMembersSection(int count) {
    return 'الأعضاء · $count';
  }

  @override
  String get groupNewAdminsOnly => 'المسؤولون وحدهم يعدّلون المجموعة';

  @override
  String get groupNewAdminsOnlyHint => 'الاسم والصورة والوصف';

  @override
  String get groupNewInviteHint => 'قابل للإلغاء في أي وقت';

  @override
  String get groupNewFootnote =>
      'أنت تدير المجموعة ويمكنك تعيين مسؤولين آخرين. يُبلَّغ كل عضو بإضافته.';

  @override
  String get groupNewCreate => 'إنشاء المجموعة';

  @override
  String get groupNoPokouContacts =>
      'لا أحد من جهات اتصالك موجود على Pokou بعد. ادعُهم لإنشاء مجموعة.';

  @override
  String get groupCreateSettingsFailed =>
      'أُنشئت المجموعة. تعذّر تطبيق الصورة أو أحد الإعدادات: أعد المحاولة من معلومات المجموعة.';

  @override
  String get newChatNotOnPokou => 'ليس على Pokou بعد';

  @override
  String reportGroupNamed(String name) {
    return 'الإبلاغ عن $name';
  }

  @override
  String get groupLeaveLot1Note =>
      'عند مغادرة المجموعة، تبقى رسائلك لدى الأعضاء الآخرين. ويُبلَّغ المسؤولون.';

  @override
  String get offiChatPatientSubtitle => 'المريضة · محادثة الطلب';

  @override
  String offiChatPatientNotice(String patient) {
    return 'محادثة بين الصيدلية و$patient. لا يراها المندوب. وتبقى الأرقام مخفية.';
  }

  @override
  String offiChatWithPatient(String patient) {
    return 'مراسلة $patient';
  }

  @override
  String offiPatientWriteToCourier(String courier) {
    return 'مراسلة $courier';
  }

  @override
  String get assimeFilters => 'الفلاتر';

  @override
  String assimeFiltersCount(int count) {
    return 'الفلاتر · $count';
  }

  @override
  String get assimeFiltersClear => 'مسح';

  @override
  String get assimeFilterCategory => 'الفئة';

  @override
  String get assimeFilterPrice => 'السعر';

  @override
  String get assimeFilterMin => 'الحد الأدنى';

  @override
  String get assimeFilterMax => 'الحد الأقصى';

  @override
  String get assimeFilterCondition => 'الحالة';

  @override
  String get assimeConditionNew => 'جديد';

  @override
  String get assimeConditionVeryGood => 'حالة ممتازة';

  @override
  String get assimeConditionGood => 'حالة جيدة';

  @override
  String get assimeConditionToRepair => 'يحتاج إلى إصلاح';

  @override
  String get assimeFilterPublished => 'تاريخ النشر';

  @override
  String get assimeFilterPublishedAny => 'لا يهم';

  @override
  String assimeFilterPublishedDays(int days) {
    return 'منذ أقل من $days أيام';
  }

  @override
  String get assimeFilterCertified => 'البائعون الموثَّقون فقط';

  @override
  String get assimeFilterCertifiedSub => 'شارة Pokou موثَّق أو Pro';

  @override
  String get assimeFilterApply => 'عرض الإعلانات';

  @override
  String assimeResultsCount(int count) {
    return 'الإعلانات: $count';
  }

  @override
  String get assimeSortRecent => 'الأحدث';

  @override
  String get assimeSortPriceAsc => 'السعر تصاعديًا';

  @override
  String get assimeSortPriceDesc => 'السعر تنازليًا';

  @override
  String get assimeReportListing => 'الإبلاغ عن الإعلان';

  @override
  String get assimeReportScam => 'احتيال أو طلب دفع مسبق';

  @override
  String get assimeReportForbidden => 'منتج محظور';

  @override
  String get assimeReportForbiddenSub => 'دواء، سلاح، حيوان محمي…';

  @override
  String get assimeReportCounterfeit => 'تقليد';

  @override
  String get assimeReportMisleading => 'إعلان مضلّل أو مُباع مسبقًا';

  @override
  String get assimeReportOther => 'سبب آخر';

  @override
  String get assimeReportNote =>
      'لا يُبلَّغ البائع ببلاغك. الإعلان الذي يُبلَّغ عنه عدة مرات يُخفى في انتظار المراجعة.';

  @override
  String get assimeReportSend => 'إرسال البلاغ';

  @override
  String get assimeReportSent => 'شكرًا، أُحيل بلاغك إلى فريق Pokou.';

  @override
  String get assimeShareTitle => 'مشاركة الإعلان';

  @override
  String get assimeShareChat => 'محادثة';

  @override
  String get assimeShareCopy => 'نسخ الرابط';

  @override
  String get assimeShareOther => 'تطبيقات أخرى';

  @override
  String get assimeShareCopied => 'تم النسخ';

  @override
  String assimeShareSent(String name) {
    return 'أُرسل الإعلان إلى $name';
  }

  @override
  String get assimeShareNote =>
      'خارج Pokou، يفتح الرابط معاينة محدودة: الصورة والعنوان والسعر والحي. لمراسلة البائع، يلزم Pokou.';

  @override
  String assimeShareText(String name, String price, String link) {
    return '$name · $price على Assimé، إعلانات Pokou المبوّبة: $link';
  }

  @override
  String get assimeShareNoContact => 'لا توجد جهات اتصال على Pokou حاليًا.';

  @override
  String get assimePreviewTitle => 'معاينة';

  @override
  String assimePublishStep(int step) {
    return 'نشر إعلان · الخطوة $step من 3';
  }

  @override
  String get assimePreviewWhat => 'ما سيراه المشترون.';

  @override
  String get assimePreviewExpiry =>
      'يبقى منشورًا 30 يومًا، ثم تنتهي صلاحية الإعلان؛ ويمكنك تجديده.';

  @override
  String get assimePreviewPledge =>
      'لا يحتوي إعلاني على دواء ولا سلاح ولا تقليد ولا حيوان محمي.';

  @override
  String get assimePreviewBoost => 'تمييز';

  @override
  String get assimePreviewBoostSub =>
      'ابتداءً من 600 FCFA لمدة 3 أيام، في صدارة النتائج. تختار بعد النشر.';

  @override
  String get assimePublishListing => 'نشر الإعلان';

  @override
  String get assimeSeePreview => 'عرض المعاينة';

  @override
  String get assimeNegotiable => 'السعر قابل للتفاوض';

  @override
  String get assimeNegotiableSub => 'يظهر السعر مع عبارة «قابل للتفاوض»';

  @override
  String get assimeNegotiableTag => 'قابل للتفاوض';

  @override
  String get assimeForbiddenTitle => 'لا تُباع الأدوية على Assimé';

  @override
  String get assimeForbiddenBody =>
      'للحصول على دواء، استخدم Honam: تُعدّ لك صيدلية عرض سعر ويوصله إليك مندوب.';

  @override
  String get assimeGoHonam => 'الذهاب إلى Honam';

  @override
  String get assimeAlsoForbidden => 'محظورة أيضًا على Assimé';

  @override
  String get assimeForbiddenWeapons => 'الأسلحة والذخائر';

  @override
  String get assimeForbiddenCounterfeit => 'المنتجات المقلَّدة';

  @override
  String get assimeForbiddenAnimals => 'الحيوانات المحمية';

  @override
  String get assimeChangeItem => 'تغيير المنتج';

  @override
  String assimeReviewsTitle(String name) {
    return 'التقييمات حول $name';
  }

  @override
  String assimeReviewsCount(int count) {
    return 'مبيعات مقيَّمة: $count';
  }

  @override
  String assimeReviewReplyFrom(String name) {
    return 'ردّ $name: ';
  }

  @override
  String get assimeReportReview => 'الإبلاغ عن تقييم';

  @override
  String get assimeReviewReported => 'تم الإبلاغ عن التقييم لفريق Pokou.';

  @override
  String get assimeSeeReviews => 'عرض التقييمات';

  @override
  String get assimeNoReviews =>
      'لا توجد تقييمات بعد. لا يمكن التقييم إلا لمشتري عملية بيع أكّدها البائع.';

  @override
  String get assimeReplyAction => 'رد';

  @override
  String get assimeReplyHint => 'ردّك، ظاهر للجميع';

  @override
  String get assimeContactSeller => 'التواصل مع البائع';

  @override
  String get assimeNoPaymentNotice =>
      'لا يتقاضى Pokou أي دفعة على Assimé. عاين المنتج قبل الدفع، في مكان عام.';

  @override
  String assimeSellerListings(int count) {
    return 'الإعلانات: $count';
  }

  @override
  String assimeRateInvite(String seller, String price) {
    return 'أشار $seller إلى أنك اشتريت هذا المنتج مقابل $price.';
  }

  @override
  String get assimeMyListings => 'إعلاناتي';

  @override
  String assimeMyListingsSub(String name, int count) {
    return '$name · الإعلانات: $count';
  }

  @override
  String assimeTabOnline(int count) {
    return 'منشورة · $count';
  }

  @override
  String assimeTabSold(int count) {
    return 'مُباعة · $count';
  }

  @override
  String assimeTabExpired(int count) {
    return 'منتهية · $count';
  }

  @override
  String assimeBadgeSponsored(int days) {
    return 'مموَّل · $days ي';
  }

  @override
  String assimeBadgeExpiresIn(int days) {
    return 'تنتهي خلال $days أيام';
  }

  @override
  String get assimeBadgeOnline => 'منشور';

  @override
  String get assimeBadgeExpired => 'منتهي الصلاحية';

  @override
  String get assimeBadgeSold => 'مُباع';

  @override
  String assimeStatsLine(int views, int favorites, int messages) {
    return 'مشاهدات: $views · مفضلة: $favorites · رسائل: $messages';
  }

  @override
  String get assimeMarkSold => 'وضع علامة «مُباع»';

  @override
  String get assimeRenew => 'تجديد';

  @override
  String get assimeRenewed => 'تم تجديد الإعلان لمدة 30 يومًا.';

  @override
  String get assimePromote => 'تمييز';

  @override
  String get assimeStatsPrivate => 'المشاهدات والمفضلة لا تظهر إلا لك.';

  @override
  String get assimePublishCta => 'نشر إعلان';

  @override
  String get assimeNoneInTab => 'لا شيء هنا حاليًا.';

  @override
  String get assimeDeleteTitle => 'حذف الإعلان؟';

  @override
  String get assimeDeleteNotSelling => 'لم أعد أبيعه';

  @override
  String get assimeDeleteSoldPokou => 'بيع على Pokou';

  @override
  String get assimeDeleteSoldPokouSub => 'اختر المشتري ليتمكن من التقييم';

  @override
  String get assimeDeleteSoldElsewhere => 'بيع في مكان آخر';

  @override
  String get assimeDeleteNote =>
      'تبقى المحادثات المرتبطة في محادثاتك. هذا الإجراء نهائي.';

  @override
  String get assimeDeleteAction => 'حذف الإعلان';

  @override
  String get assimeEditTitle => 'تعديل الإعلان';

  @override
  String get assimeSaveChanges => 'حفظ التعديلات';

  @override
  String get assimeTitleLabel => 'العنوان';

  @override
  String get assimeAreaLabel => 'المدينة والحي';

  @override
  String get assimeSavedSearches => 'عمليات البحث المحفوظة';

  @override
  String get assimeFavoriteListings => 'الإعلانات المفضلة';

  @override
  String assimeAlertFound(int count) {
    return 'إعلانات عُثر عليها: $count';
  }

  @override
  String get assimeAlertPaused => 'التنبيه متوقف';

  @override
  String get assimeWhyPrivacy =>
      'لا يقرأ Pokou أبدًا رسائلك ولا حالاتك لاختيار الإعلانات. حالة مموَّلة واحدة على الأكثر كل 5 حالات.';

  @override
  String get assimeHideListing => 'إخفاء هذا الإعلان';

  @override
  String get assimeHideSeller => 'عدم عرض إعلانات هذا البائع';

  @override
  String get assimeHidden => 'تم إخفاء الإعلان.';

  @override
  String get assimeSellerHidden => 'لن ترى إعلانات هذا البائع بعد الآن.';

  @override
  String get assimeProfileTitle => 'الملف الشخصي';

  @override
  String assimePrivateSince(String date) {
    return 'فرد · على Pokou منذ $date';
  }

  @override
  String assimeProSince(String date) {
    return 'بائع Pro · على Pokou منذ $date';
  }

  @override
  String assimeRatedSales(int count) {
    return 'مبيعات مقيَّمة: $count';
  }

  @override
  String get assimeMessage => 'رسالة';

  @override
  String get assimeReport => 'إبلاغ';

  @override
  String assimeListingsOf(String name, int count) {
    return 'إعلانات $name · $count';
  }

  @override
  String get assimeBadgeNote =>
      'تُظهر الشارة اسمًا تحقّق منه Pokou موثَّق. ليس للفرد شارة Pro.';

  @override
  String get assimeBoostRunning => 'التمييز جارٍ';

  @override
  String get assimeBoostEnded => 'انتهى التمييز';

  @override
  String assimeBoostSub(String name, int days) {
    return '$name · $days أيام';
  }

  @override
  String assimeBoostDayOf(int day, int total) {
    return 'اليوم $day من $total';
  }

  @override
  String assimeBoostEnds(String date) {
    return 'ينتهي $date';
  }

  @override
  String get assimeViewsResults => 'المشاهدات في النتائج';

  @override
  String get assimeViewsStatus => 'المشاهدات في الحالات';

  @override
  String get assimeOpens => '«عرض الإعلان»';

  @override
  String get assimeMessagesReceived => 'الرسائل المستلمة';

  @override
  String assimeMessagesBefore(int count) {
    return 'مقابل $count من قبل';
  }

  @override
  String get assimeViewsPerDay => 'المشاهدات يوميًا';

  @override
  String get assimeLegendResults => 'النتائج';

  @override
  String get assimeLegendStatus => 'الحالات';

  @override
  String get assimeBoostNote =>
      'هذه الأرقام لا تظهر إلا لك. لا تجديد تلقائي: ستختار في النهاية.';

  @override
  String get assimeSeeListing => 'عرض الإعلان';

  @override
  String get assimeBeforeBuying => 'قبل الشراء';

  @override
  String get assimeTipPublicPlace => 'التقِ البائع في مكان عام، أثناء النهار.';

  @override
  String get assimeTipNoAdvance => 'لا تدفع مسبقًا أبدًا: عاين المنتج أولًا.';

  @override
  String get assimeTipNoCode =>
      'لا يتقاضى Pokou أي دفعة ولن يطلب منك أبدًا رمزك السري.';

  @override
  String get assimeNumberHidden => 'لا يُعرض رقمك على البائع.';

  @override
  String get assimeQuickPhotos => 'صور أخرى؟';

  @override
  String get assimeQuickAvailable => 'هل ما زال متوفرًا؟';

  @override
  String get assimeQuickNegotiable => 'هل السعر قابل للتفاوض؟';

  @override
  String get assimeSee => 'عرض';

  @override
  String assimePromoteDays(int days) {
    return '$days أيام';
  }

  @override
  String get assimePromoteTop => 'في صدارة نتائج فئته، في مدينته';

  @override
  String get assimePromoteStatus => 'مكان بين حالات المشترين في مدينته';

  @override
  String get assimePromoteCheaper => 'أرخص يوميًا · تلزم شارة مدفوعة للحالات';

  @override
  String get assimePromoteTtc =>
      'السعر شامل الضريبة. يحمل إعلانك عبارة «مموَّل». لا تجديد تلقائي.';

  @override
  String get assimePromoteStart => 'البداية';

  @override
  String get assimePromoteStartNow => 'فور التأكيد';

  @override
  String get assimePromoteEnd => 'النهاية';

  @override
  String get assimePromotePayment => 'الدفع';

  @override
  String get assimePromotePaymentMm => 'Mobile Money';

  @override
  String get assimePromoteModeration =>
      'يتحقق الإشراف من المكان في الحالات قبل البث. لا يمكن أبدًا تمييز فئة محظورة.';

  @override
  String assimePromotePay(String amount) {
    return 'دفع $amount FCFA';
  }

  @override
  String get assimeAdAssime => 'إعلان Assimé';

  @override
  String get assimeWrite => 'مراسلة';

  @override
  String get assimeNextHint => 'انتقل إلى الحالة التالية بلمس الجهة اليمنى.';

  @override
  String get assimeCover => 'الغلاف';

  @override
  String get assimeAddPhotoShort => 'إضافة';

  @override
  String assimePhotosHint(int count) {
    return '$count صور من 5. الأولى تُستخدم كغلاف. يمكن إرسال صور أخرى في المحادثة مع المشتري.';
  }

  @override
  String get assimeNumberNeverShown =>
      'لا يُعرض رقمك أبدًا: يراسلك المشترون على Pokou.';

  @override
  String get assimeContinue => 'متابعة';

  @override
  String get assimeStep1Title => 'الصور والفئة';

  @override
  String get assimeStep2Title => 'السعر والحالة والمكان';

  @override
  String get assimeToday => 'اليوم';

  @override
  String get assimeYesterday => 'أمس';

  @override
  String get assimeNearYou => 'بالقرب منك';

  @override
  String get assimeSoldBadge => 'مُباع';

  @override
  String get courierInviteCardLabel => 'دعوة لتصبح مندوب توصيل Honam';

  @override
  String courierInviteCardTitle(String name) {
    return '$name يدعوك للتوصيل مع Honam';
  }

  @override
  String courierInviteCardTitleMine(String name) {
    return 'أنت تدعو $name للتوصيل مع Honam';
  }

  @override
  String courierInviteCardCode(String code) {
    return 'الرمز $code';
  }

  @override
  String get courierInviteSeeOffer => 'عرض العرض';

  @override
  String courierInviteHello(String name) {
    return 'مرحبًا $name!';
  }

  @override
  String get courierInviteHelloAll => 'مرحبًا!';

  @override
  String courierInviteBody(String amount, String code) {
    return 'أعمل في التوصيل مع Honam عبر Pokou: $amount لكل رحلة، قرب منزلك، متى شئت. انضم إليّ برمزي $code.';
  }

  @override
  String courierInviteBodyNoPrice(String code) {
    return 'أعمل في التوصيل مع Honam عبر Pokou: أجر على كل رحلة، قرب منزلك، متى شئت. انضم إليّ برمزي $code.';
  }

  @override
  String courierInviteFailed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لم تُرسل $count دعوات. أعد المحاولة.',
      one: 'لم تُرسل دعوة واحدة. أعد المحاولة.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُرسلت $count دعوات',
      one: 'أُرسلت الدعوة',
    );
    return '$_temp0';
  }

  @override
  String courierInviteSendTo(String name) {
    return 'إرسال إلى $name';
  }

  @override
  String courierInviteSendToCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إرسال إلى $count جهات اتصال',
      one: 'إرسال إلى جهة اتصال واحدة',
    );
    return '$_temp0';
  }

  @override
  String get courierInviteSearch => 'ابحث عن جهة اتصال';

  @override
  String get courierInviteOnPokou => 'على Pokou';

  @override
  String get courierInviteBySms => 'ليس على Pokou بعد · دعوة عبر رسالة SMS';

  @override
  String get courierInviteNoContact =>
      'لم يُعثر على أي جهة اتصال. إن لم تحدد أحدًا، تُرسل رسالتك عبر قائمة المشاركة في الهاتف.';

  @override
  String get courierInviteCardAdded =>
      'تُضاف بطاقة «الانضمام إلى Win Pokou» إلى الرسالة.';

  @override
  String courierInviteFriendNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'تحصل على $count رحلات مجانية عندما يُنهي صديقك أول توصيل له. تُرسل الدعوة فقط لمن بلغوا 18 عامًا فأكثر، في مدينة يعمل فيها Honam.',
      one:
          'تحصل على رحلة مجانية واحدة عندما يُنهي صديقك أول توصيل له. تُرسل الدعوة فقط لمن بلغوا 18 عامًا فأكثر، في مدينة يعمل فيها Honam.',
    );
    return '$_temp0';
  }

  @override
  String courierInviteCodeApplied(String code) {
    return 'تم تطبيق الرمز $code';
  }

  @override
  String get courierInviteNeeds =>
      'يجب أن يكون عمرك 18 عامًا أو أكثر، ولديك وثيقة هوية وهاتف ذكي وحساب Mobile Money. دراجة نارية أو هوائية، أو قدماك للرحلات القريبة.';

  @override
  String get courierInviteTrialCaption =>
      'فور اعتماد تسجيلك، دون اشتراك ولا باقة';

  @override
  String get courierInviteSimpleRides => 'رحلات أولى بسيطة';

  @override
  String get courierInviteSimpleRidesCaption =>
      'طلبات بأقل من 15 000 فرنك، ريثما تتعوّد';

  @override
  String courierInviteRecommended(String name) {
    return '$name أوصى بك';
  }

  @override
  String courierInviteRecommendedCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يحصل على $count رحلات مجانية عندما تُنهي أول توصيل لك',
      one: 'يحصل على رحلة مجانية واحدة عندما تُنهي أول توصيل لك',
    );
    return '$_temp0';
  }

  @override
  String get officineRegEntryTitle => 'تسجيل صيدليتي';

  @override
  String get officineRegEntrySubtitle => 'استقبل وصفات المرضى القريبين منك';

  @override
  String get officineRegEntryPending => 'الملف قيد التحقق';

  @override
  String get officineRegEntryRejected => 'لم يُقبل الملف: صحّحه وأعد إرساله';

  @override
  String officineRegStep(int step) {
    return 'الخطوة $step من 3';
  }

  @override
  String get officineRegInfoTitle => 'سجّل صيدليتك';

  @override
  String get officineRegName => 'اسم الصيدلية';

  @override
  String get officineRegAddress => 'العنوان';

  @override
  String get officineRegLicense => 'رقم ترخيص المزاولة';

  @override
  String get officineRegLicenseHint => 'كما هو مذكور في القرار';

  @override
  String get officineRegWallet => 'حساب Mobile Money للاستلام';

  @override
  String get officineRegWalletHint => 'رقم الدفع عبر الهاتف';

  @override
  String get officineRegWalletHelp =>
      'يدفع لك المرضى على هذا الرقم. يجب أن يكون باسم الصيدلية.';

  @override
  String get officineRegAuthorization => 'رخصة الافتتاح';

  @override
  String get officineRegAuthorizationHint => 'صورة أو PDF';

  @override
  String get officineRegAuthorizationAdded => 'أُضيفت';

  @override
  String get officineRegMobilePaymentNote =>
      'Honam مخصص للصيدليات التي تقبل الدفع عبر الهاتف.';

  @override
  String get officineRegContinue => 'متابعة';

  @override
  String officineRegRejected(String reason) {
    return 'لم يُقبل الملف: $reason';
  }

  @override
  String get officineRegPlanTitle => 'اختر باقتك';

  @override
  String get officineRegPerMonth => 'شهريًا';

  @override
  String officineRegAmountHt(String amount) {
    return '$amount دون ضريبة';
  }

  @override
  String officineRegWetriCaption(String ttc, int vat) {
    return '$ttc شاملة الضريبة شهريًا، ضريبة $vat٪';
  }

  @override
  String officineRegEpeCaption(String instead, String ttc) {
    return 'بدلًا من $instead، أي $ttc شاملة الضريبة سنويًا';
  }

  @override
  String get officineRegBenefitVisible => 'صيدليتك ظاهرة للمرضى القريبين';

  @override
  String get officineRegBenefitPrescriptions =>
      'الوصفات وعروض الأسعار على الهاتف';

  @override
  String get officineRegBenefitCouriers => 'مندوبو توصيل Honam في منطقتك';

  @override
  String get officineRegBenefitInvoices => 'فواتير لمحاسبتك';

  @override
  String get officineRegNoPaymentYet =>
      'لا دفع قبل التحقق من صيدليتك. بعدها تدفع على pokou.app: الدفع بالهاتف أو البطاقة.';

  @override
  String get officineRegSend => 'إرسال للتحقق';

  @override
  String get officineRegPendingTitle => 'التحقق جارٍ';

  @override
  String officineRegPendingText(int hours) {
    return 'يتحقق دعم Pokou من رخصتك وحسابك على Mobile Money خلال $hours ساعة. سيصلك إشعار فور صدور القرار.';
  }

  @override
  String get officineRegStepSent => 'أُرسل الملف';

  @override
  String officineRegToday(String time) {
    return 'اليوم، $time';
  }

  @override
  String officineRegOn(String date, String time) {
    return 'في $date الساعة $time';
  }

  @override
  String get officineRegStepReview => 'التحقق من طرف الدعم';

  @override
  String officineRegDueBy(String date, String time) {
    return 'في موعد أقصاه $date الساعة $time';
  }

  @override
  String officineRegStepPayment(String plan) {
    return 'دفع $plan، ثم الافتتاح';
  }

  @override
  String officineRegPaymentAmount(String amount) {
    return '$amount شاملة الضريبة';
  }

  @override
  String get officineRegPrepareNote =>
      'في الأثناء، جهّز منضدتك: ملصق رمز QR وقائمة مندوبي التوصيل المعتادين لديك.';

  @override
  String get officineRegDone => 'تم';

  @override
  String get officineRegPickPhoto => 'اختر صورة';

  @override
  String get officineRegPickPdf => 'اختر ملف PDF';

  @override
  String get groupPollSendFailed => 'لم يُرسَل الاستطلاع — أعد المحاولة.';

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
    return 'طلب $patient · $address · $distance كم';
  }

  @override
  String officineDispatchNoAnswer(String name, int minutes) {
    return 'لم يردّ $name خلال $minutes د';
  }

  @override
  String officineDispatchNoAnswerMany(int count, int minutes) {
    return 'لم يردّ $count من المندوبين المعتادين خلال $minutes د';
  }

  @override
  String officineDispatchAvailableAround(int count, String area) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count متاحون حول $area',
      one: 'مندوب واحد متاح حول $area',
      zero: 'لا أحد متاح حول $area',
    );
    return '$_temp0';
  }

  @override
  String officineDispatchAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count متاحون في المنطقة',
      one: 'مندوب واحد متاح في المنطقة',
      zero: 'لا أحد متاح في المنطقة',
    );
    return '$_temp0';
  }

  @override
  String get officineDispatchCancel => 'إلغاء الطلب';

  @override
  String get officineDispatchCancelTitle => 'إلغاء طلب المندوب؟';

  @override
  String get officineDispatchCancelBody =>
      'لن تُعرض التوصيلة على المندوبين بعد الآن. يمكنكم إعادة البحث أو اقتراح الاستلام من الصيدلية.';

  @override
  String get officineDispatchKeep => 'متابعة البحث';

  @override
  String get officineDispatchCancelledTitle => 'أُلغي الطلب';

  @override
  String get officineDispatchCancelledBody =>
      'لم تعد التوصيلة معروضة على المندوبين.';

  @override
  String get officineDispatchRelaunch => 'إعادة البحث';

  @override
  String get officineDispatchRelaunched => 'أُعيد البحث';

  @override
  String officineDispatchWiden(String km) {
    return 'توسيع المنطقة إلى $km كم';
  }

  @override
  String officineDispatchWidened(String km) {
    return 'وُسّعت المنطقة إلى $km كم';
  }

  @override
  String officineDispatchPickupProposed(String patient) {
    return 'اقتُرح الاستلام على $patient. البحث عن مندوب متوقف بانتظار الرد.';
  }

  @override
  String officineDispatchPickupAccepted(String patient) {
    return 'وافق $patient';
  }

  @override
  String get officineDispatchPickupTitle => 'الاستلام من الصيدلية';

  @override
  String officineDispatchPickupBody(String patient) {
    return 'سيأتي $patient لاستلام الطلب من الصيدلية. اطلبوا رمز التسليم المكوّن من 6 أرقام.';
  }

  @override
  String get officineDispatchPickupCode => 'رمز التسليم';

  @override
  String get officineDispatchPickupHandOver => 'تسليم الطلب';

  @override
  String get officineDispatchPickupDone => 'سُلّم الطلب في الصيدلية';

  @override
  String officineDispatchPickupRefund(String amount) {
    return 'أعيدوا ثمن التوصيل $amount إلى الرقم الذي دفع، خلال ساعتين.';
  }

  @override
  String get officineDispatchPickupRefundAction => 'إعادة ثمن التوصيل';

  @override
  String officineDispatchChatNotice(String patient) {
    return 'محادثة مرتبطة بتوصيلة $patient. تُغلق بعد 24 ساعة من التسليم. تبقى الأرقام مخفية.';
  }

  @override
  String get officineDispatchChatClosed =>
      'أُغلقت المحادثة بعد 24 ساعة من التسليم.';

  @override
  String get officineDispatchChatRead => 'مقروءة';

  @override
  String officineDispatchCall(String name) {
    return 'اتصال بـ$name';
  }

  @override
  String officineDispatchDefectNoteDelivered(String courier) {
    return 'يُبلَّغ $courier ويمكنه الاعتراض خلال 48 ساعة. عند المخالفة الثالثة المؤكدة يُعلَّق حسابه كمندوب.';
  }

  @override
  String officineDispatchDefectNoteOngoing(String courier) {
    return 'يُبلَّغ $courier ويمكنه الاعتراض خلال 48 ساعة. يعود الطلب «جاهزًا» لمندوب آخر. عند المخالفة الثالثة المؤكدة يُعلَّق حسابه كمندوب.';
  }

  @override
  String get officineAccountNextDuty => 'المناوبة القادمة';

  @override
  String get officineAccountNextDutyNone => 'غير محددة';

  @override
  String get officineAccountChooseDate => 'اختيار التاريخ';

  @override
  String get officineAccountClearDuty => 'مسح التاريخ';

  @override
  String get officineAccountCounterPhones => 'هواتف الصيدلية';

  @override
  String get officineAccountRing => 'رنين مع كل وصفة';

  @override
  String get officineAccountRingHint => 'على هذا الهاتف';

  @override
  String get officineAccountClose => 'إغلاق مؤقت';

  @override
  String get officineAccountCloseHint => 'لن يراكم المرضى';

  @override
  String get officineAccountCloseTitle => 'إغلاق الصيدلية مؤقتًا؟';

  @override
  String get officineAccountCloseBody =>
      'تختفي صيدليتكم من الدليل ولا تستقبل وصفات حتى تعيدوا فتحها. تستمر الطلبات الجارية.';

  @override
  String get officineAccountCloseYes => 'إغلاق';

  @override
  String get officineAccountLogout => 'تسجيل الخروج من هذا الهاتف';

  @override
  String get officineAccountLogoutTitle => 'تسجيل الخروج من هذا الهاتف؟';

  @override
  String get officineAccountLogoutBody =>
      'لن يعود لهذا الهاتف وصول إلى فضاء الصيدلية. يمكن للصيدلي المسؤول إضافته من جديد.';

  @override
  String get officineAccountInfoTitle => 'معلومات الصيدلية';

  @override
  String get officineAccountAddress => 'العنوان';

  @override
  String get officineAccountPhone => 'هاتف الصيدلية';

  @override
  String get officineAccountNameNote => 'يُغيَّر اسم الصيدلية عبر فريق Pokou.';

  @override
  String get officineAccountSave => 'حفظ';

  @override
  String get officineAccountSaved => 'تم الحفظ';

  @override
  String get officineAccountHoursHint => 'الإثنين–السبت، 8–21';

  @override
  String get officineAccountWalletTitle => 'تغيير حساب Mobile Money للاستلام';

  @override
  String get officineAccountWalletBody =>
      'يجب أن يكون الرقم الجديد باسم الصيدلية. يتحقق منه فريق Pokou؛ وحتى ذلك الحين يدفع المرضى إلى حساب Mobile Money الحالي.';

  @override
  String officineAccountWalletPending(String phone) {
    return 'حساب Mobile Money جديد قيد التحقق: $phone';
  }

  @override
  String officineAccountWalletName(String phone) {
    return '$phone · باسم الصيدلية';
  }

  @override
  String get officineAccountTitulaireOnly =>
      'وحده الصيدلي المسؤول يمكنه إجراء هذا التغيير.';

  @override
  String get officineAccountPhonesNote =>
      'يستقبل كل هاتف في الصيدلية الوصفات ويعالج الطلبات. تبقى الأرقام مخفية.';

  @override
  String get officineAccountAddPhone => 'إضافة هاتف';

  @override
  String get officineAccountAddPhoneHint => 'رقم حساب على Pokou';

  @override
  String get officineAccountAdd => 'إضافة';

  @override
  String get officineAccountRemovePhone => 'إزالة هذا الهاتف';

  @override
  String get officineAccountThisPhone => 'هذا الهاتف';

  @override
  String get officineAccountTitulaire => 'الصيدلي المسؤول';

  @override
  String get officineAccountCollaborator => 'معاون';

  @override
  String get messageReadMore => 'عرض المزيد';

  @override
  String get callsOngoingSection => 'جارية';

  @override
  String callsInCallCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أشخاص في المكالمة',
      one: 'شخص واحد في المكالمة',
    );
    return '$_temp0';
  }

  @override
  String get callsYouAreIn => 'أنت في هذه المكالمة';

  @override
  String get tagBusiness => 'أعمال';

  @override
  String get tagSupplier => 'مورّد';

  @override
  String get tagClient => 'عميل';

  @override
  String get tagBoss => 'المدير';

  @override
  String get tagFriend => 'صديق';

  @override
  String get msgPinAction => 'تثبيت';

  @override
  String get msgPinUnpin => 'إلغاء التثبيت';

  @override
  String get msgPinDurationTitle => 'ما مدة تثبيت هذه الرسالة؟';

  @override
  String get msgPinDurationHint =>
      'سيراها الجميع في أعلى المحادثة. يمكنك إلغاء التثبيت في أي وقت.';

  @override
  String get msgPin24h => '24 ساعة';

  @override
  String get msgPin7d => '7 أيام';

  @override
  String get msgPin30d => '30 يومًا';

  @override
  String get msgPinReplaceNote =>
      'هناك ثلاث رسائل مثبتة بالفعل: سيتم استبدال أقدمها.';

  @override
  String get msgPinDone => 'تم تثبيت الرسالة';

  @override
  String get msgPinRemoved => 'تم إلغاء تثبيت الرسالة';

  @override
  String get msgPinFailed =>
      'تعذّر تعديل التثبيت. تحقق من اتصالك وأعد المحاولة.';

  @override
  String get msgPinForbidden =>
      'في هذه المجموعة، يمكن للمشرفين فقط تثبيت الرسائل.';

  @override
  String get msgPinBannerLabel => 'رسالة مثبتة';

  @override
  String msgPinCounter(int current, int total) {
    return '$current/$total';
  }

  @override
  String get msgStarAction => 'تمييز بنجمة';

  @override
  String get msgStarRemove => 'إزالة النجمة';

  @override
  String get msgStarTitle => 'الرسائل المميزة بنجمة';

  @override
  String get msgStarEmpty =>
      'لا توجد رسائل مميزة بنجمة بعد. اضغط مطولًا على رسالة واختر «تمييز بنجمة» لتجدها هنا.';

  @override
  String get msgStarOnlyHere => 'مرئية على هذا الهاتف فقط.';

  @override
  String get msgStarA11y => 'مميز بنجمة';

  @override
  String msgStarFrom(String author, String conversation) {
    return '$author · $conversation';
  }

  @override
  String get locOffTitle => 'تفعيل الموقع';

  @override
  String get locOffBody => 'موقع الهاتف معطّل. فعّله لتحديد حيّك تلقائيًا.';

  @override
  String get locDeniedTitle => 'السماح بالموقع';

  @override
  String get locDeniedBody =>
      'يحتاج Pokou إلى موقعك ليجد ما هو قريب منك. اسمح به في إعدادات الهاتف.';

  @override
  String get locOpenSettings => 'فتح الإعدادات';

  @override
  String get locNear => 'بالقرب منك';

  @override
  String locSaved(String place) {
    return 'تم حفظ الموقع: $place';
  }

  @override
  String get wallpaperTitle => 'خلفية المحادثات';

  @override
  String get wallpaperMenu => 'الخلفية';

  @override
  String wallpaperOnlyFor(String name) {
    return 'فقط لـ «$name»';
  }

  @override
  String get wallpaperAllChatsHint =>
      'تنطبق على المحادثات التي ليس لها خلفية خاصة. يبقى هذا الاختيار على هذا الهاتف.';

  @override
  String get wallpaperFamilyUnis => 'ألوان سادة';

  @override
  String get wallpaperFamilyMotifs => 'زخارف';

  @override
  String get wallpaperFamilyPaysages => 'مناظر طبيعية';

  @override
  String get wallpaperFamilyFetes => 'أعياد';

  @override
  String get wallpaperIntensity => 'الشدة';

  @override
  String get wallpaperUseDefault => 'استخدام الخلفية الافتراضية';

  @override
  String get wallpaperUseDefaultHint =>
      'الخلفية المختارة في الإعدادات لكل المحادثات';

  @override
  String get wallpaperDefaultBadge => 'افتراضي';

  @override
  String get wallpaperSelected => 'محدد';

  @override
  String get wallpaperPreviewReceived => 'هل رأيت الخلفية الجديدة؟';

  @override
  String get wallpaperPreviewSent => 'نعم، إنها رائعة!';

  @override
  String get wallpaperFeastsEmpty =>
      'تظهر خلفيات الأعياد هنا قبل كل عيد ببضعة أيام.';

  @override
  String get koryTSearch => 'بحث';

  @override
  String get koryTSearchHint => 'ابحث عن جمع';

  @override
  String get koryTSearchPrompt => 'اكتب اسم صندوق أو اشتراك أو تونتين.';

  @override
  String get koryTSearchInArchives => 'في الأرشيف';

  @override
  String get koryTArchives => 'الأرشيف';

  @override
  String get koryTArchivesHint => 'عمليات الجمع المنتهية التي رتّبتها';

  @override
  String get koryTArchivesEmptyTitle => 'لا يوجد أرشيف';

  @override
  String get koryTArchivesEmptyBody =>
      'يمكن ترتيب جمع منتهٍ أو منقضٍ هنا من قائمتك. يبقى متاحاً للاطلاع، ويمكنك إخراجه في أي وقت.';

  @override
  String get koryTArchive => 'أرشفة';

  @override
  String get koryTUnarchive => 'إلغاء الأرشفة';

  @override
  String get koryTArchivedToast => 'نُقل الجمع إلى أرشيفك';

  @override
  String get koryTUnarchivedToast => 'أُعيد الجمع إلى قائمتك';

  @override
  String get koryTUndo => 'تراجع';

  @override
  String get koryTSectionAll => 'عمليات الجمع الخاصة بي';

  @override
  String get koryTSectionCotisations => 'اشتراكاتي';

  @override
  String get koryTSectionTontines => 'التونتينات الخاصة بي';

  @override
  String get koryTSectionOpen => 'عمليات الجمع الجارية';

  @override
  String get koryTSectionClosed => 'عمليات الجمع المغلقة';

  @override
  String get koryTDescCagnotte =>
      'أنشئ صندوقاً سريعاً لتنظيم مناسبات بين المقرّبين. بلا رسوم. لا تلمس Pokou المال. يرسل كل شخص مساهمته بحرية ومباشرة إلى حساب Mobile Money الخاص بالجامع.';

  @override
  String get koryTDescCotisation =>
      'أنشئ جمعاً للأموال بمبلغ ثابت وموعد استحقاق ودورية. بلا رسوم. لا تلمس Pokou المال. عند كل استحقاق يرسل كل شخص مساهمته مباشرة إلى حساب Mobile Money الخاص بالجامع.';

  @override
  String get koryTDescTontine =>
      'أنشئ تونتين حقيقياً بمبالغ ثابتة وأدوار جمع ودورية. تُطبَّق رسوم Kory Plus على كل مشارك.';

  @override
  String get koryTPickContacts => 'اختر من جهات اتصالي';

  @override
  String get koryTPickGroupMembers => 'أعضاء المجموعة';

  @override
  String get koryTPickSearch => 'ابحث عن اسم أو رقم';

  @override
  String get koryTPickOnPokou => 'على Pokou';

  @override
  String get koryTPickBySms => 'ليس على Pokou بعد · دعوة عبر رسالة قصيرة';

  @override
  String get koryTPickAlready => 'موجود في الجمع بالفعل';

  @override
  String koryTPickConfirm(String count) {
    return 'إضافة · $count';
  }

  @override
  String get koryTPickNoMatch => 'لا توجد جهة اتصال تطابق بحثك.';

  @override
  String get koryTPickEmpty => 'لا أحد لإضافته حالياً.';

  @override
  String get koryTAddGroupMembers => 'إضافة أعضاء من المجموعة';

  @override
  String get koryTAddGroupMembersHint =>
      'يُدعَون مثل الآخرين: يبدأ التونتين عندما يقبل الجميع.';

  @override
  String get koryTActSomeone => 'أحد الأعضاء';

  @override
  String koryTActCreatedCagnotte(String name, String title) {
    return 'فتح $name الصندوق «$title»';
  }

  @override
  String koryTActCreatedCotisation(String name, String title) {
    return 'فتح $name الاشتراك «$title»';
  }

  @override
  String koryTActCreatedTontine(String name, String title) {
    return 'فتح $name التونتين «$title»';
  }

  @override
  String koryTActContribution(String name) {
    return 'تأكدت مساهمة $name';
  }

  @override
  String koryTActContributionAmount(String name, String amount) {
    return 'تأكدت مساهمة $name: $amount';
  }

  @override
  String koryTActTotal(String total) {
    return 'المجموع المؤكد: $total';
  }

  @override
  String koryTActStarted(String name) {
    return 'يبدأ التونتين. الدور 1: يستلم $name.';
  }

  @override
  String koryTActRound(String round, String rounds, String name) {
    return 'الدور $round من $rounds: يستلم $name.';
  }

  @override
  String koryTActClosed(String title) {
    return 'أُغلق «$title»';
  }

  @override
  String koryTActDissolved(String title) {
    return 'حُلّ التونتين «$title»';
  }

  @override
  String koryTActReminder(String name, String title) {
    return 'أرسل $name تذكيراً بخصوص «$title»';
  }

  @override
  String get koryTActOpen => 'عرض في Kory';

  @override
  String get koryTActNoMoney =>
      'من حساب Mobile Money إلى حساب Mobile Money · لا تلمس Pokou المال';

  @override
  String get msgFixViewOncePhoto => 'صورة';

  @override
  String get msgFixViewOnceVideo => 'فيديو';

  @override
  String get msgFixViewOnceOpened => 'تم الفتح';

  @override
  String get msgFixViewOnceUnavailable =>
      'تعذّر فتح هذا العرض لمرة واحدة. أعد المحاولة مع اتصال.';

  @override
  String get msgFixViewOnceLabel => 'عرض لمرة واحدة';

  @override
  String get msgFixMediaRetry => 'المس لإعادة المحاولة';

  @override
  String msgFixPollEditableFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يمكن تعديلها لمدة $count دقيقة أخرى',
      one: 'يمكن تعديلها لمدة دقيقة أخرى',
    );
    return '$_temp0';
  }

  @override
  String get msgFixPollFinal => 'إجابة نهائية';

  @override
  String get msgFixPollSingleChoice => 'إجابة واحدة فقط';

  @override
  String get msgFixPollMultipleChoice => 'عدة إجابات';

  @override
  String get msgFixPollChoiceRule =>
      'يمكن للمصوّتين تغيير رأيهم لمدة 15 دقيقة.';

  @override
  String get msgFixPollVoteRefused => 'تعذّر تسجيل تصويتك.';

  @override
  String get hnxEmergencyGendarmerie => 'الدرك';

  @override
  String get hnxEmergencyUnique => 'الرقم الموحد';

  @override
  String get hnxEmergencyOthers => 'خدمات طوارئ أخرى';

  @override
  String hnxEmergencyAlternatives(String numbers) {
    return 'أيضًا: $numbers';
  }

  @override
  String get hnxEmergencyLowReliability =>
      'موثوقية ضعيفة: ليست كل هذه الأرقام مؤكدة. احتفظ أيضًا بالأرقام المحلية.';

  @override
  String get hnxEmergencyNone => 'لا يوجد رقم طوارئ معروف لبلدك.';

  @override
  String hnxEmergencyCall(String number) {
    return 'اتصل بالرقم $number';
  }

  @override
  String get hnxCourierRestart => 'البدء من جديد';

  @override
  String get hnxCourierRestartTitle => 'هل تريد إعادة الطلب من البداية؟';

  @override
  String get hnxCourierRestartBody =>
      'ستُمحى كل الخطوات التي أدخلتها، وكذلك الطلب المرسل إن كان لا يزال بانتظار المصادقة. ستبدأ من الخطوة 1.';

  @override
  String get hnxCourierRestartConfirm => 'مسح الكل';

  @override
  String get hnxCourierRestarted => 'تم مسح الطلب: عدت إلى الخطوة 1.';

  @override
  String get hnxTestPaymentDone =>
      'وضع الاختبار: دفع محاكى، دون أي خصم. تم التفعيل.';

  @override
  String get hnxTestPaymentNote =>
      'بلد اختبار: الدفع محاكى، بدون Mobile Money ولا خصم.';

  @override
  String get hnxPriceUnset => 'لم يُحدَّد السعر بعد لهذا البلد';

  @override
  String get homeXSearchContacts => 'جهات الاتصال';

  @override
  String get homeXSearchGroups => 'المجموعات';

  @override
  String get homeXSearchKory => 'صناديق Kory';

  @override
  String get homeXSearchPharmacies => 'صيدليات Honam';

  @override
  String get homeXSearchAds => 'إعلانات Assimé';

  @override
  String get homeXOnDuty => 'مناوبة';

  @override
  String get homeXDiscoverTitle => 'اكتشف Pokou';

  @override
  String get homeXDiscoverSubtitle => 'فيديو التعريف';

  @override
  String get homeXCertUnavailable => 'Pokou الموثَّق غير متاح بعد في بلدك.';

  @override
  String get assXInPersonTitle => 'بيع يدًا بيد';

  @override
  String get assXInPersonInfo =>
      'في Assimé يلتقي المشتري والبائع: يُسلَّم الغرض يدًا بيد. أمام المشتري، يضغط البائع «تم تأكيد الطلب وتسليمه»؛ فيتلقى المشتري رمزًا يعطيه للبائع لإتمام البيع.';

  @override
  String get assXDelivered => 'تم تأكيد الطلب وتسليمه';

  @override
  String get assXCodeLabel => 'الرمز الذي أعطاه المشتري';

  @override
  String get assXCloseSale => 'إتمام البيع';

  @override
  String assXAskCode(String buyer, String minutes) {
    return 'اطلب من $buyer الرمز الذي وصله للتو في Pokou. صالح لمدة $minutes دقيقة.';
  }

  @override
  String assXWrongCode(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'رمز غير صحيح: تبقّت $count محاولة.',
      few: 'رمز غير صحيح: تبقّت $count محاولات.',
      two: 'رمز غير صحيح: تبقّت محاولتان.',
      one: 'رمز غير صحيح: تبقّت محاولة واحدة.',
      zero: 'رمز غير صحيح.',
    );
    return '$_temp0';
  }

  @override
  String get assXNewCode => 'إنشاء رمز جديد';

  @override
  String get assXCancelHandover => 'إلغاء التسليم';

  @override
  String assXSaleClosed(String buyer) {
    return 'تم إتمام البيع. دُعي $buyer لتقييمك.';
  }

  @override
  String get assXOutsideNoCode =>
      'المشتري خارج Pokou: يُعلَّم الإعلان كمبيع فقط، دون رمز.';

  @override
  String get assXCodeTitle => 'رمز التسليم الخاص بك';

  @override
  String assXCodeBody(String seller) {
    return 'أعطِ هذا الرمز إلى $seller عندما يصبح الغرض بين يديك. ليس قبل ذلك.';
  }

  @override
  String assXCodeUntil(String time) {
    return 'صالح حتى $time';
  }

  @override
  String get assXCodeExpired =>
      'لم يعد هذا الرمز صالحًا: اطلب من البائع إنشاء رمز جديد.';

  @override
  String get assXCodeDone => 'تم إتمام البيع. كيف كانت المعاملة؟';

  @override
  String get assXNoHandover => 'لا يوجد تسليم جارٍ لهذا الغرض.';

  @override
  String get assXShowCode => 'عرض رمزي';

  @override
  String assXCodeReady(String seller) {
    return 'أكّد $seller التسليم: رمزك جاهز.';
  }

  @override
  String get chatXAttachLocation => 'الموقع';

  @override
  String get chatXAttachContact => 'جهة اتصال';

  @override
  String get chatXChangePhoto => 'تغيير الصورة';

  @override
  String get chatXDeleteDiscussion => 'حذف المحادثة';

  @override
  String get chatXDeleteDiscussionAction => 'حذف';

  @override
  String chatXDeleteDiscussionTitle(String name) {
    return 'حذف المحادثة مع $name؟';
  }

  @override
  String get chatXDeleteDiscussionBody =>
      'تختفي المحادثة ورسائلها من هاتفك. يحتفظ الطرف الآخر برسائله.';

  @override
  String get chatXDeleteDiscussionDone => 'تم حذف المحادثة';

  @override
  String get chatXDeleteDiscussionOffline =>
      'لا يوجد اتصال: لم يتم حذف المحادثة.';

  @override
  String get chatXDeleteDiscussionFailed => 'تعذّر حذف المحادثة.';

  @override
  String get chatXLearnMore => 'اعرف المزيد';

  @override
  String get chatXLocationCurrent => 'موقعي الحالي';

  @override
  String get chatXLocationNearYou => 'بالقرب منك';

  @override
  String get chatXLocationEncrypted =>
      'يُرسل موقعك مشفّرًا من طرف إلى طرف: لا يراه إلا المستلمون.';

  @override
  String get chatXLocationSend => 'إرسال موقعي';

  @override
  String get chatXLocationFailed => 'تعذّر تحديد موقعك حاليًا. حاول مرة أخرى.';

  @override
  String get chatXMediaEmpty => 'لا شيء متبادل هنا بعد.';

  @override
  String get chatXMediaTabMedia => 'الوسائط';

  @override
  String get chatXMediaTabDocs => 'المستندات';

  @override
  String get chatXMediaTabLinks => 'الروابط';

  @override
  String get chatXMore => 'المزيد';

  @override
  String get chatXOnPokou => 'على Pokou';

  @override
  String get chatXPhoneHidden => 'الرقم مخفي';

  @override
  String get chatXPrivacyPhone => 'رقم هاتفي';

  @override
  String get chatXPrivacyPhoneSub => 'لا يظهر أبدًا في المجموعات';

  @override
  String get chatXPrivacyPhoneBody =>
      'من يمكنه رؤية رقمك في ملفك. لا يراه أعضاء المجموعات أبدًا: يتواصلون معك عبر المجموعة.';

  @override
  String get chatXPrivacyPhoneContacts => 'مرئي لجهات اتصالي';

  @override
  String get chatXPrivacyPhoneHidden => 'مخفي';

  @override
  String get chatXPrivacyPhoneHiddenSub =>
      'باستثناء جهات الاتصال التي تسمح لها';

  @override
  String get chatXPrivacyPhoneAllowed => 'جهات الاتصال المسموح لها';

  @override
  String get chatXSeeMedia => 'عرض الوسائط';

  @override
  String get chatXShareAction => 'مشاركة';

  @override
  String get chatXShareContactTitle => 'مشاركة جهة الاتصال هذه؟';

  @override
  String get chatXShareContactBody =>
      'أنت على وشك مشاركة رقم شخص آخر. تأكّد من موافقته قبل إرساله. أنت مسؤول عن المعلومات التي تشاركها على Pokou.';

  @override
  String get chatXShareContactPick => 'مشاركة جهة اتصال';

  @override
  String get chatXShareContactSearch => 'ابحث عن اسم أو رقم';

  @override
  String get chatXShareContactEmpty => 'لا توجد جهات اتصال';

  @override
  String get chatXShareFromPhoneBook => 'كل دفتر عناوين الهاتف';

  @override
  String get chatXShareFromPhoneBookRefused =>
      'تم رفض الوصول إلى دفتر العناوين: اسمح به من إعدادات الهاتف.';

  @override
  String get pokoumojiTab => 'Pokoumoji';

  @override
  String get pokoumojiTooMany =>
      'الرسالة طويلة جدًا: 50 Pokoumoji و4000 حرف كحد أقصى.';

  @override
  String get pokoumojiSearchHint => 'ابحث عن Pokoumoji';

  @override
  String pokoumojiNoResults(String query) {
    return 'لا يوجد Pokoumoji لـ «$query»';
  }

  @override
  String get pokoumojiRecents => 'الأحدث';

  @override
  String get pokoumojiRecentsEmpty =>
      'ستظهر هنا رموز Pokoumoji التي استخدمتها مؤخرًا.';

  @override
  String pokoumojiSkinTone(String tone) {
    return 'لون البشرة $tone';
  }

  @override
  String get pokoumojiBubbles => 'فقاعات';

  @override
  String get pokoumojiVariantsHint => 'ضغطة مطولة: أشكال أخرى';

  @override
  String get statusAudioMute => 'كتم الصوت';

  @override
  String get statusAudioUnmute => 'تشغيل الصوت';

  @override
  String get statusFilters => 'المرشحات';

  @override
  String get statusFilterNone => 'بدون';

  @override
  String get statusFilterWarm => 'دافئ';

  @override
  String get statusFilterCool => 'بارد';

  @override
  String get statusFilterMono => 'أبيض وأسود';

  @override
  String get statusFilterSepia => 'بني داكن';

  @override
  String get statusGif => 'GIF';

  @override
  String get statusGifTooLarge =>
      'ملف GIF هذا كبير جدًا للحالة (15 ميغابايت كحد أقصى).';

  @override
  String get statusMusic => 'موسيقى';

  @override
  String get statusMusicRemove => 'إزالة الموسيقى';

  @override
  String statusMusicStart(String time) {
    return 'بداية المقطع: $time';
  }

  @override
  String get statusMusicClipNote => 'يُشغَّل 30 ثانية كحد أقصى أثناء الحالة.';

  @override
  String get statusMusicTooLarge =>
      'ملف الصوت هذا كبير جدًا (15 ميغابايت كحد أقصى).';

  @override
  String get statusMusicUnreadable => 'لا يمكن تشغيل ملف الصوت هذا.';

  @override
  String get statusOverlayTextHint => 'اكتب فوق الوسائط…';

  @override
  String get statusColorFilter => 'اللون';

  @override
  String get statusOriginalColor => 'الأصلي';

  @override
  String get babaSemanticLabel => 'بابا، الذكاء الاصطناعي في Pokou';

  @override
  String get babaStateAsleep => 'في راحة';

  @override
  String get babaStateWaking => 'يستيقظ';

  @override
  String get babaStateListening => 'يستمع';

  @override
  String get babaStateThinking => 'يفكّر';

  @override
  String get babaStateFallingAsleep => 'ينام';

  @override
  String get searchScopeAds => 'الإعلانات';

  @override
  String get searchScopePots => 'الصناديق';

  @override
  String get searchScopePharmacies => 'الصيدليات';

  @override
  String get searchScopeChannels => 'القنوات';

  @override
  String get koryTestPaymentNotice => 'دفع تجريبي: دون أي خصم، والمفعول فوري.';

  @override
  String get koryXTransactionRefRequired => 'مرجع المعاملة (إلزامي)';

  @override
  String koryXTransactionRefError(int min, int max) {
    return 'أدخل مرجع المعاملة (من $min إلى $max حرفًا): يتحقق منه المُحصِّل قبل التأكيد.';
  }

  @override
  String koryWeroSendVia(String id) {
    return 'أرسل مساهمتك عبر Wero إلى $id';
  }

  @override
  String get koryWeroHint => 'من تطبيق مصرفك. لا يمرّ المال عبر Kory.';

  @override
  String get koryWeroCopy => 'نسخ معرّف Wero';

  @override
  String get koryWeroSetupTitle => 'الاستلام أيضًا عبر Wero';

  @override
  String get koryWeroSetupNone => 'غير محدد: Mobile Money فقط';

  @override
  String get koryWeroIdLabel => 'رقم الجوال أو البريد الإلكتروني في Wero';

  @override
  String get koryWeroIdHelp =>
      'المرتبط بحسابك في Wero (‎+33… أو البريد الإلكتروني). سيراه المشاركون لإرسال مساهماتهم إليك.';

  @override
  String get koryWeroRemove => 'إزالة';

  @override
  String get koryWeroSave => 'حفظ';

  @override
  String get koryWeroSaved => 'تم حفظ وسيلة الاستلام';

  @override
  String get koryWeroInvalid =>
      'معرّف Wero غير صالح: رقم (‎+33…) أو عنوان بريد إلكتروني.';

  @override
  String get paymentConfirmedOnReturn => 'تم تأكيد الدفع.';

  @override
  String get assimeThreadsTitle => 'رسائل Assimé';

  @override
  String get assimeThreadsEmpty =>
      'لا توجد محادثات بعد. تواصل مع بائع من إعلان: ستظهر رسائلكما حول هذا الإعلان هنا.';

  @override
  String get assimeThreadYouSell => 'أنت تبيع';

  @override
  String get assimeThreadYouBuy => 'أنت تشتري';

  @override
  String get assimeThreadSoldBadge => 'مُباع';

  @override
  String get assimeThreadUnavailable => 'إعلان محذوف';

  @override
  String get assimeThreadCodeUsed => 'تم استخدام الرمز: أُغلقت عملية البيع.';

  @override
  String get assimeThreadSaleClosed => 'أُغلقت عملية البيع';

  @override
  String assimeThreadSoldSeller(String buyer, String price) {
    return 'أُغلقت عملية البيع مع $buyer مقابل $price. يُدعى $buyer إلى تقييمك.';
  }

  @override
  String get assimeThreadSoldElsewhere => 'تم بيع هذا الإعلان.';

  @override
  String get assimeThreadPickListing => 'بخصوص أي إعلان؟';

  @override
  String get assimeThreadNoListing =>
      'ليس لدى هذا البائع أي إعلان منشور حاليًا.';

  @override
  String get assimeThreadOpenFailed => 'تعذّر فتح المحادثة حاليًا.';

  @override
  String get attachEvent => 'حدث';

  @override
  String get mediaEvent => '📅 حدث';

  @override
  String get eventComposerTitle => 'حدث جديد';

  @override
  String get eventTitleLabel => 'العنوان';

  @override
  String get eventTitleHint => 'عيد ميلاد عوى';

  @override
  String get eventTitleRequired => 'أعطِ الحدث عنوانًا.';

  @override
  String get eventStartsLabel => 'البداية';

  @override
  String get eventEndsLabel => 'النهاية';

  @override
  String get eventAddEnd => 'إضافة وقت النهاية';

  @override
  String get eventRemoveEnd => 'إزالة وقت النهاية';

  @override
  String get eventEndBeforeStart => 'يجب أن تكون النهاية بعد البداية.';

  @override
  String get eventOnline => 'عبر الإنترنت';

  @override
  String get eventPlaceLabel => 'المكان';

  @override
  String get eventPlaceHint => 'لو باوباب، لومي';

  @override
  String get eventDescriptionLabel => 'الوصف (اختياري)';

  @override
  String get eventSend => 'إرسال الحدث';

  @override
  String get eventRsvpYes => 'سأحضر';

  @override
  String get eventRsvpMaybe => 'ربما';

  @override
  String get eventRsvpNo => 'لا';

  @override
  String get eventRsvpFailed => 'لم يُرسل الرد. حاول مجددًا.';

  @override
  String get eventAddToCalendar => 'أضف إلى تقويمي';

  @override
  String get eventRemindMe => 'ذكّرني';

  @override
  String get eventReminderOn => 'التذكير مفعّل';

  @override
  String get eventReminderSet => 'سيصلك تذكير قبل ساعة.';

  @override
  String get eventReminderCancelled => 'أُلغي التذكير.';

  @override
  String get eventReminderFailed => 'تعذّر ضبط التذكير.';

  @override
  String get eventReminderChannel => 'تذكيرات الأحداث';

  @override
  String eventReminderTitle(String title) {
    return 'قريبًا: $title';
  }

  @override
  String get eventPast => 'حدث سابق';

  @override
  String get eventCalendarFailed => 'تعذّر فتح التقويم.';

  @override
  String get eventNeedsEncryption =>
      'لا تُرسل الأحداث إلا مشفّرة: على جهة الاتصال تحديث Pokou.';

  @override
  String get channelToolsMenu => 'أدوات القناة';

  @override
  String get channelStatsTitle => 'الإحصاءات';

  @override
  String get channelStatsFollowers => 'المتابعون';

  @override
  String get channelStats7d => 'آخر 7 أيام';

  @override
  String get channelStats30d => 'آخر 30 يومًا';

  @override
  String channelStatsChange(int gained, int lost) {
    return '+$gained انضموا · −$lost غادروا';
  }

  @override
  String get channelStatsViews => 'المشاهدات';

  @override
  String get channelStatsAverageViews => 'مشاهدات لكل منشور';

  @override
  String get channelStatsReactions => 'التفاعلات';

  @override
  String get channelStatsPosts => 'المنشورات';

  @override
  String get channelStatsTopPosts => 'المنشورات الأكثر مشاهدة';

  @override
  String get channelStatsRecentPosts => 'مشاهدات المنشورات الأخيرة';

  @override
  String get channelStatsNoPosts => 'لا توجد منشورات بعد.';

  @override
  String get channelStatsAttachment => 'مرفق';

  @override
  String get channelStatsLoadFailed => 'الإحصاءات غير متاحة.';

  @override
  String get channelFollowersTitle => 'المتابعون والمشرفون';

  @override
  String get channelFollowersSearch => 'ابحث عن متابع';

  @override
  String get channelFollowersEmpty => 'لا أحد يتابع القناة بعد.';

  @override
  String get channelRoleAdmin => 'مشرف';

  @override
  String get channelMakeAdmin => 'تعيين مشرفًا';

  @override
  String get channelRemoveAdmin => 'إزالة من المشرفين';

  @override
  String get channelInviteAdmin => 'دعوة جهة اتصال كمشرف';

  @override
  String get channelInviteAdminSent => 'أُرسلت الدعوة.';

  @override
  String get channelActionFailed => 'لم ينجح الإجراء. حاول مجددًا.';

  @override
  String get channelTransfer => 'نقل ملكية القناة';

  @override
  String get channelTransferHint =>
      'اختر مشرفًا. لنقلها إلى شخص آخر، عيّنه مشرفًا أولًا.';

  @override
  String get channelTransferNoAdmin =>
      'لا مشرفين بعد: عيّن متابعًا مشرفًا أولًا.';

  @override
  String channelTransferTitle(String name) {
    return 'نقل القناة إلى $name؟';
  }

  @override
  String channelTransferBody(String name) {
    return 'سيصبح $name المالك. ستبقى مشرفًا، لكن لن تتمكن من إدارة المشرفين أو نقل القناة.';
  }

  @override
  String get channelTransferConfirm => 'نقل';

  @override
  String get channelTransferDone => 'نُقلت ملكية القناة.';

  @override
  String get channelAdminInvitationsTitle => 'دعوات الإشراف';

  @override
  String channelAdminInvitationBody(String channel) {
    return 'أنت مدعو للإشراف على «$channel».';
  }

  @override
  String get channelAdminAccept => 'قبول';

  @override
  String get channelAdminDecline => 'رفض';

  @override
  String get channelTranslate => 'ترجمة';

  @override
  String get channelShowOriginal => 'عرض الأصل';

  @override
  String get channelTranslateFailed => 'الترجمة غير متاحة حاليًا.';

  @override
  String get comFilter => 'المجتمعات';

  @override
  String get comNewCommunityHint => 'اجمع عدة مجموعات حول موضوع واحد';

  @override
  String get comAnnouncements => 'الإعلانات';

  @override
  String comMembersAndGroups(int members, int groups) {
    String _temp0 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members عضو',
      one: 'عضو واحد',
    );
    String _temp1 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups مجموعات',
      one: 'مجموعة واحدة',
      zero: 'لا مجموعات',
    );
    return '$_temp0 · الإعلانات و$_temp1';
  }

  @override
  String comSeeAllGroups(int count) {
    return 'عرض المجموعات الـ$count';
  }

  @override
  String get comNoMessageYet => 'لا رسائل بعد';

  @override
  String get comYesterday => 'أمس';

  @override
  String get comEmptyTitle => 'لا توجد مجتمعات بعد';

  @override
  String get comEmptyBody =>
      'يجمع المجتمع عدة مجموعات حول موضوع واحد: مدرستك، حيّك، جمعيتك.';

  @override
  String get comCreateCta => 'إنشاء مجتمع';

  @override
  String get comEmptyLinkHint =>
      'هل تلقيت رابطًا؟ افتحه في المحادثة التي أُرسل إليك فيها.';

  @override
  String get comIntroTitle => 'اجمع مجموعاتك في مجتمع';

  @override
  String get comIntroBody =>
      'لمدرسة أو حيّ أو جمعية: مكان واحد للجميع، ومجموعات حسب الموضوع.';

  @override
  String get comIntroAnnounceTitle => 'إعلان واحد للجميع';

  @override
  String get comIntroAnnounceBody =>
      'ترسل مجموعة الإعلانات رسائلك إلى جميع الأعضاء دفعة واحدة.';

  @override
  String get comIntroGroupsTitle => 'مجموعات حسب الموضوع';

  @override
  String get comIntroGroupsBody =>
      'الصفوف، الرحلات، مشاركة السيارات: ينضم كل واحد إلى ما يعنيه.';

  @override
  String get comIntroNumbersTitle => 'أرقام محمية';

  @override
  String get comIntroNumbersBody =>
      'لا يرى العضو الأرقام إلا في مجموعاته. في غيرها يرى اسم الملف الشخصي.';

  @override
  String get comIntroControlTitle => 'تبقى صاحب القرار';

  @override
  String get comIntroControlBody =>
      'يوافق المشرفون على الأعضاء الجدد والمجموعات المقترحة.';

  @override
  String get comStart => 'ابدأ';

  @override
  String get comStepName => 'الاسم';

  @override
  String get comStepGroups => 'المجموعات';

  @override
  String get comStepCheck => 'المراجعة';

  @override
  String get comStepSubtitleName => 'الاسم والوصف';

  @override
  String get comStepSubtitleGroups => 'المجموعات';

  @override
  String get comStepSubtitleCheck => 'المراجعة';

  @override
  String comStepOf(int step, int total, String label) {
    return 'الخطوة $step من $total · $label';
  }

  @override
  String get comContinue => 'متابعة';

  @override
  String comContinueWithGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعات',
      one: 'مجموعة واحدة',
    );
    return 'متابعة مع $_temp0';
  }

  @override
  String get comCreateCommunity => 'إنشاء المجتمع';

  @override
  String get comPhotoTitle => 'صورة المجتمع';

  @override
  String get comPhotoHint => 'اختيارية. تظهر مربعة لتمييزها عن المجموعة.';

  @override
  String comNameCounter(int count, int max) {
    return '$count من $max حرفًا';
  }

  @override
  String get comDescriptionLabel => 'الوصف';

  @override
  String get comPublicInfoNote =>
      'الاسم والصورة والوصف مرئية لكل من يتلقى رابط الدعوة.';

  @override
  String get comNewGroupHint => 'تُنشأ مباشرة داخل المجتمع';

  @override
  String get comYourGroups => 'مجموعاتك';

  @override
  String get comYourGroupsShort => 'مجموعاتك';

  @override
  String get comOnlyAdminGroups => 'يمكن إضافة المجموعات التي تشرف عليها فقط.';

  @override
  String comMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      one: 'عضو واحد',
    );
    return '$_temp0';
  }

  @override
  String get comAnnouncementsCreatedNote =>
      'تُنشأ مجموعة الإعلانات تلقائيًا: يتلقاها جميع أعضاء المجموعات المضافة.';

  @override
  String get comCreatedByYou => 'مجتمع · أنشأته أنت';

  @override
  String get comCheckGroups => 'المجموعات';

  @override
  String get comCheckMembers => 'الأعضاء';

  @override
  String get comCheckAdmin => 'الإشراف';

  @override
  String get comCheckWhoAddsGroups => 'من يضيف المجموعات';

  @override
  String get comCheckNewMembers => 'الأعضاء الجدد';

  @override
  String comAnnouncementsPlus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعات',
      one: 'مجموعة واحدة',
      zero: 'لا مجموعات',
    );
    return 'الإعلانات + $_temp0';
  }

  @override
  String comAnnouncementsPlusShort(int count) {
    return 'الإعلانات + $count';
  }

  @override
  String comPeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخص',
      one: 'شخص واحد',
    );
    return '$_temp0';
  }

  @override
  String get comYou => 'أنت';

  @override
  String get comTheAdmins => 'المشرفون';

  @override
  String get comAdminsShort => 'المشرفون';

  @override
  String get comValidatedByAdmin => 'يوافق عليهم مشرف';

  @override
  String comMembersWarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يتلقى الأعضاء الـ$count إشعارًا',
      one: 'يتلقى العضو إشعارًا',
    );
    return '$_temp0 في مجموعتهم. سيتلقون الإعلانات ويمكنهم مغادرة المجتمع في أي وقت.';
  }

  @override
  String get comReadyTitle => 'مجتمعك جاهز';

  @override
  String comReadyBody(String name, int groups, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      groups,
      locale: localeName,
      other: '$groups مجموعات',
      one: 'مجموعة واحدة',
      zero: 'لا مجموعات',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: 'تم إشعار الأعضاء الـ$members',
      one: 'عضو واحد',
    );
    return '$name: الإعلانات و$_temp0. $_temp1.';
  }

  @override
  String get comInviteOthers => 'دعوة أشخاص آخرين';

  @override
  String get comInviteOthersBody =>
      'شارك الرابط: يرى كل شخص معاينة، ثم يوافق مشرف على دخوله.';

  @override
  String get comCopy => 'نسخ';

  @override
  String get comShare => 'مشاركة';

  @override
  String get comSave => 'حفظ';

  @override
  String get comQrCode => 'رمز QR';

  @override
  String get comLinkCopied => 'تم نسخ الرابط';

  @override
  String get comOpenCommunity => 'فتح المجتمع';

  @override
  String get comWriteFirstAnnouncement => 'كتابة أول إعلان';

  @override
  String get comQrSaved => 'تم حفظ رمز QR في صورك';

  @override
  String get comResetLink => 'إعادة تعيين الرابط';

  @override
  String get comResetLinkHint => 'يتوقف الرابط والرمز القديمان عن العمل';

  @override
  String get comResetLinkConfirm => 'إعادة تعيين';

  @override
  String get comInviteLinkTitle => 'رابط الدعوة';

  @override
  String get comNoLink => 'لا يوجد رابط نشط حاليًا.';

  @override
  String get comApproveMembers => 'الموافقة على الأعضاء الجدد';

  @override
  String get comApproveMembersHint => 'يوافق مشرف على كل انضمام';

  @override
  String get comApproveMembersLinkHint => 'يُنصح به لمدرسة أو جمعية';

  @override
  String get comLinkOutsideNote =>
      'خارج Pokou، يفتح الرابط صفحة معاينة تدعو إلى تثبيت التطبيق.';

  @override
  String get comNoLongerMember => 'لم تعد عضوًا في هذا المجتمع.';

  @override
  String comHeaderSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      one: 'عضو واحد',
    );
    return 'مجتمع · $_temp0';
  }

  @override
  String get comManageTitle => 'إدارة المجتمع';

  @override
  String get comInfoTitle => 'معلومات المجتمع';

  @override
  String get comDeactivatedNote =>
      'تم إلغاء تفعيل هذا المجتمع. تستمر مجموعاته من دونه؛ وتبقى الإعلانات للقراءة فقط.';

  @override
  String get comWelcomeMember =>
      'مرحبًا! أنت تتلقى إعلانات المجتمع. انضم إلى المجموعات التي تهمك.';

  @override
  String get comOtherGroups => 'مجموعات أخرى';

  @override
  String get comGroupsToJoin => 'مجموعات يمكنك الانضمام إليها';

  @override
  String comMembersOnRequest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      one: 'عضو واحد',
    );
    return '$_temp0 · عند الطلب';
  }

  @override
  String get comRequested => 'تم الطلب';

  @override
  String get comAsk => 'اطلب';

  @override
  String get comJoin => 'انضم';

  @override
  String get comOnRequestNote =>
      'تُفتح المجموعات «عند الطلب» بعد موافقة مشرف المجموعة.';

  @override
  String get comInvite => 'دعوة';

  @override
  String get comGroup => 'مجموعة';

  @override
  String get comMembers => 'الأعضاء';

  @override
  String get comRequests => 'الطلبات';

  @override
  String get comGroupRequestSent => 'تم إرسال الطلب إلى مشرفي المجموعة.';

  @override
  String get comCommunityGroup => 'مجموعة المجتمع';

  @override
  String comMembersCreatedBy(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      one: 'عضو واحد',
    );
    return '$_temp0 · أنشأها $name';
  }

  @override
  String comContactsInGroup(String names, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهات اتصال أخرى لديك',
      one: 'جهة اتصال أخرى لديك',
    );
    return '$names و$_temp0';
  }

  @override
  String comGroupVisibilityNote(int count) {
    return 'في هذه المجموعة، سيكون اسمك ورقمك مرئيين لأعضائها الـ$count.';
  }

  @override
  String get comAskToJoin => 'طلب الانضمام';

  @override
  String get comJoinGroup => 'الانضمام إلى المجموعة';

  @override
  String get comNotNow => 'ليس الآن';

  @override
  String get comPermissions => 'الأذونات';

  @override
  String get comWhoAddsGroups => 'من يضيف المجموعات';

  @override
  String get comEveryone => 'الجميع';

  @override
  String get comEveryoneShort => 'الجميع';

  @override
  String get comMembersProposeHint => 'يقترح الأعضاء ويوافق مشرف';

  @override
  String get comOnlyAdminsAddGroups => 'المشرفون وحدهم يضيفون المجموعات';

  @override
  String get comPrivateReplies => 'ردود خاصة على الإعلانات';

  @override
  String get comPrivateRepliesHint => 'يرد الأعضاء على الكاتب فقط';

  @override
  String get comNamePhotoDescription => 'الاسم والصورة والوصف';

  @override
  String get comAdminsOnly => 'للمشرفين فقط';

  @override
  String get comGroupsTitle => 'المجموعات';

  @override
  String get comMembersAndAdmins => 'الأعضاء والمشرفون';

  @override
  String get comPendingRequests => 'طلبات معلقة';

  @override
  String get comLinkActive => 'نشط';

  @override
  String get comLinkInactive => 'غير نشط';

  @override
  String get comDeactivate => 'إلغاء تفعيل المجتمع';

  @override
  String get comGroupsKeepSettings =>
      'تحتفظ كل مجموعة بمشرفيها وإعداداتها، بما في ذلك وضع الإثبات.';

  @override
  String comNameAndMembers(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عضو',
      one: 'عضو واحد',
    );
    return '$name · $_temp0';
  }

  @override
  String get comAddOneOfYourGroups => 'أضف إحدى مجموعاتك';

  @override
  String comInCommunity(String groups) {
    return 'في المجتمع · $groups';
  }

  @override
  String get comFixed => 'ثابت';

  @override
  String get comRemove => 'إزالة';

  @override
  String get comRemoveGroupNote =>
      'إزالة مجموعة لا تحذفها: تعود مجموعة مستقلة.';

  @override
  String comAddGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مجموعات',
      one: 'مجموعة واحدة',
    );
    return 'إضافة $_temp0';
  }

  @override
  String comAgoMinutes(int count) {
    return 'قبل $count د';
  }

  @override
  String comAgoHours(int count) {
    return 'قبل $count س';
  }

  @override
  String comAgoDays(int count) {
    return 'قبل $count يوم';
  }

  @override
  String comProposedBy(String name, int count) {
    return 'اقترحها $name · $count عضو';
  }

  @override
  String comByCommunityLink(String ago) {
    return 'عبر رابط المجتمع · $ago';
  }

  @override
  String get comRefuse => 'رفض';

  @override
  String get comAccept => 'قبول';

  @override
  String get comNoRequests => 'لا توجد طلبات معلقة.';

  @override
  String get comNewMembers => 'الأعضاء الجدد';

  @override
  String get comProposedGroups => 'المجموعات المقترحة';

  @override
  String get comRefusedNote =>
      'من يُرفض طلبه لا يُبلَّغ بالتفاصيل: يرى «لم يُقبل الطلب».';

  @override
  String get comRequestNotAccepted => 'لم يُقبل الطلب';

  @override
  String comMemberSince(String date) {
    return 'عضو منذ $date';
  }

  @override
  String comWriteTo(String name) {
    return 'راسل $name';
  }

  @override
  String get comSeeProfile => 'عرض الملف الشخصي';

  @override
  String get comMakeAdmin => 'تعيين مشرفًا على المجتمع';

  @override
  String get comMakeAdminHint =>
      'سيتمكن من إدارة المجموعات والأعضاء والإعلانات';

  @override
  String get comDismissAdmin => 'إزالة دور المشرف';

  @override
  String get comRemoveFromCommunity => 'إزالة من المجتمع';

  @override
  String comRemoveFromCommunityHint(String name) {
    return 'يغادر $name أيضًا مجموعاته في المجتمع';
  }

  @override
  String get comMemberMenuNote =>
      'يرى المشرفون وحدهم هذه القائمة. يرى الشخص المُزال «لم تعد عضوًا في هذا المجتمع».';

  @override
  String get comCreator => 'المنشئ';

  @override
  String get comAdmin => 'مشرف';

  @override
  String get comAdmins => 'المشرفون';

  @override
  String get comSearchMember => 'ابحث عن عضو';

  @override
  String get comNumbersVisibleNote =>
      'ترى الأرقام لأنك مشرف. لا يراها العضو إلا في مجموعاته.';

  @override
  String get comDeactivated => 'تم إلغاء تفعيل المجتمع.';

  @override
  String comDeactivateTitle(String name) {
    return 'إلغاء تفعيل $name؟';
  }

  @override
  String get comDeactivateBody =>
      'لا تختفي المجموعات: يتوقف فقط المجتمع الذي يربطها.';

  @override
  String get comWhatChanges => 'ما الذي يتغير';

  @override
  String comDeactivateGroupsStay(int count) {
    return 'تبقى المجموعات ($count) بأعضائها ورسائلها: تعود مجموعات مستقلة.';
  }

  @override
  String get comDeactivateReadOnly =>
      'تصبح الإعلانات للقراءة فقط: يحتفظ الجميع بالسجل.';

  @override
  String get comDeactivateLinkStops => 'يتوقف رابط الدعوة ورمز QR عن العمل.';

  @override
  String comDeactivateMembersWarned(int count) {
    return 'سيتم إشعار الأعضاء ($count).';
  }

  @override
  String get comDefinitive => 'أفهم أن هذا نهائي.';

  @override
  String comCreatedByOn(String name, String date) {
    return 'أنشأه $name في $date';
  }

  @override
  String comCreatedBy(String name) {
    return 'أنشأه $name';
  }

  @override
  String get comAnnouncementNotifications => 'إشعارات الإعلانات';

  @override
  String get comNumberPrivacy =>
      'رقمك مرئي للمشرفين وأعضاء مجموعاتك. في بقية المجتمع يظهر اسم ملفك الشخصي.';

  @override
  String comLeaveBody(String name, String groups) {
    return 'ستغادر $name والمجموعات التي أنت فيها: $groups.';
  }

  @override
  String get comLeaveNote => 'يُبلَّغ المشرفون فقط. تحتفظ بسجل محادثاتك.';

  @override
  String get comStay => 'البقاء';

  @override
  String get comReport => 'الإبلاغ عن المجتمع';

  @override
  String get comReportBody =>
      'سيراجع فريق Pokou هذا المجتمع. لن يعرف المشرفون من أبلغ عنه.';

  @override
  String get comReportConfirm => 'إبلاغ';

  @override
  String get comReported => 'شكرًا، تم الإبلاغ عن المجتمع.';

  @override
  String get comJoinCommunity => 'الانضمام إلى المجتمع';

  @override
  String get comJoinRequestSent =>
      'تم إرسال الطلب: يجب أن يوافق مشرف على انضمامك.';

  @override
  String get comOnRequest => 'عند الطلب';

  @override
  String get comInviteNumberNote =>
      'لا يظهر رقمك إلا للمشرفين وأعضاء المجموعات التي ستنضم إليها.';

  @override
  String get comAnnouncementsAdminsOnly => 'المشرفون وحدهم يرسلون الإعلانات.';

  @override
  String get comAnnouncementsLongPress =>
      'اضغط مطولًا على إعلان للتفاعل أو الرد على كاتبه بشكل خاص.';

  @override
  String get forwardContactNotToGroup =>
      'لا يمكن إعادة توجيه بطاقة جهة اتصال إلى مجموعة: سيرى جميع الأعضاء الرقم.';

  @override
  String proofLowerTierTitle(String name) {
    return 'القرار بيد $name';
  }

  @override
  String proofLowerTierBody(String name) {
    return 'لدى $name اشتراك Pokou certifié أعلى من اشتراكك: في محادثتكما، هذا الاشتراك هو الذي يقرر وضع الإثبات. انتقل إلى الاشتراك نفسه لتتحكم فيه.';
  }

  @override
  String proofUpgradeDifference(String plan, String amount) {
    return '$plan: الفرق فقط، $amount شامل الضريبة';
  }

  @override
  String get proofUpgradeAction => 'الانتقال إلى الاشتراك الأعلى';

  @override
  String get proofUpgradeDecline => 'ترك القرار له';

  @override
  String proofLeaveHand(String name) {
    return 'حسنًا: يبقى $name متحكمًا في وضع الإثبات.';
  }

  @override
  String get proofProForcedTitle => 'وضع الإثبات التلقائي';

  @override
  String get proofProForcedBody =>
      'محادثة مع Pokou certifié Pro: وضع الإثبات مفعّل تلقائيًا ولا يمكن إيقافه ما دام أحدكما Pro.';

  @override
  String get proofProForcedNotice =>
      'تم تفعيل وضع الإثبات تلقائيًا: محادثة مع Pokou certifié Pro';

  @override
  String get dmDisappearingTitle => 'الرسائل المؤقتة';

  @override
  String get dmDisappearingHint =>
      'ستختفي رسائلك الجديدة في هذه المحادثة بعد المدة المختارة.';

  @override
  String dmDisappearingCertifiedWarning(String name) {
    return '$name موثّق في Pokou: سيظل $name يرى هذه الرسائل بعد اختفائها لديك.';
  }

  @override
  String get dmDisappearingFailed => 'تعذر تعديل الرسائل المؤقتة.';

  @override
  String get presenceOnlineNow => 'متصل';

  @override
  String presenceLastSeenToday(String time) {
    return 'آخر ظهور اليوم عند $time';
  }

  @override
  String presenceLastSeenOn(String date) {
    return 'آخر ظهور في $date';
  }

  @override
  String get groupReceiptsReadBy => 'قرأها';

  @override
  String get groupReceiptsDeliveredTo => 'تم التسليم إلى';

  @override
  String get groupReceiptsRemaining => 'لم تُسلَّم بعد';

  @override
  String get groupReceiptsLoadFailed => 'تعذّر تحميل معلومات الرسالة.';

  @override
  String get storageSaveToGallery => 'الحفظ في المعرض';

  @override
  String get storageSaveToGallerySub => 'الصور المستلمة، تلقائيًا';

  @override
  String get privacyScreenshots => 'لقطات الشاشة';

  @override
  String get privacyScreenshotsSub => 'محظورة على صورة ملفك الشخصي وحالاتك';

  @override
  String get aboutCopyright => '© 2026 P & ASSOCIÉS. جميع الحقوق محفوظة.';

  @override
  String get babaConsentTitle => 'التحدث مع بابا';

  @override
  String get babaConsentBody =>
      'بابا ذكاء اصطناعي. تُرسل الرسائل التي تكتبها له إلى خدمة الذكاء الاصطناعي الخاصة به ليتمكن من الرد عليك. لا يقرأ محادثاتك الأخرى. هل توافق؟';

  @override
  String get babaConsentAccept => 'أوافق';

  @override
  String get babaConsentDecline => 'ليس الآن';

  @override
  String get notifLockedPhone => 'الهاتف مقفل';

  @override
  String get notifLockedPhoneSub => 'يرنّ ويهتزّ حتى تردّ أو ترفض';

  @override
  String get dossierCardCourier => 'طلبك في Win Pokou';

  @override
  String dossierCardPharmacy(String name) {
    return '$name على هونام';
  }

  @override
  String dossierCardPoints(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقاط',
      two: 'نقطتان',
      one: 'نقطة واحدة',
    );
    return 'ملف للاستكمال · $_temp0';
  }

  @override
  String get dossierTitleCourier => 'ملفك الذي يحتاج إلى استكمال';

  @override
  String get dossierTitlePharmacy => 'ملفكم الذي يحتاج إلى استكمال';

  @override
  String get dossierSubCourier => 'طلب الانضمام إلى Win Pokou';

  @override
  String dossierSubPharmacy(String name) {
    return 'إدراج $name';
  }

  @override
  String dossierIntroCourier(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هذه النقاط الـ$count',
      one: 'هذه النقطة',
    );
    return 'راجع الدعم طلبك في $reviewed. أكمل $_temp0 قبل $due لتفعيل وضع المندوب.';
  }

  @override
  String dossierIntroPharmacy(String reviewed, String due, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'هذه النقاط الـ$count',
      one: 'هذه النقطة',
    );
    return 'راجع الدعم ملفكم في $reviewed. أكملوا $_temp0 قبل $due لفتح صيدليتكم على هونام.';
  }

  @override
  String get dossierPieceId => 'وثيقة الهوية';

  @override
  String get dossierPieceSelfie => 'صورة سيلفي';

  @override
  String get dossierPieceLicense => 'رخصة القيادة';

  @override
  String get dossierPieceAuthorization => 'ترخيص الفتح';

  @override
  String get dossierPieceOrder => 'التسجيل في النقابة';

  @override
  String get dossierRefusedF => 'مرفوضة';

  @override
  String get dossierRefusedM => 'مرفوض';

  @override
  String get dossierRequested => 'مطلوب';

  @override
  String get dossierReplace => 'استبدال';

  @override
  String get dossierAdd => 'إضافة';

  @override
  String dossierSupportFrom(String date) {
    return 'دعم هونام · $date';
  }

  @override
  String get dossierAlreadyValidated => 'تم التحقق منه';

  @override
  String get dossierStart => 'ابدأ';

  @override
  String dossierOkNameAddress(String name, String address) {
    return '$name · $address';
  }

  @override
  String get dossierOkLicense => 'رقم ترخيص المزاولة';

  @override
  String dossierOkWallet(String wallet) {
    return 'حساب موبايل ماني $wallet';
  }

  @override
  String dossierOkPlan(String plan) {
    return 'باقة $plan';
  }

  @override
  String dossierStepOf(int index, int total) {
    return 'ملف للاستكمال · $index من $total';
  }

  @override
  String get dossierReplaceTitleCourier => 'استبدل وثيقتك';

  @override
  String get dossierSelfieTitle => 'أعد التقاط صورتك';

  @override
  String get dossierLicenseTitle => 'رخصة قيادتك';

  @override
  String dossierBannerRefusedF(String reason) {
    return 'وثيقة مرفوضة: $reason';
  }

  @override
  String dossierBannerRefusedM(String reason) {
    return 'وثيقة مرفوضة: $reason';
  }

  @override
  String get dossierReasonIllegible => 'غير مقروء';

  @override
  String get dossierReasonExpiredF => 'منتهية الصلاحية';

  @override
  String get dossierReasonExpiredM => 'منتهي الصلاحية';

  @override
  String get dossierReasonNameMismatch =>
      'الاسم يختلف عن صاحب حساب موبايل ماني';

  @override
  String get dossierReasonIncompleteF => 'غير مكتملة';

  @override
  String get dossierReasonIncompleteM => 'غير مكتمل';

  @override
  String get dossierReasonOther => 'سبب آخر';

  @override
  String get dossierSentenceCourierIllegible =>
      'وثيقتك غير مقروءة. أرسل صورة واضحة.';

  @override
  String get dossierSentenceCourierExpired =>
      'انتهت صلاحية وثيقتك. أرسل وثيقة سارية.';

  @override
  String get dossierSentenceCourierNameMismatch =>
      'الاسم لا يطابق صاحب حساب موبايل ماني الخاص بك.';

  @override
  String get dossierSentenceCourierIncomplete =>
      'الوثيقة غير مكتملة: يجب أن تظهر الزوايا الأربع.';

  @override
  String get dossierSentenceCourierOther => 'يوضح لك الدعم السبب أدناه.';

  @override
  String get dossierSentencePharmacyIllegible =>
      'وثيقة غير مقروءة: أرسلوا صورة واضحة أو ملف PDF.';

  @override
  String get dossierSentencePharmacyExpired =>
      'وثيقة منتهية الصلاحية: أرسلوا وثيقة سارية.';

  @override
  String get dossierSentencePharmacyNameMismatch =>
      'الاسم لا يطابق صاحب حساب موبايل ماني الخاص بالصيدلية.';

  @override
  String get dossierSentencePharmacyIncomplete =>
      'وثيقة غير مكتملة: يجب أن تظهر الوثيقة كاملة بالختم والتوقيع.';

  @override
  String get dossierSentencePharmacyOther => 'يوضح لكم الدعم السبب أدناه.';

  @override
  String get dossierIdTip1 => 'وثيقة سارية الصلاحية';

  @override
  String get dossierIdTip2 => 'الزوايا الأربع ظاهرة، دون انعكاس';

  @override
  String get dossierIdTip3 => 'نفس اسم صاحب حساب موبايل ماني الخاص بك';

  @override
  String get dossierCourierDeleteNote =>
      'تُحذف الوثيقة المرفوضة. أما الجديدة فتُشفَّر وتُحذف بعد 30 يومًا من القرار.';

  @override
  String get dossierTakePhoto => 'التقاط صورة';

  @override
  String get dossierReadable => 'مقروء';

  @override
  String dossierCapturedReadable(String piece) {
    return '$piece · مقروء';
  }

  @override
  String get dossierSelfieTip1 => 'وجهك كاملًا من الأمام';

  @override
  String get dossierSelfieTip2 => 'إضاءة جيدة دون نظارات أو خوذة';

  @override
  String get dossierWhyTitle => 'لماذا هذه الوثيقة؟';

  @override
  String get dossierPhotoFront => 'تصوير الوجه الأمامي';

  @override
  String get dossierPhotoBack => 'تصوير الوجه الخلفي';

  @override
  String get dossierFrontReadable => 'الوجه الأمامي · مقروء';

  @override
  String get dossierBackReadable => 'الوجه الخلفي · مقروء';

  @override
  String get dossierValidUntil => 'صالح حتى';

  @override
  String get dossierValidUntilHint => 'التاريخ المكتوب على رخصتك';

  @override
  String get dossierLicenseTip1 => 'رخصة باسمك وسارية الصلاحية';

  @override
  String get dossierLicenseTip2 => 'الفئة A ظاهرة';

  @override
  String get dossierNoLicense => 'لا رخصة؟ وصّل بالدراجة أو سيرًا على الأقدام';

  @override
  String get dossierTransportTitle => 'التوصيل بالدراجة أو سيرًا؟';

  @override
  String get dossierTransportBody =>
      'اختر وسيلة تنقلك. يُسحب طلب الرخصة وتتكيّف الطلبات المقترحة.';

  @override
  String get dossierPhotograph => 'تصوير';

  @override
  String get dossierChoosePdf => 'اختيار ملف PDF';

  @override
  String dossierFileAdded(String name) {
    return '$name · أُضيف اليوم';
  }

  @override
  String get dossierAuthTip1 => 'الوثيقة كاملة مع الختم والتوقيع ظاهرين';

  @override
  String get dossierAuthTip2 => 'رقم القرار مطابق لما في ملفكم';

  @override
  String get dossierAuthTip3 =>
      'صورة مسطّحة دون انعكاس، أو ملف PDF الصادر عن الوزارة';

  @override
  String get dossierPharmacyDeleteNote =>
      'تُحذف الوثيقة المرفوضة. تُستخدم الجديدة فقط للتحقق من صيدليتكم.';

  @override
  String get dossierHolder => 'الصيدلي المالك';

  @override
  String get dossierHolderHint => 'كما يظهر في الشهادة';

  @override
  String get dossierOrderAccepted =>
      'الوثيقة المقبولة: شهادة التسجيل في جدول النقابة للسنة الجارية أو البطاقة المهنية.';

  @override
  String get dossierReviewTitle => 'المراجعة وإعادة الإرسال';

  @override
  String get dossierReviewIntroCourier =>
      'راجع تغييراتك قبل إعادة إرسال ملفك إلى الدعم.';

  @override
  String get dossierReviewIntroPharmacy =>
      'راجعوا تغييراتكم قبل إعادة إرسال الملف إلى الدعم.';

  @override
  String dossierToReverify(int count) {
    return 'للمراجعة من جديد · $count';
  }

  @override
  String get dossierNew => 'جديد';

  @override
  String get dossierToProvide => 'مطلوب تقديمه';

  @override
  String get dossierModify => 'تعديل';

  @override
  String get dossierValidatedUnchanged => 'تم التحقق منه ولم يتغير';

  @override
  String get dossierCertifyCourier =>
      'أشهد أن هذه الوثائق تخصني وأنها سارية الصلاحية';

  @override
  String get dossierCertifyPharmacy => 'أشهد أن هذه الوثائق أصلية ومحدّثة';

  @override
  String get dossierResendCourier => 'إعادة إرسال ملفي';

  @override
  String get dossierResendPharmacy => 'إعادة إرسال الملف';

  @override
  String dossierLineLicense(String year) {
    return 'الفئة A · صالح حتى $year';
  }

  @override
  String get dossierSentTitle => 'تمت إعادة إرسال الملف';

  @override
  String dossierSentIntroCourier(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'سيعيد الدعم فحص الوثائق الـ$count التي غيّرتها فقط، خلال $hours ساعة.',
      one: 'سيعيد الدعم فحص الوثيقة التي غيّرتها فقط، خلال $hours ساعة.',
    );
    return '$_temp0';
  }

  @override
  String dossierSentIntroPharmacy(int count, int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'سيعيد الدعم فحص الوثائق الـ$count التي غيّرتموها فقط، خلال $hours ساعة.',
      one: 'سيعيد الدعم فحص الوثيقة التي غيّرتموها فقط، خلال $hours ساعة.',
    );
    return '$_temp0';
  }

  @override
  String get dossierTlSentCourier => 'تم إرسال الطلب';

  @override
  String get dossierTlSentPharmacy => 'تم إرسال الملف';

  @override
  String get dossierTlResume => 'ملف للاستكمال';

  @override
  String dossierTlResumeSub(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نقاط',
      two: 'نقطتان',
      one: 'نقطة واحدة',
    );
    return '$date · $_temp0';
  }

  @override
  String dossierTodayAt(String time) {
    return 'اليوم، $time';
  }

  @override
  String get dossierTlRecheck => 'تحقق جديد';

  @override
  String dossierTlRecheckSub(String date) {
    return 'في موعد أقصاه $date';
  }

  @override
  String get dossierTlCourierEnd => 'تفعيل وضع المندوب';

  @override
  String get dossierTlCourierEndSub => 'تنتقل إلى «متاح» متى شئت';

  @override
  String get dossierTlPharmacyEnd => 'فاتورة الباقة ثم الافتتاح';

  @override
  String get dossierTlPharmacyEndSub => 'يرسلها مندوبكم التجاري بعد التحقق';

  @override
  String get dossierSentNoteCourier =>
      'ستصلك إشعار عند صدور القرار. إذا رُفضت وثيقة مجددًا فسترى ذلك هنا مع السبب.';

  @override
  String get dossierSentNotePharmacy =>
      'ستصلكم إشعار عند صدور القرار. إذا رُفضت وثيقة مجددًا فسترونه هنا مع السبب.';

  @override
  String koryXLinkReceivedFrom(String name) {
    return 'رابط وصلك من $name';
  }

  @override
  String koryXJoinChatNote(String group) {
    return 'بانضمامك تدخل أيضًا إلى المحادثة «$group».';
  }

  @override
  String koryFinishJournalNoteGroup(String group) {
    return 'يُبلَّغ المشاركون في محادثة $group. يحتفظ السجل بالتاريخ وباختيارك.';
  }

  @override
  String koryTActExtended(String title, String date) {
    return 'تم تمديد «$title» حتى $date';
  }

  @override
  String get koryXNoChatMembersNote =>
      'بلا محادثة مرتبطة تضيف كل عضو بنفسك، من جهات اتصالك أو برقمه. من ليس على Pokou يتلقى رسالة دعوة نصية.';

  @override
  String get koryXPickContactsTitle => 'اختيار من جهات اتصالي';

  @override
  String get koryXPickContactsSub =>
      'حدّد الأشخاص من هاتفك. من هم على Pokou مُعلَّمون.';

  @override
  String get koryXNotInContacts => 'ليس في جهات اتصالك؟ أدخل رقمه';

  @override
  String get koryXPlusActivatedBy => 'Kory Plus، يفعّله كل عضو';

  @override
  String get koryXPlusOnceOpen => 'مرة واحدة فقط لفتح التونتين.';

  @override
  String get koryXPlusToActivate => 'يجب تفعيله للانضمام';

  @override
  String get koryXPlusOncePerMember => 'مرة واحدة، لكل عضو';

  @override
  String koryXPlusActivatedOf(String count, String total) {
    return '$count من $total أعضاء فعّلوه';
  }

  @override
  String get koryXPlusActivateTest => 'تفعيل Kory Plus (تجريبي)';

  @override
  String get koryXPlusActive => 'مُفعَّل';

  @override
  String koryXPlusStartsWhenAll(String total) {
    return 'تبدأ التونتين عندما يفعّل الأعضاء الـ$total Kory Plus. وإلا تبقى صالحة لتونتين أخرى.';
  }

  @override
  String koryXPlusRemindMembers(String count) {
    return 'تذكير الأعضاء الـ$count';
  }

  @override
  String koryCurYourCurrency(String prefix) {
    return 'عملتك · حسب رقمك $prefix';
  }

  @override
  String get koryCurChange => 'تغيير';

  @override
  String get koryCurTitle => 'عملتك';

  @override
  String get koryCurIntro =>
      'يقترح Pokou عملة رقمك. غيّرها إذا كنت تدفع من بلد آخر: تتبعها وسائل الدفع.';

  @override
  String koryCurFromNumber(String prefix) {
    return 'حسب رقمك $prefix';
  }

  @override
  String get koryCurOthers => 'عملات أخرى';

  @override
  String get koryCurEur => 'اليورو';

  @override
  String get koryCurEurSub => 'بطاقة أو Wero أو تحويل مصرفي · وسيط في أوروبا';

  @override
  String get koryCurXof => 'فرنك CFA (XOF)';

  @override
  String get koryCurXofSub => 'توغو، ساحل العاج، بنين… · Mobile Money';

  @override
  String get koryCurXaf => 'فرنك CFA (XAF)';

  @override
  String get koryCurXafSub => 'الكاميرون، الغابون، الكونغو… · Mobile Money';

  @override
  String get koryCurUsd => 'الدولار الأمريكي';

  @override
  String get koryCurGbp => 'الجنيه الإسترليني';

  @override
  String get koryCurCardOrTransfer => 'بطاقة أو خدمة تحويل';

  @override
  String get koryCurNote =>
      'يُحسب الصندوق بالفرنك CFA. سعر الصرف بين اليورو والفرنك CFA ثابت؛ أما العملات الأخرى فالمعادل تقريبي.';

  @override
  String get koryCurValidate => 'تأكيد';

  @override
  String koryCurAmountToReceive(String name) {
    return 'المبلغ الذي يستلمه $name';
  }

  @override
  String koryCurEquivalent(String amount) {
    return '≈ $amount · سعر ثابت: 1 € = 655,957 فرنك CFA · دون الرسوم';
  }

  @override
  String get koryCurEquivalentOther =>
      'المعادل بعملتك تقريبي: يتوقف على خدمة التحويل أو مصرفك.';

  @override
  String get koryAccSimplest => 'الأبسط: ادفع للوسيط';

  @override
  String get koryAccOneTransfer => 'تحويل واحد';

  @override
  String koryAccRelayEurope(String details) {
    return 'وسيط في أوروبا · $details';
  }

  @override
  String koryAccOrIban(String iban) {
    return 'أو تحويل إلى IBAN الخاص به · $iban';
  }

  @override
  String koryAccRelayExplain(String relay, String collector) {
    return 'يجمع $relay المدفوعات من أوروبا ويرسل تحويلًا واحدًا إلى $collector: تُدفع الرسوم مرة واحدة فقط.';
  }

  @override
  String koryAccDirectlyTo(String name) {
    return 'أو مباشرة إلى $name';
  }

  @override
  String koryAccDirectOnlyTo(String name) {
    return 'مباشرة إلى $name';
  }

  @override
  String koryAccDirectIntl(String operator, String amount) {
    return 'عبر خدمة تحويل دولية تسلّم إلى $operator. أدخل $amount للاستلام والمرجع.';
  }

  @override
  String get koryAccAcceptsAllZone =>
      'يقبل جميع المشغّلين في منطقة الاتحاد الاقتصادي والنقدي لغرب إفريقيا';

  @override
  String koryAccNoticeIntl(String name) {
    return 'لا يحوّل Pokou الأموال. يُحتسب فقط المبلغ المستلم بالفرنك CFA: يؤكد $name الاستلام. رسوم خدمتك أو مصرفك على نفقتك.';
  }

  @override
  String get koryAccTitle => 'حسابات الاستلام';

  @override
  String get koryAccOnePerZone => 'واحد لكل منطقة';

  @override
  String get koryAccWestAfrica => 'غرب إفريقيا · Mobile Money';

  @override
  String get koryAccRelayOptional => 'وسيط في أوروبا · اختياري';

  @override
  String get koryAccEuropeDirect => 'أوروبا · حساب الجامع';

  @override
  String get koryAccVerified => 'تم التحقق';

  @override
  String get koryAccAccepted => 'قَبِل';

  @override
  String get koryAccPending => 'قيد الانتظار';

  @override
  String get koryAccAdd => 'إضافة حساب أو وسيط';

  @override
  String get koryAccSingleTransfer => 'تحويل واحد مجمّع إليك';

  @override
  String get koryAccAddTitle => 'حساب استلام في أوروبا';

  @override
  String get koryAccMethod => 'الوسيلة';

  @override
  String get koryAccIdWero => 'رقم Wero أو بريده';

  @override
  String get koryAccIdIban => 'IBAN';

  @override
  String get koryAccViaRelay => 'عبر وسيط';

  @override
  String get koryAccRelayHint =>
      'يجمع الوسيط المدفوعات من أوروبا ويرسل لك تحويلًا واحدًا. يجب أن يقبل.';

  @override
  String get koryAccChooseRelay => 'اختيار الوسيط';

  @override
  String get koryAccSave => 'إضافة';

  @override
  String get koryAccRemove => 'إزالة هذا الحساب';

  @override
  String get koryAccInvalid => 'حساب غير صالح: تحقق من المعرّف المُدخل.';

  @override
  String koryAccRelayInvite(String name) {
    return 'يقترح عليك $name أن تكون وسيطًا في أوروبا: تجمع المدفوعات ثم ترسل تحويلًا واحدًا إلى الجامع.';
  }

  @override
  String get koryAccAccept => 'قبول';

  @override
  String get koryAccDecline => 'رفض';

  @override
  String get koryAccRelayRole => 'وسيط';

  @override
  String get koryAccCopyIban => 'نسخ IBAN';

  @override
  String get koryHomeReassure =>
      'لا يلمس Pokou المال أبدًا: يدفع كل واحد من حساب Mobile Money الخاص به.';

  @override
  String get koryHomeCreateSection => 'إنشاء';

  @override
  String get koryTileCagnotteHint => 'كل واحد يعطي ما يشاء';

  @override
  String get koryTileCotisationHint => 'المبلغ نفسه في كل استحقاق';

  @override
  String get koryTileTontineHint => 'كل واحد يستلم دوره';

  @override
  String get koryTileNoFees => 'بلا رسوم';

  @override
  String get koryTilePlusTag => 'Kory Plus';

  @override
  String get callsNewCall => 'مكالمة جديدة';

  @override
  String get callsNewCallAudio => 'صوت';

  @override
  String get callsNewCallHint =>
      'اختر شخصًا واحدًا، أو عدة أشخاص لإجراء مكالمة جماعية.';

  @override
  String get callsNewCallStart => 'اتصال';

  @override
  String callsNewCallStartGroup(int count) {
    return 'اتصال بـ $count أشخاص';
  }

  @override
  String get callsUnknownCut => 'مجهول، تم كتم المكالمة';

  @override
  String get callsUnknownNote =>
      'تبقى المكالمات المكتومة من المجهولين في القائمة. يمكنك معاودة الاتصال بهم أو حظرهم.';

  @override
  String get callsVideoIncoming => 'فيديو وارد';

  @override
  String get callsVideoOutgoing => 'فيديو صادر';

  @override
  String get composerAddText => 'إضافة نص';

  @override
  String get composerTextHint => 'اكتب نصك';

  @override
  String get composerTextDone => 'تم';

  @override
  String get composerAddPhoto => 'إضافة صورة';

  @override
  String get composerRemovePhoto => 'إزالة هذه الصورة';

  @override
  String composerPhotoN(int number) {
    return 'صورة $number';
  }

  @override
  String get composerHd => 'HD';

  @override
  String get composerHdNote =>
      'يتم ضغط الصور لتوفير بياناتك. يرسل «HD» الجودة الأصلية.';

  @override
  String get composerHdOnNote =>
      'الجودة الأصلية: ستكون الصور أثقل عند الإرسال.';

  @override
  String composerSendPhotos(int count) {
    return 'إرسال $count صور';
  }

  @override
  String get proofCardActive => 'وضع الإثبات مفعّل';

  @override
  String proofCardBody(String who, String date) {
    return 'فعّله $who في $date. في محادثة ثنائية، لا يستطيع إيقافه إلا من فعّله.';
  }

  @override
  String get proofExportSubtitle => 'مؤرخ، مع الإشارة إلى الرسائل المحذوفة';

  @override
  String get proofChip => 'وضع الإثبات';

  @override
  String get securityCodeTitle => 'التحقق من رمز الأمان';

  @override
  String get securityCodeUnavailable => 'تعذر حساب الرمز الآن. تحقق من اتصالك.';

  @override
  String securityCodeNoKeys(String name) {
    return 'ليس لدى $name مفتاح تشفير بعد: لا يوجد رمز للمقارنة.';
  }

  @override
  String securityCodeBody(String name) {
    return 'قارن هذا الرمز برمز $name، شخصيًا أو بطريقة أخرى. إذا تطابقا فمحادثتكما مشفّرة من طرف إلى طرف دون وسيط.';
  }

  @override
  String get securityCodeCopied => 'تم نسخ الرمز';

  @override
  String get securityCodeCopy => 'نسخ الرمز';

  @override
  String get securityCodeEncryption => 'التشفير';

  @override
  String get securityCodeEncryptionSub =>
      'الرسائل والمكالمات مشفّرة من طرف إلى طرف. التحقق من رمز الأمان.';

  @override
  String get voiceSpeedLabel => 'سرعة التشغيل';

  @override
  String get messageDeletedGeneric => 'تم حذف هذه الرسالة';

  @override
  String get messageDeletedByYou => 'لقد حذفت هذه الرسالة';

  @override
  String get statusForwardUnavailable => 'لا يمكن إعادة توجيه هذه الحالة.';

  @override
  String get statusSearchTooltip => 'ابحث عن حالة';

  @override
  String get statusSearchNone => 'لا توجد حالة تطابق بحثك.';

  @override
  String get actionClear => 'مسح';

  @override
  String comAnnouncementsHeader(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أعضاء',
      one: 'عضو واحد',
    );
    return '$name · $_temp0';
  }

  @override
  String comAnnouncementReach(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'جميع الأعضاء ($count)',
      one: 'عضو واحد',
    );
    return 'يصل إعلانك إلى $_temp0';
  }

  @override
  String get comAnnouncementsSystemNote =>
      'المشرفون فقط يكتبون هنا. يتفاعل الأعضاء أو يردّون على كاتب الإعلان بشكل خاص.';

  @override
  String get comJoinedGroupNote => 'انضممت إلى المجموعة من المجتمع.';

  @override
  String get comReplyPrivately => 'الرد بشكل خاص';

  @override
  String get comAdminTag => 'مشرف';

  @override
  String get captureBlockedTitle => 'لقطة الشاشة محظورة';

  @override
  String get captureBlockedNote =>
      'الحالات محمية احترامًا لخصوصية صاحبها. تظهر لقطة الشاشة صورة سوداء.';

  @override
  String get captureBlockedProfile =>
      'صور الملفات الشخصية محمية. تظهر لقطة الشاشة صورة سوداء.';

  @override
  String get statusMediaToolsHint =>
      'القلم: يغيّر لون الصورة أو الفيديو. النص: اكتب فوقها. الموسيقى: اختر مقطعًا.';

  @override
  String annSoldDiscussionExcerpt(String date, String extrait) {
    return 'محادثة $date · «$extrait»';
  }

  @override
  String assimeReviewsSubPro(int count) {
    return 'بائعة محترفة · $count عملية بيع مقيَّمة';
  }

  @override
  String assimeReviewsSubPrivate(int count) {
    return 'فرد · $count عملية بيع مقيَّمة';
  }

  @override
  String get assimeNegotiableCheck => 'السعر قابل للتفاوض';

  @override
  String get assimeAlertsDaily =>
      'يرسل لك التنبيه إشعارًا واحدًا على الأكثر في اليوم.';

  @override
  String get honamPPhotoSharp => 'صورة واضحة';

  @override
  String get honamPPhotoBlurry => 'الصورة غير واضحة';

  @override
  String get honamPPhotoBlurryHelp =>
      'قد لا تتمكن الصيدلية من قراءة النص. أعد التقاط الصورة والورقة مسطحة وبإضاءة جيدة.';

  @override
  String offiProposedAttachedHintSec(int seconds) {
    return 'يرونها قبل الآخرين بـ $seconds ث';
  }

  @override
  String officineDispatchNoAnswerSec(String name, int seconds) {
    return 'لم يردّ $name خلال $seconds ث';
  }

  @override
  String officineDispatchNoAnswerManySec(int count, int seconds) {
    return 'لم يردّ $count من المندوبين المعتادين خلال $seconds ث';
  }

  @override
  String offiInviteYourCouriersBodySec(int seconds) {
    return 'تُعرض عليهم رحلاتكم أولاً لمدة $seconds ثانية قبل بقية المندوبين في المنطقة. يظلون أحراراً في قبول رحلات صيدليات أخرى. يجب أن يكونوا مندوبي Pokou معتمدين.';
  }

  @override
  String get courierPacksOutside =>
      'يُدفع الاشتراك والباقات خارج التطبيق. هنا ترى اشتراكك وباقتك والرحلات المتبقية.';

  @override
  String get courierMembershipOn => 'نشط';

  @override
  String get courierMembershipOff => 'غير نشط بعد';

  @override
  String get courierCurrentPackLine => 'الباقة الحالية';

  @override
  String get courierNoPack => 'لا شيء';

  @override
  String get courierRidesLeftLine => 'الرحلات المتبقية';

  @override
  String get courierPacksTitle => 'الباقات';

  @override
  String get courierCurrentPack => 'الحالية';

  @override
  String courierPackExhaustedOutside(String gain) {
    return 'تُدرّ عليك هذه الرحلة $gain. بعد تجديد باقتك خارج التطبيق يمكنك قبول رحلات جديدة.';
  }

  @override
  String get offiInvoiceBySales =>
      'يُصدر مندوبكم التجاري في Pokou فاتورة اشتراككم ورصيدكم: تتلقون فاتورة. لا يتم أي دفع داخل التطبيق.';

  @override
  String get officineRegPerYear => 'سنوياً';

  @override
  String get offiInvoiceBySalesShort =>
      'تُرسل الفاتورة من مندوبكم التجاري في Pokou';

  @override
  String get courierLicenceQuestion => 'هل لديك رخصة قيادة؟';

  @override
  String get courierLicenceA => 'رخصة A · دراجة نارية';

  @override
  String get courierLicenceB => 'رخصة B · سيارة';

  @override
  String get courierNoLicence => 'ليس لدي رخصة';

  @override
  String get courierTransportCarTitle => 'سيارة';

  @override
  String get courierLicenceARequired => 'رخصة A مطلوبة';

  @override
  String get courierLicenceBRequired => 'رخصة B مطلوبة';

  @override
  String get courierTransportNote2 =>
      'تُتحقق رخصتك في الخطوة التالية مع بطاقة الهوية. تُقترح عليك الطلبات وفق وسيلة تنقلك. وضع المندوب غير متاح قبل سن 18.';

  @override
  String courierLicenceShot(String licence) {
    return 'صوّر رخصتك $licence';
  }

  @override
  String courierLicenceShotHint(String licence) {
    return 'الوجه الأمامي، فئة $licence ظاهرة';
  }

  @override
  String get courierNoLicenceTitle => 'بدون رخصة';

  @override
  String get courierNoLicenceLead =>
      'للتوصيل بالدراجة النارية أو السيارة يلزم الرخصة المناسبة: A للدراجة النارية وB للسيارة. وهذا سبب عدم وجود استثناءات.';

  @override
  String get courierNoLicenceLawTitle => 'إنه القانون';

  @override
  String get courierNoLicenceLawBody =>
      'في توغو كما في ساحل العاج يُمنع قيادة دراجة نارية أو سيارة بدون رخصة، وقد تُحجز دراجتك.';

  @override
  String get courierNoLicenceInsTitle => 'تأمينك';

  @override
  String get courierNoLicenceInsBody =>
      'بدون رخصة يمكن لشركة التأمين الرجوع عليك بعد حادث، فقد تدفع الأضرار بنفسك.';

  @override
  String get courierNoLicenceWaitTitle => 'من ينتظرونك';

  @override
  String get courierNoLicenceWaitBody =>
      'مرضى ينتظرون أدويتهم وزبائن ينتظرون طرودهم. يجب أن يصل كل طلب بأمان، من أجلهم ومن أجلك.';

  @override
  String get courierNoLicenceNow => 'يمكنك التوصيل الآن';

  @override
  String get courierNoLicenceLater =>
      'يوم تحصل على رخصتك أضفها إلى ملفك كمندوب: بعد التحقق ستصلك أيضا طلبات الدراجة النارية والسيارة.';

  @override
  String get courierNoLicenceGo => 'التوصيل بالدراجة الهوائية أو سيرا';

  @override
  String get courierHaveLicence => 'لدي رخصة';

  @override
  String courierPackOffered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توصيلات مجانية',
      one: 'توصيلة مجانية',
    );
    return '$_temp0';
  }

  @override
  String get courierPackExactTen => 'السعر الدقيق لـ 10 % من الطلبات';

  @override
  String get courierCarryNote =>
      'إذا لم تقترح عليك هونام طلبات كافية ينتقل رصيدك المتبقي إلى الشهر التالي وتمنحك هونام شهرا مجانيا من Win Pokou. إذا رفضت 3 طلبات مقترحة يبقى رصيدك مرحّلا لكن اشتراك الشهر مستحق.';

  @override
  String courierPackSpentSubtitle(String month) {
    return 'Win Pokou · $month';
  }

  @override
  String courierPackSpentBody(int done, String amount) {
    return '$done طلبا موصّلا من أصل $done هذا الشهر، ربحت $amount. ستصلك طلبات جديدة فور تفعيل باقة.';
  }

  @override
  String courierPackSpentNote(String month) {
    return 'اشتراكك في Win Pokou لشهر $month نشط. لا يُقطع أي طلب جارٍ أبدا.';
  }

  @override
  String get courierPackSpentCardSub => 'ستصلك طلبات جديدة فور تفعيل باقة';

  @override
  String get honamMyPosition => 'موقعي';

  @override
  String get honamAnotherAddress => 'عنوان آخر';

  @override
  String get honamSortedFromPosition => 'مرتبة حسب المسافة من موقعك';

  @override
  String get honamNearAddress => 'صيدليات قرب هذا العنوان';

  @override
  String get honamSearchAction => 'بحث';

  @override
  String get honamRelativeHint => 'لقريب في مدينة أخرى أو بلد آخر.';

  @override
  String get honamPlaceTitle => 'عنوان أو حي قريبك';

  @override
  String get honamPlaceHint => 'حي أو مدينة أو بلد';

  @override
  String get honamPlaceNone => 'لم يُعثر على أي مكان';

  @override
  String get honamChange => 'تغيير';

  @override
  String get honamSearchTitle => 'البحث عن صيدلية';

  @override
  String get honamSearchSub => 'بحث يدوي إذا نقص منتج';

  @override
  String get honamSearchHint => 'صيدلية أو حي';

  @override
  String get honamFilterNearest => 'الأقرب';

  @override
  String get honamFilterOnDuty => 'المناوبة';

  @override
  String honamSearchAround(String place) {
    return 'حول $place، من الأقرب إلى الأبعد';
  }

  @override
  String get honamSearchStockNote =>
      'لا تعرف هونام المخزون: تؤكد الصيدلية التوفر في عرضها. تُرسل صورة الوصفة نفسها.';

  @override
  String get honamSearchNone => 'لم يُعثر على صيدلية';

  @override
  String get honamPMissingElse => 'البحث عن المنتج في مكان آخر';

  @override
  String honamPMissingElseBody(String amount) {
    return 'تستلم الباقي وتعيد لك الصيدلية $amount. تفتح لك هونام البحث عن الصيدليات القريبة التي تملكه.';
  }

  @override
  String get hnxEmergencyScreenTitle => 'الطوارئ';

  @override
  String get hnxEmergencyScreenSub => 'أرقام الطوارئ في البلد';

  @override
  String get hnxEmergencyFootnote =>
      'تظهر الأرقام حسب البلد الذي تتواجد فيه. في ساحل العاج مثلا: الشرطة 170، الإطفاء 180، الإسعاف 185.';

  @override
  String get honamAbroadLink => 'تدفع من الخارج؟';

  @override
  String get honamAbroadLinkSub => 'عبر خدمة تحويل إلى Mobile Money';

  @override
  String get honamAbroadTitle => 'الدفع من الخارج';

  @override
  String honamAbroadCurrency(String dial) {
    return 'عملتك · حسب رقمك $dial';
  }

  @override
  String get honamAbroadAmount => 'المبلغ الذي يجب أن تستلمه الصيدلية';

  @override
  String honamAbroadRate(String amount) {
    return '≈ $amount · سعر ثابت: 1 € = 655,957 فرنك · دون الرسوم';
  }

  @override
  String get honamAbroadStep1 => 'افتح تطبيق التحويل';

  @override
  String get honamAbroadStep1Sub =>
      'خدمة توصل إلى Mobile Money في توغو أو تطبيق Mobile Money الخاص بك';

  @override
  String get honamAbroadStep2 => 'أرسل إلى الصيدلية';

  @override
  String honamAbroadStep2Sub(String wallet, String amount) {
    return '$wallet، $amount للاستلام';
  }

  @override
  String get honamAbroadStep3 => 'أدخل المرجع';

  @override
  String honamAbroadStep3Sub(String reference) {
    return '$reference، ثم عد إلى هنا';
  }

  @override
  String get honamAbroadStep3Empty =>
      'المرجع الموجود في رسالة التأكيد، ثم عد إلى هنا';

  @override
  String get honamAbroadNote =>
      'لا تحوّل بوكو المال. تؤكد الصيدلية عند استلام المبلغ بالفرنك ثم تجهّز الطلب. رسوم خدمتك على نفقتك.';

  @override
  String get honamAbroadSent => 'لقد أرسلت الدفع';

  @override
  String get courierPackSpentTitle => 'نفدت الباقة';

  @override
  String get assimeMessagesSubtitle => 'محادثاتك حول الإعلانات';

  @override
  String assimeMessagesBuying(int count) {
    return 'أشتري · $count';
  }

  @override
  String assimeMessagesSelling(int count) {
    return 'أبيع · $count';
  }

  @override
  String get assimeMessagesNote =>
      'تبقى الرسائل المرتبطة بإعلان هنا في Assimé: لا تختلط بمحادثاتك في Pokou. لا يُعرض رقمك أبدًا.';

  @override
  String get assimeMessagesSearchHint => 'سلعة أو شخص';

  @override
  String get assimeMessagesNoMatch => 'لا توجد محادثة تطابق بحثك.';

  @override
  String assimeCodeIntro(String seller) {
    return 'أكّد $seller تسليم السلعة. هذا رمز التأكيد الخاص بك:';
  }

  @override
  String assimeCodeGive(String seller) {
    return 'أعطه للبائع فقط عندما تكون السلعة في يدك. يُغلق البيع، ثم يمكنك تقييم $seller.';
  }

  @override
  String assimeRateInviteCode(String price, String seller) {
    return 'أُغلق البيع برمزك: اشتريت هذه السلعة بـ $price. قيّم $seller.';
  }

  @override
  String get assimeHandoverPick =>
      'هل أنت أمام المشتري؟ اختره: سيتلقى رمز تأكيد يعطيك إياه لإغلاق البيع.';

  @override
  String assimeCloseWith(String product, String buyer) {
    return '$product · مع $buyer';
  }

  @override
  String assimeCloseDelivered(String time) {
    return 'تم تأكيد الطلب وتسليمه · $time';
  }

  @override
  String assimeCloseSent(String buyer) {
    return 'تلقى $buyer للتو رمز تأكيد في محادثتكما على Assimé.';
  }

  @override
  String assimeCloseAsk(int digits, String buyer) {
    return 'اطلب منه الرمز المكوّن من $digits أرقام وأدخله: يُغلق البيع ويُدعى $buyer إلى تقييمك.';
  }

  @override
  String assimeCloseFinalPrice(String price) {
    return 'السعر النهائي: $price، لا يراه إلا أنت والمشتري.';
  }

  @override
  String get assimeCloseSafety =>
      'سلّم السلعة يدًا بيد في مكان عام. لا تحصّل Pokou أي دفعة ولن تطلب منك أبدًا رمزك السري لـ Mobile Money.';

  @override
  String assimeCloseNoCode(String buyer) {
    return 'لم يتلقَّ $buyer رمزًا؟';
  }

  @override
  String onbStepOf(String step, String total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get ageBirthTitle => 'تاريخ ميلادك';

  @override
  String get ageBirthLabel => 'تاريخ ميلادك';

  @override
  String get ageBirthHint => 'يوم / شهر / سنة';

  @override
  String get ageBirthWhy => 'يطلب Pokou تاريخ ميلادك لملاءمة التطبيق مع عمرك.';

  @override
  String get ageBirthPrivacy =>
      'لن يرى أحد تاريخ ميلادك. يمكنك تصحيحه مرة واحدة فقط.';

  @override
  String get ageBirthInvalid => 'تاريخ الميلاد هذا غير صالح.';

  @override
  String get ageBirthRequired => 'أدخل تاريخ ميلادك للمتابعة.';

  @override
  String get ageBirthLocked =>
      'لا يمكن تصحيح تاريخ الميلاد إلا مرة واحدة. راسل الدعم: سيصححه بعد الاطلاع على هويتك.';

  @override
  String parTeenNoticeTitle(int age) {
    return 'عمرك $age سنة';
  }

  @override
  String get parTeenNoticeBody =>
      'حتى سن 18، يرافقك أحد والديك على Pokou. يحدد معك من يمكنه مراسلتك وما تشاركه. ولا يقرأ رسائلك أبدًا.';

  @override
  String get parContinueWithParent => 'المتابعة مع أحد الوالدين';

  @override
  String ageReservedTitle(String module) {
    return 'يُفتح $module عند بلوغك 18 سنة';
  }

  @override
  String get ageReservedKoryIntro =>
      'الصناديق والاشتراكات والتونتين تتداول فيها الأموال: وهي مخصّصة لمن بلغ 18 سنة فأكثر، مثل Assimé وHonam وPokou الموثّق.';

  @override
  String ageReservedOtherIntro(String module) {
    return '$module مخصّص لمن بلغ 18 سنة فأكثر.';
  }

  @override
  String get ageReservedCanTeen =>
      'يمكنك الآن المحادثة والاتصال ومشاركة حالاتك ومشاهدة Griot.';

  @override
  String get ageReservedCanChild =>
      'يمكنك الآن المحادثة والاتصال بالأشخاص الذين اختارهم أحد والديك.';

  @override
  String get ageReservedBack => 'العودة إلى المحادثات';

  @override
  String get ageReservedNote =>
      'لا يظهر تاريخ ميلادك أبدًا. هل من خطأ؟ راسل الدعم: سيصححه بعد الاطلاع على هويتك.';

  @override
  String get griotTitle => 'Griot';

  @override
  String get griotSubtitle => 'حكاياتنا بالفيديو';

  @override
  String get griotHeroKicker => 'مسلسلات Pokou';

  @override
  String get griotHeroTitle => 'حكاياتنا وأعرافنا، تُروى بالفيديو';

  @override
  String get griotHeroBody => 'لجميع الأعمار.';

  @override
  String get griotAll => 'الكل';

  @override
  String griotEpisodeOf(String series, int number) {
    return '$series · الحلقة $number';
  }

  @override
  String griotMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String get griotEmpty => 'لا توجد حلقات حاليًا.';

  @override
  String get griotLoadFailed => 'تعذّر تحميل Griot. أعد المحاولة بعد قليل.';

  @override
  String get griotHomeTitle => 'Griot · مسلسلات Pokou';

  @override
  String griotNewEpisode(String series) {
    return 'حلقة جديدة · $series';
  }

  @override
  String get griotPlayError => 'تعذّر تشغيل هذا الفيديو.';

  @override
  String get griotWatchYoutube => 'المشاهدة على يوتيوب';

  @override
  String get parPairingTitle => 'مع أحد والديك';

  @override
  String get parPairingStep => 'التسجيل · الخطوة 4 من 4';

  @override
  String get parPairingIntro => 'اعرض هذا الرمز على أحد والديك ليمسحه بهاتفه.';

  @override
  String get parPairingValid => 'صالح لمدة 10 دقائق';

  @override
  String get parPairingExpired => 'انتهت صلاحية هذا الرمز';

  @override
  String get parPairingStep1 => 'يفتح أحد والديك Pokou';

  @override
  String get parPairingStep1Sub => 'المزيد، ثم الرقابة الأبوية، ثم مرافقة طفل';

  @override
  String get parPairingStep2 => 'يمسح هذا الرمز';

  @override
  String get parPairingStep2Sub => 'يؤكد أنه والدك وأنه راشد';

  @override
  String get parPairingStep3 => 'يختار رمز PIN';

  @override
  String get parPairingStep3Sub => 'يحمي هذا الرمز إعداداتك';

  @override
  String get parPairingScanned => 'لقد مسح والدي الرمز';

  @override
  String get parPairingNotYet => 'لم يؤكد والدك بعد. اطلب منه مسح هذا الرمز.';

  @override
  String get parPairingNewCode => 'عرض رمز جديد';

  @override
  String get parPairingInvite => 'ليس لدى والدي Pokou: دعوته برسالة SMS';

  @override
  String get parInviteSms =>
      'أسجّل في Pokou وأحتاجك لتفعيل الرقابة الأبوية على حسابي. نزّل Pokou: https://pokou.app';

  @override
  String get parMoreRow => 'الرقابة الأبوية';

  @override
  String get parMoreRowSub => 'مرافقة طفل';

  @override
  String get parHubTitle => 'الرقابة الأبوية';

  @override
  String parHubSubtitle(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أطفال مرافَقون',
      one: 'طفل واحد مرافَق',
    );
    return '$name · $_temp0';
  }

  @override
  String get parHubSubtitleNone => 'لا يوجد طفل مرافَق';

  @override
  String get parHubEmpty =>
      'رافق طفلًا دون 18 سنة: تحدد من يمكنه مراسلته وما يراه، وتتلقى تنبيهات. ولا تقرأ رسائله أبدًا.';

  @override
  String get parHubAdd => 'مرافقة طفل';

  @override
  String get parHubPrivacy =>
      'ترى ما يتغيّر في حسابه، ولا ترى رسائله ولا مكالماته أبدًا: تبقى مشفّرة من طرف إلى طرف.';

  @override
  String parChildTitle(String name, int age) {
    return '$name · $age سنة';
  }

  @override
  String parChildSince(String date) {
    return 'الرقابة مفعّلة منذ $date · حتى بلوغه 18 سنة';
  }

  @override
  String parRequestTitle(String name) {
    return '$name يطلب موافقتك';
  }

  @override
  String parRequestBody(String other) {
    return 'استقبال رسائل من $other، وهو ليس في جهات اتصاله.';
  }

  @override
  String get parRequestRefuse => 'رفض';

  @override
  String get parRequestAccept => 'قبول برمز PIN الخاص بي';

  @override
  String get parAlerts => 'التنبيهات';

  @override
  String get parAlertsNone => 'لا شيء للإبلاغ عنه حاليًا.';

  @override
  String parAlertContact(String name, String detail) {
    return 'أضاف $name جهة الاتصال $detail';
  }

  @override
  String parAlertGroup(String name, String detail) {
    return 'انضم $name إلى «$detail»';
  }

  @override
  String parAlertName(String name, String detail) {
    return 'غيّر $name اسمه: $detail';
  }

  @override
  String parAlertPhoto(String name) {
    return 'غيّر $name صورته';
  }

  @override
  String get parAlertKindContact => 'جهة اتصال جديدة';

  @override
  String get parAlertKindGroup => 'مجموعة جديدة';

  @override
  String get parAlertKindProfile => 'الملف الشخصي';

  @override
  String get parScanTitle => 'مرافقة طفل';

  @override
  String get parScanSubtitle => 'الرقابة الأبوية';

  @override
  String get parScanIntro => 'امسح الرمز الظاهر على هاتف طفلك.';

  @override
  String get parScanManual => 'لا يمكن قراءة الرمز؟';

  @override
  String get parScanManualHint => 'اكتب الرمز';

  @override
  String get parScanNoCamera =>
      'الكاميرا غير متاحة. اكتب الرمز الظاهر على هاتف طفلك.';

  @override
  String parConfirmTitle(String name) {
    return 'مرافقة $name';
  }

  @override
  String parConfirmAsks(int age) {
    return '$age سنة · يطلب أن ترافقه';
  }

  @override
  String get parConfirmParent => 'أنا والده/والدته أو ممثله القانوني';

  @override
  String get parConfirmAdult => 'عمري أكثر من 18 سنة';

  @override
  String get parConfirmChecks =>
      'أكّد أنك والده/والدته (أو ممثله القانوني) وأنك راشد.';

  @override
  String get parConfirmPinTitle => 'رمز PIN الأبوي الخاص بك';

  @override
  String get parPinLabel => 'رمز PIN (6 أرقام)';

  @override
  String get parPinAgain => 'أكّد رمز PIN';

  @override
  String parConfirmPinHelp(String name) {
    return 'يحمي إعدادات $name. لتخفيف أي إعداد يلزم هذا الرمز؛ ويمكن لـ $name تشديد أي إعداد بمفرده.';
  }

  @override
  String get parPinSix => 'يتكوّن رمز PIN من 6 أرقام.';

  @override
  String get parPinMismatch => 'رمزا PIN غير متطابقين.';

  @override
  String get parPinWrong => 'رمز PIN الأبوي غير صحيح.';

  @override
  String get parPinLocked => 'محاولات كثيرة. أعد المحاولة بعد بضع دقائق.';

  @override
  String get parParentMustBeAdult => 'يجب أن يكون عمر الوالد 18 سنة أو أكثر.';

  @override
  String parSettingsTitle(String name) {
    return 'إعدادات $name';
  }

  @override
  String get parSettingsProtected => 'محميّة برمز PIN الخاص بك';

  @override
  String get parWho => 'من يمكنه المراسلة والاتصال';

  @override
  String get parWhoContacts => 'جهات اتصاله';

  @override
  String get parWhoContactsSub => 'الآخرون ينتظرون موافقتك';

  @override
  String get parWhoApproved => 'فقط جهات الاتصال التي أوافق عليها';

  @override
  String get parPrivacy => 'الخصوصية';

  @override
  String get parGroups => 'المجموعات';

  @override
  String get parGroupsSub => 'فقط جهات اتصاله يمكنها إضافته';

  @override
  String get parProfile => 'الصورة والحالات و«آخر ظهور»';

  @override
  String get parProfileSub => 'ظاهرة لجهات اتصاله';

  @override
  String get parServices => 'الخدمات';

  @override
  String get parStatuses => 'الحالات';

  @override
  String get parGriot => 'Griot، حكاياتنا بالفيديو';

  @override
  String get parBaba => 'Baba، محتوى مناسب للشباب';

  @override
  String get parClosedNote =>
      'تبقى Kory وAssimé وHonam وPokou الموثّق مغلقة حتى بلوغه 18 سنة.';

  @override
  String get parChildRule =>
      'قبل سن 13، يدير الحساب أحد الوالدين: رسائل ومكالمات فقط، مع جهات الاتصال التي توافق عليها. تبقى Kory وAssimé وHonam وPokou الموثّق مغلقة حتى بلوغه 18 سنة.';

  @override
  String get parActivate => 'تفعيل الرقابة الأبوية';

  @override
  String get parUnlinkTitle => 'إيقاف المرافقة';

  @override
  String get parUnlinkBody =>
      'سيبقى حساب طفلك مغلقًا حتى يستعيد أحد الوالدين التحكم (أو حتى بلوغه 18 سنة).';

  @override
  String get parUnlinkConfirm => 'إيقاف';

  @override
  String parPlusBanner(String parent) {
    return 'الرقابة الأبوية · مع $parent';
  }

  @override
  String get parPlusBannerSub => 'تبقى رسائلك خاصة';

  @override
  String get parPlusBannerNone => 'الرقابة الأبوية';

  @override
  String get parPlusBannerNoneSub => 'يجب أن يرافقك أحد والديك: اعرض رمزك';

  @override
  String get parServicesOpenAt18 =>
      'تُفتح Kory وHonam وAssimé والخدمات الأخرى عند بلوغك 18 سنة.';

  @override
  String get parNoParentTitle => 'يجب أن يرافقك أحد والديك';

  @override
  String get parNoParentBody =>
      'اعرض رمزك: تُفتح رسائلك ومكالماتك عندما يمسحه.';

  @override
  String parManagedBy(String parent) {
    return 'حساب يديره $parent';
  }

  @override
  String get parManagedBody =>
      'فقط جهات الاتصال التي اختارها أحد والديك يمكنها مراسلتك والاتصال بك.';

  @override
  String get parManagedFooter =>
      'لا حالات ولا خدمات أخرى قبل سن 13. يظهر Griot في صفحتك الرئيسية إذا سمح والدك. شخص جديد يريد مراسلتك؟ يذهب طلبك إلى والدك: يقبل أو يرفض.';

  @override
  String get parPendingTitle => 'رسالة في الانتظار';

  @override
  String parPendingTile(String other) {
    return 'حاول $other مراسلتك';
  }

  @override
  String get parPendingBody =>
      'حاول هذا الشخص مراسلتك. اخترتَ مع والدك من يمكنه ذلك: سيتمكن من مراسلتك إذا وافق والدك.';

  @override
  String get parRequestScreenTitle => 'طلب رسالة';

  @override
  String get parRequestUnknown => 'رقم غير معروف';

  @override
  String get parRequestNotContact => 'ليس في جهات اتصالك';

  @override
  String get parAskParent => 'اسأل والدي';

  @override
  String get parAskParentSent => 'تم إرسال الطلب إلى والدك.';

  @override
  String get parBlockReport => 'حظر وإبلاغ';

  @override
  String get parRequestAdvice =>
      'إذا أزعجك شخص ما، فاحظره وتحدّث مع والدك أو مع شخص بالغ تثق به.';

  @override
  String get parMineTitle => 'رقابتي الأبوية';

  @override
  String get parMineIntro =>
      'يضبط والدك حسابك. يرى ما يتغيّر (جهة اتصال أو مجموعة أو اسم أو صورة)، ولا يرى رسائلك أبدًا.';

  @override
  String get parMineLoosen =>
      'يمكنك إغلاق أي إعداد بنفسك. ولإعادة فتحه، على والدك القيام بذلك برمز PIN الخاص به.';

  @override
  String get proofKeptLead => 'رسالة محذوفة، بقيت ظاهرة:';

  @override
  String proofDeletedByAuthorAt(String time) {
    return 'حذفها كاتبها في $time';
  }

  @override
  String proofReadySubtitlePages(String name, String pages, String size) {
    return '$name · $pages صفحات · $size ك.ب';
  }

  @override
  String get proRecentStatus => 'حالة حديثة';

  @override
  String welcomeBackBadgeActive(String badge) {
    return 'شارة $badge مفعّلة';
  }

  @override
  String get badgeCertifiedLabel => 'Pokou موثّق';

  @override
  String get certPitchIdentity => 'هويتك الموثّقة، وأثر ما يُكتب إليك.';

  @override
  String get certAdvIdentityTitle => 'هوية موثّقة';

  @override
  String get certAdvIdentityBody =>
      'يتحقق Pokou من وثيقة هويتك. ثم تُظهر اسمك الموثّق أو اسمك المستعار مع الشارة.';

  @override
  String get certOfferFooter =>
      'تبدأ التجربة بالتحقق من وثيقة هويتك. تظهر الشارة عند تفعيل اشتراكك.';

  @override
  String get certOfferFooterIos =>
      'بعد التحقق من وثيقتك تؤكد التجربة عبر App Store. يمكن الإلغاء من إعدادات الآيفون قبل 24 ساعة على الأقل من نهاية الفترة.';

  @override
  String get certAfterTrial => 'بعد التجربة لمدة شهر';

  @override
  String certPricePerMonth(String price) {
    return '$price شهريًا';
  }

  @override
  String certPricePerYear(String price) {
    return '$price سنويًا';
  }

  @override
  String certSubscribeIos(String price) {
    return 'اشترك · $price';
  }

  @override
  String get certRestorePurchases => 'استعادة مشترياتي';

  @override
  String get certPurchaseFailed => 'لم تكتمل عملية الشراء.';

  @override
  String get certPurchasePending => 'الشراء بانتظار الموافقة.';

  @override
  String get certStoreUnavailable => 'App Store غير متاح حاليًا.';

  @override
  String get certIdTitle => 'التحقق من هويتك';

  @override
  String get certIdSubtitle => 'Pokou موثّق · قبل التجربة';

  @override
  String get certIdIntro =>
      'اختر وثيقتك وصوّرها. لا حاجة لصورة شخصية: الوثيقة تكفي.';

  @override
  String get certIdCni => 'بطاقة الهوية';

  @override
  String get certIdPassport => 'جواز السفر';

  @override
  String get certIdVoter => 'بطاقة الناخب';

  @override
  String get certIdFrontAdd => 'تصوير الوجه الأمامي';

  @override
  String get certIdFrontDone => 'الوجه الأمامي · واضح';

  @override
  String get certIdBackAdd => 'تصوير الوجه الخلفي';

  @override
  String get certIdBackDone => 'الوجه الخلفي · واضح';

  @override
  String get certIdNameLabel => 'الاسم المقروء في وثيقتك';

  @override
  String get certIdNameHint => 'خطأ في القراءة؟ أعد تصوير الوجه الأمامي.';

  @override
  String get certIdConsent =>
      'أوافق على أن يتحقق Pokou من وثيقتي لتوثيق هويتي.';

  @override
  String get certIdPrivacy =>
      'تُستخدم وثيقتك لهذا التحقق فقط. تُشفَّر وتُحذف بعد 30 يومًا من القرار؛ يحتفظ Pokou باسمك الموثّق والتاريخ فقط.';

  @override
  String get certIdSend => 'إرسال وثيقتي';

  @override
  String get certIdPendingTitle => 'التحقق جارٍ';

  @override
  String certIdPendingBody(String hours) {
    return 'يتحقق الدعم من وثيقتك خلال $hours ساعة. تصلك إشعار فور القرار، وتبدأ تجربتك لمدة شهر عندها.';
  }

  @override
  String get certIdRejectedTitle => 'وثيقة يجب إعادة إرسالها';

  @override
  String certIdRejectedBody(String note) {
    return 'تعذّر التحقق من وثيقتك: «$note».';
  }

  @override
  String get certIdResend => 'إرسال وثيقة أخرى';

  @override
  String get certIdChoose => 'التقاط صورة';

  @override
  String get certIdFromGallery => 'اختيار من المعرض';

  @override
  String get certDisplayTitle => 'الاسم الموثّق أو المستعار';

  @override
  String get certDisplaySubtitle => 'Pokou موثّق · ما يراه الآخرون';

  @override
  String certIdVerifiedLine(String name) {
    return 'الهوية موثّقة: $name';
  }

  @override
  String get certDisplayWho => 'ما يراه جهات اتصالك ومجموعاتك';

  @override
  String get certDisplayName => 'اسمي الموثّق';

  @override
  String get certDisplayNameSub => 'اسمك كما يظهر في وثيقتك';

  @override
  String get certDisplayPseudo => 'اسمي المستعار';

  @override
  String certDisplayPseudoSub(String name) {
    return '$name · قابل للتعديل في ملفك';
  }

  @override
  String get certDisplayNote =>
      'باسمك المستعار يعرف الجميع أن هويتك موثّقة دون رؤية اسمك. يحمل تصدير وضع الإثبات المؤرَّخ دائمًا اسمك الموثّق. مع Pro يبقى الاسم التجاري و«يديره» ظاهرين.';

  @override
  String get certDisplayShownLabel => 'المعروض';

  @override
  String get certDisplayShownName => 'الاسم الموثّق';

  @override
  String get certDisplayShownPseudo => 'هوية موثّقة';

  @override
  String get certDisplayRow => 'الاسم الموثّق أو المستعار';

  @override
  String get certDisplayRowSub => 'اختر ما يراه الآخرون';

  @override
  String get certBadgeActiveBodyId => 'يرى جهات اتصالك شارة الهوية الموثّقة.';

  @override
  String get certIdentityVerifiedSub => 'الهوية موثّقة · الوثيقة';

  @override
  String get certActiveUntilLabel => 'فعّال حتى';

  @override
  String get certPauseRow => 'إيقاف توثيقي مؤقتًا';

  @override
  String certPauseRowSub(String date) {
    return 'يمكن إعادة تفعيله حتى $date';
  }

  @override
  String get certPauseAppbar => 'إيقاف مؤقت';

  @override
  String get certPauseHeading => 'إيقاف توثيقك مؤقتًا؟';

  @override
  String get certPauseSub => 'تعيد تفعيله متى شئت حتى نهاية اشتراكك.';

  @override
  String get certPauseDuring => 'خلال الإيقاف يُخفى';

  @override
  String get certPauseHideBadge => 'شارة هويتك الموثّقة';

  @override
  String get certPauseHideProof =>
      'وضع الإثبات للرسائل الجديدة والتصدير المؤرَّخ';

  @override
  String certPauseWarn(String date) {
    return 'لا يمدّد الإيقاف اشتراكك: ينتهي في $date، موقوفًا أم لا.';
  }

  @override
  String get certPauseAction => 'إيقاف مؤقت';

  @override
  String get certHeldAppbarSub => 'متوقف مؤقتًا';

  @override
  String get certHeldTitle => 'توثيقك متوقف مؤقتًا';

  @override
  String certHeldSince(String date) {
    return 'منذ $date. لم يعد جهات اتصالك ترون شارتك.';
  }

  @override
  String get certHeldUntil => 'الاشتراك حتى';

  @override
  String get certHeldReactivable => 'يمكن إعادة التفعيل خلال';

  @override
  String certHeldDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      many: '$days يومًا',
      few: '$days أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: 'أقل من يوم',
    );
    return '$_temp0';
  }

  @override
  String get certHeldPausedLabel => 'متوقف مؤقتًا';

  @override
  String certHeldNote(String date) {
    return 'بعد $date ينتهي الإيقاف مع اشتراكك. يتوقف Pokou موثّق Pro بالطريقة نفسها: تُخفى شارة Pro وملف Pro.';
  }

  @override
  String get certHeldResume => 'إعادة تفعيل توثيقي';

  @override
  String get certStoppedTitle => 'الشارة متوقفة';

  @override
  String certStoppedBody(String due, String since, String days) {
    return 'لم يُجدَّد اشتراكك في $due. شارتك مخفية منذ $since بعد $days أيام سماح.';
  }

  @override
  String get certStoppedStopped => 'ما توقف';

  @override
  String get certStoppedBadge => 'شارة الهوية الموثّقة';

  @override
  String get certStoppedNote => 'تظهر شارتك من جديد فور تجديد اشتراكك.';

  @override
  String get certUnderstood => 'فهمت';

  @override
  String get certWithBadge => 'مع شارتك';

  @override
  String get certWithoutBadge => 'بدون الشارة';

  @override
  String get certWithBadgeShown => 'تظهر شارتك مع اسمك الموثّق بوثيقة هويتك';

  @override
  String get certNoPurchaseHere => 'يُدار اشتراكك خارج التطبيق.';

  @override
  String get proStepActivateTitle => 'يُفعَّل اشتراكك وتظهر شارتك';

  @override
  String get proStepActivateBody => 'لا شيء يُدفع قبل التحقق';

  @override
  String get proStepActivateBadge => 'التفعيل وشارة Pro';

  @override
  String get proNameShownAfterActivation => 'يظهر اسمك التجاري فور التفعيل';

  @override
  String get proReplacesCertifiedNoDouble =>
      'تنتهي شارة Pokou موثّق: تحل شارة Pro محلها دون اشتراك مزدوج.';

  @override
  String get proPendingKeepShort =>
      'في الأثناء تحتفظ بشارة Pokou موثّق ومحادثاتك ووضع الإثبات.';

  @override
  String get proofEphemeralStops => 'تتوقف الرسائل المؤقتة في هذه المحادثة.';

  @override
  String get proofEphemeralStopsGroup =>
      'تتوقف الرسائل المؤقتة في هذه المجموعة.';

  @override
  String get certIdCniLong => 'بطاقة الهوية';

  @override
  String certIdVerifiedOn(String document, String date) {
    return '$document · في $date';
  }

  @override
  String get hnxEmergencyMore => 'أرقام أخرى في البلد';

  @override
  String get hnxEmergencyWarning =>
      'Pokou ليس خدمة طوارئ: اتصل بخدمات الإسعاف مباشرة. تنطلق المكالمة من هاتفك دون المرور عبر Pokou.';

  @override
  String get hnxEmergencyByPhone => 'حسب رقمك';

  @override
  String hnxEmergencyByPosition(String place) {
    return 'تم تحديده من موقعك · $place';
  }

  @override
  String get hnxEmergencyChosen => 'اخترته أنت';

  @override
  String get hnxEmergencyPickCountry => 'اختر البلد';

  @override
  String get honamCurrencyEur => 'يورو';

  @override
  String get honamCurrencyXof => 'فرنك CFA';

  @override
  String get honamPlaceSearching => 'جارٍ البحث عن المكان…';

  @override
  String courierEarnRange(String min, String max) {
    return 'من $min إلى $max';
  }

  @override
  String get courierEarnCaption =>
      'لكل توصيلة حسب المسافة، تُدفع إلى حساب Mobile Money الخاص بك، متى شئت، قرب منزلك';

  @override
  String get courierOffered => 'هدية';

  @override
  String offiPricePerMonth(String amount) {
    return '$amount شهرياً';
  }

  @override
  String offiPriceLaunchPerMonth(String amount) {
    return '$amount شهرياً · عرض الإطلاق';
  }

  @override
  String offiPriceWetriThen(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'لمدة $months شهر',
      many: 'لمدة $months شهراً',
      few: 'لمدة $months أشهر',
      two: 'لمدة شهرين',
      one: 'لمدة شهر واحد',
    );
    return '$_temp0، ثم $amount شهرياً';
  }

  @override
  String offiPriceWetriThenFrom(int months, String amount, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'لمدة $months شهر',
      many: 'لمدة $months شهراً',
      few: 'لمدة $months أشهر',
      two: 'لمدة شهرين',
      one: 'لمدة شهر واحد',
    );
    return '$_temp0، ثم $amount شهرياً ابتداءً من $date';
  }

  @override
  String offiPriceWetriThenShort(int months, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: 'لمدة $months شهر',
      many: 'لمدة $months شهراً',
      few: 'لمدة $months أشهر',
      two: 'لمدة شهرين',
      one: 'لمدة شهر واحد',
    );
    return '$_temp0، ثم $amount شهرياً';
  }

  @override
  String offiPricePerYear(String amount) {
    return '$amount سنوياً';
  }

  @override
  String offiPriceEpeThen(String amount, String after) {
    return '$amount للأشهر الاثني عشر الأولى، ثم $after سنوياً عند التجديد';
  }

  @override
  String offiPriceFirstYear(String amount) {
    return '$amount للسنة الأولى';
  }

  @override
  String offiPriceEpeThenShort(String after) {
    return 'للأشهر الاثني عشر الأولى، ثم $after سنوياً عند التجديد';
  }

  @override
  String get offiPriceLaunchNote =>
      'عرض الإطلاق مخصص للصيدليات المرخّص لها قانونياً بمزاولة النشاط، عند أول اشتراك خلال 90 يوماً من الإطلاق الرسمي لـ Honam. لا دفع داخل التطبيق: بعد التحقق، يرسل إليكم مندوبكم التجاري الفاتورة.';

  @override
  String get deskNavCommunities => 'المجتمعات';

  @override
  String get deskNavMedia => 'الوسائط';

  @override
  String get deskNavStarred => 'المميّزة';

  @override
  String get deskYourCommunities => 'مجتمعاتك';

  @override
  String get deskYouMenu => 'خيارات الحساب';

  @override
  String get deskMenuTheme => 'المظهر';

  @override
  String get deskThemeSystem => 'مثل الحاسوب';

  @override
  String get deskThemeLight => 'فاتح';

  @override
  String get deskThemeDark => 'داكن';

  @override
  String get deskMenuShortcuts => 'اختصارات لوحة المفاتيح';

  @override
  String get deskMenuLogout => 'تسجيل الخروج من هذا الحاسوب';

  @override
  String get deskCollapseSidebar => 'طيّ الشريط الجانبي';

  @override
  String get deskExpandSidebar => 'توسيع الشريط الجانبي';

  @override
  String get deskNewChat => 'دردشة جديدة';

  @override
  String get deskChatsMenu => 'خيارات أخرى';

  @override
  String get deskSearchHint => 'اسأل بابا أو ابحث';

  @override
  String deskAskBaba(Object query) {
    return 'اسأل بابا: «$query»';
  }

  @override
  String get deskFilterAll => 'الكل';

  @override
  String get deskFilterUnread => 'غير المقروءة';

  @override
  String get deskFilterFavorites => 'المفضّلة';

  @override
  String get deskFilterGroups => 'المجموعات';

  @override
  String deskNoResults(Object query) {
    return 'لا توجد دردشة تطابق «$query».';
  }

  @override
  String get deskChatsEmpty => 'لا توجد دردشات بعد.';

  @override
  String get deskChatsError => 'تعذّر تحميل الدردشات.';

  @override
  String get deskMissedVoiceCall => 'مكالمة صوتية فائتة';

  @override
  String get deskPinned => 'مثبّتة';

  @override
  String get deskMuted => 'مكتومة';

  @override
  String get deskChatOptions => 'خيارات الدردشة';

  @override
  String get deskActionOpen => 'فتح';

  @override
  String get deskActionPin => 'تثبيت';

  @override
  String get deskActionUnpin => 'إلغاء التثبيت';

  @override
  String get deskActionMarkRead => 'تعليم كمقروءة';

  @override
  String get deskActionMarkUnread => 'تعليم كغير مقروءة';

  @override
  String get deskActionMute => 'كتم';

  @override
  String get deskActionUnmute => 'إلغاء الكتم';

  @override
  String get deskActionFavorite => 'إضافة إلى المفضّلة';

  @override
  String get deskActionUnfavorite => 'إزالة من المفضّلة';

  @override
  String get deskActionArchive => 'أرشفة';

  @override
  String get deskEmptyTitle => 'Pokou للحاسوب';

  @override
  String get deskEmptyBody =>
      'أرسل الرسائل واستقبلها دون أن تُخرج هاتفك. اختر دردشة على اليسار للبدء.';

  @override
  String get deskEncrypted => 'رسائلك الشخصية مشفّرة من طرف إلى طرف';

  @override
  String get deskVoiceCall => 'مكالمة صوتية';

  @override
  String get deskVideoCall => 'مكالمة فيديو';

  @override
  String get deskSearchInChat => 'البحث في الدردشة';

  @override
  String get deskChatMenu => 'قائمة الدردشة';

  @override
  String get deskCloseChat => 'إغلاق الدردشة';

  @override
  String get deskComposerHint => 'اكتب رسالة';

  @override
  String get deskAttach => 'إرفاق';

  @override
  String get deskEmoji => 'رموز تعبيرية';

  @override
  String get deskVoiceNote => 'رسالة صوتية';

  @override
  String get deskSend => 'إرسال';

  @override
  String get deskAttachPhoto => 'الصور ومقاطع الفيديو';

  @override
  String get deskAttachDocument => 'مستند';

  @override
  String get deskAttachContact => 'جهة اتصال';

  @override
  String get deskAttachPoll => 'استطلاع';

  @override
  String get deskMsgReply => 'رد';

  @override
  String get deskMsgCopy => 'نسخ';

  @override
  String get deskMsgReact => 'تفاعل';

  @override
  String get deskMsgForward => 'إعادة توجيه';

  @override
  String get deskMsgStar => 'تمييز بنجمة';

  @override
  String get deskMsgMenu => 'خيارات الرسالة';

  @override
  String get deskCopied => 'تم النسخ';

  @override
  String deskReplyingTo(Object name) {
    return 'رد على $name';
  }

  @override
  String get deskYouLabel => 'أنت';

  @override
  String get deskDemoBadge => 'عرض تجريبي';

  @override
  String get deskDemoBanner =>
      'وضع العرض التجريبي — بيانات وهمية، ولا يُرسل أي شيء.';

  @override
  String get deskNotInDemo => 'غير متاح في وضع العرض التجريبي.';

  @override
  String get deskComingSoon => 'قريبًا على الحاسوب.';

  @override
  String get deskSelectItem => 'اختر عنصرًا من القائمة.';

  @override
  String get deskMyStatus => 'حالتي';

  @override
  String get deskStatusAdd => 'انقر لإضافة حالة';

  @override
  String get deskStatusRecent => 'الحديثة';

  @override
  String get deskStatusViewed => 'تمت مشاهدتها';

  @override
  String get deskStatusOpen => 'اختر حالة لعرضها هنا.';

  @override
  String get deskCallsRecent => 'الحديثة';

  @override
  String get deskCallIncoming => 'واردة';

  @override
  String get deskCallOutgoing => 'صادرة';

  @override
  String get deskCallMissed => 'فائتة';

  @override
  String get deskCallsHint =>
      'تستخدم المكالمات من الحاسوب الميكروفون والكاميرا الخاصين به.';

  @override
  String get deskMediaPhotos => 'الصور ومقاطع الفيديو';

  @override
  String get deskMediaDocs => 'المستندات';

  @override
  String get deskMediaLinks => 'الروابط';

  @override
  String deskCommunityGroups(int count) {
    return 'المجموعات: $count';
  }

  @override
  String get deskBabaIntro =>
      'اطرح سؤالًا على بابا: تلخيص دردشة، ترجمة، كتابة رسالة…';

  @override
  String get deskBabaHint => 'اسأل بابا';

  @override
  String deskBabaDemoAnswer(Object query) {
    return 'إجابة تجريبية: في الواقع، سيجيب بابا هنا عن «$query».';
  }

  @override
  String get deskNewChatSearch => 'ابحث عن جهة اتصال';

  @override
  String get deskShortcutSend => 'إرسال الرسالة';

  @override
  String get deskShortcutNewline => 'سطر جديد';

  @override
  String get deskShortcutSearch => 'بحث';

  @override
  String get deskShortcutNewChat => 'دردشة جديدة';

  @override
  String get deskShortcutClose => 'إغلاق';

  @override
  String get deskKeyEnter => 'Enter';

  @override
  String get deskKeyShift => 'Shift';

  @override
  String get deskKeyEscape => 'Esc';

  @override
  String get deskLinkTitle => 'استخدم Pokou على حاسوبك';

  @override
  String get deskLinkStep1 => 'افتح Pokou على هاتفك';

  @override
  String get deskLinkStep2 => 'انتقل إلى الإعدادات > الأجهزة المرتبطة';

  @override
  String get deskLinkStep3 => 'اضغط «ربط جهاز»';

  @override
  String get deskLinkStep4 => 'امسح هذا الرمز بهاتفك';

  @override
  String get deskLinkStayConnected => 'البقاء متصلًا';

  @override
  String get deskLinkStayConnectedHint =>
      'يظل هذا الحاسوب مرتبطًا بعد إغلاق التطبيق.';

  @override
  String get deskLinkHelp => 'هل تحتاج إلى مساعدة لتسجيل الدخول؟';

  @override
  String get deskLinkHelpBody =>
      'يتغيّر الرمز بانتظام. يجب أن يكون هاتفك متصلًا بالإنترنت. يمكنك فصل هذا الحاسوب في أي وقت من هاتفك، في الإعدادات > الأجهزة المرتبطة.';

  @override
  String deskLinkRefreshIn(int seconds) {
    return 'رمز جديد خلال $seconds ث';
  }

  @override
  String get deskLinkScanned => 'تم مسح الرمز';

  @override
  String get deskLinkAwaiting => 'أكّد على هاتفك لربط هذا الحاسوب.';

  @override
  String get deskLinkLinked => 'تم الربط';

  @override
  String get deskLinkExpired => 'انتهت صلاحية الرمز.';

  @override
  String get deskLinkReload => 'انقر لإعادة تحميل الرمز';

  @override
  String get deskLinkUnavailableTitle => 'قريبًا';

  @override
  String get deskLinkUnavailableBody =>
      'ربط حاسوب بحسابك غير متاح بعد. لحماية رسائلك المشفّرة، لا يسجّل Pokou دخولك هنا عبر الرسائل القصيرة: لن يتمكن هاتفك من قراءتها بعد ذلك.';

  @override
  String get deskLinkRejected => 'تم رفض الربط على الهاتف.';

  @override
  String get deskLinkNetwork => 'تعذّر الاتصال. تحقّق من اتصالك بالإنترنت.';

  @override
  String get deskLinkFailed => 'فشل الربط.';

  @override
  String get deskLinkSimulateScan => 'محاكاة المسح (للتطوير)';

  @override
  String get deskLinkOpenDemo => 'فتح العرض التجريبي';

  @override
  String get deskLinkQrLabel => 'رمز QR لربط هذا الحاسوب';

  @override
  String get linkedDevicesConnect => 'ربط جهاز';

  @override
  String get linkedDevicesIntro =>
      'استخدم Pokou على حاسوبك: افتح Pokou على الحاسوب، ثم امسح الرمز الظاهر.';

  @override
  String get linkedDevicesComputers => 'الحواسيب المرتبطة';

  @override
  String get linkedDevicesNone => 'لا توجد حواسيب مرتبطة.';

  @override
  String get linkedDevicesNotReadyTitle => 'غير متاح بعد';

  @override
  String get linkedDevicesNotReadyBody =>
      'ربط الحاسوب قادم قريبًا. حتى ذلك الحين، تبقى رسائلك مشفّرة ومقروءة على هذا الهاتف.';

  @override
  String get linkedDevicesPushRow => 'الأجهزة التي تتلقى الإشعارات';

  @override
  String linkedDevicesLastActive(Object date) {
    return 'نشط في $date';
  }

  @override
  String get linkedDevicesUnlink => 'فصل';

  @override
  String get linkedDevicesUnlinkTitle => 'فصل هذا الجهاز؟';

  @override
  String linkedDevicesUnlinkBody(Object device) {
    return 'سيُغلَق Pokou على «$device». يمكنك ربطه من جديد بمسح رمز جديد.';
  }

  @override
  String get linkedDevicesUnlinkFailed => 'تعذّر فصل هذا الجهاز.';

  @override
  String get linkedDevicesScanTitle => 'امسح الرمز';

  @override
  String get linkedDevicesScanIntro =>
      'وجّه الكاميرا إلى الرمز الظاهر على شاشة حاسوبك.';

  @override
  String get linkedDevicesScanNoCamera =>
      'الكاميرا غير متاحة. اسمح بالوصول إلى الكاميرا من إعدادات الهاتف.';

  @override
  String get linkedDevicesNotAPokouCode => 'هذا ليس رمز ربط من Pokou.';

  @override
  String get linkedDevicesConfirmTitle => 'ربط هذا الجهاز؟';

  @override
  String linkedDevicesConfirmBody(Object device) {
    return 'سيتمكن «$device» من قراءة الرسائل وإرسالها باسمك. لا تمسح إلا رمزًا ظاهرًا على حاسوبك أنت.';
  }

  @override
  String get linkedDevicesConfirm => 'ربط';

  @override
  String get linkedDevicesLinked => 'تم ربط الجهاز.';

  @override
  String get linkedDevicesExpired =>
      'انتهت صلاحية هذا الرمز. أعد تحميله على الحاسوب.';

  @override
  String get linkedDevicesFailed => 'فشل الربط. حاول مرة أخرى.';

  @override
  String get linkedDevicesDevNote =>
      'خدمة ربط وهمية (للتطوير): لا يُرسل أي شيء إلى الخادم.';

  @override
  String get deskLinkProvisioning => 'جارٍ ربط هذا الحاسوب…';

  @override
  String deskLinkSyncing(int count) {
    return 'جارٍ جلب رسائلك: $count';
  }

  @override
  String get deskLinkPhoneTooOld => 'حدّث Pokou على هاتفك لربط هذا الحاسوب.';

  @override
  String get deskLinkTooManyDevices =>
      'عدد الأجهزة المرتبطة كبير جدًا. افصل أحدها من هاتفك.';

  @override
  String get deskLinkUnlinkedRevoked => 'تم فصل هذا الحاسوب من هاتفك.';

  @override
  String get deskLinkUnlinkedInactive =>
      'تم فصل هذا الحاسوب بعد فترة طويلة من عدم النشاط.';

  @override
  String get linkedDevicesNotPrimary =>
      'لا يمكن ربط جهاز إلا من هاتفك الرئيسي.';

  @override
  String get linkedDevicesTooMany =>
      'عدد الأجهزة المرتبطة كبير جدًا. افصل أحدها أولًا.';

  @override
  String get linkedDevicesMain => 'الهاتف الرئيسي';

  @override
  String get foldEmptyTitle => 'اختر محادثة';

  @override
  String get foldEmptyBody => 'ستُفتح هنا، بجانب القائمة.';

  @override
  String get griotRewind => 'الرجوع 10 ثوانٍ';

  @override
  String get griotForward => 'التقدم 10 ثوانٍ';

  @override
  String get griotPlay => 'تشغيل';

  @override
  String get griotPause => 'إيقاف مؤقت';

  @override
  String get watchTitle => 'الساعة';

  @override
  String get watchConnected => 'تطبيق Pokou مثبّت على ساعتك';

  @override
  String get watchNotInstalled => 'ثبّت Pokou على ساعتك لاستخدامه';

  @override
  String get watchSectionContent => 'المحتوى';

  @override
  String get watchShowContent => 'عرض محتوى الرسائل على الساعة';

  @override
  String get watchShowContentNote =>
      'عند الإيقاف، تعرض الساعة الأسماء والأوقات وعدد غير المقروء فقط. ويمكنك الرد دائمًا.';

  @override
  String get watchSectionReplies => 'ردود سريعة';

  @override
  String get watchRepliesNote => 'تظهر على الساعة وتحت «رد» في الإشعارات.';

  @override
  String get watchReplyAdd => 'إضافة رد';

  @override
  String get watchReplyEdit => 'تعديل الرد';

  @override
  String get watchReplyHint => 'ردّك';

  @override
  String get watchRepliesReset => 'استعادة ردود Pokou';

  @override
  String get watchSectionData => 'البيانات على الساعة';

  @override
  String get watchPurge => 'مسح بيانات الساعة';

  @override
  String get watchPurgeConfirm =>
      'ستُمسح المحادثات المعروضة على الساعة. وستعود عند المزامنة التالية.';

  @override
  String get watchPurgeDone => 'تم مسح بيانات الساعة';

  @override
  String get watchPrivacyNote =>
      'لا تملك الساعة مفاتيح: يرسل هاتفك إليها الرسائل بعد فك تشفيرها عبر الاتصال الآمن للساعة. ولا تعمل إلا وهاتفك قريب. وتبقى الرسائل على الساعة، محمية بقفلها، حتى تمسحها.';

  @override
  String get watchReplyOnMyWay => 'أنا في الطريق';

  @override
  String get watchReplyYes => 'نعم';

  @override
  String get watchReplyNo => 'لا';

  @override
  String get watchReplyLater => 'سأرد عليك لاحقًا';

  @override
  String get watchReplyThanks => 'شكرًا!';

  @override
  String get watchReplyCallMe => 'اتصل بي';

  @override
  String get watchMessageLocked => '🔒 افتح هذه الرسالة على الهاتف';

  @override
  String get watchViewOnce => '👁 عرض لمرة واحدة';

  @override
  String watchRepliesMax(int count) {
    return '$count ردود كحد أقصى';
  }

  @override
  String get shareInTitle => 'إرسال إلى…';

  @override
  String get shareInMyStatus => 'حالتي';

  @override
  String get shareInMyStatusSubtitle => 'النشر كحالة لمدة 24 ساعة';

  @override
  String get shareInGroups => 'المجموعات';

  @override
  String get shareInGroupsBlockedByParent => 'عطّل وليّ أمرك المجموعات.';

  @override
  String get shareInContactNotToGroup =>
      'لا تُرسل بطاقة جهة الاتصال إلى مجموعة: سيرى جميع الأعضاء الرقم.';

  @override
  String get shareInChooseHint => 'اختر حتى 5 محادثات';

  @override
  String shareInSendTo(String names) {
    return 'إرسال إلى $names';
  }

  @override
  String shareInSentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُرسل إلى $count محادثة.',
      few: 'أُرسل إلى $count محادثات.',
      two: 'أُرسل إلى محادثتين.',
      one: 'أُرسل إلى محادثة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String shareInPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تعذّر الإرسال إلى $count محادثة.',
      few: 'تعذّر الإرسال إلى $count محادثات.',
      two: 'تعذّر الإرسال إلى محادثتين.',
      one: 'تعذّر الإرسال إلى محادثة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooLarge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملفًا تتجاوز 25 ميغابايت ولن تُرسل.',
      few: '$count ملفات تتجاوز 25 ميغابايت ولن تُرسل.',
      two: 'ملفان يتجاوزان 25 ميغابايت ولن يُرسلا.',
      one: 'ملف واحد يتجاوز 25 ميغابايت ولن يُرسل.',
    );
    return '$_temp0';
  }

  @override
  String shareInTooMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '30 ملفًا كحد أقصى: استُبعد $count ملفًا.',
      few: '30 ملفًا كحد أقصى: استُبعدت $count ملفات.',
      two: '30 ملفًا كحد أقصى: استُبعد ملفان.',
      one: '30 ملفًا كحد أقصى: استُبعد ملف واحد.',
    );
    return '$_temp0';
  }

  @override
  String get shareInTextTruncated => 'تجاوز النص 4000 حرف فتم اختصاره.';

  @override
  String get shareInNothingToSend =>
      'لا شيء للإرسال: كل الملفات تتجاوز 25 ميغابايت.';

  @override
  String get shareInCaptionHint => 'أضف تعليقًا…';

  @override
  String get shareInMessageHint => 'اكتب رسالتك…';

  @override
  String get shareInEncryptionBlocked =>
      'تعذّر ضمان التشفير التام بين الطرفين في إحدى المحادثات، فلم يُرسل إليها شيء.';

  @override
  String shareInFilesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملفًا',
      few: '$count ملفات',
      two: 'ملفان',
      one: 'ملف واحد',
    );
    return '$_temp0';
  }

  @override
  String shareInContactCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بطاقة جهة اتصال',
      few: '$count بطاقات جهات اتصال',
      two: 'بطاقتا جهة اتصال',
      one: 'بطاقة جهة اتصال واحدة',
    );
    return '$_temp0';
  }

  @override
  String get shareInNoContactInCard =>
      'لا تحتوي هذه البطاقة على أي رقم: لا شيء للإرسال.';

  @override
  String get shareInNoResults => 'لا توجد محادثة مطابقة.';

  @override
  String get griotSearchHint => 'العنوان، السلسلة، اللغة…';

  @override
  String get griotResumeKicker => 'متابعة المشاهدة';

  @override
  String griotRemainingMinSec(int minutes, int seconds) {
    return 'متبقٍ $minutes د $seconds ث';
  }

  @override
  String griotRemainingMin(int minutes) {
    return 'متبقٍ $minutes د';
  }

  @override
  String get griotUpNext => 'التالي للمشاهدة';

  @override
  String get griotNewest => 'الجديد';

  @override
  String get griotMyList => 'قائمتي';

  @override
  String get griotSend => 'إرسال';

  @override
  String get griotShare => 'مشاركة';

  @override
  String get griotNextEpisode => 'الحلقة التالية';

  @override
  String griotNextIn(int seconds) {
    return 'خلال $seconds ث';
  }

  @override
  String get griotCancel => 'إلغاء';

  @override
  String get griotSameSeries => 'في السلسلة نفسها';

  @override
  String get griotSeeSeries => 'عرض السلسلة';

  @override
  String get griotSeen => 'تمت المشاهدة';

  @override
  String griotEpisodeInProgress(String series, int number) {
    return '$series · الحلقة $number · قيد المشاهدة';
  }

  @override
  String griotEpisodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حلقة',
      many: '$count حلقة',
      few: '$count حلقات',
      two: 'حلقتان',
      one: 'حلقة واحدة',
      zero: 'لا حلقات',
    );
    return '$_temp0';
  }

  @override
  String griotSeriesLabel(String episodes) {
    return 'سلسلة · $episodes';
  }

  @override
  String griotResumeEpisode(int number) {
    return 'متابعة الحلقة $number';
  }

  @override
  String griotStartEpisode(int number) {
    return 'مشاهدة الحلقة $number';
  }

  @override
  String get griotSeriesNote =>
      'بترتيب الحلقات، ينتقل التشغيل إلى الحلقة التالية. «تمت المشاهدة» ومكان التوقف مرتبطان بحسابك.';

  @override
  String get griotSortFilterTitle => 'الترتيب والتصفية';

  @override
  String get griotClear => 'مسح';

  @override
  String get griotSortBy => 'الترتيب حسب';

  @override
  String get griotSortOrder => 'ترتيب الحلقات';

  @override
  String get griotSortRecent => 'الأحدث';

  @override
  String get griotSortPopular => 'الأكثر مشاهدة';

  @override
  String get griotSortShortest => 'الأقصر';

  @override
  String get griotLanguage => 'اللغة';

  @override
  String get griotAllLanguagesShort => 'الكل';

  @override
  String get griotAllLanguages => 'كل اللغات';

  @override
  String get griotDuration => 'المدة';

  @override
  String get griotDurationShort => 'أقل من 3 د';

  @override
  String get griotDurationMedium => 'من 3 إلى 10 د';

  @override
  String get griotDurationLong => 'أكثر من 10 د';

  @override
  String griotShowEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'عرض $count حلقة',
      many: 'عرض $count حلقة',
      few: 'عرض $count حلقات',
      two: 'عرض حلقتين',
      one: 'عرض حلقة واحدة',
      zero: 'لا حلقات',
    );
    return '$_temp0';
  }

  @override
  String get griotFilter => 'تصفية';

  @override
  String griotSearchSeries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سلسلة',
      many: '$count سلسلة',
      few: '$count سلاسل',
      two: 'سلسلتان',
      one: 'سلسلة واحدة',
      zero: 'لا سلاسل',
    );
    return '$_temp0';
  }

  @override
  String griotSearchSummary(String series, String episodes) {
    return '$series و$episodes';
  }

  @override
  String get griotSearchNote =>
      'يشمل البحث العناوين والسلاسل واللغات والكلمات المفتاحية لكل حلقة.';

  @override
  String get griotSearchEmpty => 'لا توجد نتائج.';

  @override
  String get griotSearchClear => 'مسح البحث';

  @override
  String get griotAddedToList => 'أضيفت إلى قائمتي';

  @override
  String get griotRemovedFromList => 'أزيلت من قائمتي';

  @override
  String griotShareText(String title, String series) {
    return '«$title» · $series، على Griot، سلاسل Pokou';
  }

  @override
  String get griotActionFailed => 'تعذّر ذلك الآن. حاول مرة أخرى.';

  @override
  String griotEpisodeNumber(int number) {
    return 'الحلقة $number';
  }

  @override
  String get griotOpenMyList => 'فتح قائمتي';

  @override
  String get griotMyListEmpty =>
      'قائمتك فارغة. اضغط «قائمتي» أثناء مشاهدة حلقة لإضافتها.';

  @override
  String get medecinServiceName => 'هونام طبيب';

  @override
  String get medecinHonamDoctors => 'هونام · الأطباء';

  @override
  String get medecinHomeTitle => 'هونام · الأطباء';

  @override
  String get medecinBookTitle => 'حجز موعد';

  @override
  String get medecinPrescription => 'وصفة طبية';

  @override
  String medecinHomeNext(String day, String time) {
    return 'موعد $day · $time';
  }

  @override
  String get medecinSearchHint => 'طبيب أو تخصص أو حي';

  @override
  String get medecinAroundMe => 'بالقرب مني';

  @override
  String get medecinTapSlot => 'اضغط على موعد لحجزه.';

  @override
  String get medecinNoDoctor => 'لا يوجد طبيب هنا حاليًا.';

  @override
  String get medecinNoSlotSoon => 'لا توجد مواعيد متاحة خلال 14 يومًا القادمة.';

  @override
  String get medecinNoSlotThatDay => 'لا توجد مواعيد متاحة في هذا اليوم.';

  @override
  String medecinSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متاح: $count',
      zero: 'لا مواعيد متاحة',
    );
    return '$_temp0';
  }

  @override
  String medecinDistanceKm(String km) {
    return '$km كم';
  }

  @override
  String get medecinLoadFailed => 'تعذّر التحميل. تحقّق من اتصالك.';

  @override
  String get medecinActionFailed => 'لم ينجح ذلك. حاول مرة أخرى.';

  @override
  String get medecinSlotTaken => 'هذا الموعد لم يعد متاحًا. اختر موعدًا آخر.';

  @override
  String get medecinTooLate => 'قبل أقل من ساعتين من الموعد، اتصل بالعيادة.';

  @override
  String medecinConsultationPaid(String price) {
    return 'الاستشارة: $price، تُدفع في العيادة';
  }

  @override
  String get medecinOnlineClosed =>
      'لا تقبل هذه العيادة الحجز عبر الإنترنت حاليًا. اتصل بها مباشرة.';

  @override
  String get medecinMoveChoose => 'اختر موعدًا آخر';

  @override
  String get medecinMoveTitle => 'تغيير الموعد؟';

  @override
  String medecinMoveBody(String when) {
    return 'الموعد الجديد: $when. سيتم إبلاغ الطبيب.';
  }

  @override
  String get medecinMoved => 'تم تغيير الموعد. تم إبلاغ الطبيب.';

  @override
  String get medecinConfirmTitle => 'تأكيد';

  @override
  String get medecinConfirmButton => 'تأكيد الموعد';

  @override
  String get medecinForWhom => 'لمن؟';

  @override
  String get medecinForMe => 'أنا';

  @override
  String get medecinForRelative => 'شخص قريب';

  @override
  String get medecinRelativeName => 'اسم قريبك';

  @override
  String get medecinRelativeNameNeeded => 'اكتب اسم قريبك.';

  @override
  String get medecinCabinetSees =>
      'لا ترى العيادة سوى اسمك ورقمك. تذكير في اليوم السابق وقبل ساعتين. لا دفع في Pokou: تُدفع الاستشارة في العيادة.';

  @override
  String get medecinConsentTitle => 'موافقتك قبل الحجز';

  @override
  String get medecinConsentBody =>
      'قد يكشف موعد عند الطبيب معلومة عن صحتك. لا ينقل Pokou إلى العيادة إلا ما يلزم للموعد: اسمك (أو اسم قريبك)، رقمك، اليوم والساعة. لا سبب للزيارة ولا ملف طبي. تُحذف المواعيد بعد المدة المحددة في سياسة الخصوصية. يمكنك سحب موافقتك في أي وقت؛ وتبقى المواعيد المحجوزة.';

  @override
  String get medecinConsentAccept => 'أوافق وأحجز';

  @override
  String get medecinAppointmentTitle => 'موعد';

  @override
  String get medecinBooked => 'تم الحجز';

  @override
  String get medecinReminders => 'التذكيرات';

  @override
  String get medecinRemindersWhen => 'في اليوم السابق وقبل ساعتين';

  @override
  String get medecinDirections => 'الاتجاهات';

  @override
  String get medecinChangeRule =>
      'يمكنك تغيير الموعد أو إلغاؤه حتى ساعتين قبله، من «مواعيدي».';

  @override
  String get medecinAddToCalendar => 'إضافة إلى تقويمي';

  @override
  String get medecinSeeMyAppointments => 'عرض مواعيدي';

  @override
  String medecinCalendarTitle(String doctor) {
    return 'موعد · $doctor';
  }

  @override
  String get medecinMyAppointments => 'مواعيدي';

  @override
  String get medecinUpcoming => 'القادمة';

  @override
  String get medecinPast => 'السابقة';

  @override
  String get medecinNoUpcoming => 'لا توجد مواعيد قادمة.';

  @override
  String get medecinStatusBooked => 'محجوز';

  @override
  String get medecinStatusCancelledByYou => 'ألغيته أنت';

  @override
  String get medecinStatusCancelledByPatient => 'ألغاه المريض';

  @override
  String get medecinStatusCancelledByCabinet => 'ألغته العيادة';

  @override
  String get medecinStatusNoShow => 'غائب';

  @override
  String medecinForName(String name) {
    return 'لـ $name';
  }

  @override
  String get medecinMove => 'تغيير';

  @override
  String get medecinCancelAction => 'إلغاء';

  @override
  String get medecinKeep => 'الإبقاء';

  @override
  String get medecinCancelTitle => 'إلغاء الموعد؟';

  @override
  String get medecinCancelBody => 'يصبح الموعد متاحًا من جديد ويُبلَّغ الطبيب.';

  @override
  String get medecinCancelled => 'تم إلغاء الموعد.';

  @override
  String get medecinBookAgain => 'حجز مجددًا';

  @override
  String medecinInProgressTitle(String doctor) {
    return 'طبيب · $doctor';
  }

  @override
  String get medecinTilePharmacy => 'صيدلية';

  @override
  String get medecinTilePharmacySub => 'إرسال وصفة';

  @override
  String get medecinTileDoctor => 'طبيب';

  @override
  String get medecinTileDoctorSub => 'حجز موعد';

  @override
  String get medecinTileDelivery => 'توصيل';

  @override
  String get medecinTileDeliverySub => 'توصيل طرد';

  @override
  String get medecinAgendaToday => 'جدولي · اليوم';

  @override
  String get medecinOpen => 'فتح';

  @override
  String get medecinNoNextToday => 'لا مزيد من المواعيد اليوم';

  @override
  String medecinNextAt(String time, String name) {
    return 'التالي: $time · $name';
  }

  @override
  String get medecinPatient => 'مريض';

  @override
  String get medecinLoading => 'جارٍ التحميل…';

  @override
  String medecinAppointmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'المواعيد: $count',
    );
    return '$_temp0';
  }

  @override
  String medecinFreeSlotsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'مواعيد متاحة: $count',
    );
    return '$_temp0';
  }

  @override
  String medecinNewOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'جديدة على Pokou: $count',
    );
    return '$_temp0';
  }

  @override
  String get medecinSpaceTitle => 'مساحة الطبيب';

  @override
  String get medecinSpaceSub => 'Pokou certifié Pro · الصحة · جدولك';

  @override
  String get medecinMyAgenda => 'جدولي';

  @override
  String medecinSubOffered(String date) {
    return 'جدولك مجاني حتى $date.';
  }

  @override
  String medecinSubActive(String date) {
    return 'الاشتراك ساري حتى $date.';
  }

  @override
  String get medecinSubLate =>
      'اشتراكك متأخر: سيرسل لك مندوب Pokou رابط الدفع.';

  @override
  String get medecinOpenAgendaTitle => 'فتح جدولي';

  @override
  String medecinWithCommercial(String name) {
    return 'مع $name، مندوبك في Pokou';
  }

  @override
  String get medecinOpenAgendaIntro =>
      'يفتح مندوب Pokou جدولك معك في العيادة. لا تظهر مساحة الطبيب إلا في الحسابات الموثّقة.';

  @override
  String get medecinOrdreNumber => 'رقم التسجيل في نقابة الأطباء';

  @override
  String medecinOrdreSeen(String name) {
    return 'اطّلع $name على بطاقة النقابة · Pokou certifié Pro · الصحة';
  }

  @override
  String get medecinSpecialtyLabel => 'التخصص';

  @override
  String get medecinCabinetAddress => 'عنوان العيادة';

  @override
  String get medecinConsultationPrice => 'سعر الاستشارة';

  @override
  String get medecinPriceHelp => 'يظهر للمرضى ويُدفع في العيادة.';

  @override
  String get medecinHoursTitle => 'مواعيد عملي';

  @override
  String get medecinDaysAndHours => 'الأيام والساعات';

  @override
  String get medecinClosed => 'مغلق';

  @override
  String get medecinAddRange => 'إضافة فترة';

  @override
  String get medecinOnlineBooking => 'الحجز عبر الإنترنت';

  @override
  String get medecinSlotDuration => 'مدة الاستشارة';

  @override
  String medecinMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String get medecinBookUntil => 'الحجز حتى';

  @override
  String get medecinCutoffNone => 'حتى الموعد نفسه';

  @override
  String medecinCutoffHours(int hours) {
    return 'قبل $hours س';
  }

  @override
  String medecinCutoffMinutes(int minutes) {
    return 'قبل $minutes د';
  }

  @override
  String get medecinHoursSaved => 'تم حفظ المواعيد.';

  @override
  String get medecinHoursInvalid =>
      'تحقّق من مواعيدك: بعض الفترات متداخلة أو فارغة.';

  @override
  String get medecinMonday => 'الاثنين';

  @override
  String get medecinTuesday => 'الثلاثاء';

  @override
  String get medecinWednesday => 'الأربعاء';

  @override
  String get medecinThursday => 'الخميس';

  @override
  String get medecinFriday => 'الجمعة';

  @override
  String get medecinSaturday => 'السبت';

  @override
  String get medecinSunday => 'الأحد';

  @override
  String get medecinAddAbsence => 'إضافة غياب';

  @override
  String get medecinAbsenceHelp =>
      'إجازة أو تدريب: تُغلق المواعيد ويُبلَّغ المرضى الذين حجزوا.';

  @override
  String get medecinAbsenceLabel => 'سبب الغياب (لك وحدك)';

  @override
  String medecinAbsenceCancelled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حفظ الغياب. عدد المرضى المبلَّغين: $count.',
    );
    return '$_temp0';
  }

  @override
  String get medecinBlockMoment => 'حجب وقت';

  @override
  String get medecinBlockHelp =>
      'زيارة منزلية أو اجتماع: لم يعد هذا الوقت قابلًا للحجز عبر الإنترنت.';

  @override
  String get medecinBlockLabel => 'ما تريد رؤيته في جدولك';

  @override
  String get medecinBlockSaved => 'تم حجب الوقت.';

  @override
  String get medecinBlockConflict =>
      'يوجد موعد في هذا الوقت: غيّره أو ألغه أولًا.';

  @override
  String get medecinFrom => 'من';

  @override
  String get medecinTo => 'إلى';

  @override
  String get medecinUnblockTitle => 'تحرير هذا الوقت؟';

  @override
  String get medecinUnblock => 'تحرير';

  @override
  String get medecinAddAppointment => 'إضافة موعد';

  @override
  String get medecinAppointmentAdded => 'تمت إضافة الموعد.';

  @override
  String get medecinPatientName => 'اسم المريض';

  @override
  String get medecinPatientPhoneOptional => 'الرقم (اختياري)';

  @override
  String get medecinPickDate => 'اختيار يوم';

  @override
  String get medecinPreviousWeek => 'الأسبوع السابق';

  @override
  String get medecinNextWeek => 'الأسبوع التالي';

  @override
  String get medecinClosedDay => 'العيادة مغلقة في هذا اليوم.';

  @override
  String get medecinFree => 'متاح';

  @override
  String get medecinBookableOnline => 'قابل للحجز عبر الإنترنت';

  @override
  String get medecinNotBookable => 'لم يعد قابلًا للحجز عبر الإنترنت';

  @override
  String get medecinBlocked => 'محجوب';

  @override
  String get medecinBlockedSub => 'وقت محجوب';

  @override
  String get medecinTakenByPhone => 'حُجز بالهاتف';

  @override
  String get medecinBookedOnPokou => 'حُجز على Pokou';

  @override
  String get medecinBookedOnPokouNew => 'حُجز على Pokou · جديد';

  @override
  String get medecinBookedFirstVisit => 'حُجز على Pokou · أول زيارة';

  @override
  String get medecinWrite => 'مراسلة';

  @override
  String get medecinWriteSub => 'في محادثة Pokou';

  @override
  String get medecinCall => 'اتصال';

  @override
  String get medecinCallSub => 'عبر Pokou، دون رؤية رقمه';

  @override
  String medecinMoveSub(String name) {
    return 'سيُبلَّغ $name بالموعد الجديد';
  }

  @override
  String medecinCancelSub(String name) {
    return 'سيُبلَّغ $name فورًا';
  }

  @override
  String get medecinDoctorCancelBody =>
      'يُبلَّغ المريض فورًا ويمكنه حجز موعد آخر.';

  @override
  String get medecinAbsent => 'غائب';

  @override
  String get medecinAbsentSub => 'يُحدَّد بعد وقت الموعد';

  @override
  String get medecinEachChangeSent =>
      'يرسل Pokou كل تغيير إلى المريض. لا بيانات طبية في Pokou.';

  @override
  String get medecinPatientWarned => 'تم: أُبلِغ المريض.';

  @override
  String medecinWeekOf(String date) {
    return 'أسبوع $date';
  }

  @override
  String get medecinPickAppointment => 'اضغط على موعد لعرضه هنا.';

  @override
  String get medecinMenuAgenda => 'الجدول';

  @override
  String get medecinMenuAppointments => 'المواعيد';

  @override
  String get medecinMenuAccount => 'الحساب';

  @override
  String get medecinOnlineOpen => 'الحجز عبر الإنترنت مفتوح';

  @override
  String get medecinOnlineClosedShort => 'الحجز عبر الإنترنت مغلق';

  @override
  String medecinUntilCutoff(int hours) {
    return 'حتى $hours س قبل الموعد';
  }

  @override
  String get medecinLegendPokou => 'Pokou';

  @override
  String get medecinLegendPhone => 'هاتف';

  @override
  String get medecinSpecGeneralist => 'طبيب عام';

  @override
  String get medecinSpecPediatrician => 'طبيب أطفال';

  @override
  String get medecinSpecGynecologist => 'طبيب نسائي';

  @override
  String get medecinSpecDentist => 'طبيب أسنان';

  @override
  String get medecinSpecOphthalmologist => 'طبيب عيون';

  @override
  String get medecinSpecCardiologist => 'طبيب قلب';

  @override
  String get medecinSpecDermatologist => 'طبيب جلدية';

  @override
  String get medecinSpecEnt => 'أنف وأذن وحنجرة';

  @override
  String get medecinSpecOther => 'تخصص آخر';

  @override
  String get tindaAcceptParcel => 'أقبل هذا الطرد';

  @override
  String get tindaAccepted => 'تم قبول الطرد: يدفع المرسل الوزن الدقيق.';

  @override
  String get tindaActionFailed => 'لم ينجح ذلك. حاول مرة أخرى.';

  @override
  String get tindaAddTicket => 'إضافة تذكرة الطيران';

  @override
  String get tindaAirlineAllows => 'شركة الطيران تسمح لي بهذه الأمتعة';

  @override
  String get tindaAlertCreated =>
      'تم إنشاء التنبيه: ستُبلَّغ فور نشر مسافر لهذا المسار.';

  @override
  String get tindaAlertPrompt => 'لا رحلة في تاريخك؟ أنشئ تنبيهاً';

  @override
  String get tindaAlertPromptSub => 'ستُبلَّغ فور نشر مسافر لهذا المسار';

  @override
  String get tindaAll => 'الكل';

  @override
  String tindaAllCount(int n) {
    return 'الكل · $n';
  }

  @override
  String get tindaAlreadyCertified => 'أنت بالفعل Pokou certifié';

  @override
  String get tindaArrivalHandover => 'التسليم عند الوصول';

  @override
  String get tindaArrivalHandoverHint => 'لومي، بي · 20 ديسمبر';

  @override
  String get tindaArriveBefore => 'الوصول المطلوب قبل';

  @override
  String tindaArriveBeforeShort(String a) {
    return 'الوصول قبل $a';
  }

  @override
  String get tindaAtHandover => 'عند التسليم';

  @override
  String tindaAvailableKg(String a) {
    return 'من أصل $a متاحة.';
  }

  @override
  String get tindaBackToOffer => 'العودة إلى عرضي';

  @override
  String get tindaBadgeActive => 'شارة المسافر فعّالة لشهر رحلتك.';

  @override
  String get tindaBadgeActiveFlight =>
      'Pokou certifié مسافر · فعّال · الرحلة موثّقة';

  @override
  String get tindaBadgeAwaitingPayment =>
      'تذكرتك موثّقة. تُفعَّل شارتك بمجرد تسوية شهر الرحلة.';

  @override
  String get tindaBadgeInactive => 'Pokou certifié مسافر · غير فعّال';

  @override
  String get tindaBadgeInactiveSub => 'تُفعَّل لشهر رحلتك';

  @override
  String get tindaBadgeName => 'Pokou certifié مسافر';

  @override
  String get tindaBadgeSubtitle => 'Tinda · بيع الكيلوغرامات';

  @override
  String get tindaBadgeTitle => 'شارة المسافر';

  @override
  String get tindaBeforePublish => 'قبل النشر';

  @override
  String get tindaBoat => 'باخرة';

  @override
  String get tindaBoatDelay => '45 إلى 60 يوماً';

  @override
  String get tindaBoatPerM3 => 'باخرة · السعر لكل م³';

  @override
  String get tindaBook => 'احجز';

  @override
  String tindaBookAbout(String a) {
    return 'احجز · حوالي $a';
  }

  @override
  String tindaBookKilosCta(String a, String b) {
    return 'احجز $a · $b';
  }

  @override
  String get tindaBookKilosSubtitle => 'لدى مسافر رحلته موثّقة';

  @override
  String get tindaBookKilosTitle => 'احجز كيلوغرامات';

  @override
  String get tindaBookTitle => 'الحجز';

  @override
  String get tindaBooked => 'تم الحجز';

  @override
  String tindaBookedAt(String a) {
    return 'محجوز لدى $a';
  }

  @override
  String tindaBookedBanner(String a, String b) {
    return 'تم الحجز · $a لدى $b';
  }

  @override
  String tindaBookedWith(String a) {
    return 'محجوز لدى $a';
  }

  @override
  String get tindaC1 => 'أنت مسؤول عما تنقله';

  @override
  String get tindaC1Sub => 'أمام شركة الطيران والجمارك عند المغادرة والوصول';

  @override
  String get tindaC2 => 'تفتح كل طرد وتتحقق منه';

  @override
  String get tindaC2Sub => 'ارفض أي طرد مغلق أو مختوم أو مشبوه';

  @override
  String get tindaC3 => 'لا أغراض محظورة';

  @override
  String get tindaC3Sub => 'نقود، أسلحة، مخدرات، مواد قابلة للاشتعال، مقلّدات';

  @override
  String get tindaC4 => 'كيلوغراماتك ضمن وزنك المسموح';

  @override
  String get tindaC4Sub => 'تتحمّل أنت تكلفة الوزن الزائد';

  @override
  String get tindaC5 => 'تصرّح بالبضاعة في الجمارك';

  @override
  String get tindaC5Sub => 'يُصرَّح بالطرود المعدّة للبيع عند الوصول';

  @override
  String get tindaC6 => 'تسلّم كل طرد إلى المستلم الصحيح';

  @override
  String get tindaC6Sub => 'مقابل رمزه، ولا لأحد غيره';

  @override
  String get tindaC7 => 'إن لم تسافر، تُبلغ فوراً';

  @override
  String get tindaC7Sub => 'يُستردّ لعملائك وتدفع أنت رسوم Pokou';

  @override
  String get tindaCancelTrip => 'رحلتي لن تتم';

  @override
  String get tindaCancelTripBody =>
      'يُستردّ لكل عميل كامل المبلغ. تدفع رسوم الدفع للاستردادات قبل رحلتك القادمة؛ وإن تكرّر ذلك تُعلَّق شارتك.';

  @override
  String get tindaCard => 'بطاقة مصرفية';

  @override
  String get tindaCardSub => 'فيزا، ماستركارد';

  @override
  String get tindaCarriers => 'شركات النقل';

  @override
  String get tindaCatClothing => 'ملابس';

  @override
  String get tindaCatCosmetics => 'مستحضرات تجميل';

  @override
  String get tindaCatElectronics => 'إلكترونيات';

  @override
  String get tindaCatFood => 'مواد غذائية';

  @override
  String get tindaCatOther => 'أخرى';

  @override
  String get tindaCatShoes => 'أحذية';

  @override
  String get tindaCertifiedActive => 'شارة Pokou certifié الخاصة بك فعّالة';

  @override
  String get tindaCertifiedActiveCanBook =>
      'شارة Pokou certifié فعّالة: يمكنك الحجز';

  @override
  String get tindaCertifiedContinues =>
      'تستمر شارة Pokou certifié كما كانت (اسم موثّق، وضع الإثبات).';

  @override
  String get tindaCertifiedIdentityOk =>
      'Pokou certifié · فعّال · الهوية موثّقة';

  @override
  String get tindaCertifiedInactive => 'Pokou certifié · غير فعّال';

  @override
  String get tindaCertifiedInactiveSub => 'حسابك لا يملك الشارة بعد';

  @override
  String get tindaChecksRequired => 'حدّد الخانتين قبل المتابعة.';

  @override
  String get tindaChipPaid => 'مدفوع';

  @override
  String get tindaChipToDeposit => 'للإيداع';

  @override
  String get tindaChipToPay => 'للدفع';

  @override
  String get tindaClearFilters => 'مسح عوامل التصفية';

  @override
  String get tindaCodeScanned => 'تم مسح الرمز';

  @override
  String get tindaCodeValidated => 'تم تأكيد رمز التسليم';

  @override
  String get tindaCommission12 => 'عمولة Pokou 12٪ دون ضريبة';

  @override
  String get tindaCommissionVat => 'الضريبة على العمولة';

  @override
  String get tindaCommitmentsAccept =>
      'قرأت هذه الالتزامات وألتزم بها. قد يؤدي الإخلال إلى تعليق شارة المسافر.';

  @override
  String get tindaCommitmentsIntro =>
      'تسافر هذه الطرود باسمك. اقرأ التزاماتك قبل نشر عرضك.';

  @override
  String get tindaCommitmentsSubtitle => 'التزاماتك كمسافر';

  @override
  String get tindaContentAndValue => 'المحتوى والقيمة';

  @override
  String get tindaContentHint => 'ملابس، أحذية';

  @override
  String get tindaContentPhoto => 'صورة المحتوى والطرد مفتوح (وضع الإثبات)';

  @override
  String get tindaContentPhotoOk => 'التُقطت الصورة وحُفظت في وضع الإثبات';

  @override
  String get tindaContest => 'الاعتراض على الوزن';

  @override
  String get tindaContestHint => 'ما المشكلة';

  @override
  String get tindaContestSent => 'أُرسل الاعتراض: يقرّر الدعم بالصورة المؤرخة.';

  @override
  String get tindaContinue => 'متابعة';

  @override
  String get tindaCustomsProvision => 'مخصّص الجمارك';

  @override
  String tindaCustomsProvisionBuyer(String a) {
    return 'فعّله $a في عرضه. يُقدَّر حسب الفئة ويُدفع له عند إيصال الجمارك؛ ويُستردّ الفرق لك أو يُطلب منك.';
  }

  @override
  String tindaCustomsProvisionTraveler(String a) {
    return 'مفعّل في عرضك: يدفعه $a ويُحوَّل إليك عند الإيصال.';
  }

  @override
  String get tindaCustomsReceipt => 'إيصال الجمارك';

  @override
  String get tindaCustomsSwitchSub =>
      'للبضاعة المعدّة للبيع يدفعه المرسل؛ ويُحوَّل إليك عند الإيصال.';

  @override
  String tindaDeclared(String a, String b) {
    return '$a · مصرّح $b';
  }

  @override
  String tindaDeliveryAt(String a) {
    return 'التوصيل في $a';
  }

  @override
  String tindaDepositBefore(String a, String b) {
    return 'الإيداع قبل $a · $b';
  }

  @override
  String tindaDepositInfo(String a) {
    return 'عند الإيداع، يزن $a طردك ويصوّره. ثم تتلقى المبلغ الدقيق للدفع في Pokou.';
  }

  @override
  String tindaDepositLine(String a, String b) {
    return 'الإيداع حتى $a · الوصول نحو $b';
  }

  @override
  String tindaDropBefore(String a) {
    return 'أودِع طردك قبل $a.';
  }

  @override
  String get tindaEnterRecipientCode => 'رمز المستلم';

  @override
  String tindaEscrowCarrier(String a) {
    return 'يحتفظ مزوّد الدفع بالمال ويدفعه لـ $a عند المغادرة. إن لم يغادر الطرد يُستردّ لك.';
  }

  @override
  String tindaEscrowTraveler(String a) {
    return 'يحتفظ مزوّد الدفع بالمال حتى إعطاء الرمز في $a، ثم يدفعه للمسافر.';
  }

  @override
  String get tindaEstimatedWeight => 'الوزن التقديري';

  @override
  String get tindaFillForm => 'املأ الحقول المطلوبة.';

  @override
  String get tindaFiltersSubtitle => 'التاريخ، الوزن، الناقل';

  @override
  String get tindaFiltersTitle => 'ابحث عن نقل';

  @override
  String get tindaFinalPriceHint =>
      'يعتمد السعر النهائي على الوزن عند الإيداع.';

  @override
  String get tindaFlightDate => 'تاريخ الرحلة';

  @override
  String tindaFlightLine(String a, String b) {
    return 'رحلة $a · $b متاحة';
  }

  @override
  String get tindaFlightNumber => 'رقم الرحلة';

  @override
  String get tindaFrom => 'المغادرة';

  @override
  String get tindaGoodsCategory => 'فئة البضاعة';

  @override
  String get tindaGoodsDeclare => 'بضاعة للبيع: أصرّح بها عند الوصول';

  @override
  String get tindaGoodsForSale => 'بضاعة للبيع: سيُصرَّح بها في الجمارك';

  @override
  String get tindaHandOver => 'تسليم';

  @override
  String tindaHandedTo(String a) {
    return 'سُلِّم الطرد إلى $a';
  }

  @override
  String tindaHandoverAt(String a) {
    return 'التسليم في $a';
  }

  @override
  String get tindaHandoverPlace => 'استلام الطرود';

  @override
  String get tindaHandoverPlaceHint => 'ماسي (91)';

  @override
  String get tindaHandoverUntil => 'حتى…';

  @override
  String tindaHandoverUntilDate(String a) {
    return 'حتى $a';
  }

  @override
  String tindaHeldUntilHandover(String a, String b) {
    return '$a · يحتفظ به مزوّد الدفع حتى التسليم · يدفعه $b';
  }

  @override
  String get tindaHonamDelivery => 'توصيل Honam إلى المنزل';

  @override
  String get tindaHonamDeliverySub => 'تُدفع عند الوصول حسب المسافة';

  @override
  String get tindaHowItWorks => 'كيف يعمل';

  @override
  String get tindaK1Body => 'لتسليم طرد لمسافر، يجب توثيق هويتك.';

  @override
  String get tindaK1R1 => 'يعرف المسافر من أنت';

  @override
  String get tindaK1R1Sub => 'اسم موثّق من Pokou، مثل اسمه';

  @override
  String get tindaK1R2 => 'يُفحص طردك أمامك';

  @override
  String get tindaK1R2Sub => 'يُفتح ويُوزن ويُصوَّر عند التسليم';

  @override
  String get tindaK1R3 => 'أموالك محمية';

  @override
  String get tindaK1R3Sub => 'يُدفع للمسافر فقط عند التسليم في الوصول';

  @override
  String get tindaK1Title => 'مخصّص للحسابات الموثّقة';

  @override
  String tindaK2bStep1(String a) {
    return 'يمسح $a رمزك';
  }

  @override
  String get tindaK2bStep1Sub => 'يُفتح حجزك على هاتفه';

  @override
  String get tindaK2bStep2 => 'يفتح طردك ويزنه أمامك';

  @override
  String get tindaK2bStep2Sub => 'صورة المحتوى تُحفظ في وضع الإثبات';

  @override
  String get tindaK2bStep3 => 'تدفع الوزن الدقيق في Pokou';

  @override
  String tindaK2bStep3Sub(String a) {
    return 'يحتفظ مزوّد الدفع بالمال حتى $a';
  }

  @override
  String tindaK2bStep4(String a, String b) {
    return 'يعطي $a رمزه لـ $b';
  }

  @override
  String tindaK2bStep4Sub(String a) {
    return 'يُدفع لـ $a في تلك اللحظة';
  }

  @override
  String get tindaK3Body =>
      'لنقل الطرود مقابل أجر، تحتاج إلى شارة Pokou certifié مسافر.';

  @override
  String get tindaK3R1 => 'يعرف عملاؤك من أنت';

  @override
  String get tindaK3R1Sub => 'الاسم والرحلة موثّقان في عرضك';

  @override
  String get tindaK3R2 => 'ترى كل طرد';

  @override
  String get tindaK3R2Sub => 'يُفتح ويُوزن أمامك قبل قبوله';

  @override
  String get tindaK3R3 => 'تُدفع عند التسليم';

  @override
  String get tindaK3R3Sub => 'ناقص عمولة 12٪ دون ضريبة ورسوم الدفع';

  @override
  String get tindaK3Title => 'بِع كيلوغراماتك';

  @override
  String get tindaK3bBody =>
      'لبيع كيلوغراماتك في شهر رحلتك. دون التزام ولا وثائق شركة.';

  @override
  String get tindaK3bR1 => 'الاسم والرحلة موثّقان';

  @override
  String get tindaK3bR1Sub => 'يظهران في عرض الكيلوغرامات';

  @override
  String get tindaK3bR2 => 'كيلوغراماتك على Tinda';

  @override
  String get tindaK3bR2Sub => 'مرئية للمشترين الموثّقين';

  @override
  String get tindaK3bR3 => 'دفع محمي';

  @override
  String get tindaK3bR3Sub => 'يُدفع عند التسليم بالرمز';

  @override
  String get tindaK3cBody =>
      'تُضاف إلى Pokou certifié في شهر رحلتك ثم تتوقف تلقائياً.';

  @override
  String get tindaK3cTitle => 'أضف شارة المسافر';

  @override
  String get tindaK4Info =>
      'تُدفع عندما يعطيك المستلم رمزه، ناقص عمولة 12٪ دون ضريبة (2,10 € حداً أدنى لكل طرد) وضريبتها ورسوم الدفع. إن لم تسافر يُستردّ لعملائك وتدفع رسوم Pokou قبل رحلتك القادمة.';

  @override
  String get tindaK7AdTitle => 'عنوان الإعلان';

  @override
  String get tindaK7Body =>
      'لا يقبل Assimé إعلانات الكيلوغرامات أو المساحة في الأمتعة. على Tinda يُفتح كل طرد ويُوزن أمامك وتُدفع عند التسليم.';

  @override
  String get tindaK7Cta => 'بيع كيلوغراماتي على Tinda';

  @override
  String get tindaK7Edit => 'تعديل إعلاني';

  @override
  String get tindaK7NewAd => 'إعلان جديد';

  @override
  String get tindaK7Subtitle => 'Assimé · إعلانات مبوّبة';

  @override
  String get tindaK7Title => 'الكيلوغرامات تُباع على Tinda';

  @override
  String get tindaKgHint => 'كغ';

  @override
  String get tindaKilosBetweenTravelers => 'بيع الكيلوغرامات بين المسافرين';

  @override
  String get tindaKilosSold => 'Tinda · كيلوغراماتك المباعة';

  @override
  String tindaKilosSummary(String a, String b, String c) {
    return '$a محجوزة من $b · $c للكغ';
  }

  @override
  String get tindaKilosToBook => 'الكيلوغرامات المطلوب حجزها';

  @override
  String get tindaKilosToSell => 'الكيلوغرامات للبيع';

  @override
  String get tindaLater => 'لاحقاً';

  @override
  String get tindaLoadFailed => 'تعذّر التحميل. تحقّق من اتصالك.';

  @override
  String get tindaMobileMoney => 'حساب Mobile Money';

  @override
  String get tindaMobileMoneySub => 'T-Money، Flooz، Orange Money، Wave…';

  @override
  String get tindaMyKilos => 'كيلوغراماتي';

  @override
  String get tindaMyParcels => 'طرودي';

  @override
  String get tindaNoForbidden => 'لا أغراض محظورة';

  @override
  String get tindaNoOffers => 'لا عروض على هذا المسار حالياً.';

  @override
  String get tindaNoParcels => 'لا طرود حالياً.';

  @override
  String get tindaNotCarrier => 'يربط Pokou بين الأطراف: ليس ناقلاً.';

  @override
  String get tindaOnArrival => 'عند الوصول';

  @override
  String get tindaOpenEach => 'أفتح كل طرد وأتحقّق منه قبل قبوله';

  @override
  String tindaPaidBy(String a) {
    return 'دفعه $a';
  }

  @override
  String get tindaPaidToYou => 'يُدفع لك';

  @override
  String tindaParcelFor(String a) {
    return 'طرد إلى $a';
  }

  @override
  String tindaParcelForName(String a) {
    return 'طرد لـ $a';
  }

  @override
  String tindaParcelOf(String a) {
    return 'طرد من $a';
  }

  @override
  String get tindaParcelWeight => 'وزن طردك';

  @override
  String get tindaPassengerName => 'الاسم على التذكرة';

  @override
  String get tindaPassengerNameHint => 'كما في بطاقة هويتك';

  @override
  String tindaPayCta(String a) {
    return 'ادفع $a';
  }

  @override
  String get tindaPayFailed => 'تعذّر فتح الدفع. حاول مرة أخرى.';

  @override
  String get tindaPayTitle => 'ادفع ثمن النقل';

  @override
  String get tindaPayWith => 'الدفع بواسطة';

  @override
  String tindaPayWithAppStore(String a) {
    return 'ادفع عبر App Store · $a';
  }

  @override
  String get tindaPaymentFees => 'رسوم الدفع';

  @override
  String tindaPayoutInfo(String a) {
    return 'تعتمد رسوم الدفع على الوسيلة التي اختارها $a. يحوّل لك مزوّد الدفع المبلغ.';
  }

  @override
  String get tindaPerKg => 'للكغ';

  @override
  String get tindaPerM3 => 'لكل م³';

  @override
  String tindaPhotoTaken(String a) {
    return 'التُقطت الصورة في $a';
  }

  @override
  String tindaPickupAgency(String a) {
    return 'الاستلام من وكالة $a';
  }

  @override
  String get tindaPickupShort => 'الاستلام من الوكالة';

  @override
  String get tindaPlane => 'طائرة';

  @override
  String get tindaPlaneDelay => '7 إلى 12 يوماً';

  @override
  String get tindaPlanePerKg => 'طائرة · السعر للكغ';

  @override
  String get tindaPledgeNoForbidden => 'لا يحتوي طردي على أغراض محظورة';

  @override
  String tindaPledgeOpen(String a) {
    return 'يبقى الطرد مفتوحاً حتى التسليم لـ $a';
  }

  @override
  String get tindaPlusSub => 'طرود إلى البلد';

  @override
  String get tindaPrice => 'السعر';

  @override
  String tindaPricePerKgHint(String a) {
    return '$a للكغ';
  }

  @override
  String tindaPricePerM3Hint(String a) {
    return '$a لكل م³';
  }

  @override
  String get tindaProAddLine => 'إضافة';

  @override
  String get tindaProAmountSent => 'أُرسل المبلغ إلى العميل.';

  @override
  String get tindaProArrivalAbout => 'الوصول نحو';

  @override
  String get tindaProArrivalAgency => 'وكالة الوصول';

  @override
  String get tindaProCapacity => 'السعة';

  @override
  String tindaProCardSub(String a) {
    return 'Pokou certifié Pro · نقل · $a';
  }

  @override
  String get tindaProClientMessage => 'رسالة إلى العملاء (اختيارية)';

  @override
  String get tindaProClientMessageHint => 'أقلعت الرحلة 23:40، والوصول يوم 29.';

  @override
  String get tindaProCommission => 'عمولة Pokou · 8٪ لكل طرد مدفوع';

  @override
  String get tindaProCommissionSub =>
      'دون رسوم الدفع · تُقتطع عند مغادرة الطرد';

  @override
  String get tindaProDeparture => 'المغادرة';

  @override
  String tindaProDepartureOf(String a) {
    return 'مغادرة $a';
  }

  @override
  String get tindaProDepositEnd => 'نهاية الإيداع';

  @override
  String get tindaProDepositPoint => 'نقطة الإيداع';

  @override
  String tindaProDepositedOf(int n, int m) {
    return '$n طرد · $m مودَعة';
  }

  @override
  String get tindaProLine => 'الخط';

  @override
  String get tindaProLines => 'الخطوط المخدومة';

  @override
  String get tindaProNewDeparture => 'مغادرة جديدة';

  @override
  String get tindaProNoBooking => 'لا حجوزات.';

  @override
  String get tindaProNoDeparture => 'لا مغادرات منشورة.';

  @override
  String get tindaProNoMoreCalls =>
      'لا مزيد من الاتصالات لمعرفة مكان الطرد: الجميع يرى المرحلة في Pokou.';

  @override
  String tindaProNotified(int n) {
    return 'تم إبلاغ $n عميل.';
  }

  @override
  String get tindaProOpenIntro =>
      'يُفتح Tinda Pro فقط مع مندوب Pokou، لشركات النقل المسجّلة. لا تظهر المساحة إلا في حسابك.';

  @override
  String get tindaProOpenTitle => 'فتح Tinda Pro';

  @override
  String get tindaProOpenedVerified => 'فُتح الطرد وتم التحقق من المحتوى';

  @override
  String tindaProPaidInPokou(String a) {
    return 'يدفعه $a في Pokou';
  }

  @override
  String tindaProParcelCode(String a) {
    return 'الطرد $a';
  }

  @override
  String get tindaProParcelPhoto => 'صورة الطرد (تُرسل إلى العميل)';

  @override
  String get tindaProParcelPhotoOk => 'صورة الطرد · أُرسلت إلى العميل';

  @override
  String tindaProParcelsCount(int n) {
    return '$n طرد';
  }

  @override
  String get tindaProPickParcel => 'امسح طرداً أو اختره للوزن.';

  @override
  String get tindaProPublish => 'نشر المغادرة';

  @override
  String tindaProReservedOf(String a, String b) {
    return '$a محجوزة من $b';
  }

  @override
  String get tindaProScan => 'مسح طرد';

  @override
  String tindaProScannedAt(String a) {
    return 'مُسح في نقطة إيداع $a';
  }

  @override
  String tindaProSendAmount(String a) {
    return 'إرسال المبلغ إلى $a';
  }

  @override
  String get tindaProSpace => 'مساحة Tinda Pro';

  @override
  String tindaProStageArrived(String a) {
    return 'وصل إلى $a';
  }

  @override
  String tindaProStageDeparted(String a) {
    return 'غادر $a';
  }

  @override
  String tindaProStageDepartedSub(String a) {
    return 'يُدفع ثمن الطرود لـ $a';
  }

  @override
  String get tindaProStageIntro =>
      'اختر المرحلة التي بلغتها المغادرة. يُبلَّغ جميع العملاء والمستلمين في الوقت نفسه.';

  @override
  String get tindaProStageReady => 'جاهز للاستلام من الوكالة';

  @override
  String get tindaProStageReadySub => 'يتلقى المستلمون رموزهم';

  @override
  String get tindaProUpdateDeparture => 'تحديث المغادرة';

  @override
  String get tindaProUpdateStatus => 'تحديث الحالة';

  @override
  String get tindaProValidateOpening => 'تأكيد الفتح';

  @override
  String get tindaProVolume => 'الحجم';

  @override
  String get tindaProVolumeHint => 'السعر لكل م³ من الحجم المقاس عند الإيداع.';

  @override
  String get tindaProVolumetric => 'الوزن الحجمي (كغ، اختياري)';

  @override
  String tindaProWarnClients(int n) {
    return 'إبلاغ العملاء الـ $n';
  }

  @override
  String get tindaProWeighingNow => 'الوزن جارٍ';

  @override
  String get tindaProWeightHint => 'الوزن الفعلي أو الحجمي، أيهما أعلى.';

  @override
  String get tindaProWithRep => 'مع مندوب Pokou الخاص بك';

  @override
  String tindaProWithRepName(String a) {
    return 'مع $a، مندوب Pokou الخاص بك';
  }

  @override
  String get tindaPublishKilos => 'نشر كيلوغراماتي';

  @override
  String get tindaPublished => 'كيلوغراماتك منشورة.';

  @override
  String tindaRate(String a) {
    return 'قيّم $a';
  }

  @override
  String tindaReceiptAmount(String a) {
    return 'مبلغ الإيصال ($a)';
  }

  @override
  String get tindaReceiptSent =>
      'أُرسل الإيصال: يُحوَّل إليك المخصّص بعد التحقق.';

  @override
  String get tindaReceived => 'لك';

  @override
  String get tindaRecipient => 'المستلم';

  @override
  String tindaRecipientAt(String a) {
    return 'المستلم في $a';
  }

  @override
  String tindaRecipientCode(String a) {
    return 'رمز التسليم: $a';
  }

  @override
  String get tindaRecipientCodeHint => 'أعطِه فقط عندما يكون الطرد بين يديك.';

  @override
  String tindaRecipientCodeSender(String a) {
    return 'أرسله إلى $a: يعطيه عند التسليم فقط.';
  }

  @override
  String get tindaRecipientFollows =>
      'يتابع المستلم الطرد في Pokou إن كان لديه حساب.';

  @override
  String get tindaRecipientName => 'اسم المستلم';

  @override
  String get tindaRecipientPhone => 'رقمه (اختياري)';

  @override
  String get tindaRefuseParcel => 'رفض الطرد';

  @override
  String get tindaRefusedAtDeposit => 'رُفض عند الإيداع';

  @override
  String get tindaRefusedAtHandover => 'رُفض عند التسليم';

  @override
  String tindaReservedKg(String a) {
    return 'محجوز: $a';
  }

  @override
  String tindaReviews(int n) {
    return '$n تقييم';
  }

  @override
  String get tindaScanManual => 'أو اكتب الرمز';

  @override
  String get tindaScanNoCamera => 'الكاميرا غير متاحة: اكتب الرمز.';

  @override
  String get tindaScanParcel => 'مسح طرد';

  @override
  String get tindaScanSubtitle => 'رمز TND أو TNK الخاص بالعميل';

  @override
  String get tindaScanTitle => 'مسح الرمز';

  @override
  String get tindaSeeBadge => 'عرض شارة المسافر';

  @override
  String get tindaSeeCertified => 'عرض Pokou certifié';

  @override
  String get tindaSeeMyParcels => 'عرض طرودي';

  @override
  String get tindaSeeOffers => 'عرض العروض';

  @override
  String get tindaSeePayout => 'عرض';

  @override
  String get tindaSeeTravelers => 'عرض المسافرين';

  @override
  String get tindaSeenAll => 'رأيت كل المحتوى';

  @override
  String get tindaSellMyKilos => 'بيع كيلوغراماتي';

  @override
  String get tindaSellPrompt => 'مسافر؟ بِع كيلوغراماتك';

  @override
  String get tindaSellPromptSub => 'مع شارة Pokou certifié مسافر';

  @override
  String get tindaSend => 'إرسال';

  @override
  String get tindaSendTicket => 'إرسال تذكرتي';

  @override
  String get tindaSent => 'المرسلة';

  @override
  String get tindaShowCodeDeposit => 'أظهر هذا الرمز عند الإيداع';

  @override
  String tindaShowCodeTraveler(String a) {
    return 'أظهر هذا الرمز لـ $a عند التسليم';
  }

  @override
  String get tindaSortBy => 'ترتيب حسب';

  @override
  String get tindaSortDate => 'تاريخ الرحلة';

  @override
  String get tindaSortPrice => 'السعر للكيلو';

  @override
  String get tindaSortRating => 'التقييم';

  @override
  String get tindaStArrived => 'وصل';

  @override
  String get tindaStCancelled => 'ملغى';

  @override
  String get tindaStCleared => 'تم التخليص الجمركي';

  @override
  String get tindaStContested => 'الوزن محل اعتراض';

  @override
  String get tindaStDelivered => 'سُلِّم بالرمز';

  @override
  String get tindaStDeparted => 'غادر';

  @override
  String get tindaStPaid => 'مدفوع';

  @override
  String get tindaStReady => 'جاهز للاستلام';

  @override
  String get tindaStRefunded => 'مُسترد';

  @override
  String get tindaStRefused => 'مرفوض';

  @override
  String get tindaStReserved => 'محجوز';

  @override
  String get tindaStWeighed => 'مودَع وموزون';

  @override
  String get tindaStartVerification => 'بدء التحقق';

  @override
  String get tindaStepActive => 'تُفعَّل شارتك';

  @override
  String get tindaStepActiveSub => 'لشهر الرحلة · لا شيء للدفع قبل الموافقة';

  @override
  String get tindaStepActiveSubCertified =>
      'لشهر الرحلة، إضافة إلى Pokou certifié';

  @override
  String get tindaStepId => 'بطاقة هويتك';

  @override
  String get tindaStepIdDone => 'موثّقة مسبقاً: لا شيء لإعادته';

  @override
  String get tindaStepIdSub => 'تتحقق منها Pokou، دون صورة ذاتية';

  @override
  String get tindaStepTicket => 'تذكرة طيرانك';

  @override
  String get tindaStepTicketSub => 'يُتحقّق من الاسم وتاريخ الرحلة';

  @override
  String get tindaSubtitle => 'أرسل طرداً إلى البلد';

  @override
  String get tindaSuspended => 'شارة المسافر معلّقة. راسل الدعم.';

  @override
  String get tindaSwap => 'تبديل';

  @override
  String get tindaTagTraveler => 'مسافر';

  @override
  String get tindaTagVerified => 'موثّق';

  @override
  String get tindaThanks => 'شكراً!';

  @override
  String get tindaTicketHint =>
      'يجب أن يطابق الاسم على التذكرة بطاقة هويتك. تصلح الشارة لشهر الرحلة.';

  @override
  String get tindaTicketPending => 'تذكرتك قيد التحقق. ستُبلَّغ فور الانتهاء.';

  @override
  String get tindaTicketPhoto => 'صورة أو لقطة شاشة لتذكرتك';

  @override
  String get tindaTicketPhotoOk => 'أُضيفت التذكرة';

  @override
  String tindaTicketRejected(String a) {
    return 'تعذّر التحقق من تذكرتك: $a';
  }

  @override
  String get tindaTicketSent => 'أُرسلت التذكرة: ستُبلَّغ فور التحقق منها.';

  @override
  String get tindaTo => 'الوصول';

  @override
  String tindaToDepositCount(int n) {
    return 'للإيداع · $n';
  }

  @override
  String get tindaToPay => 'للدفع';

  @override
  String tindaToPayCount(int n) {
    return 'للدفع · $n';
  }

  @override
  String tindaTrackInfo(String a) {
    return 'يتابع $a الطرد أيضاً ويتلقى رمز التسليم. تُبلَّغ بكل مرحلة في Pokou.';
  }

  @override
  String get tindaTravelerSubtitle => 'Tinda · مسافر';

  @override
  String get tindaTravelers => 'المسافرون';

  @override
  String tindaTravelersTitle(String a, String b) {
    return 'المسافرون · $a → $b';
  }

  @override
  String tindaTrips(int n) {
    return '$n رحلة';
  }

  @override
  String get tindaUnknownCode => 'رمز غير معروف لمغادراتك.';

  @override
  String get tindaUploadFailed => 'تعذّر إرسال الصورة. حاول مرة أخرى.';

  @override
  String get tindaValidate => 'تأكيد';

  @override
  String get tindaValueCap => '500 € كحد أقصى لكل طرد يُسلَّم لمسافر.';

  @override
  String get tindaValueCapError => 'أكثر من 500 €: استعن بناقل Tinda Pro.';

  @override
  String tindaValueHint(String a) {
    return 'القيمة المصرّح بها ($a)';
  }

  @override
  String get tindaWarned =>
      'تحذير: أُلغيت رحلة. إن تكرّر ذلك تُعلَّق شارة المسافر.';

  @override
  String get tindaWeighedAtDeposit => 'وُزن عند الإيداع';

  @override
  String get tindaWeighedAtHandover => 'يكفي التقدير؛ يُوزن الطرد عند التسليم.';

  @override
  String get tindaWeighedAtHandoverShort => 'وُزن عند التسليم';

  @override
  String get tindaWeight => 'الوزن';

  @override
  String get tindaWhatsLeft => 'ما تبقّى للقيام به';

  @override
  String get tindaWhoCarries => 'من ينقل؟';

  @override
  String get tindaWithCode => 'برمز التسليم';

  @override
  String get tindaWrite => 'مراسلة';

  @override
  String tindaWriteTo(String a) {
    return 'راسل $a';
  }

  @override
  String get tindaWrongCode => 'رمز غير صحيح.';

  @override
  String get tindaYourFlight => 'رحلتك';

  @override
  String livraisonAbsentInfo(String name) {
    return 'غائبة؟ ينتظر $name 10 دقائق ويتصل بك مرتين، ثم يعيد السلعة. يبقى الذهاب والإياب على حسابك.';
  }

  @override
  String livraisonAbsentRuleAssime(String shop, String buyer) {
    return 'بعد 10 دقائق ومكالمتين يمكنك المغادرة. يُدفع لك الذهاب والإياب، وتعود السلعة إلى $shop ويُعاد الباقي إلى $buyer.';
  }

  @override
  String get livraisonAbsentRuleColis =>
      'بعد 10 دقائق ومكالمتين، يمكنك المغادرة وإعادة الطرد: يُدفع لك ثمن الرحلة.';

  @override
  String get livraisonAccept => 'اقبل';

  @override
  String get livraisonAck =>
      'طردي لا يحتوي على أي شيء ممنوع، وسأغلّفه قبل وصول المندوب.';

  @override
  String livraisonAfterPickup(String km) {
    return '$km كم بعد الاستلام';
  }

  @override
  String get livraisonAgreedOnce =>
      'مرة واحدة لكل محادثة: تختار المشترية بعدها اللقاء أو التوصيل.';

  @override
  String livraisonAgreedPrice(String price) {
    return 'السعر المتفق عليه: $price';
  }

  @override
  String get livraisonAgreedSellerBoth => 'يمكن للمشترية لقاؤك أو طلب التوصيل.';

  @override
  String get livraisonAgreedSellerHand =>
      'التسليم يدًا بيد: فعّل هونام للتوصيل في إعلانك لعرض التوصيل.';

  @override
  String get livraisonAllGood => 'كل شيء مطابق';

  @override
  String get livraisonAllRidesCount => 'جميع الرحلات مجتمعة';

  @override
  String livraisonAlreadyPaid(String payer, String recipient) {
    return 'مدفوعة مسبقًا من $payer: المبلغ محجوز ويُدفع لك عندما يعطيك $recipient رمزه.';
  }

  @override
  String get livraisonAnswerIn30 => 'أجب خلال 30 ثانية';

  @override
  String get livraisonArrivedTitle => 'وصلت سلعتك';

  @override
  String livraisonArrivesIn(String name, int minutes) {
    return 'يصل $name خلال $minutes دقيقة تقريبًا';
  }

  @override
  String livraisonAskCode(String name) {
    return 'رمز التسليم من $name';
  }

  @override
  String get livraisonAskPickupCode => 'رمز الاستلام من البائعة';

  @override
  String get livraisonAssimeOrderTitle => 'اطلب توصيل السلعة';

  @override
  String get livraisonAssimeRefuseInfo =>
      'السلعة مختلفة عن الإعلان؟ ارفضها أمام المندوب: يُعاد إليك المبلغ ويدفع المتجر ثمن الرحلة.';

  @override
  String livraisonAssimeSecure(String shop) {
    return 'دفع آمن: يبقى المال محجوزًا لدى مزوّد الدفع المعتمد. يُدفع لـ$shop وللمندوب عندما تعطي رمزك بعد التحقق من السلعة.';
  }

  @override
  String get livraisonAtHome => 'عندك';

  @override
  String livraisonAtPickup(String name, String address) {
    return 'أنت عند $name في $address. تحقق قبل المغادرة: بعد استلام الطرد يصبح مسؤوليتك.';
  }

  @override
  String get livraisonBeforeLeaving => 'قبل المغادرة';

  @override
  String get livraisonCall => 'اتصل';

  @override
  String get livraisonCallDone => 'بلا رد';

  @override
  String livraisonCallN(int n) {
    return 'المكالمة $n';
  }

  @override
  String livraisonCallName(String name) {
    return 'اتصل بـ$name';
  }

  @override
  String get livraisonCallToDo => 'للإجراء';

  @override
  String get livraisonCancel => 'ألغِ الإرسال';

  @override
  String get livraisonCancelRequest => 'ألغِ الطلب';

  @override
  String livraisonCardAssime(String title) {
    return 'التوصيل · شراء من Assimé، $title';
  }

  @override
  String livraisonCardFor(String name) {
    return 'التوصيل · طرد إلى $name';
  }

  @override
  String livraisonCardFrom(String name) {
    return 'التوصيل · طرد من $name';
  }

  @override
  String get livraisonCheckCourier => 'أتحقق من اسم المندوب وصورته في Pokou.';

  @override
  String get livraisonChipAssime => 'هونام للتوصيل · شراء من Assimé';

  @override
  String livraisonChipColis(String size) {
    return 'هونام للتوصيل · طرد $size';
  }

  @override
  String get livraisonChoose => 'تأكيد';

  @override
  String get livraisonChosen => 'تم الاختيار';

  @override
  String get livraisonCodeOnlyInHand =>
      'لا تطلب الرمز إلا بعد تسليم الطرد يدًا بيد.';

  @override
  String get livraisonConfirmPosition => 'أكّد موقعي';

  @override
  String get livraisonConfirmPositionBody =>
      'أكّد مكانك ليجدك المندوب. هو وحده سيرى موقعك حتى التسليم.';

  @override
  String get livraisonContentHint => 'ملابس، كتب…';

  @override
  String get livraisonContinue => 'متابعة';

  @override
  String livraisonCourierAtDoor(String name) {
    return '$name أمام بابك';
  }

  @override
  String get livraisonCourierMayCheck => 'يمكن للمندوب أن يطلب رؤية المحتوى.';

  @override
  String get livraisonCourierMyRides => 'طرودي ومشترياتي الحالية';

  @override
  String livraisonCourierPaidOnCode(String amount) {
    return 'انتهت الرحلة: لك $amount يدفعها مزوّد الدفع.';
  }

  @override
  String livraisonCourierTypesSummary(int colis, int assime, String total) {
    return 'وصفات وطرود ومشتريات · هذا الشهر: $colis طرود، $assime مشتريات، $total';
  }

  @override
  String get livraisonCourierTypesTitle => 'الرحلات التي تقبلها';

  @override
  String get livraisonCourierVerified => 'مندوب موثّق';

  @override
  String livraisonCourseHeld(String amount, String name) {
    return 'الرحلة مدفوعة مسبقًا: $amount محجوزة لك، تُدفع عندما يعطيك $name رمزه.';
  }

  @override
  String get livraisonCourseLabel => 'الرحلة';

  @override
  String livraisonCourseTier(int from, int to) {
    return 'الرحلة · شريحة $from إلى $to كم';
  }

  @override
  String get livraisonCreditRule => 'رصيد واحد لكل رحلة، واثنان لما بعد 10 كم.';

  @override
  String livraisonCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أرصدة',
      one: 'رصيد واحد',
    );
    return '$_temp0';
  }

  @override
  String get livraisonDeclareAbsent => 'صرّح بالغياب';

  @override
  String livraisonDeclareAbsentIn(String time) {
    return 'صرّح بالغياب · خلال $time';
  }

  @override
  String get livraisonDeliverIt => 'اطلب التوصيل';

  @override
  String get livraisonDeliveredTitle => 'تم تسليم الطرد';

  @override
  String livraisonDeliveredTo(String name) {
    return 'تم تسليم الطرد إلى $name';
  }

  @override
  String livraisonDeliveryTo(String name) {
    return 'التسليم إلى $name';
  }

  @override
  String livraisonDropoffLine(String name) {
    return 'التسليم: $name';
  }

  @override
  String livraisonEarningsByType(int pharmacy, int colis, int assime) {
    return '$pharmacy وصفات · $colis طرود · $assime مشتريات';
  }

  @override
  String get livraisonEndCancelled =>
      'أُلغي الإرسال. إذا كنت قد دفعت، يُعاد إليك المبلغ.';

  @override
  String get livraisonEndRefusedDelivery =>
      'رُفضت السلعة: تعود إلى المتجر ويُعاد المبلغ للمشترية.';

  @override
  String get livraisonEndRefusedPickup =>
      'رفض المندوب الطرد عند الاستلام. يُعاد إليك المال المحجوز.';

  @override
  String get livraisonEndReturned =>
      'كان المستلم غائبًا: تعود السلعة إلى نقطة الاستلام ويُعاد الباقي.';

  @override
  String livraisonEtaMinutes(int minutes) {
    return 'الوصول خلال $minutes دقيقة';
  }

  @override
  String get livraisonForYouTitle => 'طرد لك';

  @override
  String get livraisonForbiddenIntro =>
      'يمكن للمندوب طلب رؤية المحتوى ورفض الطرد. الرفض بسبب محتوى ممنوع يُحتسب بلاغًا.';

  @override
  String get livraisonForbiddenTitle => 'ما لا نوصله';

  @override
  String livraisonFromYou(String km) {
    return 'على بعد $km كم منك';
  }

  @override
  String get livraisonGiveCodeNow => 'أعطِ الآن رمزك للمندوب.';

  @override
  String get livraisonGiveCodeOnlyInHand =>
      'أعطِ هذا الرمز فقط عندما يكون الطرد بين يديك.';

  @override
  String get livraisonGivesCodeInHand => 'يعطيه للمندوب والطرد في يده';

  @override
  String get livraisonHandOnly => 'يدًا بيد فقط';

  @override
  String get livraisonHandOnlySub => 'لقاء في مكان عام';

  @override
  String get livraisonHandOrDelivery => 'يدًا بيد أو عبر هونام للتوصيل';

  @override
  String get livraisonHandOrDeliverySub => 'يمكن للمشتري طلب التوصيل على نفقته';

  @override
  String get livraisonHowWasIt => 'كيف كانت الرحلة؟';

  @override
  String get livraisonIncidentBehaviour => 'سلوك المندوب';

  @override
  String get livraisonIncidentDamaged => 'طرد تالف';

  @override
  String get livraisonIncidentLate => 'تأخير كبير';

  @override
  String get livraisonIncidentNotDelivered => 'لم يُسلَّم الطرد';

  @override
  String get livraisonIncidentOther => 'أخرى';

  @override
  String get livraisonIncidentSent => 'شكرًا: يتولى دعم Pokou الأمر.';

  @override
  String livraisonItemLine(String shop) {
    return 'السلعة، $shop';
  }

  @override
  String get livraisonItemReady => 'السلعة جاهزة';

  @override
  String get livraisonKindAssime => 'شراء من Assimé';

  @override
  String livraisonKindColis(String size) {
    return 'طرد $size';
  }

  @override
  String livraisonKm(String km) {
    return '$km كم';
  }

  @override
  String get livraisonLandmarkHint =>
      'علامة مميزة: البوابة الزرقاء مقابل الكشك';

  @override
  String get livraisonLargeLine => 'طرد كبير';

  @override
  String get livraisonLocating => 'جارٍ تحديد موقعك…';

  @override
  String get livraisonMedicineTitle => 'لا أدوية';

  @override
  String get livraisonMedicineWarning =>
      'الأدوية: استخدم هونام صيدلية. هونام للتوصيل لا ينقل الأدوية.';

  @override
  String get livraisonMeet => 'نلتقي';

  @override
  String get livraisonMeetInfo => 'يدًا بيد لا يتغير شيء: تلتقيان دون عمولة.';

  @override
  String get livraisonMonthEarnings => 'أرباح الشهر';

  @override
  String get livraisonMyPosition => 'موقعي';

  @override
  String get livraisonName => 'هونام للتوصيل';

  @override
  String get livraisonNewAssimeRide => 'رحلة جديدة · شراء من Assimé';

  @override
  String get livraisonNewColisRide => 'رحلة جديدة · طرد';

  @override
  String get livraisonNewRide => 'رحلة جديدة';

  @override
  String get livraisonNoAnimals => 'الحيوانات الحية';

  @override
  String livraisonNoAnswerTitle(String name) {
    return '$name لا يجيب';
  }

  @override
  String get livraisonNoCourier =>
      'لم يقبل أحد خلال 10 دقائق. أعد المحاولة أو ألغِ مجانًا: سيُعاد إليك المبلغ.';

  @override
  String get livraisonNoFood => 'الوجبات والمنتجات الطازجة';

  @override
  String get livraisonNoFoodSub => 'ليست في هذه المرحلة الأولى';

  @override
  String get livraisonNoGas => 'الغاز والمواد القابلة للاشتعال';

  @override
  String get livraisonNoGasSub => 'قوارير الغاز والوقود';

  @override
  String get livraisonNoIllegal => 'كل ما يمنعه القانون';

  @override
  String get livraisonNoIllegalSub => 'المسروقات والمقلدات والمحتوى للبالغين';

  @override
  String get livraisonNoMedicines => 'الأدوية';

  @override
  String get livraisonNoMedicinesSub => 'فقط عبر هونام صيدلية وبوصفة طبية';

  @override
  String get livraisonNoPosition => 'الموقع غير متاح: اسمح بتحديد الموقع';

  @override
  String get livraisonNoValuables => 'النقود والمجوهرات والوثائق الرسمية';

  @override
  String get livraisonNoValuablesSub => 'Pokou لا يؤمّن محتوى الطرود';

  @override
  String get livraisonNoWeapons => 'الأسلحة والمخدرات والمواد الخطرة';

  @override
  String get livraisonNoWeaponsSub => 'الغاز والوقود والمواد القابلة للاشتعال';

  @override
  String get livraisonNothingForbidden =>
      'لا شيء ممنوع. عند الشك، اطلب رؤية المحتوى.';

  @override
  String livraisonOfferTier(int from, int to, int credits) {
    String _temp0 = intl.Intl.pluralLogic(
      credits,
      locale: localeName,
      other: '$credits أرصدة',
      one: 'رصيد واحد',
    );
    return 'شريحة $from إلى $to كم · $_temp0 من باقتك';
  }

  @override
  String get livraisonOpenAndCheck => 'افتح الطرد أمامه وتحقق من السلعة.';

  @override
  String get livraisonOpenMaps => 'افتح في الخرائط';

  @override
  String get livraisonOtherAddress => 'اختر عنوانًا آخر';

  @override
  String get livraisonOtherAddressHelp =>
      'يأتي المندوب إلى موقعك الحالي؛ حدّد العنوان هنا.';

  @override
  String livraisonPackLine(String pack, int left, int total) {
    return 'باقة $pack: $left من $total أرصدة';
  }

  @override
  String livraisonPackedWithName(String name) {
    return 'لقد غلّفتها واسم $name عليها.';
  }

  @override
  String get livraisonPaidChip => 'تم دفع التوصيل · عرض';

  @override
  String get livraisonPaidHeld => 'تم الدفع: المال محجوز حتى الرمز';

  @override
  String get livraisonPaidTitle => 'تم دفع التوصيل';

  @override
  String livraisonPaidTo(String name) {
    return 'دُفعت إلى $name عند تقديم الرمز';
  }

  @override
  String get livraisonPaidToCourierOnCode => 'يُدفع للمندوب عند تقديم الرمز';

  @override
  String livraisonParcelFor(String name) {
    return 'طرد إلى $name';
  }

  @override
  String get livraisonParcelTitle => 'طردك';

  @override
  String get livraisonPass => 'تخطَّ';

  @override
  String livraisonPayAmount(String amount) {
    return 'ادفع $amount';
  }

  @override
  String get livraisonPayCard => 'بطاقة بنكية';

  @override
  String get livraisonPayMobileMoney => 'حساب Mobile Money';

  @override
  String get livraisonPayMobileMoneySub => 'Flooz وT-Money وMoov Africa…';

  @override
  String get livraisonPayerMe => 'أنا، الآن';

  @override
  String livraisonPayerRecipient(String name) {
    return '$name، قبل انطلاق المندوب';
  }

  @override
  String get livraisonPayerRecipientSub => 'يتلقى طلب دفع';

  @override
  String get livraisonPickedUp => 'تم استلام الطرد';

  @override
  String livraisonPickupAt(String name) {
    return 'الاستلام عند $name';
  }

  @override
  String get livraisonPickupCode => 'رمز الاستلام، أعطه للمندوب';

  @override
  String get livraisonPickupCodeSub =>
      'يدخله عند أخذ السلعة: لديك دليل على استلامه لها.';

  @override
  String get livraisonPickupLandmark => 'علامة الاستلام';

  @override
  String get livraisonPickupLandmarkSub => 'يراها المندوب فقط';

  @override
  String livraisonPickupLine(String name) {
    return 'الاستلام: $name';
  }

  @override
  String get livraisonPokouContact => 'جهة اتصال أخرى على Pokou';

  @override
  String get livraisonPositionConfirmed =>
      'لقد أكدت عنوان التسليم. لا يرى موقعك إلا المندوب حتى التسليم.';

  @override
  String get livraisonPositionRecorded => 'أنت أمام بابه؛ تم تسجيل موقعك.';

  @override
  String get livraisonProblem => 'مشكلة في هذا الطرد؟';

  @override
  String livraisonRatingNote(String name) {
    return 'يبقى التقييم مجهولًا بالنسبة لـ$name. ثلاثة إخفاقات في التوصيل توقف المندوب، كما في هونام صيدلية.';
  }

  @override
  String livraisonReceives(String name) {
    return 'يتلقى $name';
  }

  @override
  String get livraisonRecipientConfirms => 'يؤكد موقعه';

  @override
  String livraisonRecipientHasCode(String name) {
    return 'لدى $name رمز التسليم';
  }

  @override
  String livraisonRecipientInfo(String name) {
    return 'يتلقى $name رسالة: يؤكد مكانه ويحتفظ برمز التسليم. بدون Pokou يتلقى رسالة نصية.';
  }

  @override
  String get livraisonRecipientName => 'اسم المستلم';

  @override
  String livraisonRecipientNoAnswer(String name) {
    return '$name لا يجيب';
  }

  @override
  String get livraisonRecipientPhone => 'رقم المستلم';

  @override
  String get livraisonRefuseForbidden => 'محتوى ممنوع';

  @override
  String get livraisonRefuseItem => 'ارفض السلعة';

  @override
  String get livraisonRefuseItemBody =>
      'تعود السلعة إلى المتجر مع المندوب. يُعاد إليك المبلغ ويدفع المتجر ثمن الرحلة.';

  @override
  String get livraisonRefuseNotShown => 'رفض إظهار المحتوى';

  @override
  String get livraisonRefusePackaging => 'سيئ التغليف';

  @override
  String get livraisonRefuseParcel => 'ارفض الطرد';

  @override
  String get livraisonRefuseParcelBody =>
      'كبير جدًا أو سيئ التغليف أو محتوى ممنوع أو رفض إظهار المحتوى. لا يُحتسب الرفض إخفاقًا عليك.';

  @override
  String get livraisonRefuseTooBig => 'كبير جدًا على الدراجة';

  @override
  String get livraisonRefuseWithReason => 'ارفض مع ذكر السبب';

  @override
  String get livraisonRelayedCallNote =>
      'مكالمة عبر Pokou: يبقى رقمك مخفيًا. لم يعد موقعك مشتركًا منذ الاستلام.';

  @override
  String get livraisonRemiseHandNote =>
      'يدًا بيد لا يتغير شيء: لا عمولة، ويدفع المشتري عند رؤية السلعة.';

  @override
  String get livraisonRemiseSaved => 'تم حفظ طريقة التسليم';

  @override
  String get livraisonRemiseSecure =>
      'مع هونام للتوصيل يدفع المشتري عند الطلب. يبقى المال محجوزًا لدى مزوّد الدفع المعتمد ويُدفع لك بمجرد أن يعطي رمزه، ناقص عمولة Pokou 10% ورسوم الدفع.';

  @override
  String get livraisonRemiseSub => 'يدًا بيد، أو أيضًا عبر هونام للتوصيل';

  @override
  String get livraisonRemiseTitle => 'تسليم السلعة';

  @override
  String get livraisonReportProblem => 'أبلغ عن مشكلة';

  @override
  String get livraisonRetry => 'أعد المحاولة';

  @override
  String livraisonReturnBody(String name) {
    return 'أعد السلعة إلى $name. يُدفع لك الذهاب والإياب.';
  }

  @override
  String get livraisonReturnTitle => 'إرجاع السلعة';

  @override
  String get livraisonReturnedButton => 'تمت إعادة السلعة';

  @override
  String get livraisonRidesYouAccept => 'الرحلات التي تقبلها';

  @override
  String get livraisonSave => 'حفظ';

  @override
  String get livraisonSearchingBody =>
      'تُعرض الرحلة أولًا على الأقرب، ولديه 30 ثانية للرد.';

  @override
  String get livraisonSearchingHead => 'نبحث عن مندوب';

  @override
  String get livraisonSearchingTitle => 'جارٍ البحث';

  @override
  String livraisonSecureNotice(String name) {
    return 'دفع آمن: يبقى المال محجوزًا لدى مزوّد الدفع المعتمد. يُدفع للمندوب عندما يعطي $name رمزه؛ وإلا يُعاد إليك المبلغ.';
  }

  @override
  String get livraisonSecurePayment => 'دفع آمن';

  @override
  String get livraisonSeeDelivery => 'عرض التوصيل';

  @override
  String livraisonSellerHeld(
    String buyer,
    String held,
    String receives,
    String commission,
    String fees,
  ) {
    return 'دفعت $buyer. $held محجوزة لك: تتلقى $receives بمجرد أن تعطي رمزها (السعر ناقص عمولة 10%، $commission، و$fees رسوم دفع).';
  }

  @override
  String get livraisonSendRating => 'أرسل التقييم';

  @override
  String get livraisonSendTitle => 'أرسل طردًا';

  @override
  String livraisonSendsYou(String name, String size) {
    return 'يرسل لك $name طردًا $size';
  }

  @override
  String get livraisonServiceFee => 'رسوم الخدمة';

  @override
  String get livraisonSetAgreedPrice => 'حدّد السعر المتفق عليه';

  @override
  String get livraisonSizeLarge => 'كبير';

  @override
  String get livraisonSizeLargeSub => 'كرتونة تتسع على الدراجة النارية';

  @override
  String get livraisonSizeLargeTitle => 'كبير';

  @override
  String livraisonSizeMatches(String size) {
    return 'الحجم مطابق: طرد $size، يتسع على الدراجة.';
  }

  @override
  String get livraisonSizeMedium => 'متوسط';

  @override
  String get livraisonSizeMediumSub => 'حقيبة أو علبة أحذية';

  @override
  String get livraisonSizeMediumTitle => 'متوسط';

  @override
  String get livraisonSizeSmall => 'صغير';

  @override
  String get livraisonSizeSmallSub => 'يتسع في يد واحدة: ظرف، هاتف، مفاتيح';

  @override
  String get livraisonSizeSmallTitle => 'صغير';

  @override
  String get livraisonStAssigned => 'المندوب في الطريق';

  @override
  String get livraisonStAwaitingPayment => 'بانتظار الدفع';

  @override
  String get livraisonStAwaitingRecipient => 'موقع المستلم';

  @override
  String get livraisonStCancelled => 'أُلغي';

  @override
  String get livraisonStDelivered => 'تم التسليم';

  @override
  String get livraisonStPickedUp => 'في الطريق';

  @override
  String get livraisonStRefusedDelivery => 'رُفضت السلعة';

  @override
  String get livraisonStRefusedPickup => 'رُفض عند الاستلام';

  @override
  String get livraisonStReturned => 'أُعيد إلى نقطة الاستلام';

  @override
  String get livraisonStReturning => 'جارٍ الإرجاع';

  @override
  String get livraisonStSearching => 'البحث عن مندوب';

  @override
  String livraisonStepOf(int step, int total) {
    return 'هونام للتوصيل · الخطوة $step من $total';
  }

  @override
  String get livraisonStepParcel => 'الطرد';

  @override
  String get livraisonStepPayment => 'الدفع';

  @override
  String get livraisonStepRoute => 'المسار';

  @override
  String get livraisonSummaryTitle => 'الملخص';

  @override
  String get livraisonTenMinutes =>
      'إذا لم يقبل أحد خلال 10 دقائق، يمكنك إعادة المحاولة أو الإلغاء مجانًا.';

  @override
  String get livraisonTileDelivery => 'التوصيل';

  @override
  String get livraisonTileDeliverySub => 'أرسل طردًا';

  @override
  String get livraisonTilePharmacy => 'الصيدلية';

  @override
  String get livraisonTilePharmacySub => 'أرسل وصفة طبية';

  @override
  String get livraisonTotal => 'المجموع';

  @override
  String get livraisonTrackDelivered => 'تم التسليم';

  @override
  String get livraisonTrackOnTheWay => 'في الطريق';

  @override
  String get livraisonTrackPaid => 'مدفوع';

  @override
  String get livraisonTrackPicked => 'تم الاستلام';

  @override
  String get livraisonTypeAssime => 'هونام للتوصيل · مشتريات Assimé';

  @override
  String get livraisonTypeAssimeSub => 'مدفوعة مسبقًا، تُصرف عند تقديم الرمز';

  @override
  String get livraisonTypeColis => 'هونام للتوصيل · طرود';

  @override
  String get livraisonTypeColisSub => 'بين شخصين في مدينتك';

  @override
  String get livraisonTypeNumber => 'أدخل رقمًا';

  @override
  String get livraisonTypePharmacy => 'هونام صيدلية';

  @override
  String get livraisonTypePharmacySub => 'الوصفات، تُعرض دائمًا أولًا';

  @override
  String get livraisonUnderstood => 'فهمت';

  @override
  String get livraisonValidateCode => 'تحقق من الرمز';

  @override
  String get livraisonValuablesNote =>
      'للأشياء الثمينة، سلّمها بنفسك: Pokou ينظم النقل لكنه لا يؤمّن المحتوى.';

  @override
  String livraisonWaitingPositionPokou(String name) {
    return 'تلقى $name رسالة: يُحدَّد السعر بمجرد أن يؤكد مكانه.';
  }

  @override
  String livraisonWaitingPositionSms(String name) {
    return 'تلقى $name رسالة نصية برابط: يُحدَّد السعر بمجرد أن يؤكد مكانه.';
  }

  @override
  String get livraisonWhatInside => 'ما بداخله';

  @override
  String get livraisonWherePickup => 'من أين يُستلم الطرد؟';

  @override
  String get livraisonWhichSize => 'ما الحجم؟';

  @override
  String get livraisonWhoPays => 'من يدفع؟';

  @override
  String get livraisonWhoReceives => 'لمن يُسلَّم؟';

  @override
  String get livraisonYourCodeIfOk => 'رمزك، أعطه إذا كان كل شيء مطابقًا';

  @override
  String get djembeTitle => 'دجيمبي';

  @override
  String get djembeSubtitle => 'عروض، حفلات، مهرجانات';

  @override
  String get djembeFromPosition => 'حسب موقعك';

  @override
  String get djembeChange => 'تغيير';

  @override
  String get djembeAllCities => 'كل المدن';

  @override
  String get djembeSearchHint => 'فنان، مكان، عرض';

  @override
  String get djembeThisWeek => 'هذا الأسبوع';

  @override
  String get djembeCatConcert => 'حفلات';

  @override
  String get djembeCatHumour => 'كوميديا';

  @override
  String get djembeCatTheatre => 'مسرح';

  @override
  String get djembeCatFestival => 'مهرجانات';

  @override
  String get djembeCatOther => 'أخرى';

  @override
  String djembeFrom(String amount) {
    return 'ابتداءً من $amount';
  }

  @override
  String get djembeFreeBooking => 'مجاني، بالحجز';

  @override
  String get djembeOrganizersCertified => 'كل منظم حساب Pokou معتمد Pro.';

  @override
  String get djembeEmpty => 'لا توجد عروض حالياً';

  @override
  String get djembeEmptyBody => 'ستظهر هنا عروض مدينتك.';

  @override
  String get djembeMyTickets => 'تذاكري';

  @override
  String get djembeYourTickets => 'تذاكرك';

  @override
  String get djembeCertifiedPro => 'Pokou معتمد Pro';

  @override
  String get djembeTicketCount => 'عدد التذاكر';

  @override
  String get djembePriceIsPaid =>
      'السعر المعروض هو السعر المدفوع، دون رسوم إضافية.';

  @override
  String djembeBuyCta(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تذاكر',
      one: 'تذكرة واحدة',
    );
    return '$_temp0 · $amount';
  }

  @override
  String get djembeSoldOut => 'نفدت';

  @override
  String get djembeSalesClosed => 'شباك التذاكر مغلق';

  @override
  String djembePostponed(String date) {
    return 'مؤجل إلى $date';
  }

  @override
  String get djembeCancelled => 'أُلغي العرض';

  @override
  String djembeRemaining(int count) {
    return '$count مقاعد';
  }

  @override
  String get djembePayTitle => 'ادفع ثمن تذاكرك';

  @override
  String get djembeToPay => 'المبلغ المستحق';

  @override
  String get djembeForWhom => 'لمن؟';

  @override
  String get djembeForMe => 'لي';

  @override
  String get djembeForMeHint => 'تصل التذاكر إلى تذاكري';

  @override
  String get djembeGift => 'إهداء لشخص قريب';

  @override
  String get djembeGiftHint => 'يتلقى التذاكر في Pokou باسمه';

  @override
  String get djembeChooseContact => 'اختر الشخص';

  @override
  String get djembePayWith => 'الدفع عبر';

  @override
  String get djembeMobileMoney => 'حساب Mobile Money';

  @override
  String get djembeMobileMoneyHint => 'الحساب المرتبط بملفك';

  @override
  String get djembeCard => 'بطاقة بنكية';

  @override
  String get djembeCardHint => 'من الخارج أيضاً';

  @override
  String get djembeEscrowNote =>
      'يحتفظ مزود الدفع بالمال حتى العرض. إذا أُلغي، تُستردّ أموالك كاملة.';

  @override
  String djembePayCta(String amount) {
    return 'ادفع $amount';
  }

  @override
  String get djembeBookCta => 'احجز';

  @override
  String get djembeBooked => 'تم حجز التذاكر: إنها في تذاكري.';

  @override
  String get djembePaymentPending => 'الدفع جارٍ. تصل تذاكرك فور تأكيده.';

  @override
  String djembeTicketOf(int seq, int count, String category) {
    return 'التذكرة $seq من $count · $category';
  }

  @override
  String get djembeCodeChanges => 'يتغير الرمز كل 30 ثانية';

  @override
  String djembeDoors(String date, String time) {
    return '$date · الأبواب عند $time';
  }

  @override
  String get djembeScreenshotNote =>
      'لقطة الشاشة لا تصلح عند الدخول: الرمز صالح داخل Pokou فقط.';

  @override
  String get djembeGiveTicket => 'أعطِ هذه التذكرة لجهة اتصال';

  @override
  String get djembeGiveHint =>
      'يتلقاها باسمه مجاناً؛ إعادة البيع خارج Pokou ممنوعة';

  @override
  String get djembeGiven => 'تم إعطاء التذكرة.';

  @override
  String get djembeReceivedFrom => 'تذكرة مُهداة';

  @override
  String get djembeTicketUsed => 'تذكرة مستخدمة';

  @override
  String get djembeTicketCancelled => 'أُلغيت التذكرة: تُستردّ أموالك';

  @override
  String get djembeNoTickets => 'لا توجد تذاكر';

  @override
  String get djembeNoTicketsBody => 'ستظهر تذاكرك هنا، حتى دون شبكة.';

  @override
  String get djembeRequestRefund => 'اطلب الاسترداد';

  @override
  String get djembeRefundRequested => 'تم طلب الاسترداد.';

  @override
  String get djembeOrganizerSpace => 'مساحة المنظم · دجيمبي';

  @override
  String get djembeOrganizerOpened =>
      'Pokou معتمد Pro · مساحة فتحها مندوبك التجاري';

  @override
  String djembeSold(int count) {
    return '$count تذاكر مباعة';
  }

  @override
  String djembeOutOf(int count) {
    return 'من $count';
  }

  @override
  String get djembeSales => 'المبيعات';

  @override
  String get djembeCommission => 'عمولة Pokou 8٪';

  @override
  String get djembePaymentFees => 'رسوم الدفع';

  @override
  String get djembePaidAfter => 'يُدفع بعد العرض';

  @override
  String get djembePayoutNote =>
      'يدفع لك مزود الدفع المبلغ بعد 48 ساعة من العرض. إذا ألغيته، يُستردّ لكل مشترٍ ماله كاملاً، وتبقى مديناً بنسبة 8٪ ورسوم الاسترداد.';

  @override
  String djembeFirstYear(String date) {
    return 'حتى $date: العمولة فقط. بعدها، Pokou معتمد Pro في الأشهر التي يكون فيها شباك التذاكر مفتوحاً.';
  }

  @override
  String djembeOwed(String amount) {
    return 'أنت مدين بـ $amount بعد إلغاء: لا شباك تذاكر جديد قبل التسديد.';
  }

  @override
  String get djembeCreateShow => 'إنشاء عرض';

  @override
  String get djembeShare => 'مشاركة';

  @override
  String get djembeControlEntries => 'مراقبة الدخول';

  @override
  String get djembeCancelShow => 'إلغاء العرض';

  @override
  String get djembeCancelReason => 'لماذا تلغي؟';

  @override
  String get djembeConfirm => 'تأكيد';

  @override
  String get djembeNoShowsYet => 'لا عروض: أنشئ الأول.';

  @override
  String get djembeFieldTitle => 'عنوان العرض';

  @override
  String get djembeFieldArtist => 'الفنان';

  @override
  String get djembeFieldVenue => 'المكان';

  @override
  String get djembeFieldCity => 'المدينة';

  @override
  String get djembeFieldDate => 'التاريخ والوقت';

  @override
  String get djembeFieldType => 'النوع';

  @override
  String get djembeFieldCategory => 'الفئة (عادي، VIP…)';

  @override
  String get djembeFieldPrice => 'السعر بالفرنك (0 = مجاني)';

  @override
  String get djembeFieldCapacity => 'المقاعد';

  @override
  String get djembeAddCategory => 'إضافة فئة';

  @override
  String get djembeOpenBoxOffice => 'افتح شباك التذاكر';

  @override
  String get djembeFillAll =>
      'املأ العنوان والمكان والمدينة والتاريخ وفئة واحدة على الأقل.';

  @override
  String get djembeFreeCommission => 'مجاني بالحجز: بلا عمولة.';

  @override
  String get djembeControlTitle => 'مراقبة الدخول';

  @override
  String get djembeGateDefault => 'البوابة 1';

  @override
  String get djembeAimCode => 'صوّب نحو رمز التذكرة';

  @override
  String get djembeValid => 'تذكرة صالحة';

  @override
  String get djembeAlreadyUsed => 'تذكرة مستخدمة سابقاً';

  @override
  String djembeAlreadyUsedAt(String time, String gate) {
    return 'مرفوض، دخل الساعة $time عبر $gate';
  }

  @override
  String get djembeInvalid => 'رمز مرفوض';

  @override
  String get djembeInvalidHint =>
      'لقطة شاشة، أو عرض آخر، أو تذكرة أُعطيت في الأثناء.';

  @override
  String get djembeEntries => 'الدخول';

  @override
  String djembeEntriesCount(int entered, int total) {
    return '$entered من $total';
  }

  @override
  String get djembeOfflineNote =>
      'يعمل أيضاً دون شبكة: تُحمَّل قائمة التذاكر قبل فتح الأبواب.';

  @override
  String get djembeLoadList => 'تحميل قائمة التذاكر';

  @override
  String get djembeListNotYet =>
      'تُحمَّل القائمة ابتداءً من 24 ساعة قبل العرض.';

  @override
  String djembePendingSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عمليات دخول للإرسال',
      one: 'دخول واحد للإرسال',
    );
    return '$_temp0';
  }

  @override
  String get djembeSyncNow => 'إرسال';

  @override
  String djembeEntryValidated(String time) {
    return '$time · دخول مقبول';
  }

  @override
  String djembeEntryRefused(String time) {
    return '$time · مرفوض';
  }

  @override
  String get djembeTypeCode => 'أدخل الرمز';

  @override
  String get djembeOrganizerEntry => 'مساحة المنظم';

  @override
  String get djembeOrganizerEntryHint => 'المبيعات والدفع ومراقبة الدخول';

  @override
  String get djembeNoContacts => 'لا جهات اتصال Pokou في دفترك.';

  @override
  String get groceryTitle => 'Grocery';

  @override
  String get grocerySubtitle => 'مشترياتك، يوصلها Win Pokou';

  @override
  String get groceryStep1 => 'أرسل قائمتك إلى المتجر';

  @override
  String get groceryStep1b => 'مكتوبة أو صورة أو رسالة صوتية';

  @override
  String get groceryStep2 => 'يرد عليك بالمبلغ';

  @override
  String get groceryStep2b => 'وما ينقص، أو بديلاً';

  @override
  String get groceryStep3 => 'تدفع في Pokou';

  @override
  String get groceryStep3b => 'حساب Mobile Money أو بطاقة';

  @override
  String get groceryStep4 => 'يوصل ساعي Win Pokou';

  @override
  String get groceryStep4b => 'إليك أو إلى شخص قريب';

  @override
  String get groceryStores => 'المتاجر الشريكة';

  @override
  String groceryStoresIn(String city) {
    return 'المتاجر الشريكة في $city';
  }

  @override
  String groceryRespondsIn(String area, int minutes) {
    return '$area · يرد خلال $minutes د';
  }

  @override
  String get groceryMyList => 'قائمتي';

  @override
  String get groceryNoCatalog =>
      'لا كتالوج: المتجر يخبرك بما لديه وبأي سعر. Pokou لا يلمس مشترياتك، بل يتولى التوصيل.';

  @override
  String get groceryNoStores => 'لا متجر شريك هنا حالياً';

  @override
  String get groceryMyOrders => 'مشترياتي';

  @override
  String get groceryNoOrders => 'لا طلبات';

  @override
  String get groceryYourList => 'قائمتك';

  @override
  String groceryFor(String name) {
    return 'لـ $name';
  }

  @override
  String get groceryListHint => 'أرز معطر 5 كغ\nزيت نباتي 1 ل × 2…';

  @override
  String get groceryPhoto => 'صورة قائمتي';

  @override
  String get groceryVoice => 'رسالة صوتية';

  @override
  String get groceryVoiceStop => 'إيقاف التسجيل';

  @override
  String get groceryAttached => 'مرفقة';

  @override
  String get groceryDeliverTo => 'التوصيل إلى';

  @override
  String get groceryMyPosition => 'موقعي';

  @override
  String get groceryOtherAddress => 'عنوان آخر';

  @override
  String get groceryRelative => 'شخص قريب';

  @override
  String get groceryRecipientName => 'اسم الشخص';

  @override
  String get groceryRecipientPhone => 'رقمه';

  @override
  String get groceryAddress => 'العنوان أو معلم';

  @override
  String get grocerySlot => 'الموعد';

  @override
  String get grocerySlotHint => 'اليوم، من 17 إلى 18';

  @override
  String get groceryEquivalent => 'قبول بديل';

  @override
  String get groceryEquivalentHint => 'إذا نقص منتج، يقترح المتجر آخر';

  @override
  String grocerySendTo(String store) {
    return 'أرسل إلى $store';
  }

  @override
  String get grocerySent => 'أُرسلت القائمة: سيرد المتجر هنا.';

  @override
  String get groceryWaitingAnswer => 'المتجر يجهز رده';

  @override
  String groceryAnswerFrom(String store) {
    return 'رد $store';
  }

  @override
  String groceryAnswerValid(String time) {
    return 'وصل الساعة $time · صالح ساعة';
  }

  @override
  String get groceryStepSent => 'أُرسلت';

  @override
  String get groceryStepAnswer => 'الرد';

  @override
  String get groceryStepPaid => 'مدفوعة';

  @override
  String get groceryStepReady => 'جاهزة';

  @override
  String get groceryStepOnWay => 'في الطريق';

  @override
  String get groceryStepDelivered => 'سُلّمت';

  @override
  String get groceryEquivalentTag => 'بديل';

  @override
  String get groceryMissingTag => 'غير متوفر';

  @override
  String get groceryItemOk => 'متوفر';

  @override
  String groceryGroceries(String kg) {
    return 'المشتريات · $kg كغ';
  }

  @override
  String groceryGroceriesStore(String store) {
    return 'المشتريات · $store';
  }

  @override
  String get groceryCourse => 'توصيل Win Pokou';

  @override
  String get groceryCourseHeavy => 'التوصيل، سلة تزيد عن 10 كغ';

  @override
  String get groceryHeavy => 'سلة تزيد عن 10 كغ';

  @override
  String get groceryVeryHeavy => 'سلة تزيد عن 25 كغ (سيارة)';

  @override
  String get groceryServiceFee => 'رسوم الخدمة';

  @override
  String get groceryTotal => 'المجموع المستحق';

  @override
  String get groceryEscrowNote =>
      'تدفع في Pokou؛ يحتفظ مزود الدفع بالمال حتى التوصيل.';

  @override
  String get groceryRefuse => 'رفض';

  @override
  String get groceryExpired => 'انتهت صلاحية الرد: أعد إرسال قائمتك.';

  @override
  String get groceryPayTitle => 'ادفع ثمن مشترياتك';

  @override
  String get groceryPaymentPending =>
      'الدفع جارٍ. يجهز المتجر الطلب فور تأكيده.';

  @override
  String groceryDeliveredTo(String name, String address) {
    return 'يُسلَّم إلى $name · $address';
  }

  @override
  String get groceryCodeHolder => 'يتلقى المستلم الرمز';

  @override
  String get groceryPayEscrow =>
      'يحتفظ مزود الدفع بالمال. عندما يعطي المستلم رمزه، يدفع للساعي وللمتجر. إذا لم يتم التوصيل، تُستردّ أموالك.';

  @override
  String groceryTrackTitle(String store) {
    return 'مشتريات $store';
  }

  @override
  String groceryCourierOnWay(String name) {
    return '$name يتولى مشترياتك';
  }

  @override
  String get groceryDeliveryCode => 'رمز التوصيل';

  @override
  String get groceryCodeNote =>
      'يعطيه المستلم للساعي عندما تصبح المشتريات بين يديه.';

  @override
  String groceryPaidNote(String amount) {
    return 'دفعت $amount في Pokou. يحتفظ المزود بالمال: يدفع للمتجر والساعي عندما يعطي المستلم رمزه.';
  }

  @override
  String get groceryFailed => 'فشل التوصيل: تُستردّ أموالك كاملة.';

  @override
  String get groceryCancelledStore => 'أُلغي الطلب.';

  @override
  String get groceryStoreSpace => 'القوائم والتوصيلات · مساحة المتجر';

  @override
  String get groceryStoreOpened => 'شريك Pokou · مساحة فتحها مندوبك التجاري';

  @override
  String get groceryStoreEntry => 'مساحة المتجر';

  @override
  String get groceryStoreEntryHint => 'قوائم العملاء والتوصيلات والمدفوعات';

  @override
  String get groceryNewLists => 'قوائم جديدة';

  @override
  String get groceryNothingNew => 'لا شيء حالياً.';

  @override
  String get groceryTagNew => 'جديدة';

  @override
  String get groceryToDeliver => 'للتوصيل';

  @override
  String get groceryCourierComing => 'الساعي في الطريق';

  @override
  String get groceryMarkReady => 'جاهزة';

  @override
  String groceryDeliveredAt(String time) {
    return 'سُلّمت الساعة $time · أُعطي الرمز';
  }

  @override
  String get groceryPayouts => 'المدفوعات';

  @override
  String get groceryTonightPayout => 'دفعة هذا المساء';

  @override
  String groceryOrdersDelivered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلبات مُسلَّمة',
      one: 'طلب واحد مُسلَّم',
    );
    return '$_temp0';
  }

  @override
  String get groceryNothingToPay =>
      'لا شيء عليك دفعه: يدفع المزود للساعي، وتصل مبيعاتك في دفعة واحدة يومياً.';

  @override
  String get groceryAnswerWithAmount => 'الرد بالمبلغ';

  @override
  String get groceryItemName => 'المنتج';

  @override
  String get groceryItemDetail => 'الكمية';

  @override
  String get groceryItemPrice => 'السعر';

  @override
  String get groceryAddItem => 'إضافة منتج';

  @override
  String get groceryWeight => 'وزن السلة (كغ)';

  @override
  String get groceryNote => 'ملاحظة للعميل';

  @override
  String get grocerySendAnswer => 'إرسال الرد';

  @override
  String get groceryAnswerIncomplete =>
      'أدخل سعراً واحداً على الأقل ووزن السلة.';

  @override
  String get groceryAnswerNote =>
      'يضيف Pokou التوصيل وزيادة السلة الثقيلة و200 فرنك رسوم خدمة. ردك صالح لمدة ساعة.';

  @override
  String get groceryPaidTonight => 'يُدفع هذا المساء الساعة 20';

  @override
  String groceryOnAccount(String account) {
    return 'إلى حسابك $account';
  }

  @override
  String grocerySalesDelivered(int count) {
    return 'المبيعات المُسلَّمة · $count طلبات';
  }

  @override
  String groceryPokouFee(int count) {
    return 'رسوم Pokou · $count × 200 فرنك';
  }

  @override
  String get groceryPaid => 'المدفوع';

  @override
  String get groceryDayOrders => 'طلبات اليوم';

  @override
  String get groceryPayoutNote =>
      'كل مساء، يدفع لك مزود الدفع الطلبات المُسلَّمة خلال اليوم. يُدفع للسعاة بشكل منفصل. رسوم Pokou والتكاليف مقتطعة مسبقاً: لا فاتورة للدفع.';

  @override
  String get groceryRidesTitle => 'توصيلات Grocery';

  @override
  String get groceryNoRides => 'لا توصيلات Grocery حالياً';

  @override
  String get groceryMyRides => 'توصيلاتي Grocery';

  @override
  String groceryCourierCard(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توصيلات Grocery',
      one: 'توصيلة Grocery واحدة',
      zero: 'توصيلات Grocery',
    );
    return '$_temp0';
  }

  @override
  String get groceryNewRide => 'توصيلة جديدة · رد خلال 30 ثانية';

  @override
  String groceryRideCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أرصدة',
      one: 'رصيد واحد',
    );
    return '$_temp0';
  }

  @override
  String groceryRideTag(String kg) {
    return 'Grocery · مشتريات $kg كغ';
  }

  @override
  String groceryPickupAt(String store) {
    return 'الاستلام: $store';
  }

  @override
  String groceryDeliverAt(String name, String address) {
    return 'التوصيل: $name، $address';
  }

  @override
  String get groceryHeavyNote =>
      'أكثر من 10 كغ: دراجة نارية بصندوق أو سيارة، مع زيادة؛ أكثر من 25 كغ: سيارة فقط. يدفع لك المزود فور إعطاء المستلم رمزه.';

  @override
  String get groceryPass => 'تخطي';

  @override
  String get groceryAccept => 'قبول';

  @override
  String get groceryPickedUp => 'استلمت المشتريات';

  @override
  String get groceryEnterCode => 'رمز المستلم';

  @override
  String get groceryDeliver => 'تأكيد التسليم';

  @override
  String get groceryFail => 'التوصيل مستحيل';

  @override
  String get pharmaTabletBrand => 'Honam صيدلية';

  @override
  String get pharmaTabletCouriers => 'السعاة';

  @override
  String get pharmaTabletOpenTitle => 'الصيدلية مفتوحة';

  @override
  String get pharmaTabletOpenBody => 'يراكم المرضى القريبون';

  @override
  String get pharmaTabletHiddenTitle => 'الصيدلية غير مرئية';

  @override
  String get pharmaTabletSelect => 'اختاروا طلباً';

  @override
  String get pharmaTabletSelectBody => 'تظهر تفاصيله هنا، بجانب القائمة.';

  @override
  String tindaRateStar(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نجوم',
      one: 'نجمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get mapsItinerary => 'الاتجاهات';

  @override
  String get mapsCall => 'اتصال';

  @override
  String get mapsMessage => 'رسالة';

  @override
  String mapsDistance(String distance) {
    return '$distance كم';
  }

  @override
  String mapsDistanceDuration(String distance, int minutes) {
    return '$distance كم · $minutes د';
  }

  @override
  String get mapsAsTheCrowFlies => 'في خط مستقيم';

  @override
  String get mapsNextPickup => 'المحطة التالية: الاستلام';

  @override
  String get mapsNextDropoff => 'المحطة التالية: التسليم';

  @override
  String get mapsCourier => 'المندوب';

  @override
  String get mapsPickup => 'نقطة الاستلام';

  @override
  String get mapsDropoff => 'نقطة التسليم';

  @override
  String get mapsDirectionsFailed => 'تعذّر فتح خرائط Google';

  @override
  String get mapsPlaceSearchTitle => 'ابحث عن عنوان';

  @override
  String get mapsPlaceSearchHint => 'الحي، الشارع، معلم…';

  @override
  String get mapsPlaceNone => 'لم يُعثر على أي مكان. جرّب حيًّا أو معلمًا.';

  @override
  String get mapsPlaceFailed =>
      'تعذّر العثور على هذا المكان الآن. حاول مجددًا.';

  @override
  String get mapsSearchAddress => 'ابحث عن العنوان';

  @override
  String get mapsCourierComesToAddress => 'سيأتي المندوب إلى هذا العنوان.';
}
